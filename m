Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.246.1797958839456112283
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 09:00:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=Y6/zso2+;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 431C543842;
	Tue, 22 Dec 2026 16:54:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797958474;
	b=UOk67J/fZjeZItOG1Vd/fUUpmXw6QBqBZcSSpMXk8x0t4X1Rd3VvgFyNUstZ13ZEDCJC
	 jS9y+vBomk9XtRxAc9cBDBsuo0a2eAQskdLK+p0PhA1iezpRDWrYxvpAR5zBLn8xZ3QkV
	 2QebtAkJdwjddw/YsT8w+qQ8yWRSEXO2NlwqO24Z1vne67r4vBuDPUIBcJvZnespTt7R2
	 tqb1mXeR8aw1TFJBQdf0UBEnG9tpJ045x/CrwgCLP+l2DTcFaiOhfpQ0m1zBSe4tmCFBH
	 3QvBBe7ZN7UZxzBi2VPLQn8/1k4DiuMevZHvgpePHEkKECSZPEO4WbHvkCXfkuX5+qw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797958474;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jiNK37urf5vvrhQjFOfyQQe9FpAMoz3Dg2Y61DD6WRw=;
	b=2D3zxwseRUIr4m2onFypk4qgHOuypHbwB5OJ8F8Rc64jkyIYLXIhXekn7JYKKUOL6UGu
	 5FkxkCyD3m6WYjqqiOicPBfT8ieN8dz0mMWVOsnEdxuIRzSbesYLxidbccc2kF15Lulm8
	 3m+9uRQThq1/cTLKoNZa5GsOWeDSM2sZloBSk9yS2bLseHiAimnGyLXg0gFXqWRpZqIKX
	 92IiIPqxqasaIr2d+KyZaYz0qg1N1fR61fdrQdr0vbUoO1Q37HU9nbSPHWz+vTHN3JRfl
	 7wXHDeEpFg7V5HUAW4kMXubXlPmNaBJFbtvec0g1xWvF9MkVCaTFSHhUlbmjMG0FMrQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3031D1F000DC;
	Tue, 22 Dec 2026 16:54:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958474;
	bh=jiNK37urf5vvrhQjFOfyQQe9FpAMoz3Dg2Y61DD6WRw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Y6/zso2+6gwNtwcczgTlNSc6THDoar30e/TLr1ztGfnF3vv0E0185CnFgGA5CPX5J
	 hXUYmA7PI2qBQj5xoXDSWGZaQIX210Lb2Y95F9yHSfssVqlirQZ2InSOOJPyhSARBo
	 4hNVtgM8eln3Prqgz2WYYTVaQm2oZ5fr9drQUFtWstSBBsU2CJ7jiQnl+sWWTSZIKm
	 E1oYmRyAXIKiiVocqsmpHew/KF7powAGrFCsenLPfjBmNFgHqWQEnJGi/R6X0I8IZJ
	 Lp2+zvtm1xmXfJ5xnaMus7qGAMBozenqMDbu5mFUUmAlo7EeOzBbG9M1S+jnywKSMk
	 jRu619qXwNJUA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B34B95699D;
	Tue, 22 Dec 2026 16:54:32 +0000 (UTC)
From: Thomas Roos via B4 Relay <devnull+thomas.roosesweb.de@kernel.org>
Date: Tue, 22 Dec 2026 17:54:36 +0100
Subject: [meta-python][PATCH 07/12] python3-aiortsp: add recipe
MIME-Version: 1.0
Message-Id: <20261222-to-meta-python-v1-7-c8dba9241292@roosesweb.de>
References: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
In-Reply-To: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797958469; l=1869;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=1+Zhi7bBRuWbP8UMRjkR9gJuORyIZAo3F5jllkG4MOA=;
 b=h2eUyqGZ6pmdzBdTL1jc35LW+j2jfTTldAYDEsVv3lBbCU8lWzExC4piNynNjz/yD91oMxY+G
 W6cYdWuIAq9BJZFTqHtQn6ue4AywXWqwXhn8H2WiNXmhy7/HC4GA0G2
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134868

From: Thomas Roos <thomas@roosesweb.de>

Asyncio based RTSP library, used by reolink-aio.

AI-Generated: Claude Code
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 .../conf/include/ptest-packagelists-meta-python.inc   |  1 +
 .../recipes-devtools/python/python3-aiortsp_1.4.0.bb  | 19 +++++++++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/meta-python/conf/include/ptest-packagelists-meta-python.inc b/meta-python/conf/include/ptest-packagelists-meta-python.inc
index 3bca840e07..a82b2772ff 100644
--- a/meta-python/conf/include/ptest-packagelists-meta-python.inc
+++ b/meta-python/conf/include/ptest-packagelists-meta-python.inc
@@ -8,6 +8,7 @@
 # ptests which take less than ~30s each
 PTESTS_FAST_META_PYTHON = "\
     python3-a2wsgi \
+    python3-aiortsp \
     python3-appdirs \
     python3-ansicolors \
     python3-asgiref \
diff --git a/meta-python/recipes-devtools/python/python3-aiortsp_1.4.0.bb b/meta-python/recipes-devtools/python/python3-aiortsp_1.4.0.bb
new file mode 100644
index 0000000000..b940f63c8f
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-aiortsp_1.4.0.bb
@@ -0,0 +1,19 @@
+SUMMARY = "Asyncio-based RTSP library, useful to receive video streams"
+DESCRIPTION = "aiortsp is an RTSP client library on top of asyncio. It controls sessions and receives RTP streams, for example from network cameras."
+HOMEPAGE = "https://github.com/marss/aiortsp"
+LICENSE = "LGPL-3.0-only"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=3000208d539ec061b899bce1d9ce9404"
+
+SRC_URI[sha256sum] = "6c2ae08ba78fd9b939a281365fdc323896ae5453c3e2c3c1c3dd43efb120928e"
+
+inherit pypi setuptools3 ptest-python-pytest
+
+RDEPENDS:${PN} += "\
+    python3-asyncio \
+    python3-dpkt (>=1.9) \
+    python3-json \
+    python3-logging \
+    python3-netclient \
+"
+
+RDEPENDS:${PN}-ptest += "python3-pytest-asyncio"

-- 
2.56.1


