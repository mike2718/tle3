# update_tle.awk - One True Awk (BWK/POSIX) compatible TLE updater
# Usage:
#   awk -f update_tle.awk tle.txt dummy_tle.txt > ĞÇÀú.txt

function rstrip_cr(s) {
    sub(/\r$/, "", s)
    return s
}

function trim(s) {
    sub(/^[ \t\r\n]+/, "", s)
    sub(/[ \t\r\n]+$/, "", s)
    return s
}

function is_tle_line1(s) {
    return (length(s) >= 68 && substr(s, 1, 2) == "1 ")
}

function is_tle_line2(s) {
    return (length(s) >= 68 && substr(s, 1, 2) == "2 ")
}

function calc_checksum(line68,    i, n, c, sum, code) {
    sum = 0
    n = length(line68)
    if (n > 68) {
        n = 68
    }
    for (i = 1; i <= n; i++) {
        c = substr(line68, i, 1)
        if (c >= "0" && c <= "9") {
            sum += (c + 0)
        } else if (c == "-") {
            sum += 1
        }
    }
    return (sum % 10)
}

function fix_checksum(line,    body, chk) {
    body = substr(line, 1, 68)
    chk = calc_checksum(body)
    return (body sprintf("%d", chk))
}

function replace_norad_id(line, norad_id) {
    return (substr(line, 1, 2) sprintf("%-5s", substr(norad_id, 1, 5)) substr(line, 8))
}

# Pass 1: load latest TLE records from tle.txt (ARGC == 3)
NR == FNR {
    line = rstrip_cr($0)
    if (is_tle_line1(line)) {
        cur_id = substr(line, 3, 5)
        cur_l1 = line
        cur_l2 = ""
    } else if (is_tle_line2(line) && cur_id != "") {
        cur_l2 = line
        # Verify source checksum; still store if needed, or warn on mismatch
        if (length(cur_l1) >= 69) {
            orig_c1 = substr(cur_l1, 69, 1)
            calc_c1 = sprintf("%d", calc_checksum(cur_l1))
            if (orig_c1 != calc_c1) {
                printf("WARN: tle.txt line1 checksum mismatch for %s (got %s, expected %s)\n", cur_id, orig_c1, calc_c1) > "/dev/stderr"
            }
        }
        if (length(cur_l2) >= 69) {
            orig_c2 = substr(cur_l2, 69, 1)
            calc_c2 = sprintf("%d", calc_checksum(cur_l2))
            if (orig_c2 != calc_c2) {
                printf("WARN: tle.txt line2 checksum mismatch for %s (got %s, expected %s)\n", cur_id, orig_c2, calc_c2) > "/dev/stderr"
            }
        }
        latest_l1[cur_id] = cur_l1
        latest_l2[cur_id] = cur_l2
        cur_id = ""
    }
    next
}

# Pass 2: update dummy_tle.txt while keeping original name and NORAD ID
{
    line = rstrip_cr($0)

    if (pending_name != "") {
        if (is_tle_line1(line)) {
            dummy_id = substr(line, 3, 5)
            getline line2
            line2 = rstrip_cr(line2)

            print pending_name
            if ((dummy_id in latest_l1) && (dummy_id in latest_l2)) {
                new_l1 = fix_checksum(replace_norad_id(latest_l1[dummy_id], dummy_id))
                new_l2 = fix_checksum(replace_norad_id(latest_l2[dummy_id], dummy_id))
                print new_l1
                print new_l2
                updated_count++
            } else {
                # No matching update in tle.txt; keep original and normalize checksums
                print fix_checksum(line)
                print fix_checksum(line2)
                skipped_count++
            }
            pending_name = ""
            next
        } else {
            print pending_name
            pending_name = ""
        }
    }

    if (trim(line) == "") {
        print line
        next
    }

    if (!is_tle_line1(line) && !is_tle_line2(line)) {
        pending_name = line
        next
    }

    print line
}

END {
    if (pending_name != "") {
        print pending_name
    }
    printf("INFO: updated=%d, skipped=%d\n", updated_count + 0, skipped_count + 0) > "/dev/stderr"
}