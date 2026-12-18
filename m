Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9446.1797597004307110108
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 04:30:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=alexander.sverdlin@siemens.com header.s=fm2 header.b=DwBhYRf4;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.226, mailfrom: fm-456497-20261218123000622ba4117b00020718-bb6kok@rts-flowmailer.siemens.com)
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 20261218123000622ba4117b00020718
        for <openembedded-devel@lists.openembedded.org>;
        Fri, 18 Dec 2026 13:30:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=ehfBAum9noysjDbvBvQerAX3wY6LsJeUojSyO3C6gfM=;
 b=DwBhYRf4S/DiWLIL9zIyI31MhBTU0lqBvw7wPIUZ9co+12uN6OIVmBW5TMfm014/2F/C35
 5K101P7fhfBfkPohHuIt8FqOKXTN7WA4Rq9zu5rrijtzcGpjrK2q2+0ywFbSDgRSoleoCVNl
 T851CbMkDzzsYnSvDcIRS3KAFp81ENrPlYXAvSqJi3bj2R9MeECqDOzGWKZ1HQMWwA2VQdJn
 H4px/a6dL13RuV3GXpLImibwQFXoXmWEKE7DdBGx+XXz/qyOkmkLyrI7sb5/0C0zZ1i/nzFt
 XkVVlsgUPYb7Yf58RFuwn7xhpGMs78RyWYj9LiOP7Npa8tQDNyl97tnA==;
From: "A. Sverdlin" <alexander.sverdlin@siemens.com>
To: openembedded-devel@lists.openembedded.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>
Subject: [meta-oe][PATCH] kernel-selftest: don't build in the shared kernel build artifacts
Date: Fri, 18 Dec 2026 13:29:52 +0100
Message-ID: <20261218122956.1763126-1-alexander.sverdlin@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-456497:519-21489:flowmailer
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 12:30:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134639
Content-Type: text/plain; charset="utf-8"

From: Alexander Sverdlin <alexander.sverdlin@siemens.com>

module-base exports KBUILD_OUTPUT=${STAGING_KERNEL_BUILDDIR}, so 'make
headers' and the selftests build write into the shared
work-shared/${MACHINE}/kernel-build-artifacts: scripts/basic/fixdep,
scripts/unifdef, the generated uapi headers, usr/include and the whole
kselftest/ build tree. fixdep is relinked on every build, as its command
line differs from the kernel's, so external modules compiled at the same
time randomly fail with:

  kernel-build-artifacts/scripts/basic/fixdep: Permission denied

Use a private KBUILD_OUTPUT instead, and point the kernel headers include
path and the clang prefix map to it.

AI-Generated: Claude Opus 5.5
Fixes: 30779662be11 ("kernel-selftest: Build bpf tests again")
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
 .../recipes-kernel/kernel-selftest/kernel-selftest.bb  | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb
index c6fe876645..a5c80b1a23 100644
--- a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb
+++ b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb
@@ -146,7 +146,7 @@ EXTRA_OEMAKE = '\
     CC="${CC} ${DEBUG_PREFIX_MAP}" \
     AR="${AR}" \
     LD="${LD}" \
-    CLANG="clang -fno-stack-protector -target ${TARGET_ARCH} ${TOOLCHAIN_OPTIONS} ${DEBUG_PREFIX_MAP} -ffile-prefix-map=${STAGING_KERNEL_BUILDDIR}=/usr/src/kernel -isystem ${S} -D__WORDSIZE=\'64\' -Wno-error=unused-command-line-argument" \
+    CLANG="clang -fno-stack-protector -target ${TARGET_ARCH} ${TOOLCHAIN_OPTIONS} ${DEBUG_PREFIX_MAP} -ffile-prefix-map=${KBUILD_OUTPUT}=/usr/src/kernel -isystem ${S} -D__WORDSIZE=\'64\' -Wno-error=unused-command-line-argument" \
     DESTDIR="${D}" \
     V=1 \
 '
@@ -158,6 +158,12 @@ EXTRA_OEMAKE:append:toolchain-clang = "\
 
 CLEANBROKEN = True
 
+# module-base exports KBUILD_OUTPUT=${STAGING_KERNEL_BUILDDIR}, which would
+# make the headers and selftests build modify the shared kernel build
+# artifacts while external modules are being built against them.
+export KBUILD_OUTPUT = "${WORKDIR}/kbuild"
+do_compile[cleandirs] += "${KBUILD_OUTPUT}"
+
 KERNEL_SELFTEST_SRC ?= "Makefile \
                         Documentation/netlink \
                         MAINTAINERS \
@@ -202,7 +208,7 @@ either install it and add it to HOSTTOOLS, or add clang-native from meta-clang t
     # Add kernel headers to CFLAGS to fix PTP selftest compilation
     # Required for PTP_MASK_CLEAR_ALL and PTP_MASK_EN_SINGLE definitions
     # introduced in kernel v6.7 (commit c5a445b)
-    export CFLAGS="${CFLAGS} -I${STAGING_KERNEL_BUILDDIR}/usr/include"
+    export CFLAGS="${CFLAGS} -I${KBUILD_OUTPUT}/usr/include"
 
     oe_runmake -C ${S}/tools/testing/selftests TARGETS="${TEST_LIST}"
 }
-- 
2.56.1

