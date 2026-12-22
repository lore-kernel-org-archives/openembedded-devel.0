Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.258.1797958864838679205
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 09:01:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=VofuEUDL;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4495C62364;
	Tue, 22 Dec 2026 16:54:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797958475;
	b=AIrzY1AzBJEW3FR4Wi0kOMZ17W7N8DLMm68/s3uGG5esbpCPW3/1S4Em4j94x+hxYxhs
	 pgqbrlfPUqZrO9+v3CPgZ4mPR4CaNyfq+F1JqjC+h0TqPHjHFPDQSztRRiUUua3aSjO8j
	 x0a3+19yiICoKjpPRXwR8UAi/SkthG/9/j/4D4hHi5QjOrVoeuHD0vNclJHnCv6mhS7+W
	 z96FxTnjrhBp/Z8NMPdg+sR3LiZqxgrI4toUvtzF+Kp6LKkhnkd/dbRXPqp2FkxZY/mbr
	 XHchNL5wQIl6ew5c2+CwCHFFqvybOPrq8+3cfcHGZBH7lSk1tsYc0DwZ3YZsCtqVusA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797958475;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=C1V+GPSMkgiaU+44Njmy4gJt6yfGkJayZ1ZA03Okq5Q=;
	b=RB44FSJQ4rErn9CqoPlQz/ZNgbWzdPide0h3HDHfYEWafBmI9zX3fRpnQpyAGVnkKSN8
	 3j7P5g88CL4lGcoSZkTqn+/2w8//M/6hnfjS/A8tOqNWfRtFLYWId4NGmsV6Hp9ehB0yB
	 JNELVNq53RMyv/NWlybUmrdSdbIjjO5KPfBX95MibkgkiTNeL2Vpj5Drev2vCwNaTe7dO
	 fkpA8O8sUVrO7k8TtYbNIXrGkHqqa5enBxKxrlKHTV/lWwjQIw46CMNrebx9bXtcUMDU+
	 SrUQGqtmSuoYUXWfe0dgz6LMK84O1p67JZ9K9SIe/h8XbH8VuB98FCCQFcgSqFIZtcA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 739561F000DC;
	Tue, 22 Dec 2026 16:54:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958474;
	bh=C1V+GPSMkgiaU+44Njmy4gJt6yfGkJayZ1ZA03Okq5Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VofuEUDLvv7YapM23BbX2eCr7H1rViceeTCibInncpzBzUDKQVIruezt5PUesWU0g
	 tmI8E2ZYmkUj7++YjthTHqwXl2BY7vrnjrdduDuSKqjh3ojyIDNd+DqyRPYj5M30zV
	 Xug13PC8VTjLPQ35rBpHqMCt2T6kxq5KYdpnPH6IQ6MKLIqCzLVDKdXZxmhkv5rcnW
	 29b8iU95ijRtJhRjMHZiIfIXqJH2bx1MtBiBiE3B8YWM7PJxpp8vzA504RjVXyL3Kb
	 DH7Zz5rUiswB8ivbxMMYmdg47zZ31QGqrjDzTpsCgDv1altPbTa7QJK3VszaXjkurP
	 2pLpXJ+Hf9YFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EF728569AF;
	Tue, 22 Dec 2026 16:54:33 +0000 (UTC)
From: Thomas Roos via B4 Relay <devnull+thomas.roosesweb.de@kernel.org>
Date: Tue, 22 Dec 2026 17:54:41 +0100
Subject: [meta-python][PATCH 12/12] python3-asyncpg: add recipe
MIME-Version: 1.0
Message-Id: <20261222-to-meta-python-v1-12-c8dba9241292@roosesweb.de>
References: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
In-Reply-To: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797958469; l=1207;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=3kRLz6moaWQaLjOQzgtYEiLFm+BdfCvSrqqAFtYvweQ=;
 b=dvHA75f+qEm1YQ7li5yilf3AolpNmRWbzmD7ozQMwTogoLaPbny2++3pk2RUmaTwaAwDwZcyb
 hYzbXo6wkN5CkbPqYhcB0uZUwM8QM1i2qn5huf+H3Fg0NcGJz5J5P42
X-Developer-Key: i=thomas@roosesweb.de; a=ed25519;
 pk=GZwKL/Qvq2KBmk/P/CZ47Z5bSM9Exb7p633PoRhVb8E=
X-Endpoint-Received: by B4 Relay for thomas@roosesweb.de/20261222 with
 auth_id=1967
X-Original-From: Thomas Roos <thomas@roosesweb.de>
Reply-To: thomas@roosesweb.de
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 17:12:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134876

From: Thomas Roos <thomas@roosesweb.de>

PostgreSQL driver for asyncio, used by knx-telegram-store.

AI-Generated: Claude Code
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 .../recipes-devtools/python/python3-asyncpg_0.32.0.bb  | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/meta-python/recipes-devtools/python/python3-asyncpg_0.32.0.bb b/meta-python/recipes-devtools/python/python3-asyncpg_0.32.0.bb
new file mode 100644
index 0000000000..178249c882
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-asyncpg_0.32.0.bb
@@ -0,0 +1,18 @@
+SUMMARY = "Asyncio PostgreSQL driver"
+DESCRIPTION = "asyncpg is a PostgreSQL client library for asyncio. It implements the binary protocol of the server directly."
+HOMEPAGE = "https://github.com/MagicStack/asyncpg"
+LICENSE = "Apache-2.0"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=813b34b25fe7db380a4467c87e5728c9"
+
+SRC_URI[sha256sum] = "45e64e56714d888330b884aad1dfb363d0bf43fb343e3d1a8968525f3bade478"
+
+DEPENDS += "python3-packaging-native"
+
+inherit pypi python_setuptools_build_meta cython
+
+RDEPENDS:${PN} += "\
+    python3-asyncio \
+    python3-json \
+    python3-logging \
+    python3-netclient \
+"

-- 
2.56.1


