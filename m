Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.248.1797958864827757657
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 09:01:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=SGAx43JO;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 729AC62311;
	Tue, 22 Dec 2026 16:54:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797958473;
	b=LSO7IqqGwAtSxZXwYE56L0n/XLkShZCu0GZ95lxhO+JhpbWSC8qkQN1NmCfHgC6too6t
	 rcr/iBHqLAaPjb2VZyIkADVQ/MLCS+xXPhzMuc8q3qvWzOcCJRbjLlLIRbd3twl7kCtjZ
	 Wu7rP50hHqS7YXmQT7/LPDh+3QDvIsBbkfeKyFIxRf5RTYa88tfDbc5UdqJSMbgpljy6P
	 YKpXsFZM6OTRot472+EwerBEcU0jVCIlUbPMVAcmE7bh/xXPGh6DD6X4DLxzEccohMJ39
	 Lk8nlVy4eI8MIIo9w7aG2bB6ZDqkWk6hWtLsnUFasw4V1h32bJdevqTBAym5o0QV80g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797958473;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BBFq8HPBH8O93ppIph3Hljnjv9UFexrxxXRhJBIXCvY=;
	b=VM3gEJ/jsV/A6DpEFLg5Qsq7Pd98+eUo7nfYcXXoc9yr/GWKmzUYwTjcveYym2nVwbUl
	 jxqD/7WoqbjQc9DBeDkD8bIcnOUwqEvioPDH1f03igKNnZaXlIDmV7+y5XV/o1W9hcG3A
	 ZBKQ8y5Y37tnGeGqJLaSI5hXKY96Mq23AG2S6/5KpCn9bVcVuOLkdoQUt2jGB5ZWe/72F
	 cIYK3vGvhB69cstg0949HzM+6mGB5eUwNgFQjW66bQtcQBGmDIDMWyIlVWA/VjuVdvqOZ
	 JrKm5qbxiYQo8AirsoKof6m7DB2y7FSNVLA+E/CaCX813FuaRQSqkvLRo7OI4SYiMqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7752E1F000DD;
	Tue, 22 Dec 2026 16:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958473;
	bh=BBFq8HPBH8O93ppIph3Hljnjv9UFexrxxXRhJBIXCvY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SGAx43JOEeE2bnidqRSaS9GqutUs9BCIJnBYS/A7t8VMeEt5XAM2Fptkz3MZX5Fuz
	 +7U4m+kptE4Ovr/Y6i3z28+fOa4UukkUM2hi6ODY46IjU1zkmeJlIDSFIFi/JkKu4U
	 MD2uny5c72i9mHpr4xB9c2hfzpMEw25EqStqbii35w6AW1IV0alv3Iv2NEVT4oJf0I
	 svUdSRyJb6Lw9pbDFay+0KqwNb+dBOIH+oyNbOGswvpcWfXW+moztTcCGSmYbj6/jH
	 gVygCs2dcA8q+zOlOk89q/llHN/rO6rBlewaGWNZvZVK1/r1BzM8GesPq9d2DnS9w5
	 gPamRGc2afsbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 06CA756993;
	Tue, 22 Dec 2026 16:54:32 +0000 (UTC)
From: Thomas Roos via B4 Relay <devnull+thomas.roosesweb.de@kernel.org>
Date: Tue, 22 Dec 2026 17:54:33 +0100
Subject: [meta-python][PATCH 04/12] python3-meteorjson-orjson: add recipe
MIME-Version: 1.0
Message-Id: <20261222-to-meta-python-v1-4-c8dba9241292@roosesweb.de>
References: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
In-Reply-To: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797958469; l=1311;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=gOgY6sKZsfDJU3DHeVPWbgx7m3UxZUqeGcMihu9mD8c=;
 b=kB4TDkYvVpMI3qPAPcQax4D9lbWxto4zEykOu+mxgwxYnr6amBYRtgJNvs+61Bx31kdBrVtF5
 p/jvC9WgDQnBZ4FImjFMjNueDLFW4A45ElflNd2o7ujkdrMtj1yEKz1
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134875

From: Thomas Roos <thomas@roosesweb.de>

Provides the orjson module on top of meteorjson.

AI-Generated: Claude Code
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 .../python/python3-meteorjson-orjson_0.1.0.bb           | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/meta-python/recipes-devtools/python/python3-meteorjson-orjson_0.1.0.bb b/meta-python/recipes-devtools/python/python3-meteorjson-orjson_0.1.0.bb
new file mode 100644
index 0000000000..22c9379a58
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-meteorjson-orjson_0.1.0.bb
@@ -0,0 +1,17 @@
+SUMMARY = "Makes 'import orjson' use meteorjson"
+DESCRIPTION = "Installs a startup (.pth) hook that redirects every import \
+of orjson to meteorjson, the patched fork of orjson, including the \
+imports inside other packages."
+HOMEPAGE = "https://pypi.org/project/meteorjson-orjson/"
+LICENSE = "MPL-2.0"
+LIC_FILES_CHKSUM = "file://_meteorjson_orjson/__init__.py;beginline=1;endline=1;md5=dac675beff0095248c84229fa957e7cd"
+
+SRC_URI[sha256sum] = "b43973a9496bf1c36de33bd3a065e1031f2fc6e3c6779024d774e8c3ba02a652"
+
+PYPI_PACKAGE = "meteorjson_orjson"
+
+inherit pypi python_uv_build
+
+FILES:${PN} += "${PYTHON_SITEPACKAGES_DIR}/meteorjson_orjson_startup.*"
+
+RDEPENDS:${PN} += "python3-meteorjson"

-- 
2.56.1


