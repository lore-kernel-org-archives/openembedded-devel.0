Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16213.1796889306594508667
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 23:55:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=OIhjC3WY;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EF87F61239;
	Thu, 10 Dec 2026 07:55:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796889304;
	b=H/6vQ6YwWn05tyS7ccZdZa3KpSjHKSmvGy7e47UMHZ+jfKRy0w3n/cg4L0kKnkRtKw+w
	 uI0a2OpmmbBh7qJ1YX/yyAzgzeopXK4L8lFe7oGLLvr2Dwire969C09cYqyd7vZho3BA7
	 LbyYe5w+y/+3AHu8aphBRlDfyej1d/uFwuLBZNQKV7veIN15zclpajueXXlXLA4VYSwC2
	 2Y7Zh7dUPDpzTEyhZVqmysGeUePg+xz9kOTbptBklJ99+RPpZyjG/qp7HxKGQ5ihltiJi
	 wjd1gxZztqmHfyhFAcAM6Wfc48H/kiaqdajaGuWuDhsK1l71hlpBfmDmhHIVXr/3RLA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796889304;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0+CmhgSRZVCLOgxkcfnuyAnsrmy/2G0PuAmBXmJ0FOg=;
	b=vmok8XC0n4mnmAEwhhnnimNXnxdf5uHJMMZ9ybNDUO/HaNbMkLvmyEf2Wc8Nd9nFRR75
	 csb43ZWP8jiD3U/hCH2+ux1dUoDTK0pZ9Xn4j2Dk+L0egfJjQzmYXgUS8WjBZdeLYohsr
	 Tak41b7u2b+w0ZbR/lOWi6tQvQPEIw+b0NYRyfAy9+wKJ/6HsejwW1mpkkcUStSV6THu7
	 iwANHxk5kcp2ZhHqL4A3KJTE2uF40GYTHEuHl9NrK4hHsHj0fiH9OSoTb6mGtL3Wo1nVh
	 d9K0PxqNCVYaBMuDAukrABqhzphPSUIu9Bd2bfmU8+y0w5+up94z2IaIxt1OmlFZrPw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 11A781F00A06;
	Thu, 10 Dec 2026 07:55:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889304;
	bh=0+CmhgSRZVCLOgxkcfnuyAnsrmy/2G0PuAmBXmJ0FOg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OIhjC3WYRMyhxtU0SBWoRn19vaoDkmOS0X6X9JAeKD492QJzXAFTEUdpLeRVxCbnP
	 Wb2k0qL9nIng3pctLTml5Wl30JS3eOUnJ5oToJgnW8GCyXEg+2bPChhLWfsRX9ZC+L
	 qttGnFp8BmqmzmPK6XF0yjAJ6Ap/7v9bn2G0/HDqoJxwwnsz6j83lBx13WO8ExejbM
	 HcBzs1UIBrl/QWKAOkDt+JcCBg2J7ITX6SXzwCEVE+QrIuKbUNc4w2VK27fujUpQkg
	 UKm8zb6yFCPpVX9mTKs5gnZJgcYohW0UA+PFt66SLbO4ut81GZt2MnD9VHToBON6pr
	 u6Ra+TzSzPmDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 93AB551E98;
	Thu, 10 Dec 2026 07:55:03 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 07:55:00 +0000
Subject: [meta-filesystems][PATCH 2/2] smbnetfs: use https for SRC_URI
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-https_meta-filesystems-v1-2-8ae63e0e278d@ericsson.com>
References: <20261210-https_meta-filesystems-v1-0-8ae63e0e278d@ericsson.com>
In-Reply-To: <20261210-https_meta-filesystems-v1-0-8ae63e0e278d@ericsson.com>
To: openembedded-devel@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796889302; l=1143;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=cCr9/90fhlI2qQA8JlCD1H00sSgP9v51lvN/RHNZ9Xc=;
 b=g+vjkRHo6abwwggOvrJSjUkbfxynC1Lwh5erqynJ8MxcPwfGXndETH0P3CgEFdRwfqDP/zW0E
 0+BVqlhVjyqCmaRsu728na+AqiNtS7XTnTk8o/eVm7jK7nHDax2WOyY
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 07:55:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134301

From: Daniel Turull <daniel.turull@ericsson.com>

Fetch over https instead of the unauthenticated git:// protocol.

The old sourceforge gitroot host is gone; use the git.code.sf.net
repository.

Verified with 'bitbake -c fetch smbnetfs' from an empty DL_DIR.

AI-Generated: Uses Kiro
Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 meta-filesystems/recipes-filesystems/smbnetfs/smbnetfs_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-filesystems/recipes-filesystems/smbnetfs/smbnetfs_git.bb b/meta-filesystems/recipes-filesystems/smbnetfs/smbnetfs_git.bb
index 97c7ad396e..32e240c61a 100644
--- a/meta-filesystems/recipes-filesystems/smbnetfs/smbnetfs_git.bb
+++ b/meta-filesystems/recipes-filesystems/smbnetfs/smbnetfs_git.bb
@@ -20,7 +20,7 @@ PV = "0.6.3"
 
 SRCREV = "736d5e599df3bebce3450125118ac2e70358b0c9"
 
-SRC_URI = "git://smbnetfs.git.sourceforge.net/gitroot/smbnetfs/smbnetfs;branch=master \
+SRC_URI = "git://git.code.sf.net/p/smbnetfs/git;protocol=https;branch=master \
            file://configure.patch \
            file://Using-PKG_CHECK_MODULES-to-found-headers-and-libraries.patch"
 

-- 
2.43.0


