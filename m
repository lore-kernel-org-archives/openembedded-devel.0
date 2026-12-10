Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16211.1796889304990591055
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 23:55:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=Mn3Jb0Y+;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BBAEE41ABF;
	Thu, 10 Dec 2026 07:55:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796889304;
	b=zwS3W1DcC0ZlhH7zBDoI47x4QM3s3FJ8rLolmmX0JDN1m7oGPndv9U3qGad7in5lNa29
	 7LiDabcKU3AoRHBQ7U3K8vaq/LeGtZW3lGDM0drj98VbA8OLYUofgUOMRwFPEJDhnBjmz
	 nLRiz4aP2VrjQeFOgSKGMepKWu6FQXK693vvKPLWvDPGYszEgZIqU6KgWqM+HE340rHd7
	 jLLfJFvNihLVSxf+tq4leYlEjp5bsFfWwCeBXQmWavCGa+JLUxF+K21rFIv7je7ifcnHT
	 Zci35SIv2mxk7zOqd3VHMK685mGl7vVpV1XspS2OrOcGC11pta90g7Edr6UEATXFTeA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796889304;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=duulXBBcwnh54x7jEX8ZGIHvSB2AD+u/6BK8RCtzvGs=;
	b=bi6686bxvDf7wvaz/1tw5JOcfG7UAtR2bFAhNtOfEOU2hIXjuXwR5saLB4II9Ym0FKcB
	 5tnUbx7pZFL30cY3kU1A9lbe96QNU9K7DrVrdUtc1ULaYHc2kbJUoEskgPfcLe+vzLn/j
	 Qrk1NmNy+hNH9FdMa+SFxJTrtYrA8C6IAcVGEhFrIcCuvq9NWZZrRQQCcFD1jgDNiwsVu
	 iSNnLZ7dQ8IIR8wTHQ4U/pYD7nCzM1rLovOhaDLG9DO96VwoJalznRZappJF9L3gywmqK
	 zT7cgfauHX+PjlteZUWDIWS2Uaj1at2vikDFcpPjF/L4kHZ03pHKiX2MASu2Rbv4Uag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DAA211F0092B;
	Thu, 10 Dec 2026 07:55:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889304;
	bh=duulXBBcwnh54x7jEX8ZGIHvSB2AD+u/6BK8RCtzvGs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Mn3Jb0Y+i2Zlv5AJy8S0jiL62Y55RzdgTla9yKQ51J9INpFGIXWv9cqPkGrcYf0TS
	 6sWhgPaA684/u3kZvxH84JlhUe3nONiaDw3I2GSnw9TjOJdsyN8y/9hBfEFvAK1YCH
	 J4Pmjhq1ze8PaKLk4/kkGSETGvxb6jwWBfSyh78qERytqryZNq/atQUslZHcUz+Icu
	 MDirpYGFqwBh2AwjBwuclNxrMPZKfSduMLZU9iKSoTvjvAT7LpfkOpwY73ZxWpJLcT
	 ZIljWjWHK1pSUxvB0SGQIlKhLgWdgfUnhKRyVJ3fHGWct9B9rSLHl0wnBGjfE2leSt
	 fvyMfR/w717fg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6885851E95;
	Thu, 10 Dec 2026 07:55:03 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 07:54:59 +0000
Subject: [meta-filesystems][PATCH 1/2] recipes: use https for SRC_URI
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-https_meta-filesystems-v1-1-8ae63e0e278d@ericsson.com>
References: <20261210-https_meta-filesystems-v1-0-8ae63e0e278d@ericsson.com>
In-Reply-To: <20261210-https_meta-filesystems-v1-0-8ae63e0e278d@ericsson.com>
To: openembedded-devel@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796889302; l=6175;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=NkVBeDNMG06lkUPDIel4y++66V+XQ/I966o5wU9wJ9I=;
 b=aHd7I1YK3p7lf+NLq1Fy2roWTjR4U8Z9g+dozCvvtgb1gXavkSnEFxHMJoohHblZlrR26O2wS
 kojkSEKyHYSDhvCGs4pegTsATl0/1JFHU712sVmyU3KB8+ASjJPfbH2
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 07:55:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134300

From: Daniel Turull <daniel.turull@ericsson.com>

Neither the git:// protocol nor plain http protects the integrity or
confidentiality of a download. Use https instead, with protocol=https
for git sources.

Recipes: aufs-util, f2fs-tools, libburn, libisoburn, libisofs, xfstests

Each was verified with 'bitbake -c fetch' from an empty DL_DIR.

AI-Generated: Uses Kiro
Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 meta-filesystems/recipes-filesystems/burnia/libburn_1.5.8.bb         | 2 +-
 meta-filesystems/recipes-filesystems/burnia/libisoburn_1.5.8.pl02.bb | 2 +-
 meta-filesystems/recipes-filesystems/burnia/libisofs_1.5.8.pl02.bb   | 2 +-
 meta-filesystems/recipes-utils/aufs-util/aufs-util_git.bb            | 2 +-
 meta-filesystems/recipes-utils/f2fs-tools/f2fs-tools_1.16.0.bb       | 2 +-
 meta-filesystems/recipes-utils/xfstests/xfstests_2026.12.07.bb       | 2 +-
 6 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/meta-filesystems/recipes-filesystems/burnia/libburn_1.5.8.bb b/meta-filesystems/recipes-filesystems/burnia/libburn_1.5.8.bb
index 1e84d12a03..0fcdca6f3e 100644
--- a/meta-filesystems/recipes-filesystems/burnia/libburn_1.5.8.bb
+++ b/meta-filesystems/recipes-filesystems/burnia/libburn_1.5.8.bb
@@ -5,7 +5,7 @@ LICENSE = "GPL-2.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=9ac2e7cff1ddaf48b6eab6028f23ef88 \
                     file://COPYRIGHT;md5=a91b9b862895b64e68e5b321873c9111"
 
-SRC_URI = "http://files.libburnia-project.org/releases/${BP}.tar.gz"
+SRC_URI = "https://files.libburnia-project.org/releases/${BP}.tar.gz"
 
 SRC_URI[sha256sum] = "8e24dd99f5b7cafbecf0116d61b619ee89098e20263e6f47c793aaf4a98d6473"
 
diff --git a/meta-filesystems/recipes-filesystems/burnia/libisoburn_1.5.8.pl02.bb b/meta-filesystems/recipes-filesystems/burnia/libisoburn_1.5.8.pl02.bb
index 83c36b73b8..85ac77c476 100644
--- a/meta-filesystems/recipes-filesystems/burnia/libisoburn_1.5.8.pl02.bb
+++ b/meta-filesystems/recipes-filesystems/burnia/libisoburn_1.5.8.pl02.bb
@@ -5,7 +5,7 @@ LICENSE = "GPL-2.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=9ac2e7cff1ddaf48b6eab6028f23ef88 \
                     file://COPYRIGHT;md5=43cfe25a7e4a65f722d6253fa0649bb1"
 
-SRC_URI = "http://files.libburnia-project.org/releases/libisoburn-${PV}.tar.gz"
+SRC_URI = "https://files.libburnia-project.org/releases/libisoburn-${PV}.tar.gz"
 SRC_URI[sha256sum] = "a977b03dc3686d9fdca600458b1578f9cac2b875609bd5ec21f5ada55f20ec50"
 
 UPSTREAM_CHECK_REGEX = "libisoburn-(?P<pver>\d+(\.\d+)+(\.pl\d+)?)\.tar\.gz"
diff --git a/meta-filesystems/recipes-filesystems/burnia/libisofs_1.5.8.pl02.bb b/meta-filesystems/recipes-filesystems/burnia/libisofs_1.5.8.pl02.bb
index b0cd91fe52..264e0c1343 100644
--- a/meta-filesystems/recipes-filesystems/burnia/libisofs_1.5.8.pl02.bb
+++ b/meta-filesystems/recipes-filesystems/burnia/libisofs_1.5.8.pl02.bb
@@ -5,7 +5,7 @@ LICENSE = "GPL-2.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=9ac2e7cff1ddaf48b6eab6028f23ef88 \
                     file://COPYRIGHT;md5=1c1e5a960562d65f6449bb1d21e1dffc"
 
-SRC_URI = "http://files.libburnia-project.org/releases/${BP}.tar.gz"
+SRC_URI = "https://files.libburnia-project.org/releases/${BP}.tar.gz"
 SRC_URI[sha256sum] = "10bd584d8f00d8091e814902b9f0a3e209f16e938f510fc23ba05f3fa469db5a"
 
 UPSTREAM_CHECK_REGEX = "libisofs-(?P<pver>\d+(\.\d+)+(\.pl\d+)?)\.tar\.gz"
diff --git a/meta-filesystems/recipes-utils/aufs-util/aufs-util_git.bb b/meta-filesystems/recipes-utils/aufs-util/aufs-util_git.bb
index 0abbc9ef50..181105fbdc 100644
--- a/meta-filesystems/recipes-utils/aufs-util/aufs-util_git.bb
+++ b/meta-filesystems/recipes-utils/aufs-util/aufs-util_git.bb
@@ -8,7 +8,7 @@ DEPENDS = "coreutils-native aufs-util-native"
 DEPENDS:class-native = ""
 
 SRCREV = "8f35db59ef83078f87879ec2828e0bb45719e0ef"
-SRC_URI = "git://git.code.sf.net/p/aufs/aufs-util;protocol=git;branch=aufs4.9 \
+SRC_URI = "git://git.code.sf.net/p/aufs/aufs-util;protocol=https;branch=aufs4.9 \
            https://raw.githubusercontent.com/sfjro/aufs4-linux/aufs4.9/include/uapi/linux/aufs_type.h;name=aufs_type \
            file://aufs-util-don-t-strip-executables.patch \
            file://aufs-util-add-tool-concept-to-Makefile-for-cross-com.patch \
diff --git a/meta-filesystems/recipes-utils/f2fs-tools/f2fs-tools_1.16.0.bb b/meta-filesystems/recipes-utils/f2fs-tools/f2fs-tools_1.16.0.bb
index 78a71359cf..d15b968c8c 100644
--- a/meta-filesystems/recipes-utils/f2fs-tools/f2fs-tools_1.16.0.bb
+++ b/meta-filesystems/recipes-utils/f2fs-tools/f2fs-tools_1.16.0.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=362b4b2594cd362b874a97718faa51d3"
 DEPENDS = "util-linux"
 
 SRCREV = "06c027abc6153c4a97cba5317844e8dcaaee3cf7"
-SRC_URI = "git://git.kernel.org/pub/scm/linux/kernel/git/jaegeuk/f2fs-tools.git;branch=master;tag=v${PV} \
+SRC_URI = "git://git.kernel.org/pub/scm/linux/kernel/git/jaegeuk/f2fs-tools.git;protocol=https;branch=master;tag=v${PV} \
            file://0001-f2fs-tools-use-stdbool.h-instead-of-bool.patch \
            file://0002-f2fs_io-Define-_FILE_OFFSET_BITS-64.patch \
            "
diff --git a/meta-filesystems/recipes-utils/xfstests/xfstests_2026.12.07.bb b/meta-filesystems/recipes-utils/xfstests/xfstests_2026.12.07.bb
index 2e88fc7bce..2ab397056f 100644
--- a/meta-filesystems/recipes-utils/xfstests/xfstests_2026.12.07.bb
+++ b/meta-filesystems/recipes-utils/xfstests/xfstests_2026.12.07.bb
@@ -6,7 +6,7 @@ SRCREV = "51346b3cce8c5a8b60b1ad890fa8773b558d0369"
 SRCREV_unionmount = "f48a57d2a7db5f86ff3dbc4444c3c3041e182d7d"
 SRCREV_FORMAT = "default_unionmount"
 
-SRC_URI = "git://git.kernel.org/pub/scm/fs/xfs/xfstests-dev.git;branch=for-next;tag=v${PV} \
+SRC_URI = "git://git.kernel.org/pub/scm/fs/xfs/xfstests-dev.git;protocol=https;branch=for-next;tag=v${PV} \
            git://github.com/amir73il/unionmount-testsuite.git;branch=master;protocol=https;name=unionmount;destsuffix=unionmount-testsuite \
            file://0001-add-missing-FTW_-macros-when-not-available-in-libc.patch \
            file://0001-include-libgen.h-for-basename-API-prototype.patch \

-- 
2.43.0


