Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17046.1796893630459739854
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 01:07:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=EL3L2+h2;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6FBD6442B7;
	Thu, 10 Dec 2026 09:07:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796893629;
	b=KfwlYzg3PkzbUlJ/+ik/Ah6OwD60qVK1dpwOuM7kM3xiZm84M3pCVTkcV5mPcsyk6Lh6
	 TmPEfYBmQrtF1jWxLo8GgPEvnLqEsrLoJEdtNoe4+UjJM/6/8JkB3toBngOGu66I/67/g
	 V+AMzNX0zInibkNNvWfSK1KUrzXssWhf7kGwYXashJELzIcKLDX76ezFjvOCjdyfDKoGf
	 hlhRMij6eUR4VyNkAMpInolHPpYSQz7akd70/M7HDIBVykEHUwJLKWWt3pb8HuU0xW+k6
	 dhQTBCu5x5VYykASGWkofuVxdI00NUIdREh5Ka9VUlMNBTe+/d14Vut89sO2zTztojw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796893629;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xZUxyjOOvSa6ij05blqT7pJS1eu5aoGIVe34vIH7LUw=;
	b=rKsGNkgqWRHN+EFBVG+JIfG+Ny6t9aI92sZYzkrAcZXEaswJMxJjn0rgsn1nOzYyfxPL
	 T+tmS4iLTrHmZsD2EuLTX0Ze8r/FMZtnq/mELYEAqUVOuSd70wR7nZrLU0d930RZSY4VV
	 T9Z6wKH9y94ppy9WiO2t7qY0VZ6HmTlOf623hj8Aq+dy1KlmPckEJfX0dlswi8VxmKV5o
	 19LJXU1eoAuHJjzoQRpMwkNKKYmNXwMcpj3LP8TJKMfTG54iLcEFEnACPrCIq6bnn/DnQ
	 +xXSGrpFOYxihTe7wCL63ggDzHGh/x/obrRXtDHPODjnSmSTApEJvJsecW432MotMHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CA2061F0092B;
	Thu, 10 Dec 2026 09:07:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893629;
	bh=xZUxyjOOvSa6ij05blqT7pJS1eu5aoGIVe34vIH7LUw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=EL3L2+h2JMwMoLbmM3ABlCr+9zQDptbIYXoDzPKYCm+VYlJuvf4MnbPVx7dQKB4XU
	 Aap/HBE/9nuHm0QVd2M0IdwRXAdRG78Wdq1TXR/zsX4d6lRDRu1r7mCR6fxhDTBXd5
	 SauGprisNyWTP1Zl8GvTT2wmRYmTtKTNRHPolvN/cu1MViZyo8oW2iPaNdO9wpSKpT
	 7UYSlIhAQXmw/ntIpofInvxJSFUB8Gu+QseBmKoXWODxF2giIuWs0QXgakGfzIk/jB
	 kaWW93qHQLj4wO0t34AFoR9Iw3NSaS+J6vNu6KCwWL5rTxyauVnoAoFUtthSiplwLm
	 nKeziSQ2FWlRA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5656C51EC8;
	Thu, 10 Dec 2026 09:07:08 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 09:07:07 +0000
Subject: [meta-gnome][PATCH] colord-gtk,libxklavier: use https for SRC_URI
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-https_meta-gnome-v1-1-3708d0eca9ea@ericsson.com>
X-B4-Tracking: v=1; b=H4sIALprGmsC/0XMzQ5FMBBA4VeRWWui9Xd5FRGhBnMTJZ0SiXh35
 S7u8luccwKjJWQogxMs7sS0GA8ZBqCn1owoqPcGFalMqqgQk3MrNzO6VoxmmVFInSdJnKXdp+j
 BZ6vFgY53WdU/89Z9UbvnU/3LGq7rBkEPTB+AAAAA
X-Change-ID: 20261209-https_meta-gnome-1c744365b89d
To: openembedded-devel@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796893628; l=2228;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=5gLYtM3NlBqtP+7kN4gfPkpzEa1PCqzGYbwl1T7euyc=;
 b=tfqFRdwDhG3TW4/UFhuG1PqDB0ITGqbaKX0EO7NaHRlcaAcKO5V16fvhGDDPPOWkq9gGZzmFA
 x/J33luA8zgBLe1oD2m9ufJETEvKiYq1ruqeQkB/NAabSyaXQA0ACZR
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 09:07:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134302

From: Daniel Turull <daniel.turull@ericsson.com>

Neither the git:// protocol nor plain http protects the integrity or
confidentiality of a download. Use https instead, with protocol=https
for git sources.

Recipes: colord-gtk, libxklavier

Each was verified with 'bitbake -c fetch' from an empty DL_DIR.

AI-Generated: Uses Kiro
Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 meta-gnome/recipes-gnome/libxklavier/libxklavier_5.4.bb   | 2 +-
 meta-gnome/recipes-support/colord-gtk/colord-gtk_0.3.1.bb | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta-gnome/recipes-gnome/libxklavier/libxklavier_5.4.bb b/meta-gnome/recipes-gnome/libxklavier/libxklavier_5.4.bb
index d3ca8c4f1b..69554449d8 100644
--- a/meta-gnome/recipes-gnome/libxklavier/libxklavier_5.4.bb
+++ b/meta-gnome/recipes-gnome/libxklavier/libxklavier_5.4.bb
@@ -11,7 +11,7 @@ REQUIRED_DISTRO_FEATURES = "x11"
 RDEPENDS:${PN} += "iso-codes xkbcomp"
 
 SRC_URI = " \
-    http://pkgs.fedoraproject.org/repo/pkgs/${BPN}/${BPN}-${PV}.tar.bz2/13af74dcb6011ecedf1e3ed122bd31fa/${BPN}-${PV}.tar.bz2 \
+    https://pkgs.fedoraproject.org/repo/pkgs/${BPN}/${BPN}-${PV}.tar.bz2/13af74dcb6011ecedf1e3ed122bd31fa/${BPN}-${PV}.tar.bz2 \
     file://fix-do_installe-failure.patch \
     file://0001-xklavier_config_xkb.c-Fix-keyboard-layout-settings-f.patch \
     file://0001-Drop-nonexistent-symbol-from-the-export-list.patch \
diff --git a/meta-gnome/recipes-support/colord-gtk/colord-gtk_0.3.1.bb b/meta-gnome/recipes-support/colord-gtk/colord-gtk_0.3.1.bb
index 1c6d34e461..f4935940f8 100644
--- a/meta-gnome/recipes-support/colord-gtk/colord-gtk_0.3.1.bb
+++ b/meta-gnome/recipes-support/colord-gtk/colord-gtk_0.3.1.bb
@@ -9,7 +9,7 @@ DEPENDS = " \
     colord \
 "
 
-SRC_URI = "http://www.freedesktop.org/software/colord/releases/${BPN}-${PV}.tar.xz"
+SRC_URI = "https://www.freedesktop.org/software/colord/releases/${BPN}-${PV}.tar.xz"
 SRC_URI[sha256sum] = "c176b889b75630a17f4e3d7ef24c09a3e12368e633496087459c8b53ac3a122d"
 
 PACKAGECONFIG ??= "gtk3 gtk4"

---
base-commit: ff09a5f0e1d490fdaee69370dff55f6c0e706175
change-id: 20261209-https_meta-gnome-1c744365b89d

Best regards,
--  
Daniel Turull <daniel.turull@ericsson.com>


