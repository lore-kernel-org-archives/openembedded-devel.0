Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.252.1797958865676770384
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 09:01:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=Kh0SyYEa;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 41E3B62315;
	Tue, 22 Dec 2026 16:54:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797958474;
	b=aJDpOvn/5F1AD2t94zreqkl0OcPTirO718o/QZEaGZdt0k78jrXVSzTM8Vl6RbhGTJhU
	 Wmowa8qQ5BI2XYSzxsSet3XfJdjbk9zEYc4xVfdgvgg9ivgAvt7o5I8r+buumIkUsrud/
	 5ScX6V33eCoyoVOb0UC8uGiKpZKNPck5TXFoJW8ap94nLSovF3lgcWIxsPLiDQMUf8Z9K
	 6V0/adVNkYnt44yXe/WRpTrlJKZcNSxJg2fO8oRgTJi9TdOeeU2jQAn7sT4qdsK01qJXb
	 I4V5072t/ATjKcSUxSgUq3aXEcYIrOZ2MoGN4UOsVkCRo9/cBozLEaVatoxScr2PLtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797958474;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dghQTlJD3RR1cSQPpkCFrThVW2XwfTpxm25gCUMqPvc=;
	b=20dTK9w1ioJy2pBHute9Vp56kyW9cuEC++zcEJRZet2Z+40WwwoAuUKeWmGlkMPiikVc
	 za2DK7ImdLmgVQfBH3kg5kqcuXU/V8aInOXDocFdQo6WlZS2bPsj/lys2lg9zs5XFUH/a
	 P21PJTJ93hFf8UmEWzsQl4PLWFuiaXj3MMxkpwLJj/AEJOvFpwcUEPm9XmAmll8kc/Gf7
	 /fbMPPVZZOcvGHDaQcR66ayVaSbIbt+zKt4shIX2UXAvLOPkKpo8bE/mu9EtTazBB07Wl
	 ophovyXVKLM9WBzkR1AElOA2kLjVemuMGmxf7iUxECbhDL+szOxpiKoEc72rob0d4uQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E8C241F000DE;
	Tue, 22 Dec 2026 16:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958473;
	bh=dghQTlJD3RR1cSQPpkCFrThVW2XwfTpxm25gCUMqPvc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Kh0SyYEaYBus5GOZ2BSbJ4+WweUeWLEvewldJcKYt8ZtgXl/RLeup+C6uIGpzbgqB
	 dLMcHQgPDpKkJWyIHSWzCrV6JFpz/AdJBIY9Lh1C54ezd2c/T7LcK/v14AHOfolmqx
	 QBo4MWbjKvFeLHH4BPsdxfLdap4kZNW+4bn7Lbisg580heRJX2MJun5nL0zGPKBPw8
	 pcw39ENJtOgLROvDTLU2VZnXLKJ84af0V634wQ4HnEMnhnj+/AOznhreN0oKOgst/o
	 SXr8g2+x3oiKFv8FjHmiwjmOxP6RjKefoYbeCpuigaxGWo3FYI90cVMRNAuK2xWnxo
	 jGSmEYA8oLqng==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 793935699A;
	Tue, 22 Dec 2026 16:54:32 +0000 (UTC)
From: Thomas Roos via B4 Relay <devnull+thomas.roosesweb.de@kernel.org>
Date: Tue, 22 Dec 2026 17:54:35 +0100
Subject: [meta-python][PATCH 06/12] python3-dpkt: add recipe
MIME-Version: 1.0
Message-Id: <20261222-to-meta-python-v1-6-c8dba9241292@roosesweb.de>
References: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
In-Reply-To: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797958469; l=1069;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=WuKUwkSYeZkSZFa9qfA21TMiKzmepExZUJwJlkh56mk=;
 b=tLHLC0BtDVmU5MKFQZGpucILum3KI+/E4jJTFs8C87NHBdC2e/LQwfXyfEbbdrFVwpQpDDytL
 ol0i3gehfNQCp9KOlltrr8Gu6GOrbDdupLUK+5t3C3X5AIGEhnuY/Tb
X-Developer-Key: i=thomas@roosesweb.de; a=ed25519;
 pk=GZwKL/Qvq2KBmk/P/CZ47Z5bSM9Exb7p633PoRhVb8E=
X-Endpoint-Received: by B4 Relay for thomas@roosesweb.de/20261222 with
 auth_id=1967
X-Original-From: Thomas Roos <thomas@roosesweb.de>
Reply-To: thomas@roosesweb.de
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 17:12:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134880

From: Thomas Roos <thomas@roosesweb.de>

Packet creation and parsing library, used by aiortsp.

AI-Generated: Claude Code
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 meta-python/recipes-devtools/python/python3-dpkt_1.9.8.bb | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/meta-python/recipes-devtools/python/python3-dpkt_1.9.8.bb b/meta-python/recipes-devtools/python/python3-dpkt_1.9.8.bb
new file mode 100644
index 0000000000..bb234d676f
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-dpkt_1.9.8.bb
@@ -0,0 +1,14 @@
+SUMMARY = "Fast and simple packet creation and parsing"
+DESCRIPTION = "dpkt creates and parses packets and has definitions for the basic TCP/IP protocols."
+HOMEPAGE = "https://github.com/kbandla/dpkt"
+LICENSE = "BSD-3-Clause"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=331b9d636187a21a45111966949ad115"
+
+SRC_URI[sha256sum] = "43f8686e455da5052835fd1eda2689d51de3670aac9799b1b00cfd203927ee45"
+
+inherit pypi setuptools3
+
+RDEPENDS:${PN} += "\
+    python3-compression \
+    python3-netclient \
+"

-- 
2.56.1


