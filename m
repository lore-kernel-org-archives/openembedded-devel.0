Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25834.1798440294970123280
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:44:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hNmVFm4W;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a456f1491so1575623eec.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440294; x=1799045094; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=52QAUNS6Uju0H+Ux/pOXbIDwSGfwFsaF5JYYkk075kQ=;
        b=hNmVFm4WNyacKQfoPs2HJpU7Zva9+5uF1rx6N8B/oeqPsq8yfaJ8DbVHOg4SW40Jw/
         raIZpt/gWlZLdhfTGM4F7Wy4J62Io5/JX8CU1HC9ZTEQ3IV9lMyUbWfpusSiOHM6YLTR
         /WOKP3NI7DryI2O6+jmxHUx2xvS8pLTknVP/+JtsY06gHyMBLlpuo+jt99MlE4sRgdpo
         ejs1IJ12cS/S9+SwgYnBuSzYiwsAaF9sp4bIWLfMuw+Wr/l0zQ/vaF3gvRGFc2ioQdut
         WwbQ75fkJY3B4FH7+R3k3eI7ohwg6Bqw8LFfp/5CdbNE1GUAytGebkmp2FCDtC1TOczr
         eBHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440294; x=1799045094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=52QAUNS6Uju0H+Ux/pOXbIDwSGfwFsaF5JYYkk075kQ=;
        b=011MtC7QXlRVvkRZtLb5qUfIZVKWmb9JLJLq7R9QYRYQ244NDDdbTFyGw5dk+/V98u
         9/THVdn5aZ46nHTVGR4846ccVs1+wqZhG1wuNBrFyeCPSoHML5Pl1Fzy7MeR2JVzsKys
         t3BXFTMJkbt0leW5C+pzBedusAiK/cb6WWw7VxXpxRlVkyBha1y19tZiZ8Fnl6SuSBvO
         lD9AbwGZtfjnLcFGNYbIairzXWpC+0LJpKPS8OiSp22iDGXodNk7RDm8sCGuofqUlmHD
         ywBEutgQ3EEhiGUu5Kem4noI+tep4RDnw+ltxCM1fu144eCeXPxEROYi8eslvYxBXdF0
         cOmQ==
X-Gm-Message-State: AB4q+uF1kYJQ0ora8fO+HZYbOzeMQ/5O6LTEy47ArIMfC3wLlRutwbP4
	3pYJnNuBxmVGXfAb7kVIeBmNSPbx08TUKXFPS6dpwz7eL75e6bxPjA1zB16JFdQAmz0=
X-Gm-Gg: AZFdTZdj2Bd5ptCOgKmW5qsMMUkWf44c301UTPEePHx+1YyOvMRg+fC/Lh8ktMtyKnP
	lpth1Sf5OGA5CqwibacJoerJlNscezMabh/+b/cDTtoSIOKRJg6GUihVA9IrAlBpdkREhV8KZfR
	X2FsE6ubrT6i/mH35bzlsru7ekn3LknAyIajM88+7587uFms7yKO8vrVV0CMfkN5agqPrXjN1cF
	mufROp8r6EmEC3RshM1TbDdCymPSWI57pd5/zuzlBst8I4xupERxV2fbAio+CpNwPZBf596H0Ov
	K5qawWJJfbt5FBDyvvudweoa751GGEjYg+KcEym0/ykgT7yjeHkEAuOy5IfNJp/MJUOduN06+FR
	RY5BDoCRZvyuSziyl8o3L+Q2bO56pT8LX/W8msvcezFn43PDwKVaC0zKIMbDDMsiycZPx5b42I5
	utpYu7GDGYOzwa7ounbYj3esRANhKOZpPmCykBqWroEzCk6MQeU02yPrFn7xtzrCjw9gJKX0kKs
	x1vw+S9X1+eMOHIlzRWlmxbsSPiV3ROV78n8Tw60wJYninsJme8Qcb6KRd0zHVn8zNoSfo+xn0I
	lC2xxOKfdh65Cfc1hL54Q5J2vvrhAfhx9Wo2vmmjfR44gLXw5TKNxVbwVIXy+azTFhBUkQc/Lc1
	82GmzptwOpPeYbRLPB6incIliZOPlgTO6puOFzhA91gY44wJ8XCoa9JS2XbNVWYcLdcwoU/Gi9p
	9pQduIE4I9tBlFeRImEYoHv+wI/0LHjDHh6BA56TOJBloqLUBW8hG9g9Y+rt9NlheGkMglUDNMq
	EY5UCmq33UyKSZGRFaz/fQScVFdKiz64woBFAFIAYkTVVPCiwmvVkwESmqqB84ybDKOADfsUmZ0
	xaSf8AJdx2D8NpRRR7B3K3MhWDr+s+ZaPqkRFaxThXAtG1A=
X-Received: by 2002:a05:7301:9f04:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38b1829e054mr27266679eec.14.1798440294238;
        Sun, 27 Dec 2026 22:44:54 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41934468eec.11.2026.12.27.22.44.53
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:44:53 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 04/19] hiredis: give every ptest result its own name
Date: Sun, 27 Dec 2026 22:44:33 -0800
Message-ID: <20261228064448.1120267-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
References: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135095
Content-Type: text/plain; charset="utf-8"

run-ptest printed results like "PASS: #01 name". The ptest log parser
drops everything after a "#", so all 184 results had the same empty name
and a later PASS replaced an earlier FAIL.

Print "PASS: 01 name" instead, with one awk script in place of the sed
and three awk scripts, and return the exit status of test.sh, which the
pipe discarded.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../hiredis/hiredis/run-ptest                 | 32 +++++++++----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/meta-oe/recipes-extended/hiredis/hiredis/run-ptest b/meta-oe/recipes-extended/hiredis/hiredis/run-ptest
index 8b352c3401..1d013f6c93 100644
--- a/meta-oe/recipes-extended/hiredis/hiredis/run-ptest
+++ b/meta-oe/recipes-extended/hiredis/hiredis/run-ptest
@@ -1,18 +1,18 @@
 #!/bin/sh
 
-TEST_SSL=0 TEST_ASYNC=0 ./test.sh | sed -e 's/PASSED/PASS/g' -e 's/FAILED/FAIL/g' -e 's/SKIPPED/SKIP/g' | awk '
-{
-    gsub(/\x1B\[[0-9;]*m/, "")
-    if ($NF == "PASS" || $NF == "FAIL" || $NF == "SKIP") {
-        printf "%s: %s\n", $NF, $0
-    } else {
-        print
-    }
-}' | awk '{
-    if ($NF == "PASS" || $NF == "FAIL" || $NF == "SKIP") {
-        $NF = ""
-        print $0
-    } else {
-        print
-    }
-}' | awk '{gsub(/:/,"",$NF)}1'
+# Turn "#01 name: PASSED" into "PASS: 01 name". The ptest log parser takes
+# everything after a "#" as a comment.
+status=$(mktemp)
+{ TEST_SSL=0 TEST_ASYNC=0 ./test.sh; echo $? > "$status"; } | awk '
+{ gsub(/\x1B\[[0-9;]*m/, "") }
+/^#[0-9]+ .*: *(PASSED|FAILED|SKIPPED)$/ {
+    res = ($NF == "PASSED") ? "PASS" : ($NF == "FAILED") ? "FAIL" : "SKIP"
+    sub(/^#/, "")
+    sub(/: *[A-Z]+$/, "")
+    print res ": " $0
+    next
+}
+{ print }'
+ret=$(cat "$status")
+rm -f "$status"
+exit "$ret"
