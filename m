Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17419.1796895706705716364
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 01:41:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=Bapo2MNV;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A10F56127B;
	Thu, 10 Dec 2026 09:41:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796895705;
	b=nz2KzX4WCCzP0l+8SdBbAzvDbfqUBvJF32CW90D/3bvD75Legzbr6NfdwMXPbPlzxc5S
	 CW7/W4GNs0d5Mev8hXtuMynj8xX2C0nl9fpc9QVmBFHSp+EegJFZGWpdxLqRsA9vDIQjW
	 zBgr7mrQZN32mwIPeHPvNYnwRnrlztH1m66QaRPY90Rgre4EvnRGiDcNEXyO1VwSnOk4n
	 lbs2ztvchCJL4YiuINI/MuLyjWYmSlHS4mYhmMk+UHH0JzPaXz45+z5y4yrPx5snd7bv2
	 r/PwFrV9ep7XWvzdSJwVS3lDL4SRfUFzbbMNz+ZCYMg9oTs+8j4ZamiiIT15RvPCRPw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796895705;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7tvADd2zP1NM0uKFNTnILtHDfjTIwBxLeYt7ZvL0LNg=;
	b=TB4RNe27X7Uc3CI9UUS2jccoRoKIVv2u8hm7vHB+gpPe2+mauVdlCyuJ16AIP1KSfAAU
	 cojgT6sv/r3orxRqoRfIYWlwlQzw61po44UijK/qS9HMpxcux6OWX3uVOU23/CIFKTwgG
	 joq8NW61xDygd3FxrWlzwC9zrV/Z6+egZB9VRf6dXhZT20RkOqbiQ1wP2y88Ckwrj1WOr
	 dcAwBrSmdNQmVR6i8aTfO6RW3BtCfsZGoDar/3euNBc1KRguHugtDcl+7PiOTeR/bSTTC
	 Ct/LG2qgIOrHzYtfWyLIe9Ni3D/cJiM85PftBL6oJLVlaVQle2oJwjhQ/rgbYghFVtA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D8A491F0092B;
	Thu, 10 Dec 2026 09:41:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895705;
	bh=7tvADd2zP1NM0uKFNTnILtHDfjTIwBxLeYt7ZvL0LNg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Bapo2MNV6oHWja3uXWjQyu96nQXbs0qUcbVRWSERcr3b5oWryQS0hYru+X9Tvor5y
	 x0N3ozAj9uwSQXAy5/IezxgrZXFF+WXHj/1VL+ZyZ3v81E1lZ2vIpAEIWWWPxk9rxn
	 BGdyirZ9Yyu/JrzkVshz4ytStz86m9rD6JiqWrgajoCz7e5i2Zvi45/mCDyV8mNP1c
	 A+vz+vfV1sCNgvVtwRWRkiQkW6/6SPLZyFx1lZZEFpuhzoCNy8hq/7goh2kk4UMXBi
	 kFn1hbEs47/pNBmNNYQVBfykYmcvaNaG8lXQ3x/lrmlF5CNb3TlxL3aIoSHaRNIOh0
	 AaXqSZkX95hDQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5742451ED6;
	Thu, 10 Dec 2026 09:41:44 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 09:41:40 +0000
Subject: [meta-xfce][PATCH] rodent-icon-theme,xfce4-panel-profiles: use
 https for SRC_URI
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-https_meta-xfce-v1-1-7dea572406aa@ericsson.com>
X-B4-Tracking: v=1; b=H4sIANNzGmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3YySkoLi+NzUkkTdirTkVN0kMwtzAyOLlBQTA1MloK6CotS0zAq
 widGxEH5xaVJWanIJyJhouMZYpdpaAHwtd0F+AAAA
X-Change-ID: 20261209-https_meta-xfce-b687028dd405
To: openembedded-devel@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796895704; l=2261;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=qpypTIIypMTIeDamPFGGGHhAw+JREOz1Xq8jwnRA0eY=;
 b=vWvolQK6T08c81wJf3xeC8R65CtIePOCm7eAbFo5W1ykjbrm5DhH4fJEzQN+3cXzXuvmdEGR8
 SZvgwj1RBH7D+YE8mQLHrEA2zTKz7qVuDiNx9ozfwl8CbYd995z2ZbB
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 09:41:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134309

From: Daniel Turull <daniel.turull@ericsson.com>

Neither the git:// protocol nor plain http protects the integrity or
confidentiality of a download. Use https instead, with protocol=https
for git sources.

Recipes: rodent-icon-theme, xfce4-panel-profiles

Each was verified with 'bitbake -c fetch' from an empty DL_DIR.

AI-Generated: Uses Kiro
Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .../recipes-apps/xfce4-panel-profiles/xfce4-panel-profiles_1.1.1.bb     | 2 +-
 meta-xfce/recipes-art/rodent-icon-theme/rodent-icon-theme_5.0.bb        | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta-xfce/recipes-apps/xfce4-panel-profiles/xfce4-panel-profiles_1.1.1.bb b/meta-xfce/recipes-apps/xfce4-panel-profiles/xfce4-panel-profiles_1.1.1.bb
index 24c96ea788..0841789b35 100644
--- a/meta-xfce/recipes-apps/xfce4-panel-profiles/xfce4-panel-profiles_1.1.1.bb
+++ b/meta-xfce/recipes-apps/xfce4-panel-profiles/xfce4-panel-profiles_1.1.1.bb
@@ -10,7 +10,7 @@ REQUIRED_DISTRO_FEATURES = "x11 gobject-introspection-data"
 
 DEPENDS += "intltool-native"
 
-SRC_URI = "http://archive.xfce.org/src/apps/${BPN}/1.1/${BP}.tar.xz"
+SRC_URI = "https://archive.xfce.org/src/apps/${BPN}/1.1/${BP}.tar.xz"
 SRC_URI[sha256sum] = "0126373a03778bb4894afa151de28d36bfc563ddab96d3bd7c63962350d34ba2"
 
 do_configure() {
diff --git a/meta-xfce/recipes-art/rodent-icon-theme/rodent-icon-theme_5.0.bb b/meta-xfce/recipes-art/rodent-icon-theme/rodent-icon-theme_5.0.bb
index 9d8cf7a457..f69c57e740 100644
--- a/meta-xfce/recipes-art/rodent-icon-theme/rodent-icon-theme_5.0.bb
+++ b/meta-xfce/recipes-art/rodent-icon-theme/rodent-icon-theme_5.0.bb
@@ -4,7 +4,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=8ca43cbc842c2336e835926c2166c28b"
 
 inherit allarch autotools gtk-icon-cache
 
-SRC_URI = "http://sourceforge.net/projects/xffm/files/${BPN}/${BPN}-${PV}.tar.gz"
+SRC_URI = "https://sourceforge.net/projects/xffm/files/${BPN}/${BPN}-${PV}.tar.gz"
 SRC_URI[sha256sum] = "6ed00d16faa1f55b3bb7b13862de1d7f5cfd978b93e42487ded21595d0dbe208"
 
 FILES:${PN} += "${datadir}/icons"

---
base-commit: ff09a5f0e1d490fdaee69370dff55f6c0e706175
change-id: 20261209-https_meta-xfce-b687028dd405

Best regards,
--  
Daniel Turull <daniel.turull@ericsson.com>


