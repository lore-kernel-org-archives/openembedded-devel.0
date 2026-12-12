Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33833.1797076854519561910
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 04:00:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=WS695fgy;
 spf=pass (domain: gmail.com, ip: 209.85.128.48, mailfrom: alex.kiernan@gmail.com)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc28257948so15995085e9.3
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 04:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797076853; x=1797681653; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jaW4O7gFA1mm+J/UYgBolZMyF63ifuuridjdKiXWn7M=;
        b=WS695fgyP877efGH3iQsNpuvHb9dkxUMgUkYh6f9EYVc8+Bg/SjRUPJ+kyIqttw3/j
         sAueZGjg2HZdzBXhV5mPXyDcCTvxP1KZoXfGbk55ezB8b5Yz0/zLl7F5kv2JjW6qxb3c
         UZxciXRlfj0u1Eo/SE+oAAEuI24rwIKUvlDN/MdP9rzZzcHZg6PJWUgXuHHLOZZIonON
         OYdKxtZ9Xt3+tW84xkSnPrDQtnYnike0hFqfODKq7sLSJJ4tT9lm1BO6Ym+lbVVZefhD
         gV/y/NIbMle8si6iYHwzzLYLlw9IvMyfWzTOIU2FkZltIDu+xTy33t+ifO69hp9jXPdQ
         xSIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797076853; x=1797681653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jaW4O7gFA1mm+J/UYgBolZMyF63ifuuridjdKiXWn7M=;
        b=umQXYuuaCLH22uA1LDL72xiUOvCplI/xWS9D0dhNG9rcqzbGNUI0OKzONYqC6x0Duf
         ce1Ib/Zo9SCm8v5q/iq5DCVxNUMF+OAGkK39d/Vhj2U1WfjinFpy7tJt7BSTE1+BmuqT
         iPDuX9gYF6J37IGYgljnQXEnJImeUphhS+xhPgfUcQx3EQoVK4NfAPHeiaQeprq1TFzw
         RKdO7zCjRGGf8+bLppz0sLyimuAxU+CwMJQdpIoWYOt6+Lo3EvGwKNy4cOXHgdXexqOW
         O7m3fGsPwXvGfU/f4jzqprgs48LVDRmWDl/Mo+DC9ZqHtssMzwvxTu7dvXGS54XNok5F
         hLiw==
X-Gm-Message-State: APuU4Z+ZqFAlv1Cb0Hb3Q9yUGgIWKOqpzXnFA3zj0y2tLPflgHqpMoP7
	2BcbMRoIOTPwMTTIaaR3MaY8Wky+kQ3cOWdsm7cumCnc/xPLxJ5fXPJ6F8ZOSQ==
X-Gm-Gg: AZFdTZft2+ra354AkpT4XohZBI3+1gkqBNwN9AWvwdpCAjyyTWc2ZZU7JQlUvKSHG7p
	1tSGjIuGR+SmNsGn5KE5Oqq1Sfz2EA5eZaCTHhGuFaGEAiNmPc76tMMyDbWBSo2MABv29Ov5/T8
	bWhwQNTgeI3rx1Ao0YZHqd3SO7CGv/Fxdb62K+mMmKDhsaZ2c3QKmcCS0DiK4zeenMkPBokg3NH
	jYVXBa0+2PJnNTNdAIBVYP5hoEC6AlTCzo9riTX7E2++17bOBJRsB9Em2kWg3k/pIHOLOtny2KH
	CBG+v5f3dWEUBGsQ8YTDdSS9gJISR1Vpx1ajvFD/5z0UlJ0oGzUtsqYCchTqRNCBDL4satWbb2U
	5YbJMh1b5JCznSyoHga3rEgXcVBBKDuXN6zCvl0JSIjTLEqW1FJKMK6PZwTv+MH1zbRbioilcVr
	O227+tpqhymIEr+7fv7TXg7o1cEvtHlo9ArGURlvM2AkI4ru4g5Q81VWWBuYm3kLbpBFV8hsQ+C
	jnE2KkPBvyS4Z9j5umbC3CeBUc+xGEXAWy1Ov63BwV7KbPwDQfFEOS31hFrXRyx0pWEIu/tXII2
	PAOZmnuKKRZhGDkYPgTIUwHhFbivH46GoHExpGMM0+4bU1p/RAWHjb0s9Ru7OMx7tXcXtZiYmwQ
	RIhEYT/uzNnHF9ZO8DpTatBOeNkqhCRMQnA==
X-Received: by 2002:a05:600c:638f:b0:4bc:3399:c9a6 with SMTP id 5b1f17b1804b1-4bc34d5c851mr26683325e9.16.1797076852944;
        Sat, 12 Dec 2026 04:00:52 -0800 (PST)
Return-Path: <alex.kiernan@gmail.com>
Received: from localhost.localdomain (cust18-dsl93-89-130.idnet.net. [93.89.130.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc33bf8e65sm35957435e9.9.2026.12.12.04.00.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:00:52 -0800 (PST)
From: Alex Kiernan <alex.kiernan@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Alex Kiernan <alex.kiernan@gmail.com>
Subject: [meta-oe][PATCH v2 3/3] stdbuf: add BSD-licensed stdbuf from FreeBSD
Date: Sat, 12 Dec 2026 12:00:31 +0000
Message-ID: <20261212120032.2250946-3-alex.kiernan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212120032.2250946-1-alex.kiernan@gmail.com>
References: <20261212120032.2250946-1-alex.kiernan@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 12:01:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134385
Content-Type: text/plain; charset="utf-8"

A standalone stdbuf for images which exclude GPL-3.0, so cannot use
coreutils', and which do not want to replace coreutils wholesale with
uutils-coreutils.

The two source files are fetched from the GitHub mirror rather than
cloning the whole FreeBSD tree. Installed via update-alternatives at a
lower priority than coreutils and uutils-coreutils.

AI-Generated: Claude Opus 5 (Claude Code)
Signed-off-by: Alex Kiernan <alex.kiernan@gmail.com>
---
 .../packagegroups/packagegroup-meta-oe.bb     |  1 +
 ...f-stop-option-parsing-at-the-command.patch | 29 +++++++++++
 .../recipes-extended/stdbuf/stdbuf_14.0.bb    | 52 +++++++++++++++++++
 3 files changed, 82 insertions(+)
 create mode 100644 meta-oe/recipes-extended/stdbuf/stdbuf/0001-stdbuf-stop-option-parsing-at-the-command.patch
 create mode 100644 meta-oe/recipes-extended/stdbuf/stdbuf_14.0.bb

diff --git a/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb b/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
index 85db676a6831..d5b68fe994b6 100644
--- a/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
+++ b/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
@@ -415,6 +415,7 @@ RDEPENDS:packagegroup-meta-oe-extended = "\
     smartmontools \
     s-nail \
     snappy \
+    stdbuf \
     tipcutils \
     tiptop \
     tmate \
diff --git a/meta-oe/recipes-extended/stdbuf/stdbuf/0001-stdbuf-stop-option-parsing-at-the-command.patch b/meta-oe/recipes-extended/stdbuf/stdbuf/0001-stdbuf-stop-option-parsing-at-the-command.patch
new file mode 100644
index 000000000000..b8b33d09bfc7
--- /dev/null
+++ b/meta-oe/recipes-extended/stdbuf/stdbuf/0001-stdbuf-stop-option-parsing-at-the-command.patch
@@ -0,0 +1,29 @@
+From a49fd0b8e092d84f262c3d343fe24a7c7cbbffb2 Mon Sep 17 00:00:00 2001
+From: Alex Kiernan <alex.kiernan@gmail.com>
+Date: Tue, 6 Oct 2026 17:38:29 +0100
+Subject: [PATCH] stdbuf: stop option parsing at the command
+
+glibc's getopt permutes argv, so the wrapped command's own options are
+taken as stdbuf's: "stdbuf -oL grep -e foo" sets stderr's buffering to
+"foo". A leading '+' stops at the first operand, as FreeBSD's getopt
+always does.
+
+Upstream-Status: Inappropriate [glibc-specific]
+Signed-off-by: Alex Kiernan <alex.kiernan@gmail.com>
+---
+ usr-stdbuf.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/usr-stdbuf.c b/usr-stdbuf.c
+index 6b09bb6149f5..22cf67672280 100644
+--- a/usr-stdbuf.c
++++ b/usr-stdbuf.c
+@@ -69,7 +69,7 @@ main(int argc, char *argv[])
+ 	int i;
+ 
+ 	ibuf = obuf = ebuf = NULL;
+-	while ((i = getopt(argc, argv, "e:i:o:")) != -1) {
++	while ((i = getopt(argc, argv, "+e:i:o:")) != -1) {
+ 		switch (i) {
+ 		case 'e':
+ 			ebuf = optarg;
diff --git a/meta-oe/recipes-extended/stdbuf/stdbuf_14.0.bb b/meta-oe/recipes-extended/stdbuf/stdbuf_14.0.bb
new file mode 100644
index 000000000000..17d8f48519c1
--- /dev/null
+++ b/meta-oe/recipes-extended/stdbuf/stdbuf_14.0.bb
@@ -0,0 +1,52 @@
+SUMMARY = "Run a command with altered stdio buffering"
+DESCRIPTION = "BSD-licensed stdbuf from FreeBSD, for images which exclude \
+GPL-3.0 and so cannot use the coreutils version."
+HOMEPAGE = "https://git.freebsd.org/src.git"
+SECTION = "console/utils"
+
+LICENSE = "BSD-2-Clause"
+LIC_FILES_CHKSUM = "file://usr-stdbuf.c;beginline=1;endline=26;md5=4afefc1eaad5cbfec47a4a2f0a8cfda1"
+
+# Fetch just the two files from the GitHub mirror rather than cloning the
+# whole FreeBSD tree. FBSD_SRCREV is the last commit to touch either file.
+FBSD_SRCREV = "b3e7694832e81d7a904a10f525f8797b753bf0d3"
+FBSD_RAW = "https://raw.githubusercontent.com/freebsd/freebsd-src/${FBSD_SRCREV}"
+
+SRC_URI = "${FBSD_RAW}/usr.bin/stdbuf/stdbuf.c;name=stdbuf;downloadfilename=usr-stdbuf.c \
+           ${FBSD_RAW}/lib/libstdbuf/stdbuf.c;name=libstdbuf;downloadfilename=lib-stdbuf.c \
+           file://0001-stdbuf-stop-option-parsing-at-the-command.patch"
+SRC_URI[stdbuf.sha256sum] = "d217bb2c3ea074ea49b844b5f7a9494da5834bd49d91f02dc0c648bb15f8decc"
+SRC_URI[libstdbuf.sha256sum] = "e8245611a10e8db646c7d0f73fdcbbf63e6cb1f9b9cb48376f24ef7f0cc9ec83"
+
+S = "${UNPACKDIR}"
+
+inherit update-alternatives
+
+# stdbuf hardcodes /usr/lib/libstdbuf.so as its preload path
+do_configure() {
+	sed -i 's|"/usr/lib/libstdbuf.so"|"${libdir}/libstdbuf.so"|' ${S}/usr-stdbuf.c
+	grep -q '"${libdir}/libstdbuf.so"' ${S}/usr-stdbuf.c
+}
+
+# _GNU_SOURCE for asprintf(3)
+do_compile() {
+	${CC} ${CFLAGS} ${CPPFLAGS} ${LDFLAGS} -D_GNU_SOURCE \
+		-fPIC -shared -o libstdbuf.so lib-stdbuf.c
+	${CC} ${CFLAGS} ${CPPFLAGS} ${LDFLAGS} -D_GNU_SOURCE \
+		-o stdbuf usr-stdbuf.c
+}
+
+do_install() {
+	install -d ${D}${bindir} ${D}${libdir}
+	install -m 0755 ${B}/stdbuf ${D}${bindir}/stdbuf
+	install -m 0755 ${B}/libstdbuf.so ${D}${libdir}/libstdbuf.so
+}
+
+# libstdbuf.so is a preload object and belongs in ${PN}, not ${PN}-dev
+FILES_SOLIBSDEV = ""
+FILES:${PN} += "${libdir}/libstdbuf.so"
+
+# Lower than coreutils and uutils-coreutils, which also provide stdbuf
+ALTERNATIVE:${PN} = "stdbuf"
+ALTERNATIVE_LINK_NAME[stdbuf] = "${bindir}/stdbuf"
+ALTERNATIVE_PRIORITY = "90"
