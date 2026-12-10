Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17112.1796893905828471091
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 01:11:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=iYG24e7x;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 765CF60E40;
	Thu, 10 Dec 2026 09:11:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796893904;
	b=XDrOVdbzIuVpWBskXGDxiPjpKqWP8ON1ACowmiVs+e5pI/K91ErOFdOQ2RX7UIhQ0GMk
	 dJmw/Lw2nC3WLz+4nnMu0Ns7cUJGTMB3OXCtmG22Kj/s/lo58Wnm04nWay5nRO3Wa57Sj
	 ainr49Qb4rX2W/BACrc9zSrMZuSlXITkEoniATU09cMSMqoXv7AdFEX9mbkwVZjUAuNHh
	 09GItAiSuA3WXUkgd5sxLLlGv2eh4wh/l7sU3WkDXt3KUzYTtqcAafJu5z9LoM2Zlwtma
	 An4d/Gr0S5fzxwxXn1nzJ7XPaQHWHerv1Ki8PshyKQ/bXZVqBCwcD8v5gi/nllki5wg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796893904;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ma46nJBfedZ+IIgnQKq4dxx6PhDZQKWhTI+dj9vsdxY=;
	b=As22K38jIwBVXtpYsS7kS5nY1LsI5hnMDEY5w1DoZnMhdffnrY2LNWyiPvcht7MF/lGP
	 GMPcMlwcEdmuUM906HxT+NSwSDQfoMwCgeqM0F2A24gWzAJ1rCN3fO001u6O6axJjhdtG
	 M0cIDaD8HBr/DshCt21SJR11LicEIvDj/of3ZPmyfdZTLSiWe/HlDkE0Vkd6ERz1+OGZv
	 NBF5HcwtVIZQpzmyOGUy/n+TrK2dcrGQboPQBFreO3qPHkWrQbA1En8HrpDxlr48CFIpS
	 QJlYhoNeMV07dvHW3AMDHmYJyRHEuUp9HZ9oZCJY3rk1+XF7KUm8aLfwcDQeksgxvXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AAB0D1F0092B;
	Thu, 10 Dec 2026 09:11:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893904;
	bh=Ma46nJBfedZ+IIgnQKq4dxx6PhDZQKWhTI+dj9vsdxY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=iYG24e7xkf9qxd6o/POxj8WIMjEzdOkU/ooUGyor1poUQ/iAWDSbk6S675uhMEoi2
	 5PX53rW1O7yTa0mTFZsIQEvIz7a+Gxsxf6H7EHtGelMsA8378Qtda4MbsIuNqP/pSy
	 A1OtyAsaeToN+/6yhl97Owpa0afaZMF2k6gVuYVpjbJYTqoQMdSrqULxGPBa+JHu3K
	 HrZuiJuAObBx+jwxxPfpSW7zSRSsvJdGQb+dLjcTRMZWlJboWMNKPQmO7+K+yoOucr
	 edMWw1bM7T5Tv+RrleiYaSOz4+WDCrEgRWLTW2ZLNtIW0qBW3BOAwcMEx795xgDIs2
	 UuZcEAGeqr2MA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0851E51ECF;
	Thu, 10 Dec 2026 09:11:43 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 09:11:34 +0000
Subject: [meta-initramfs][PATCH] dracut,kexec-tools-klibc: use https for
 SRC_URI
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-https_meta-initramfs-v1-1-f44263afdf85@ericsson.com>
X-B4-Tracking: v=1; b=H4sIAMVsGmsC/1XMQQqDMBBA0avIrA1kshDSq4iUmI46BVPJjKUg3
 r1RVy7f4v8NhDKTwKPaINOXhT+pAOsK4hTSSIZfxeCsa9BZbybVRZ4zaTCcWHOYBzHRegwWHXr
 fQEmXTAP/zm3bXZa1f1PU49Xe6w72/Q9aFt2AiAAAAA==
X-Change-ID: 20261209-https_meta-initramfs-c091a0121996
To: openembedded-devel@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796893902; l=2116;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=wHYUOqP4PFl3zRB+IwNbpDHxWwJ6OrlPQzKMIfwwCS4=;
 b=1d1ShoUDsxlYdVpYsZ0aNIgt1D0z27i4sBJkQp3YDaJ6zguQowgzyd+QKHldVPkc7Vy8HcunE
 Cqd5TGlRL63C41og9bhcmqTfEnJ8XQZbwQDkbuNk78kfSLOFMlKMW9r
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 09:11:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134303

From: Daniel Turull <daniel.turull@ericsson.com>

Neither the git:// protocol nor plain http protects the integrity or
confidentiality of a download. Use https instead, with protocol=https
for git sources.

Recipes: dracut, kexec-tools-klibc

Each was verified with 'bitbake -c fetch' from an empty DL_DIR.

AI-Generated: Uses Kiro
Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 meta-initramfs/recipes-devtools/dracut/dracut_113.bb         | 2 +-
 meta-initramfs/recipes-kernel/kexec/kexec-tools-klibc_git.bb | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta-initramfs/recipes-devtools/dracut/dracut_113.bb b/meta-initramfs/recipes-devtools/dracut/dracut_113.bb
index 8a957c8528..b53cccdda6 100644
--- a/meta-initramfs/recipes-devtools/dracut/dracut_113.bb
+++ b/meta-initramfs/recipes-devtools/dracut/dracut_113.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=b234ee4d69f5fce4486a80fdaf4a4263"
 PE = "1"
 
 SRCREV = "091b134733d685677745dd36b4acbe1a52a2c50c"
-SRC_URI = "git://github.com/dracut-ng/dracut-ng.git;protocol=http;branch=main;tag=${PV}"
+SRC_URI = "git://github.com/dracut-ng/dracut-ng.git;protocol=https;branch=main;tag=${PV}"
 
 DEPENDS += "kmod"
 DEPENDS:append:libc-musl = " fts"
diff --git a/meta-initramfs/recipes-kernel/kexec/kexec-tools-klibc_git.bb b/meta-initramfs/recipes-kernel/kexec/kexec-tools-klibc_git.bb
index a532b10c47..f6e8c12c1e 100644
--- a/meta-initramfs/recipes-kernel/kexec/kexec-tools-klibc_git.bb
+++ b/meta-initramfs/recipes-kernel/kexec/kexec-tools-klibc_git.bb
@@ -11,7 +11,7 @@ DEPENDS = "zlib xz"
 
 inherit klibc autotools siteinfo
 
-SRC_URI = "git://git.kernel.org/pub/scm/utils/kernel/kexec/kexec-tools.git;branch=master"
+SRC_URI = "git://git.kernel.org/pub/scm/utils/kernel/kexec/kexec-tools.git;protocol=https;branch=master"
 SRCREV = "15d78e5799eea7ec5ea9c5897ae95aaa0ce8970c"
 
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"

---
base-commit: ff09a5f0e1d490fdaee69370dff55f6c0e706175
change-id: 20261209-https_meta-initramfs-c091a0121996

Best regards,
--  
Daniel Turull <daniel.turull@ericsson.com>


