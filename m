Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2331.1797991267400244734
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 18:01:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=czHEnURc;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 296DA4016A;
	Wed, 23 Dec 2026 02:01:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797991267;
	b=sTHHX4QikN5w/74qQsqhzB7ptpyfopZKBU6QaqhbaNiP2GZ9y7v1nnJpPsgjHOShPGh7
	 38wxwT8a8ulwK+t2tbKRP7EbQZ4SletyH+E7hqGnJupUyypNJX8LaH/4vnX2DUinPTYpY
	 lxpPc32IbO1sPa2A4Ulvw+Vb21InUvsTOaKKPkjnQT0v1OCk2luymm7fGPQKlNkQ3JsUn
	 TdsF5NZRip7DohhuOyGWyW8kgtW28wrWCTpodq0R6WjYla8+GSOdHIQQXCzaoqInFjWdI
	 szvfhDOZ8W8H0HmXxQDTq/7ULX0ps5FJvoxTCt/QsUe8+bP1ZzrDMXjkougxlEanw0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797991267;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VOUAmQoRreJMQCJq2uf/PzHIAvoE+EMGDBaxGZ7SK6A=;
	b=jb49zlD4fJjUURq+S/9amoKps6C78efY60Uz3vz6oXoinJNbDXCxDvj8HJiNaLPmSO6h
	 SSklwziVAGTwEb226wgtLvi+swISR6uK0Z6jWOZyLYnOYGvNyBpWe7sZMPdMHIXn07tQW
	 PDFxKWDo6cUTeoQSviQVC3gqmdBwCa4tOMS14LJN2XFLNRSy3Kf8d2qRgFRCZEelPhjXW
	 r87zCoZyCeBrzUBZ1rxdC5VemM21G1JeHt/PPUWwEkAU91te7+OydluvgkQlG1wgc4H4v
	 uu/BAw8a+IkrjPa/Fd2whnK0YQk10+8lTVJcro1RiV2fhbWQ6W2cdjOPu/otPBkqMzg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5ECFB1F000DE;
	Wed, 23 Dec 2026 02:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991267;
	bh=VOUAmQoRreJMQCJq2uf/PzHIAvoE+EMGDBaxGZ7SK6A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=czHEnURcBt+DX0rZwnPxIILgvVNMm1HJOSm9Ondd0I3Vx1z05hFxhIQn6wfNDVsLY
	 4kf6i/rDmL5Mcxt8S5maKv8XOJYz8B+wU9tkNfqwS3zaJxo9rluneSVH7xnofpeSat
	 VOs1G9fvijuT6BNy2sLvB+IFlNLCyibiRRFcWyG+nDD6lIjpIYTo1t13D4IW5CPtYB
	 9MR40QoIeKcXtYKT81vWyFnCtL53VprhNr/I1g/kZkcZiFBgTZnuaz6P6ZCMdQPLlR
	 2rA11UqWKB9FVzkVY2KvJiMTCkJA246og0wGZwGfWj2cXRpFnUXzkMdFic5klAAOzP
	 SvnZcFx4Vuhdg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E455956CE9;
	Wed, 23 Dec 2026 02:01:04 +0000 (UTC)
From: "Thomas Roos via B4 Relay" <thomas@roosesweb.de>
Date: Wed, 23 Dec 2026 03:01:09 +0100
Subject: [meta-python][PATCH v2 07/11] python3-pyrate-limiter: add recipe
MIME-Version: 1.0
Message-Id: <20261223-to-meta-python-v2-7-e9ce0caf087a@roosesweb.de>
References: <20261223-to-meta-python-v2-0-e9ce0caf087a@roosesweb.de>
In-Reply-To: <20261223-to-meta-python-v2-0-e9ce0caf087a@roosesweb.de>
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>, Khem Raj <raj.khem@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797991262; l=2287;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=1j2yqfNQfudKRWebCeqIBAbGtzzRS9ItuxIxIlyMxgE=;
 b=olamfqHkykDyuO6ZD9pW711/0Im1JLcLe1ioOMdv4fhE3Dn47Xiq978f8kCLwd2wr9mg5L6fC
 QAnCKBmqsOjC/cp6f732S+WpdK1Ty/6oujE3VkhdOv4TQyO2GruN1SJ
X-Developer-Key: i=thomas@roosesweb.de; a=ed25519;
 pk=GZwKL/Qvq2KBmk/P/CZ47Z5bSM9Exb7p633PoRhVb8E=
X-Endpoint-Received: by B4 Relay for thomas@roosesweb.de/20261222 with
 auth_id=1967
X-Original-From: Thomas Roos <thomas@roosesweb.de>
Reply-To: thomas@roosesweb.de
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 08:42:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134960

From: Thomas Roos <thomas@roosesweb.de>

Rate limiter library, used by python-roborock.

AI-Generated: Claude Code
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 .../include/ptest-packagelists-meta-python.inc     |  1 +
 .../python/python3-pyrate-limiter_4.5.1.bb         | 34 ++++++++++++++++++++++
 2 files changed, 35 insertions(+)

diff --git a/meta-python/conf/include/ptest-packagelists-meta-python.inc b/meta-python/conf/include/ptest-packagelists-meta-python.inc
index 30ddfa4908..8bd6fd0f67 100644
--- a/meta-python/conf/include/ptest-packagelists-meta-python.inc
+++ b/meta-python/conf/include/ptest-packagelists-meta-python.inc
@@ -77,6 +77,7 @@ PTESTS_FAST_META_PYTHON = "\
     python3-pydantic \
     python3-pydantic-core \
     python3-pylint \
+    python3-pyrate-limiter \
     python3-python-dotenv \
     python3-python-multipart \
     python3-ptyprocess \
diff --git a/meta-python/recipes-devtools/python/python3-pyrate-limiter_4.5.1.bb b/meta-python/recipes-devtools/python/python3-pyrate-limiter_4.5.1.bb
new file mode 100644
index 0000000000..9fcbeac973
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-pyrate-limiter_4.5.1.bb
@@ -0,0 +1,34 @@
+SUMMARY = "Rate limiter using the leaky bucket algorithm"
+DESCRIPTION = "PyrateLimiter limits the rate of function calls and requests with the leaky bucket algorithm. It keeps its state in memory, SQLite, Redis or PostgreSQL."
+HOMEPAGE = "https://github.com/vutran1710/PyrateLimiter"
+LICENSE = "MIT"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=70f2270b882e7ad0d2faf8c30a4fab4f"
+
+SRC_URI[sha256sum] = "7f03c6a9235b00a4ba3c7b1e8cb6b23fbacc9d40b09f326220917a12ef22cc09"
+
+PYPI_PACKAGE = "pyrate_limiter"
+
+inherit pypi python_hatchling ptest-python-pytest
+
+DEPENDS += "python3-uv-dynamic-versioning-native"
+
+RDEPENDS:${PN} += "\
+    python3-asyncio \
+    python3-logging \
+    python3-multiprocessing \
+    python3-sqlite3 \
+"
+
+RDEPENDS:${PN}-ptest += "\
+    python3-aiohttp \
+    python3-filelock \
+    python3-httpx \
+    python3-httpx2 \
+    python3-pytest-asyncio \
+    python3-requests \
+"
+
+# The pytest configuration lives in pyproject.toml.
+do_install_ptest:append() {
+    install -m 0644 ${S}/pyproject.toml ${D}${PTEST_PATH}/
+}

-- 
2.56.1


