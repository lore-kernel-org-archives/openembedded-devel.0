Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17314.1796895413634429038
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 01:36:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=hB3nreLy;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D1F2A41635;
	Thu, 10 Dec 2026 09:36:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796895412;
	b=oNcahI6X4ZHASpZKGLBxrmPhqMWyWY//v1r8UeBejCg3qcwRX+YY/uUgqPnZzJoA3ogA
	 HYH/XE+qo5ApTf0fL1G9IsTbjDvItjPtYtPDUPzC6nNb8fSbTAi74ve74Quyn3trmU8G2
	 EBYZBSs3qTofloEyCtRwb7cgNqNKEa7bBhrdNNTq3BOI7bdFUPbUnOQagnZfsNK03jNea
	 H6ZxdixA61mmj1RLmojUr/iTrfTMPyHfOlp/uKBxDR9lkQa2bWd22xU7h0xvH8WFjqKg9
	 TFgMwuF55bbYAK4mUKoq02r8jUQyIEfmp19HwNx41MWhoNk9Gg1XHqxVFi6FO1ORJpQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796895412;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iFvzJTDiDwt3OWO0kXWNYvR4EH0k6CYCHcyv3FR1yQ4=;
	b=l6NdYxM1Vq1qUhc1tQwyV+wMBrSX0smiHr2w+ysd5QiQP+QKTtnj6JyzJ80mqV3tZpyE
	 E0234fVnH0oHmCKF6yJSiaYdHUckMPCYFddMkdGtWyN8EahFE4ahc6TjjwxtQAWdpCVIN
	 Df1Ev99r0z5ZeyJ8k2Yz6IEr7Tf13KMX5Nnvt8IFZE+vtfoQPhFV+SXa8k0i1kKLKMiuU
	 W4DCz4ruOobI25ge/5STUbPoGVhzTRcZ7otMpWL0DZn/LAiiNrJXcUlYg+gJ1/PsKK9Ub
	 ziPTEQVdmbooXtoGdE3HYCebiTawnHGSs9K8q13fas4RJ5VIIAijIc8kO/Rbr0SNYTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2866D1F0092B;
	Thu, 10 Dec 2026 09:36:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895412;
	bh=iFvzJTDiDwt3OWO0kXWNYvR4EH0k6CYCHcyv3FR1yQ4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=hB3nreLyxQVB2aw9YmJHDggRVST6woPAv5mW2OsdZf5cqYi+LTBgu6Su2BCOAeCcz
	 naPr73HvFQi/VTjEe38gsNxN918Sh67bfdJpPyulXS2q8RFtAIurjub3+nJGisrNux
	 4sxXRG5K2ZbedEzB5Q6aGUB81nLDahGaFNaW4G4eJg1jzlGBaGuyeLfZn+a8np5NfY
	 e9g61rCNH0npy7QmAqp1miZQ33Phy4kh41WdToHEfIdLx/eE6R8AsNN5iqvdKSvvHj
	 A9XDUrOvT7Ezdm2eqvScLa2X52bd2chiY2L1QGxsfxMYw0pDC0GmsvxR1E+OLb805I
	 7fGWb5Ps73aOw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD87E51EDB;
	Thu, 10 Dec 2026 09:36:51 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 09:36:46 +0000
Subject: [meta-python][PATCH] recipes: use https for SRC_URI
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-https_meta-python-v1-1-b775610b96ef@ericsson.com>
X-B4-Tracking: v=1; b=H4sIAK1yGmsC/03MQQqDMBBA0avIrBuIswjaq4gUG8dmCo0hM0pFv
 Ltpu+nyLf7fQSgzCVyrHTKtLDzHgvpSgQ9DfJDhsRjQoqvRtiaoJrm9SAeTNg1zNA2NiC36xk0
 WSpcyTfz+Prv+Z1nuT/L6GXV/aQ/HcQLPp6qOggAAAA==
X-Change-ID: 20261209-https_meta-python-8ed2292c86f0
To: openembedded-devel@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796895411; l=4104;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=Cxgiv5cJkKjgddxUF66dB5r32T0jZCNHjpBX2VEEmOE=;
 b=XuHuSiLkfyyKss2/lT+KL8J2oIL5sLK8KnCOmhoRuvsBQbhSpsnkrO0XFgzt7LGHmZAIaEeRj
 SXan7Qrc5bIBqBNPImP0/MTwpQu0Jplecf9rN603YrxonxOpgh6tbk3
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 09:37:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134307

From: Daniel Turull <daniel.turull@ericsson.com>

Neither the git:// protocol nor plain http protects the integrity or
confidentiality of a download. Use https instead, with protocol=https
for git sources.

Recipes: python3-linux-procfs, python3-schedutils, telepathy-python3,
tuna

Each was verified with 'bitbake -c fetch' from an empty DL_DIR.

AI-Generated: Uses Kiro
Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 meta-python/recipes-connectivity/telepathy/telepathy-python3_0.15.19.bb | 2 +-
 meta-python/recipes-devtools/python/python3-linux-procfs_0.7.4.bb       | 2 +-
 meta-python/recipes-devtools/python/python3-schedutils_0.6.bb           | 2 +-
 meta-python/recipes-extended/tuna/tuna_0.21.bb                          | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/meta-python/recipes-connectivity/telepathy/telepathy-python3_0.15.19.bb b/meta-python/recipes-connectivity/telepathy/telepathy-python3_0.15.19.bb
index a6395b9e47..b44fc11483 100644
--- a/meta-python/recipes-connectivity/telepathy/telepathy-python3_0.15.19.bb
+++ b/meta-python/recipes-connectivity/telepathy/telepathy-python3_0.15.19.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=2d5025d4aa3495befef8f17206a5b0a1 \
 
 DEPENDS = "libxslt-native"
 
-SRC_URI = "http://telepathy.freedesktop.org/releases/telepathy-python/telepathy-python-${PV}.tar.gz \
+SRC_URI = "https://telepathy.freedesktop.org/releases/telepathy-python/telepathy-python-${PV}.tar.gz \
            file://parallel_make.patch \
            file://remove_duplicate_install.patch \
            file://telepathy-python_fix_for_automake_1.12.patch"
diff --git a/meta-python/recipes-devtools/python/python3-linux-procfs_0.7.4.bb b/meta-python/recipes-devtools/python/python3-linux-procfs_0.7.4.bb
index 7165a7378d..33ee224ddc 100644
--- a/meta-python/recipes-devtools/python/python3-linux-procfs_0.7.4.bb
+++ b/meta-python/recipes-devtools/python/python3-linux-procfs_0.7.4.bb
@@ -4,7 +4,7 @@ SECTION = "devel/python"
 LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=6a6855782848d572347212f667a2d637"
 
-SRC_URI = "git://git.kernel.org/pub/scm/libs/python/python-linux-procfs/python-linux-procfs.git;branch=main;tag=v${PV}"
+SRC_URI = "git://git.kernel.org/pub/scm/libs/python/python-linux-procfs/python-linux-procfs.git;protocol=https;branch=main;tag=v${PV}"
 SRCREV = "702d6360ce082d8328e0cfd84f6415b0c94ca6dd"
 
 inherit python_setuptools_build_meta
diff --git a/meta-python/recipes-devtools/python/python3-schedutils_0.6.bb b/meta-python/recipes-devtools/python/python3-schedutils_0.6.bb
index dba3bcace7..d07e0c8129 100644
--- a/meta-python/recipes-devtools/python/python3-schedutils_0.6.bb
+++ b/meta-python/recipes-devtools/python/python3-schedutils_0.6.bb
@@ -4,7 +4,7 @@ SECTION = "devel/python"
 LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=8ca43cbc842c2336e835926c2166c28b"
 
-SRC_URI = "git://git.kernel.org/pub/scm/libs/python/python-schedutils/python-schedutils.git;branch=main"
+SRC_URI = "git://git.kernel.org/pub/scm/libs/python/python-schedutils/python-schedutils.git;protocol=https;branch=main"
 SRCREV = "46469f425f9844f355f6496785ee1ce993b58747"
 
 
diff --git a/meta-python/recipes-extended/tuna/tuna_0.21.bb b/meta-python/recipes-extended/tuna/tuna_0.21.bb
index 0e96eabbdc..437dcfecdc 100644
--- a/meta-python/recipes-extended/tuna/tuna_0.21.bb
+++ b/meta-python/recipes-extended/tuna/tuna_0.21.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://rt.wiki.kernel.org/index.php/Tuna"
 LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/GPL-2.0-only;md5=801f80980d171dd6425610833a22dbe6"
 
-SRC_URI = "git://git.kernel.org/pub/scm/utils/tuna/tuna.git;branch=main \
+SRC_URI = "git://git.kernel.org/pub/scm/utils/tuna/tuna.git;protocol=https;branch=main \
            file://0001-tuna-Do-not-import-tuna-from-setup.py.patch \
            "
 

---
base-commit: ff09a5f0e1d490fdaee69370dff55f6c0e706175
change-id: 20261209-https_meta-python-8ed2292c86f0

Best regards,
--  
Daniel Turull <daniel.turull@ericsson.com>


