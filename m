Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25843.1798440305491945120
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Dju5ktLT;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so8906961eec.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440305; x=1799045105; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WetYDRXGdO7cKJ/3VHKWb5bQVo6vzI0AZXPU5+dkSrk=;
        b=Dju5ktLTpFo3N1ITGtsjN1XSKfiOJ8wlORy0WX1SynLe1jMa8ZmUqYUuitw6p7LycZ
         k9DxYLsIjo/9vREGc4OsjEWzw3YCCvb8HzNIda5VP7NTlXbWQ/gkxXPffiTmlZq+2RR0
         24V0qYLD6kmw5c/xFvCIxuZRqEri0829hZyNfSiPHinCSNSysxTVlx8UE/qT/tzllSKt
         oq++Vbs/zYVE74Cz9jdTCGgklzsX2YSFqbvkURXCT9RD7M41GewJxKtNXRh4I5Ccl9l5
         Nz5Uvk16P7Bz1Py3ZLaKrVOReqQs3P7wo73QgDHsa9KRtDbcIwYR+0KZgkumbJQ8ppx8
         79Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440305; x=1799045105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WetYDRXGdO7cKJ/3VHKWb5bQVo6vzI0AZXPU5+dkSrk=;
        b=LLT/gAyDCutaf9xYrSGWIBIhHHApL9a2XfCbMw/F2wzeL9gJhkpZf40fPrxfLfqF6m
         9cs745Q4Lp1YVyusKxOSBIH3TZChNU2dAxKqCxXnXOUQc8YxmZyxutUUuMJDox8PbEs9
         /W60pAtaJNikXqfocbatQ1cjxzt2SfWBRjmDse2iUGiCEPaonYKFubxDilXBRV1SyPye
         d64j9mY1UDtvljdRELnQgso4XLeT4Zrpt1VrF4lGXo6ZhZabYyJa4BoIehQcRfhnC/R+
         E78wdehmyojyzupcuAB+FEqMkWXOI4S7jTTERsT5uQTyxIxW8ho2s/UocdCzMNgtSfef
         GJ7w==
X-Gm-Message-State: AB4q+uHXyFgCsnR8Ss2+PuJABia2CuQ5OOyOWpbme6FAzLNr+BZeA8Hr
	guwE/WPIUKo0Vvf7q4zdX6+LvVafptMDpMrWDtGrZ+0ID/L0/L+byzwtRmNKunnzSdc=
X-Gm-Gg: AZFdTZeopB3uCuaIgFtQ0voCZwpKkE6gXVZTlsM42rzHfmDOd4tKzHSkFQmMJpieh9N
	qeTBT/0RpyssgwKQTIVx14M/B2YDAeejs733unsCVCo669TXd6Nv98uoroUr6MM23BvqJWk04mZ
	cBi6DrYxNrvyuYq8/H2rdvH12Ag7mYfkPoz0A4EWZqQj4ouF7Xd4PE+uQcTbaWHAE2N6Fko+3k9
	dLNIT/5Kj7HuWKZMhOa4qV1tCPBJGJntv33JbIIFA9ohlba8U6rAnw9yUkp/Dek/lQFqLYDAMoX
	+vk/8Pd3wv8lyT0hqJU4g9PuzN1Jv0P/h/j8HdF4BelfDcHzrYsixUcbf1gxZgH5K2eOZgGcAIt
	7YtcM1Qyn0T2r1RJKc7ZFHC2vOKfmH6WnA9fFWr6ZXCgVEWjDDmqg/sLrQ/5D3uq4KCVxYYuqHo
	fuboeH1eI4Izzxtq6UwytcYDP2YTj5cAHXqtwlJ7NQacUlNsORAvD8YCEdSRd/sjW5wHmc+DdIz
	7jAtte93bpXwXdeWtzp+Niy+XkdAXv5dDXyUJmKJmVUI3JhvdmHc3eX7bvD2mGKd9Ddnynj0MDS
	W/ORDF+7a7wsceg+R6k0pYfer/xPxiMlEnPsTAGQfYfA6QlBqihP5EmwhWAwVfVKEREv4b0JPMd
	I247Yaea/O6zZqb9lXvoAsf/SKGZlaKECRbnfTTKpXcQ6HGjMH01UOblrQoqxpR+brwvCJFTslW
	3N7a7zECc4T01+DzjGyeBRTiMAv1HTMhd27W7qekrcUrvOpvO549jyGx9R8z3VUQ4Id9buuKRoM
	nXc1hvx08pPuLa/k0TDOCELgZMZQp5AwAIw/vGH/k287wSTs4oIfanxN89FNnNmJwcUycHuwyja
	cFrNTI0HkaESsUoxGR8BfaF6ag==
X-Received: by 2002:a05:7300:fd13:b0:38a:42e6:f9f with SMTP id 5a478bee46e88-38b27aa251fmr23758270eec.25.1798440304692;
        Sun, 27 Dec 2026 22:45:04 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41934468eec.11.2026.12.27.22.45.03
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:04 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 15/19] conserver: Upgrade 8.4.2 -> 8.4.3
Date: Sun, 27 Dec 2026 22:44:44 -0800
Message-ID: <20261228064448.1120267-16-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
References: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135106
Content-Type: text/plain; charset="utf-8"

Security fixes: a client in the access list could, without logging in,
crash the server or write out of bounds by opening more than about 1000
connections when the open file limit is above 1024, or make it use all
of a CPU and fill its log by using up the open files.

Clients now have 120 seconds to log in, #include accepts wildcards, and
the server warns about configuration and password files that are open to
all users.

Upstream removed the convert program for configuration files from before
8.0.0 and the dmalloc option, so drop the conserver-convert package and
the dmalloc PACKAGECONFIG. The "head -n 1" test patch is merged
upstream.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-test-Use-head-n-1-instead-of-head-1.patch | 119 ------------------
 ...{conserver_8.4.2.bb => conserver_8.4.3.bb} |   9 +-
 2 files changed, 1 insertion(+), 127 deletions(-)
 delete mode 100644 meta-oe/recipes-connectivity/conserver/conserver/0001-test-Use-head-n-1-instead-of-head-1.patch
 rename meta-oe/recipes-connectivity/conserver/{conserver_8.4.2.bb => conserver_8.4.3.bb} (91%)

diff --git a/meta-oe/recipes-connectivity/conserver/conserver/0001-test-Use-head-n-1-instead-of-head-1.patch b/meta-oe/recipes-connectivity/conserver/conserver/0001-test-Use-head-n-1-instead-of-head-1.patch
deleted file mode 100644
index b9201c15c1..0000000000
--- a/meta-oe/recipes-connectivity/conserver/conserver/0001-test-Use-head-n-1-instead-of-head-1.patch
+++ /dev/null
@@ -1,119 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Khem Raj <khem.raj@oss.qualcomm.com>
-Date: Tue, 15 Dec 2026 22:07:37 -0800
-Subject: [PATCH] test: Use head -n 1 instead of head -1
-
-head -1 is the obsolete historical form, which POSIX no longer
-specifies. BusyBox head rejects it ("head: invalid option -- '1'"), so
-the escapes, initdelay, ipmi, log-prefix, protocol, root-runas and tls
-tests fail when the installed tests run on a BusyBox system.
-
-Upstream-Status: Submitted [https://github.com/bstansell/conserver/pull/205]
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- test/lib.sh          | 2 +-
- test/t/escapes.sh    | 2 +-
- test/t/initdelay.sh  | 2 +-
- test/t/ipmi.sh       | 4 ++--
- test/t/log-prefix.sh | 2 +-
- test/t/root-runas.sh | 2 +-
- test/t/tls.sh        | 2 +-
- 7 files changed, 8 insertions(+), 8 deletions(-)
-
-diff --git a/test/lib.sh b/test/lib.sh
-index 86bb218..e0da9b0 100644
---- a/test/lib.sh
-+++ b/test/lib.sh
-@@ -97,7 +97,7 @@ wire() {
- # group_port: the port of the server's first group process
- group_port() {
-     printf 'L login dev\nL groups\n' | wire "$PORT" |
--	sed -n 's/^  < \([0-9][0-9]*\)[0-9:]*$/\1/p' | head -1
-+	sed -n 's/^  < \([0-9][0-9]*\)[0-9:]*$/\1/p' | head -n 1
- }
- 
- # skip <reason>: stop here, and report the test as skipped
-diff --git a/test/t/escapes.sh b/test/t/escapes.sh
-index 044d781..abc27f4 100644
---- a/test/t/escapes.sh
-+++ b/test/t/escapes.sh
-@@ -5,7 +5,7 @@ echo "=== console -e: which escape characters are accepted"
- for e in '^?c' '^Ac' 'M-^?c' '^[c' '^?' '^%c'; do
-     printf '%-7s ' "$e"
-     limit 15 /dev/null "$CONSOLE" -e "$e" -M 127.0.0.1 -p 1 -C /dev/null x 2>&1 |
--	head -1 | sed 's/console: .*[Cc]onnect.*/accepted (then no server)/'
-+	head -n 1 | sed 's/console: .*[Cc]onnect.*/accepted (then no server)/'
- done
- 
- cat >c.cf <<'C'
-diff --git a/test/t/initdelay.sh b/test/t/initdelay.sh
-index fead92d..f34101f 100644
---- a/test/t/initdelay.sh
-+++ b/test/t/initdelay.sh
-@@ -52,7 +52,7 @@ access * { trusted 127.0.0.1; }
- C
- start_server c.cf || return
- # the first one to start
--first() { sed -n 's/.*\[\([a-d]\)\] pid .*/\1/p' server.log | head -1; }
-+first() { sed -n 's/.*\[\([a-d]\)\] pid .*/\1/p' server.log | head -n 1; }
- wait_for 10 grep -q '\] pid ' server.log
- f=`first`
- printf '\005cd\005c.' | con_in $f >/dev/null
-diff --git a/test/t/ipmi.sh b/test/t/ipmi.sh
-index 4cacce6..2a93a11 100644
---- a/test/t/ipmi.sh
-+++ b/test/t/ipmi.sh
-@@ -20,7 +20,7 @@ start_server c.cf || return
- 
- tries() { grep -c '\[i1\] on 127.0.0.1$' server.log; }
- wait_for 10 test "`tries`" -ge 1
--echo "-- logged: `grep '\[i1\] on ' server.log | strip_log | head -1`"
-+echo "-- logged: `grep '\[i1\] on ' server.log | strip_log | head -n 1`"
- 
- echo "-- console -u while connecting"
- con -u | tr -d '\r' | sed 's/  */ /g'
-@@ -36,7 +36,7 @@ echo "-- attached while connecting"
- con_from waiting i1 | tr -d '\r'
- 
- echo "-- after the timeout"
--grep 'connect timeout' server.log | strip_log | head -1
-+grep 'connect timeout' server.log | strip_log | head -n 1
- retried() { [ "`tries`" -ge 2 ]; }
- wait_for 10 retried && echo "tried again" || echo "didn't try again"
- 
-diff --git a/test/t/log-prefix.sh b/test/t/log-prefix.sh
-index f184570..249c09a 100644
---- a/test/t/log-prefix.sh
-+++ b/test/t/log-prefix.sh
-@@ -35,4 +35,4 @@ stop_server
- grep -c '^\[' server.log
- grep -e '^conserver.com version' -e '^started as' -e '^INFO: group #1' \
-     server.log | tidy
--grep '^INFO: \[one\]' server.log | head -1 | tidy
-+grep '^INFO: \[one\]' server.log | head -n 1 | tidy
-diff --git a/test/t/root-runas.sh b/test/t/root-runas.sh
-index e4151f2..113e806 100644
---- a/test/t/root-runas.sh
-+++ b/test/t/root-runas.sh
-@@ -46,7 +46,7 @@ wait_for 10 ran task_u
- sleep 1
- for f in e_none.log e_user.log e_usergrp.log e_grp.log e_baduser.log \
-     e_badgrp.log i_user i_baduser task_u task_b; do
--    r=`grep -h uid= "out/$f" 2>/dev/null | tr -d '\r' | head -1 |
-+    r=`grep -h uid= "out/$f" 2>/dev/null | tr -d '\r' | head -n 1 |
- 	sed 's/[0-9]*(/(/g'`
-     printf '%-14s %s\n' "$f" "${r:-(didn't run)}"
- done
-diff --git a/test/t/tls.sh b/test/t/tls.sh
-index 34f0196..2e2d09f 100644
---- a/test/t/tls.sh
-+++ b/test/t/tls.sh
-@@ -43,7 +43,7 @@ try() {
- 	# out on its first read or write, whichever comes first
- 	_r="refused: SSL error after the handshake"
-     else
--	_r="refused: `grep -v '^ *[0-9]*:error:' client.out | tr -d '\r' | head -1`"
-+	_r="refused: `grep -v '^ *[0-9]*:error:' client.out | tr -d '\r' | head -n 1`"
-     fi
-     printf '%-32s %s\n' "$_what" "$_r"
- }
diff --git a/meta-oe/recipes-connectivity/conserver/conserver_8.4.2.bb b/meta-oe/recipes-connectivity/conserver/conserver_8.4.3.bb
similarity index 91%
rename from meta-oe/recipes-connectivity/conserver/conserver_8.4.2.bb
rename to meta-oe/recipes-connectivity/conserver/conserver_8.4.3.bb
index eefeca9aa4..d9b735d8f4 100644
--- a/meta-oe/recipes-connectivity/conserver/conserver_8.4.2.bb
+++ b/meta-oe/recipes-connectivity/conserver/conserver_8.4.3.bb
@@ -24,9 +24,8 @@ SRC_URI = "\
     git://github.com/bstansell/conserver;protocol=https;branch=master;tag=v${PV} \
     file://conserver.service \
     file://run-ptest \
-    file://0001-test-Use-head-n-1-instead-of-head-1.patch \
 "
-SRCREV = "b035573cfa412145bf079e40162e35e9a1920398"
+SRCREV = "558e92c6f2233233e47196637c339acd2badf728"
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 # In 8.3.0, conserver fails to build with uds and ipv6
@@ -57,8 +56,6 @@ PACKAGECONFIG[gssapi] = "--with-gssapi,--without-gssapi,krb5"
 PACKAGECONFIG[striprealm] = "--with-striprealm,--without-striprealm"
 # Compile in FreeIPMI support
 PACKAGECONFIG[freeipmi] = "--with-freeipmi,--without-freeipmi,freeipmi"
-# Compile in dmalloc support
-PACKAGECONFIG[dmalloc] = "--with-dmalloc,--without-dmalloc,dmalloc"
 # Enable PAM support
 PACKAGECONFIG[pam] = "--with-pam,--without-pam,libpam"
 # (experimental) Use IPv6 for client/server communication
@@ -74,10 +71,6 @@ PACKAGE_BEFORE_PN += "${PN}-client"
 SUMMARY:${PN}-client = "Client to connect to conserver"
 FILES:${PN}-client += "${bindir}/console"
 
-PACKAGE_BEFORE_PN += "${PN}-convert"
-SUMMARY:${PN}-convert = "Converter for old config files of conserver"
-FILES:${PN}-convert += "${libdir}/${PN}"
-
 # tests fail with ash, and they run the console client
 RDEPENDS:${PN}-ptest += "bash ${PN}-client"
 
