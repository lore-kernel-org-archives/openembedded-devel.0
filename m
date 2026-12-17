Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17948.1797503759671326690
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:35:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fLt0CJda;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so766627c88.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:35:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503759; x=1798108559; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xEGp8lh4GwKPQkF5yOXXCSC1BAxSyP8afaRXvx7wBHA=;
        b=fLt0CJda544INMsvixwa2i6jyoBgN371c+Umez/xjMIfj1bm/pLT+xP5TP+l40IlfN
         NhI6S/272585CM4VfhZ1Tq+lrSKa2Co4FZVUtW+st+xoF1ggTWOm9yZjGM3BnUx98skb
         lOu7DkKGRF3NY8LAB6zL5vzwrMqtqu6qQXCnfSP1CNAEoLL53rah+KUiXweJ0IcjoVTk
         JG5dIdH4LuE4I80oz4Im31tLLNlum10u4n4UYuPsi5nuwdLisqfcbrHnR2xq6nYwHQsJ
         PGePDVpWXmtbRV3e92QdFZ7gGCDtjKh6cmGMOAOWLXly2566lsTZH6fyMJms1r+4z6rW
         U/lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503759; x=1798108559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xEGp8lh4GwKPQkF5yOXXCSC1BAxSyP8afaRXvx7wBHA=;
        b=vCaan6lZVIhOmqJ2NnG/Z62CnR0lscaMHkHl5LTm127FgXp0TsshNEtPTCOCNFB960
         5cSAKdrfIkj4KtW3jL2JzkFI5HbT4LSiEXOiDI3QANVNe4sjrxbd0vLGoHW7RpBkmiQK
         9OIovrZKyUMDvtIS1RiP+7YG2N1uxZ72pcChuBj01mPG3dPzVonadF0zqpbl1aqMckpk
         GvjokNOOwcY4730RV64Rl3QHks6a8rmt3mAA3rG9aBwFjrVslT6+qm1BhTzPOwPgJQXB
         wahLffV/irQ/EGWc0cjrgVS1O4426cuwM3p9EupW4E/EISQqDCMyKCRNDdo/zBbxcOY6
         cLgQ==
X-Gm-Message-State: AB4q+uHBOAlnki+fiCqsaQWD9xlLYyNbE4r2hnSB5NXg/L0wDjGqd5xr
	gljxBwHmeP6rzL6zYars6i+ay66lbnRmmFaJ4iMrcgYqI4AzSUkcyvlKC3DeRaJtTjc=
X-Gm-Gg: AZFdTZcc1cywpmmcFqefXhwWoXNLdEbtT6xncGHq2+GOQkip/tbsVnr8Ly9N5DeidYN
	4nV+1BRLM90jZ1nGgmR4LYxCOMjKt+zq6BC24Ekh2+0V4XDCCGYl6izWO91cl4hyBWBhur3zwbT
	tmzrMX4GhjI+XrdLInoknlDH8qhwdcSzA3h5HzKi7QXlIDshzy2EmM9lM57n7qd/TKCpHfC4yFA
	zXlbE2C1+rIYDZVU3rM/H5A0yQmM6oPs4DZDBOfIGUjhG0g4yjZI0MpmmGMRranZH51s6OERuPZ
	X2Gr2FYaGaMHQLT3qWT8cxkZ2gOCJwvkauCrh7hd/0DS6WZcinpZQ5WWtEELEG/ywDyuDU049NH
	lOplm8qG0x25Of0EYEpdXgCq8yjYMXbjUNuTurQuZksj4MVhUm5HKqrdtXgsAg/+qlj/lcWWtPr
	V7j71kH11YD2NuVRPivourn7E0iIWYZ+6ZOtnImFk/qQIIHmBBENpmnJ893tpzbyExnEROcWjmw
	xyC26RfWBTDs4uiQLJlV4VHjKbKctaHvYIZm9y4YVidzkGB41+TkKeqaoNUYahGn8rYgSMU9QHW
	z8dv3FBf4FTkxpZGOrPX9uLveGHbo+07HEzbnx8niqbUSxX+0w6M41ZUjDl8PwgO5Jt0uAoQjiw
	Lrk2MT0z7BNaeEi3ux8F3h3NARerEMwNJXrfXBWgRcAp8gFgZjY9OXoKORCm7mdlQ+Hqnw8RbU/
	joAVTRxq3BGfBRUlx4BetMWWbinQnythHDwwjbNy0kKG3s7ocfICavt6+fgOyFgJl4vOZuz1tdP
	62K6r+x5CvjOOzebmuiA3uLEtpxEcVA55sQRMDcVlyiurO4WNojt93x6ENxpfKHvmf4hKBbM/NU
	wEW2NOtZ1oHn+OflxZH5Kdy07A==
X-Received: by 2002:a05:693c:290b:b0:376:37a2:87f3 with SMTP id 5a478bee46e88-38a72676b56mr1661083eec.31.1797503758979;
        Thu, 17 Dec 2026 02:35:58 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm6008358eec.25.2026.12.17.02.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:58 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 14/21] conserver: Upgrade 8.4.1 -> 8.4.2
Date: Thu, 17 Dec 2026 02:35:32 -0800
Message-ID: <20261217103539.603366-15-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
References: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134557
Content-Type: text/plain; charset="utf-8"

TLS fixes: no longer waits for input OpenSSL already holds, does not
resend what SSL_write() already sent, clears old SSL errors before each
operation and says why in "SSL error on fd" messages. Also checks an
ifreq's length before copying it (avoids unaligned access), frees IPMI
console settings when replaced, and runs root's shell for exec "" under
its own name.

Extend 0001-test-Use-head-n-1-instead-of-head-1.patch to the new tls
test and to ipmi, which also use head -1 and fail with BusyBox.

Anchor UPSTREAM_CHECK_GITTAGREGEX to the release tags.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-test-Use-head-n-1-instead-of-head-1.patch | 49 ++++++++++++++++---
 ...{conserver_8.4.1.bb => conserver_8.4.2.bb} |  4 +-
 2 files changed, 45 insertions(+), 8 deletions(-)
 rename meta-oe/recipes-connectivity/conserver/{conserver_8.4.1.bb => conserver_8.4.2.bb} (97%)

diff --git a/meta-oe/recipes-connectivity/conserver/conserver/0001-test-Use-head-n-1-instead-of-head-1.patch b/meta-oe/recipes-connectivity/conserver/conserver/0001-test-Use-head-n-1-instead-of-head-1.patch
index 91152988ae..b9201c15c1 100644
--- a/meta-oe/recipes-connectivity/conserver/conserver/0001-test-Use-head-n-1-instead-of-head-1.patch
+++ b/meta-oe/recipes-connectivity/conserver/conserver/0001-test-Use-head-n-1-instead-of-head-1.patch
@@ -5,24 +5,26 @@ Subject: [PATCH] test: Use head -n 1 instead of head -1
 
 head -1 is the obsolete historical form, which POSIX no longer
 specifies. BusyBox head rejects it ("head: invalid option -- '1'"), so
-the escapes, initdelay, log-prefix and protocol tests fail when the
-installed tests run on a BusyBox system.
+the escapes, initdelay, ipmi, log-prefix, protocol, root-runas and tls
+tests fail when the installed tests run on a BusyBox system.
 
-Upstream-Status: Pending
+Upstream-Status: Submitted [https://github.com/bstansell/conserver/pull/205]
 Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
 ---
  test/lib.sh          | 2 +-
  test/t/escapes.sh    | 2 +-
  test/t/initdelay.sh  | 2 +-
+ test/t/ipmi.sh       | 4 ++--
  test/t/log-prefix.sh | 2 +-
  test/t/root-runas.sh | 2 +-
- 5 files changed, 5 insertions(+), 5 deletions(-)
+ test/t/tls.sh        | 2 +-
+ 7 files changed, 8 insertions(+), 8 deletions(-)
 
 diff --git a/test/lib.sh b/test/lib.sh
-index f2fc6f1..ee544fb 100644
+index 86bb218..e0da9b0 100644
 --- a/test/lib.sh
 +++ b/test/lib.sh
-@@ -87,7 +87,7 @@ wire() {
+@@ -97,7 +97,7 @@ wire() {
  # group_port: the port of the server's first group process
  group_port() {
      printf 'L login dev\nL groups\n' | wire "$PORT" |
@@ -57,6 +59,28 @@ index fead92d..f34101f 100644
  wait_for 10 grep -q '\] pid ' server.log
  f=`first`
  printf '\005cd\005c.' | con_in $f >/dev/null
+diff --git a/test/t/ipmi.sh b/test/t/ipmi.sh
+index 4cacce6..2a93a11 100644
+--- a/test/t/ipmi.sh
++++ b/test/t/ipmi.sh
+@@ -20,7 +20,7 @@ start_server c.cf || return
+ 
+ tries() { grep -c '\[i1\] on 127.0.0.1$' server.log; }
+ wait_for 10 test "`tries`" -ge 1
+-echo "-- logged: `grep '\[i1\] on ' server.log | strip_log | head -1`"
++echo "-- logged: `grep '\[i1\] on ' server.log | strip_log | head -n 1`"
+ 
+ echo "-- console -u while connecting"
+ con -u | tr -d '\r' | sed 's/  */ /g'
+@@ -36,7 +36,7 @@ echo "-- attached while connecting"
+ con_from waiting i1 | tr -d '\r'
+ 
+ echo "-- after the timeout"
+-grep 'connect timeout' server.log | strip_log | head -1
++grep 'connect timeout' server.log | strip_log | head -n 1
+ retried() { [ "`tries`" -ge 2 ]; }
+ wait_for 10 retried && echo "tried again" || echo "didn't try again"
+ 
 diff --git a/test/t/log-prefix.sh b/test/t/log-prefix.sh
 index f184570..249c09a 100644
 --- a/test/t/log-prefix.sh
@@ -80,3 +104,16 @@ index e4151f2..113e806 100644
  	sed 's/[0-9]*(/(/g'`
      printf '%-14s %s\n' "$f" "${r:-(didn't run)}"
  done
+diff --git a/test/t/tls.sh b/test/t/tls.sh
+index 34f0196..2e2d09f 100644
+--- a/test/t/tls.sh
++++ b/test/t/tls.sh
+@@ -43,7 +43,7 @@ try() {
+ 	# out on its first read or write, whichever comes first
+ 	_r="refused: SSL error after the handshake"
+     else
+-	_r="refused: `grep -v '^ *[0-9]*:error:' client.out | tr -d '\r' | head -1`"
++	_r="refused: `grep -v '^ *[0-9]*:error:' client.out | tr -d '\r' | head -n 1`"
+     fi
+     printf '%-32s %s\n' "$_what" "$_r"
+ }
diff --git a/meta-oe/recipes-connectivity/conserver/conserver_8.4.1.bb b/meta-oe/recipes-connectivity/conserver/conserver_8.4.2.bb
similarity index 97%
rename from meta-oe/recipes-connectivity/conserver/conserver_8.4.1.bb
rename to meta-oe/recipes-connectivity/conserver/conserver_8.4.2.bb
index f3e1864232..eefeca9aa4 100644
--- a/meta-oe/recipes-connectivity/conserver/conserver_8.4.1.bb
+++ b/meta-oe/recipes-connectivity/conserver/conserver_8.4.2.bb
@@ -26,8 +26,8 @@ SRC_URI = "\
     file://run-ptest \
     file://0001-test-Use-head-n-1-instead-of-head-1.patch \
 "
-SRCREV = "b20d802b3eb0a0f2c2ce5b8d7b62d27870d0fd87"
-UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
+SRCREV = "b035573cfa412145bf079e40162e35e9a1920398"
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 # In 8.3.0, conserver fails to build with uds and ipv6
 # https://github.com/bstansell/conserver/issues/112
