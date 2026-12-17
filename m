Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17757.1797503745174141550
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:35:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=eJG3LCU4;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso943105eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:35:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503744; x=1798108544; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ltm0tGJAfxMxNzbwd+QznGbG8y6z5TU+6HQ8J+ErG98=;
        b=eJG3LCU4lnGm2c+z5Sci8Q1xGRqsRNGZ349crZK+4E2cMGIqPXIjMY2WELsurpGKxT
         g3zWwme2LRkI1gYv+lFFkwMoHvvG33UfBX/nj1E4Mru7WfX22b6L1mRfe2YtCS6EHqe1
         JYt2TfP2W7lMdncY4NDsNNYwH6WbBUA8iE8uVn7iwDD/J8hpownrdSyvRE79ZZ46zcM+
         a4LM0zKul8NPo1yGTzOCO6zRZhlEO7DHrke7fSZ5YscxNOROrCpK4RkRjwbf2c0B2t2k
         JHSroi3VPP94G9daGfhWNMCyfhJ5C4nKjW/mHF5qF2YHT12b4JwVWlM0uwGb4NWfIAwm
         hpQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503744; x=1798108544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ltm0tGJAfxMxNzbwd+QznGbG8y6z5TU+6HQ8J+ErG98=;
        b=deiCmUp/C7AhrIBMaJOC4Bx33hOBzV1odRb946kuN7giLAQaw751b48dJeeHXEdSfo
         9T7DWtdaJuedpvn4pDCWysGVVtl01JvQC+Xy/YPw47F5LNfr/xA4mfkkRc2kUye22gAm
         oxKCCInytOb0EtWoWJWqwGrmK2v1qNXz3xOipUe/cv05gfatD0rvR2x8nzLSPFLjsC7x
         eA2DHdW012bfAsFTNs2U0csp26BMuDaUU3esk6F7mseATs5fuSr0K2TfoLQr2t52m1wD
         ClI1yTyqux1I6BVYvi2H69xXoiWPA7aJAQAwSnklqpDiy6zNdTeNobS5yzCWbrIy1EeI
         0w+A==
X-Gm-Message-State: AB4q+uGpZHirSHKcjUDRR0cz5a617VmPkCaNS0Lj0ylW/4VRAwBlZB7L
	hzts82pD9L08QKXtTwh+jxI7ciC47f2lxRhcmPOY9oL5PZYXU/M02yeQSVea66dujHw=
X-Gm-Gg: AZFdTZf3B3JITIMWa4YxANa7GiAwphQ1WVh8GTW6MQYcQz54MNJ8YO7TSIx8/BWT29T
	PDIwMqG+Ig2fnFsSX0rZsUX3PIio+Ekzwg+z81U4xaeZmbq+rGWIVkLYjIJkRrUWaZZXFA41UqU
	q995IKhAzOmQfbvBHHhVYFOJwzNbY4fz3SrgrptDCMuHApUiKKuPXN3WYyBmlb0QhknRWTKKMcO
	33FSFjS2Xv6uOT2AdFF4+xJQd977uQXQFQ7xaoRpbHHNv21EiLGcpMi7j24/D9b632xjq+hAi7P
	R8lvEjGfeAPQoWGDnDosi5+AnXXHqT6q/Gq1KavJpTgcfewX98XlXNDjt0TwdbXOwVn7boixXsc
	5hxxudAblXr5WImaVAjHG3+dj1EoSe3V+ZDbnu+9mBr86a4YuNiMlMc3MdNuKJATkhrdzLp91Lo
	s/7+P4EiwWeXKphPvRv3VitTfbg6Kpi1/Vt6D0a6+fV0pOgSiyBL5LT3lK54bHJzwdmAI5ylb3p
	vZ85h3sTJxbUE1N4XWygtJBzXq4EYZVb648i7FFsBvuGza2AzHnFVcTxX45wqlQMGHjcH+Yisiz
	22z0KZCk/H15hT38qVqHdQTSRvG9eDPAUwBhLn7Adn4xJUb8b3wbz0iQrFgyufFx8Cr6gToJkNK
	mlqQxOOYDuYzwfy4QcXbUW+KMM3f91yivPa3EHZ1+j7ReEWxHTUz/y6YhkgEjO/MIkgtGxyLOME
	QnN2u84kcEr6Cl1gEo+oGm4nlLtzO7HSvVqNPjoYkchMY7+I36EBYdr+t6EqUmBwpijCk16KUy7
	Z/TnOLP+Ez425rHJq/VSbLwxdRT2+AmvdkfjkqWianLM2R0+n1rlRFpXtIkjbMjHczk45yIqGL9
	LrVCpOlYuUJ03fBcPLrNV0/7Kg==
X-Received: by 2002:a05:7300:4349:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-38a7264ebb6mr1538392eec.27.1797503744281;
        Thu, 17 Dec 2026 02:35:44 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm6008358eec.25.2026.12.17.02.35.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:43 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 02/21] conserver: Upgrade 8.3.0 -> 8.4.1
Date: Thu, 17 Dec 2026 02:35:20 -0800
Message-ID: <20261217103539.603366-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
References: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:35:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134545
Content-Type: text/plain; charset="utf-8"

Security fixes: text typed in a logfile note (^Ecn) was used as a
printf format, letting any user attached to a console crash the group
process or copy memory to the log, and --with-openssl servers without
sslcredentials used a shared 1024-bit Diffie-Hellman prime (now 3072
bits). Also reports the right task PID with ^Ec!?, avoids a hostname
lookup per connection with "loghostnames no", and adds
--without-stripping and "make install-tests".

Add an upstream version check for the v-prefixed tags.

The test suite is rewritten as test/runtests with one script per test
in test/t, and "make install-tests" installs it with a prebuilt wire
helper. Install the ptest with it, translate the runtests results in
run-ptest, and drop the reinitcheck race patch: every test now uses
"reinitcheck 600s". The root-* tests stay skipped, since they add users,
addresses and /etc/hosts entries.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-test-Use-head-n-1-instead-of-head-1.patch | 82 +++++++++++++++++++
 ...einitcheck-race-the-console-down-tes.patch | 37 ---------
 .../conserver/conserver/run-ptest             | 31 +++----
 ...{conserver_8.3.0.bb => conserver_8.4.1.bb} | 14 ++--
 4 files changed, 100 insertions(+), 64 deletions(-)
 create mode 100644 meta-oe/recipes-connectivity/conserver/conserver/0001-test-Use-head-n-1-instead-of-head-1.patch
 delete mode 100644 meta-oe/recipes-connectivity/conserver/conserver/0001-test-don-t-let-reinitcheck-race-the-console-down-tes.patch
 rename meta-oe/recipes-connectivity/conserver/{conserver_8.3.0.bb => conserver_8.4.1.bb} (90%)

diff --git a/meta-oe/recipes-connectivity/conserver/conserver/0001-test-Use-head-n-1-instead-of-head-1.patch b/meta-oe/recipes-connectivity/conserver/conserver/0001-test-Use-head-n-1-instead-of-head-1.patch
new file mode 100644
index 0000000000..91152988ae
--- /dev/null
+++ b/meta-oe/recipes-connectivity/conserver/conserver/0001-test-Use-head-n-1-instead-of-head-1.patch
@@ -0,0 +1,82 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Tue, 15 Dec 2026 22:07:37 -0800
+Subject: [PATCH] test: Use head -n 1 instead of head -1
+
+head -1 is the obsolete historical form, which POSIX no longer
+specifies. BusyBox head rejects it ("head: invalid option -- '1'"), so
+the escapes, initdelay, log-prefix and protocol tests fail when the
+installed tests run on a BusyBox system.
+
+Upstream-Status: Pending
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ test/lib.sh          | 2 +-
+ test/t/escapes.sh    | 2 +-
+ test/t/initdelay.sh  | 2 +-
+ test/t/log-prefix.sh | 2 +-
+ test/t/root-runas.sh | 2 +-
+ 5 files changed, 5 insertions(+), 5 deletions(-)
+
+diff --git a/test/lib.sh b/test/lib.sh
+index f2fc6f1..ee544fb 100644
+--- a/test/lib.sh
++++ b/test/lib.sh
+@@ -87,7 +87,7 @@ wire() {
+ # group_port: the port of the server's first group process
+ group_port() {
+     printf 'L login dev\nL groups\n' | wire "$PORT" |
+-	sed -n 's/^  < \([0-9][0-9]*\)[0-9:]*$/\1/p' | head -1
++	sed -n 's/^  < \([0-9][0-9]*\)[0-9:]*$/\1/p' | head -n 1
+ }
+ 
+ # skip <reason>: stop here, and report the test as skipped
+diff --git a/test/t/escapes.sh b/test/t/escapes.sh
+index 044d781..abc27f4 100644
+--- a/test/t/escapes.sh
++++ b/test/t/escapes.sh
+@@ -5,7 +5,7 @@ echo "=== console -e: which escape characters are accepted"
+ for e in '^?c' '^Ac' 'M-^?c' '^[c' '^?' '^%c'; do
+     printf '%-7s ' "$e"
+     limit 15 /dev/null "$CONSOLE" -e "$e" -M 127.0.0.1 -p 1 -C /dev/null x 2>&1 |
+-	head -1 | sed 's/console: .*[Cc]onnect.*/accepted (then no server)/'
++	head -n 1 | sed 's/console: .*[Cc]onnect.*/accepted (then no server)/'
+ done
+ 
+ cat >c.cf <<'C'
+diff --git a/test/t/initdelay.sh b/test/t/initdelay.sh
+index fead92d..f34101f 100644
+--- a/test/t/initdelay.sh
++++ b/test/t/initdelay.sh
+@@ -52,7 +52,7 @@ access * { trusted 127.0.0.1; }
+ C
+ start_server c.cf || return
+ # the first one to start
+-first() { sed -n 's/.*\[\([a-d]\)\] pid .*/\1/p' server.log | head -1; }
++first() { sed -n 's/.*\[\([a-d]\)\] pid .*/\1/p' server.log | head -n 1; }
+ wait_for 10 grep -q '\] pid ' server.log
+ f=`first`
+ printf '\005cd\005c.' | con_in $f >/dev/null
+diff --git a/test/t/log-prefix.sh b/test/t/log-prefix.sh
+index f184570..249c09a 100644
+--- a/test/t/log-prefix.sh
++++ b/test/t/log-prefix.sh
+@@ -35,4 +35,4 @@ stop_server
+ grep -c '^\[' server.log
+ grep -e '^conserver.com version' -e '^started as' -e '^INFO: group #1' \
+     server.log | tidy
+-grep '^INFO: \[one\]' server.log | head -1 | tidy
++grep '^INFO: \[one\]' server.log | head -n 1 | tidy
+diff --git a/test/t/root-runas.sh b/test/t/root-runas.sh
+index e4151f2..113e806 100644
+--- a/test/t/root-runas.sh
++++ b/test/t/root-runas.sh
+@@ -46,7 +46,7 @@ wait_for 10 ran task_u
+ sleep 1
+ for f in e_none.log e_user.log e_usergrp.log e_grp.log e_baduser.log \
+     e_badgrp.log i_user i_baduser task_u task_b; do
+-    r=`grep -h uid= "out/$f" 2>/dev/null | tr -d '\r' | head -1 |
++    r=`grep -h uid= "out/$f" 2>/dev/null | tr -d '\r' | head -n 1 |
+ 	sed 's/[0-9]*(/(/g'`
+     printf '%-14s %s\n' "$f" "${r:-(didn't run)}"
+ done
diff --git a/meta-oe/recipes-connectivity/conserver/conserver/0001-test-don-t-let-reinitcheck-race-the-console-down-tes.patch b/meta-oe/recipes-connectivity/conserver/conserver/0001-test-don-t-let-reinitcheck-race-the-console-down-tes.patch
deleted file mode 100644
index 0bb7f99bd1..0000000000
--- a/meta-oe/recipes-connectivity/conserver/conserver/0001-test-don-t-let-reinitcheck-race-the-console-down-tes.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-From: Khem Raj <khem.raj@oss.qualcomm.com>
-Date: Sun, 27 Sep 2026 14:15:00 -0700
-Subject: [PATCH] test: don't let reinitcheck race the console-down test
-
-test1.cf sets "reinitcheck 1s", added to exercise the seconds unit.
-A reinit check brings back every console that is down, including one
-taken down on purpose, so test #4 ("cd") and test #5, which expects the
-console to still be down, race it: if the second console client does
-not attach and query the state within a second, conserver has already
-reinitialized the console and test #5 fails with
-
-  -[`shell' -- console is down]
-   [Enter `^Ec?' for help]
-
-This shows up readily on loaded or emulated targets. Use 60s instead:
-the seconds unit is still parsed and the check can no longer fire
-during the test run.
-
-Upstream-Status: Pending
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- test/test1.cf | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/test/test1.cf b/test/test1.cf
-index 781267e..b02a9ba 100644
---- a/test/test1.cf
-+++ b/test/test1.cf
-@@ -8,7 +8,7 @@ default * {
- 	include full;
- }
- config * {
--	reinitcheck 1s;
-+	reinitcheck 60s;
- }
- break 5 {
- 	string "\rtest\r";
diff --git a/meta-oe/recipes-connectivity/conserver/conserver/run-ptest b/meta-oe/recipes-connectivity/conserver/conserver/run-ptest
index 51eb0ffbcf..a7a1e47051 100644
--- a/meta-oe/recipes-connectivity/conserver/conserver/run-ptest
+++ b/meta-oe/recipes-connectivity/conserver/conserver/run-ptest
@@ -1,21 +1,14 @@
 #!/bin/sh
 
-set -e -u -C
-
-cd test
-
-./dotest |sed \
-    -e 's,^executing test \(#[0-9]*\)...succeeded$,PASS: conserver \1,' \
-    -e 's,^executing test \(#[0-9]*\)...failed\(.*\)$,FAIL: conserver \1 \2,'
-
-for i in test*.diff conserver.log shell.log shell2.log
-do
-    test "$i" != 'test*.diff' || exit 0
-    test -e "$i" || continue
-
-    echo "----[ $i ]--------------------"
-    cat "$i"
-    echo "------------------------------------"
-done
-
-exit 1
+# The root-* tests add users, addresses and /etc/hosts entries, so they
+# skip unless ROOT_TESTS is set.
+cd "$(dirname "$0")/test" || exit 1
+
+./runtests >runtests.log 2>&1
+rc=$?
+sed -n \
+    -e 's,^\([^ .]*\)\.\.\.ok$,PASS: \1,p' \
+    -e 's,^\([^ .]*\)\.\.\.skipped.*$,SKIP: \1,p' \
+    -e 's,^\([^ .]*\)\.\.\.failed.*$,FAIL: \1,p' runtests.log
+[ $rc = 0 ] || cat runtests.log
+exit $rc
diff --git a/meta-oe/recipes-connectivity/conserver/conserver_8.3.0.bb b/meta-oe/recipes-connectivity/conserver/conserver_8.4.1.bb
similarity index 90%
rename from meta-oe/recipes-connectivity/conserver/conserver_8.3.0.bb
rename to meta-oe/recipes-connectivity/conserver/conserver_8.4.1.bb
index 57b50f30c8..f3e1864232 100644
--- a/meta-oe/recipes-connectivity/conserver/conserver_8.3.0.bb
+++ b/meta-oe/recipes-connectivity/conserver/conserver_8.4.1.bb
@@ -24,9 +24,10 @@ SRC_URI = "\
     git://github.com/bstansell/conserver;protocol=https;branch=master;tag=v${PV} \
     file://conserver.service \
     file://run-ptest \
-    file://0001-test-don-t-let-reinitcheck-race-the-console-down-tes.patch \
+    file://0001-test-Use-head-n-1-instead-of-head-1.patch \
 "
-SRCREV = "fe9aac337554f95721dc9f3da721092a81092089"
+SRCREV = "b20d802b3eb0a0f2c2ce5b8d7b62d27870d0fd87"
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
 # In 8.3.0, conserver fails to build with uds and ipv6
 # https://github.com/bstansell/conserver/issues/112
@@ -77,8 +78,8 @@ PACKAGE_BEFORE_PN += "${PN}-convert"
 SUMMARY:${PN}-convert = "Converter for old config files of conserver"
 FILES:${PN}-convert += "${libdir}/${PN}"
 
-# tests fail with ash
-RDEPENDS:${PN}-ptest += "bash"
+# tests fail with ash, and they run the console client
+RDEPENDS:${PN}-ptest += "bash ${PN}-client"
 
 SYSTEMD_SERVICE:${PN} = "${PN}.service"
 
@@ -104,8 +105,5 @@ do_install:append() {
 }
 
 do_install_ptest() {
-    install -d ${D}${PTEST_PATH}/conserver ${D}${PTEST_PATH}/console
-    ln -s ${sbindir}/conserver ${D}${PTEST_PATH}/conserver
-    ln -s ${bindir}/console ${D}${PTEST_PATH}/console
-    cp -a ${S}/test ${D}${PTEST_PATH}
+    oe_runmake install-tests DESTDIR=${D} testsdir=${PTEST_PATH}/test
 }
