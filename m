Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7233.1796563685205152772
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 05:28:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=YzSOKL+h;
 spf=pass (domain: gmail.com, ip: 209.85.128.41, mailfrom: alex.kiernan@gmail.com)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so21489515e9.2
        for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 05:28:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796563684; x=1797168484; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gyM95adrpjq7EJQiRMi1D7ASHWaFvmYyZJnBa2iOk9I=;
        b=YzSOKL+hTGlr3VzBZBRDL1EhNHT8U6Y4mjd6PDAhJGGleQs++cS9Q6okK8ho3mkROU
         czC8e8XlLB/OM3Gzmj7n//jL3b5WzUVT4S/kjgi/JkCGGOz83pdmc+XIRZH5HcyD2w2R
         J467VtXM5qj+iDjFZ03y4+1mBoMEibguWaFuT/3XJ3I2L6OlvdizmRNpSdBc4soSfZ+F
         fW2MM/y0nR9oPq6m9/IR0hZ5N8eDPk8Jrj3KtHJO6vhDYC+v1SYWffN9PkKnCqJtVKcu
         qx+S7sXn37XMvXbpJKevZ81nQIAgpMiJvdnmeA2vhLvpqB3nIhpQTE0VO3JtYvCjiXHV
         alFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796563684; x=1797168484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gyM95adrpjq7EJQiRMi1D7ASHWaFvmYyZJnBa2iOk9I=;
        b=ZXFK9C4OJgR5qyCbQHX2H2Pa2OLjDZ7M2DHO3YdgQPAQtjBaX2eJ8VJ2TeUifee06Q
         fubRCA+SNy5CwL2ykK3CUv2sHtyOouiJ1EHfYz8gc5hf9MkCdkJd1NrA0pe2xe4RsCcs
         C3kL3OiQ9Bbi0mV+NsCZxU+E0F9sai1F5D6TSIrFUhxe4YKvLh/Cn7+u4vAYrNiAqDLq
         qXJ1nBvezUATMX4sYpx5kQGk2vv/A+miHR5QVZkCj1la8NDh6pfPgRcLgofsUxG0YCDi
         dv+cBMe4b5APkCXr5tUTErs35nMXFOYkc83gqxTXR9yni4vd6y7VZ6lCowZbUyJmJrKA
         Q8LQ==
X-Gm-Message-State: APuU4Z++RIQCmyBulukWrPwAhJg7tnw0rExKmCpdvH5WZSU84irID3vm
	2YeCWMohmdh1VLXYXXP/meQz9AKd2kjDU2ZkCnCLiW2vp6ENvSafAgzwiLYcYQ==
X-Gm-Gg: AZFdTZcN6iJ9BIK2DanYEojrOzQ4aZQKbLdsgmJOpHbW4KBf8wNqhAvHHVrVHci2ZNL
	CbE8wYYwgm7Gri6OZgrSNuePMy4TS752VySTz6sL0hl5gFKQp1BRfKRVvvDWRO7SO3FQgutUd20
	2/gJNvc/MNgD3VZi65n+Oq6nqrZCkkSBASAVN607nF+KSfNB80dAvGlMCYPSGY87WgxOnSdoiI0
	jT10Sa/lLLlFbzkf9CyKxYYWh2Ig0/9EmtbLGahYIdpArw7XCOn0sRw+M+gtL327dFSiSHAT4eh
	1T2EjRwVsOAUvlPgLqs8QKTKKYrRR7cRUKLXOBbqOh3y2gS7CSCSSIdg67U10qO/WrcE5zrzyAo
	kcev7okO4PG9F7JApQ1omEhwynaXyjBTA4zkt5w3dDKscsoDnGv6sdahiPSlrnCKGdvPUEFmseZ
	sl2/KEuJ3z/ThUoh4HbLJ9fSYObNu+nT5xduSv7SwJl0eDs+HilxTq7RLSLJClskw7fLIHlw6fx
	Iwf1385ijP5DR70y5nDx2VW8xmENWg9Fu0XvhV5FCXoH2Yq7ZsPtuwRyGKM8OGoZr6XemGhGzKg
	DFEC4dFSOyXYx9ubdFwWi/Pu5hqCwDvXhBdnGh5JsVLEKC7lyCqjsmTUlk5uXjg9y+tuSx5wamB
	sN6hIgLIt7jvWdViObx+gSGqUwOiDEov86A==
X-Received: by 2002:a05:600c:1d15:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bbeb8d0a28mr159055565e9.30.1796563683551;
        Sun, 06 Dec 2026 05:28:03 -0800 (PST)
Return-Path: <alex.kiernan@gmail.com>
Received: from localhost.localdomain (cust18-dsl93-89-130.idnet.net. [93.89.130.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm194234005e9.7.2026.12.06.05.28.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:28:03 -0800 (PST)
From: Alex Kiernan <alex.kiernan@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Alex Kiernan <alex.kiernan@gmail.com>
Subject: [meta-oe][PATCH 3/3] stdbuf: add BSD-licensed stdbuf from FreeBSD
Date: Sun,  6 Dec 2026 13:26:30 +0000
Message-ID: <20261206132627.3617509-6-alex.kiernan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206132627.3617509-2-alex.kiernan@gmail.com>
References: <20261206132627.3617509-2-alex.kiernan@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 13:28:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134147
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
index 52365b440580..cfc135027b95 100644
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
