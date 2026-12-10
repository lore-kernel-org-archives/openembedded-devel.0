Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17347.1796895318309691448
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 01:35:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=i/oaZaCL;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9A222624A4;
	Thu, 10 Dec 2026 09:35:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796895317;
	b=b1GsbJkH3A6sjXMptKgODEUWY4fgR87und2eCifpsT+EuW/AtvCGtzm7p6ABxTyh0qTk
	 K2+p5Ratd8umX04RimGkVf+aYuIMBq2wm2qneNB4+QqyO4dFpuslREWMRkzkiZ3z52shF
	 LlgR/fcBsAdxi0s3CHVP8aDHlXEBYcMyRsIsJHSDrKujXc+mGKbMa7zHu1ZPaPhM3zSO4
	 /+MMdc/PwRyeUWp4Guya8rZey36WSJN8/2ykp5JpuKt0AfP5HRHMc/uTscs/LwRmWAFGD
	 xKk5+QE7f5EuIcUUrLU3Hiai3XLXSJ7MOeUxmM1GRt/JhjCyctAidCd8DJ//LVSq1LA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796895317;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q7ii2LwZ6+/msSgHydJw8AkZc4X2f3Z0+FXzydFjTSc=;
	b=RDtfW7M6zmjfduVfvbIlxn4/ULyGVzJbNgBr85sT7fAz6rhrRkzJhclKBtHEfhf1fNHM
	 2YDv7r3o4ueyVlTwI2ycZKOj1+B2IN26wkPCSj3OBcsPJAZF2ih1ToQHW8T/YlZvfC3vM
	 SL2VQAIEjGo5lOVi8y8TJ9bCkUuhxQQjDK7nbRQ8/kjGtVj2MbodZXwEp+DUGLCBAFLvy
	 FNBRy1zySnq9Jo17mLlyh+0QlR6ll+svwnHbSFuZBzl7qbvxTGuV+eh6zJ7JSaJUUkn8g
	 3uB8RYGQEB9mw//bMLUENgQSI33juY4LgvWesghieF8hUDZl4ae7Rr32dTdVTZFIISw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C9E9C1F00A07;
	Thu, 10 Dec 2026 09:35:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895317;
	bh=q7ii2LwZ6+/msSgHydJw8AkZc4X2f3Z0+FXzydFjTSc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=i/oaZaCLN8G/MVPipZkkgdK3MgT8d8mxtm6szDitUBtNEAFaSx7a9iNPvsXAaFMWS
	 tEsQl/xVsx8RHTAlwDVEdABMaxqVG+vQfcoDx5q7JrbEh39gqCefaZCfrn44BCBaNA
	 j3EJ/OMNgoxqIyQAMzs7XdCLQdg19e2Mzk5DS974F1qdaJOufCqrH2V+GPRqQ/zLLh
	 ECS6p+rYLHFaAkz6y+sB5fGVMjJY5qYVgzxv78uvVWHkLOl3XEODXFhGf2sHc7R175
	 yAByav7lnxTAJg7d1VJ58qbjJIRXTpa8yXs35MNqjhc3ED0CgbxnHHAfkEWc7dFXac
	 fu+2wd2V1FnLA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 56B7A51EEA;
	Thu, 10 Dec 2026 09:35:16 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 09:35:05 +0000
Subject: [meta-networking][PATCH 2/2] openconnect: use https for SRC_URI
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-https_meta-networking-v1-2-6c4dfb7129b9@ericsson.com>
References: <20261210-https_meta-networking-v1-0-6c4dfb7129b9@ericsson.com>
In-Reply-To: <20261210-https_meta-networking-v1-0-6c4dfb7129b9@ericsson.com>
To: openembedded-devel@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796895313; l=1171;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=IwvaUXvPOdLnBCZ3vBmRxdjgSOjUlj9hGHl/bVVnKJ0=;
 b=ghZtZqxXYFYn7K0TBKnqkjlcbPyiU72bCyQ7Tqx/xQf+ABvvk3kFD2vfHtqX/AeR4P2XC/x5A
 eNwOQAaO96iAnP92t/ps2tI4itqhp/QJjY0Onkp8aviKX0jKXFNtO1F
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 09:35:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134305

From: Daniel Turull <daniel.turull@ericsson.com>

Fetch over https instead of the unauthenticated git:// protocol.

git.infradead.org does not serve smart https; use the upstream gitlab
repository, same SRCREV.

Verified with 'bitbake -c fetch openconnect' from an empty DL_DIR.

AI-Generated: Uses Kiro
Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 meta-networking/recipes-connectivity/openconnect/openconnect_9.21.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-networking/recipes-connectivity/openconnect/openconnect_9.21.bb b/meta-networking/recipes-connectivity/openconnect/openconnect_9.21.bb
index 2f7668c6e4..3128c05139 100644
--- a/meta-networking/recipes-connectivity/openconnect/openconnect_9.21.bb
+++ b/meta-networking/recipes-connectivity/openconnect/openconnect_9.21.bb
@@ -3,7 +3,7 @@ LICENSE = "LGPL-2.1-only"
 LIC_FILES_CHKSUM = "file://COPYING.LGPL;md5=4fbd65380cdd255951079008b364516c"
 
 SRC_URI = " \
-    git://git.infradead.org/users/dwmw2/openconnect.git;branch=master \
+    git://gitlab.com/openconnect/openconnect.git;protocol=https;branch=master \
 "
 SRCREV = "8b702bf2dbaf11302ed98629214b1df5d50a12aa"
 

-- 
2.51.0


