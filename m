Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25718.1798440299634833484
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:44:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PrctZ6Z9;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a2a394335so6630849eec.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440299; x=1799045099; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=w+HggQt0kDu1JonSTW794I/RWoaFQwtePjIpuMFSFug=;
        b=PrctZ6Z9ZI4kzwzuGV81PYy4l7E+Y+6caP9rDQ2g4KLInYX3lBAE25bu2fUpss45n8
         rLLEJWEfnnTOJ+GT+MdxnAtkYR7v38ZxrZC8HiFUF9wCig/D/ZpeksjWxjoZ286UbU4G
         hDnNBuOp7v7pOATQ1ga6oDXbEueveeXyjDSA4a//aUBqHIyDBr97YHX4nE1b+qSDtpP3
         zfurUyCLt/WXhPVaoJd2r7OwmLhAYUuAWeuo5URLj4fWxNsHRPRYVUER/GIjeBwYPSQs
         ZRrDP2gHKNnmVLzJNMu3JzSspBPq9ESlA9wWb+esDgvjHHyrbzzIE2lh/HX/cTuDagJ7
         1tbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440299; x=1799045099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=w+HggQt0kDu1JonSTW794I/RWoaFQwtePjIpuMFSFug=;
        b=EabgmxbpOhhRSGzHMCeOu/CFhrjEypxEGHS2yEMCwQB6ArTrfPdCaFTklxQwe7TI9L
         po9KjRaIgXpDmatcJg+0PmWYFMKnda2x3QFuo9+TAuwHYxK5ssgSe5t5Q4nId2KsE2o0
         AyyRO9WXEdDimq45fGKLMmVXAJ/zCNV/L6wekFuAq6r/5t0OLV0d7LiKOV9VBLEsZ0Kf
         dNX+MpvRelvEqD0I1pMJ4Se82cysG9Il9Cqu8c6de5SeqQKcY1jBf0p1i9YMg4ASs8vW
         hhDsjD242c3T9Wh3KChLQoWLNy3kGRzPROoRLTdTz3RVIh/cHvTF092VfnO3fT1n6YeR
         cPdg==
X-Gm-Message-State: AB4q+uEGJBNZVKrN8FdcI+q4lJWcJPzJxEW1rLWmtOs6EeGcvHm/IkgD
	JVHI5ZKNxXHlHZY/1ox1RwlvfxnKHsjXdd3VYrwr5f7jF0ynv8nfBOa9zduWPUtoDAE=
X-Gm-Gg: AZFdTZfgAMxACxmE12pKRgazyWsTKDe7mSp/kQrK64uZuRrI9der2Wf7dutQrHeKpbU
	8QisvVEbaEU6i53Q6ZAqkJdbqSNCIfTeoHgq4+ZrrYqOhV8GGsQL9wb7+V0KSjXeF9cH5YzqI8g
	tfk4P9mnyUqciGh7TfSLAbHwczj4VbGQp3dn5t1orIWW3kW1jH8SAELx2VNy2tcHVAM8neWlag6
	6oUDQhpZG7W4qIiUE2PCmzMCQ1bCVh3w0EWgUpre+PR1pn287AmUZpx7L03HP+O4gZB9O8uRD09
	qy/VQW0jJ5eBexj5MQz9rutBFOEU78JLNWNQmOy8X3kAC715GJesyR3rcVoL3VZPSmfRUrPLTAH
	IBl6YeWr6xShBHfIxWpvH5RG2KTgXWWeg56fqxGJUKhGysC4eQYfOMfRimc3t9u/ujXORTbaVxf
	HPpc1Zt0JzEnXPPfBddkvKQdSAdSws5eliWHhLfqZ0HSrTnkPhc8mWgLKUIPBMsiEaddCV4SRx9
	5x7LMbyghWAUDbvS74yBJtdeQsxZYGlLnnygeK9CErA2DthB2TSh0XKpS5+FfsbzM4X6Todb4Hh
	Yku55xlTrh1MuPR7UsaZp+30cqx8j4TnaORZAy3py9Vq6vqMiYmzs2C4Qncp53ws7uK9GEjb1rF
	Va5iICMrQQrkCX+9R68dJ69lilMedO3Oub8k5Doi+kPeZlG70mkgn+cIPncBeqBYUvXtM6gfdsX
	ttJ3IqByb4od5j8gCbi3QpZ+zW7M1SGWgvOamjznzBj5s/cviJBsFs4Wcjy4FdRm9RLvHYMuigY
	6+0UySQXvXMZf0koeL+MxlBB3FSSeAeVaO05/Xd9DQwkEGY4H4urL3j0GjIvTwkgm3S6Ycy1aVV
	L/bV1+4JL2rlFng6L/wkpmru2g==
X-Received: by 2002:a05:693c:2d82:b0:38d:5ce7:e0a1 with SMTP id 5a478bee46e88-38d5ce804cemr934461eec.1.1798440298831;
        Sun, 27 Dec 2026 22:44:58 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41934468eec.11.2026.12.27.22.44.57
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:44:58 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 09/19] protobuf: fix the ptest and enable it again
Date: Sun, 27 Dec 2026 22:44:38 -0800
Message-ID: <20261228064448.1120267-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
References: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135100
Content-Type: text/plain; charset="utf-8"

It was disabled in 77ea4610d8 because it did not build with pkgconf. It
builds now, but never tested anything: do_install_ptest looked for the
programs in ${S}, while they are built in ${B}, and run-ptest printed
PASS when it found none. Install them from ${B}, and rewrite run-ptest
to fail without programs, to check the data that is read back, and to
print a result for every combination.

The ptest is compiled with an empty pkg-config sysroot, so -I/usr/include
and -L/usr/lib of the build host ended up in the compiler flags. With
glibc that went unnoticed, with musl the host headers broke the build.
Declare them system directories, which pkg-config leaves out.

Add the ptest to the fast list.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../include/ptest-packagelists-meta-oe.inc    |  1 +
 .../protobuf/protobuf/run-ptest               | 67 ++++++++++---------
 .../protobuf/protobuf_7.36.2.bb               | 13 ++--
 3 files changed, 40 insertions(+), 41 deletions(-)

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index d0df360472..c05ed0f8f2 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -69,6 +69,7 @@ PTESTS_FAST_META_OE = "\
     pg-ivm \
     pg-wait-sampling \
     plpgsql-check \
+    protobuf \
     pv \
     sdbus-c++ \
     tomlplusplus \
diff --git a/meta-oe/recipes-devtools/protobuf/protobuf/run-ptest b/meta-oe/recipes-devtools/protobuf/protobuf/run-ptest
index b3b2278c47..824029348b 100644
--- a/meta-oe/recipes-devtools/protobuf/protobuf/run-ptest
+++ b/meta-oe/recipes-devtools/protobuf/protobuf/run-ptest
@@ -1,38 +1,39 @@
-#!/bin/bash
-DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
-TEST_FILE="/tmp/test.data"
+#!/bin/sh
 
-RETVAL=0
-# Test every writing test application
-for write_exe_full_path in ${DIR}/add_person_*; do
-	if [ -x "${write_exe_full_path}" ]; then
-		write_exe=`basename ${write_exe_full_path}`
-		echo "Generating new test file using ${write_exe}..."
-    printf "1234\nname\nname@example.com\n" | ${write_exe_full_path} "${TEST_FILE}"
-		RETVAL=$?
-		[ $RETVAL -eq 0 ] || exit $RETVAL
+cd "$(dirname "$0")" || exit 1
+data=$(mktemp)
+ret=0
 
-		# Test every reading test application
-		for read_exe_full_path in ${DIR}/list_people_*; do
-			read_exe=`basename ${read_exe_full_path}`
-			echo "Test: Write with ${write_exe}; Read with ${read_exe}..."
-			if [ -x "${read_exe_full_path}" ]; then
-				${read_exe_full_path} "${TEST_FILE}"
-				RETVAL=$?
-				[ $RETVAL -eq 0 ] || exit $RETVAL
-			fi
-		done
+result() {
+    if [ "$1" -eq 0 ]; then
+        echo "PASS: $2"
+    else
+        echo "FAIL: $2"
+        ret=1
+    fi
+}
 
-		# Cleanup...
-		if [ -e "${TEST_FILE}" ]; then
-			rm "${TEST_FILE}"
-		fi
-	fi
-done
+# Write an address book with each program, and read it with each program
+for write in add_person_*; do
+    if [ ! -x "$write" ]; then
+        echo "FAIL: no add_person programs installed"
+        exit 1
+    fi
+    rm -f "$data"
+    printf '1234\nname\nname@example.com\n\n' | "./$write" "$data"
+    status=$?
+    # The program ends with a prompt and no newline
+    echo
+    result $status "$write"
 
-if [ $RETVAL -eq 0 ] ; then
-    echo "PASS: protobuf"
-else
-    echo "FAIL: protobuf"
-fi
+    for read in list_people_*; do
+        "./$read" "$data" > "$data.out"
+        status=$?
+        cat "$data.out"
+        grep -q 'name@example.com' "$data.out" || status=1
+        result $status "$write-$read"
+    done
+done
 
+rm -f "$data" "$data.out"
+exit $ret
diff --git a/meta-oe/recipes-devtools/protobuf/protobuf_7.36.2.bb b/meta-oe/recipes-devtools/protobuf/protobuf_7.36.2.bb
index 4b878f6664..ceab09f5f2 100644
--- a/meta-oe/recipes-devtools/protobuf/protobuf_7.36.2.bb
+++ b/meta-oe/recipes-devtools/protobuf/protobuf_7.36.2.bb
@@ -56,8 +56,6 @@ LANG_SUPPORT = "cpp ${@bb.utils.contains('PACKAGECONFIG', 'python', 'python', ''
 CXXFLAGS:append:mipsarcho32 = " -latomic"
 CXXFLAGS:append:riscv32 = " -latomic"
 
-# The ptests are not buildable now that pkgconf is being used, disable until fixed.
-PTEST_ENABLED = False
 
 do_compile_ptest() {
 	mkdir -p "${B}/${TEST_SRC_DIR}"
@@ -92,6 +90,9 @@ do_compile_ptest() {
 	# system yet.  So the absolute paths were specified above.
 	save_pkg_config_sysroot_dir=$PKG_CONFIG_SYSROOT_DIR
 	export PKG_CONFIG_SYSROOT_DIR=
+	# Without the sysroot these are the directories of the build host
+	export PKG_CONFIG_SYSTEM_INCLUDE_PATH=${includedir}
+	export PKG_CONFIG_SYSTEM_LIBRARY_PATH=${libdir}
 
 	# Compile the tests
 	for lang in ${LANG_SUPPORT}; do
@@ -103,17 +104,13 @@ do_compile_ptest() {
 }
 
 do_install_ptest() {
-	local olddir=`pwd`
-
-	cd "${S}/${TEST_SRC_DIR}"
 	install -d "${D}/${PTEST_PATH}"
-	for i in add_person* list_people*; do
+	for i in "${B}/${TEST_SRC_DIR}"/add_person* "${B}/${TEST_SRC_DIR}"/list_people*; do
 		if [ -x "$i" ]; then
 			install "$i" "${D}/${PTEST_PATH}"
 		fi
 	done
 	cp "${B}/${TEST_SRC_DIR}/addressbook_pb2.py" "${D}/${PTEST_PATH}"
-	cd "$olddir"
 }
 
 PACKAGE_BEFORE_PN = "${PN}-compiler ${PN}-lite"
@@ -126,7 +123,7 @@ SYSROOT_DIRS += "${bindir}"
 
 RDEPENDS:${PN}-compiler = "${PN}"
 RDEPENDS:${PN}-dev += "${@bb.utils.contains('PACKAGECONFIG', 'compiler', '${PN}-compiler', '', d)}"
-RDEPENDS:${PN}-ptest = "bash ${@bb.utils.contains('PACKAGECONFIG', 'python', 'python3-protobuf', '', d)}"
+RDEPENDS:${PN}-ptest = "${@bb.utils.contains('PACKAGECONFIG', 'python', 'python3-protobuf', '', d)}"
 
 MIPS_INSTRUCTION_SET = "mips"
 
