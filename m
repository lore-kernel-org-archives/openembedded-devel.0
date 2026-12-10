Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16034.1796888954748973967
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 23:49:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=fIAgWMqU;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1F89560D3A;
	Thu, 10 Dec 2026 07:49:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796888953;
	b=syByhJGx5U+YfT0bkHadVfdPfbkADjeMZSvFbOSqEzKMPkrxEGC+aHoq/gq5w6nSn1Tj
	 WBnJqfj4bj2MGbbBeOtOc4sYNH34//1+2ffiTKb9yfQ+f0f5UQIMWwHHAzKPjGg7DdbMH
	 oP3A4Tj53NhM2MEh2HAZoFKui7IK74OU0v0+/toLUeluplL1+8AFFXGOCQUSX7l7y8Lol
	 nZDViQk5GDda1tbwTiostnFZyuUW05n1Y4Rp4Cngwp8fre2a0yvGhS9remULPIOoAKw+A
	 +Ogwhhzar1JE6TxOKnvLYWZImkxDhja9j9dY+qp423OXOtP1Fyk52MdbnTxz7L4GtZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796888953;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WrwKTgeKAUmhSZgnvQjFZJSNzM260qX1gaD0gY5q+H8=;
	b=yEqme/1ddBvi2cCQdzos85WBEHf97JRPtPKEeOJEIaHxOrDntq/WEVv90N0ulMt99+bn
	 p5Z25m3BKIoAitQxj+7921B/iJax00FikWQsEVei+rfhumOxtbHs9fxChYUt4Z+09cGwh
	 7BpE/diSLz4zgo3UeQagT5b7pO4fzVLJQOkBHCpuvSU95mDBosT1tbufnkZJVp9aFptFI
	 +vhhMMn9TMiqnwAKDJBknvTuZKHzLIy0A8/uhvd8/5ZXgYI5y1UIrgUQf4iHIDGe8KJuL
	 ct5wPqkdbdRGFqxk+CL5VXyu1HGtCS02zVGNYckD6ohJYbND1HWV15d9AxK44m9Y5Ow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D6B991F00A06;
	Thu, 10 Dec 2026 07:49:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888953;
	bh=WrwKTgeKAUmhSZgnvQjFZJSNzM260qX1gaD0gY5q+H8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fIAgWMqUkWAQeU56/OMVk/9WIDlZOWmwJKZCr4hr7xF8CAvugzIQePO2iYXsJpne/
	 wLm07hpOYlYQV0rlcglIARlkkQfKIFQP6AtkWrm/LtPGEbvORMu+eytfeF6FMF6/oa
	 BfBTLaUJvK20/9pMOrw9FCgRSt12OKyKecb3MkuKpHA0CVbO7BKHYjzPr10Ml4klho
	 enyG6HLOnRXMG8obNBVq1drupXvWSsh2Cc23DL/HyR+z9+dmSpOBJKVr3v9I2X5UFp
	 TtlcVMeUVXkqudg/FcEyc01FNPTVQ5zR6G4zSdv/cBh8H1Op2bDYRw/LeaoV0XfnuS
	 CYFQnGFH/vIbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6108351E7C;
	Thu, 10 Dec 2026 07:49:12 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 07:49:04 +0000
Subject: [meta-oe][PATCH 3/3] asyncmqtt: drop duplicate protocol from
 SRC_URI
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-srcuri_changes-v1-3-3cb1fb2c740d@ericsson.com>
References: <20261210-srcuri_changes-v1-0-3cb1fb2c740d@ericsson.com>
In-Reply-To: <20261210-srcuri_changes-v1-0-3cb1fb2c740d@ericsson.com>
To: openembedded-devel@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796888950; l=1037;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=QgouwdFKBDXKhqyEMSYu4y7TV1ieC5sYSfhIYAUx7lI=;
 b=Ig9dA9mOjGLBzcXiSWRu7fU04/lsy18TRd9NM6sE/O6yUdALYChkVnzFCHWx9zm3BgR+ubg1U
 QKkaGLg2Dt+BtFw8H2nFxeOOIiVkhbmBfmFMpsYkP22atRmD/tFoxHw
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 07:49:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134297

From: Daniel Turull <daniel.turull@ericsson.com>

The URL had protocol=http followed by protocol=https. The last one
wins, so remove the stale protocol=http.

AI-Generated: Uses Kiro
Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 meta-oe/recipes-connectivity/asyncmqtt/asyncmqtt_10.3.1.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-connectivity/asyncmqtt/asyncmqtt_10.3.1.bb b/meta-oe/recipes-connectivity/asyncmqtt/asyncmqtt_10.3.1.bb
index ffa559e39e..47edab8aed 100644
--- a/meta-oe/recipes-connectivity/asyncmqtt/asyncmqtt_10.3.1.bb
+++ b/meta-oe/recipes-connectivity/asyncmqtt/asyncmqtt_10.3.1.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=e4224ccaecb14d942c71d31bef20d78c"
 
 CVE_PRODUCT = "async_mqtt"
 
-SRC_URI = "git://github.com/redboltz/async_mqtt;protocol=http;branch=main;protocol=https;tag=${PV}"
+SRC_URI = "git://github.com/redboltz/async_mqtt;protocol=https;branch=main;tag=${PV}"
 SRCREV = "0adc511b85358397d8ebb27c10f1ab62da3e3e05"
 
 DEPENDS = "openssl boost"

-- 
2.43.0


