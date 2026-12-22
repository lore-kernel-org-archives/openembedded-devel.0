Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.233.1797958839456402873
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 09:00:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=NYS6H7gh;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9119C402D9;
	Tue, 22 Dec 2026 16:54:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797958472;
	b=FF7o67K9rjSWYMXHNAXSbiXlT02uoeHOtXVek9HSd9CCGEo/e3xnmB4HNv5XOzluqCJK
	 ZwgrEG1APgfQxuowAEzbhj7qYW4G1lyw6b5tRefs3L6v2sUKicr9fVJielCDdHNC5OuPX
	 19uGDGF5UJIjcdsQUtJr3mHky8Y1UwImlYPuL+9eBDlUJABtqpnUq+uvJ6GKswE7+eJzt
	 Zxw1XAWe6fO7T3seMJZMGI38/6axmx2Npl+WOd9+4xmTrcXHPkWXA8VRqzgtS6HzYEwyC
	 o7E3ZdIUpZinvECXtEmQ+bhMBtoob/aoRCDmw0WdBTueoN54Ot8nY49t/j55zPGkMRw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797958472;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hOw7zwwhQCk4t+f25ahZ5r2v7t8aBGonNlfdPHEC6Qs=;
	b=eWRKIPTrquZKrfCEXbjDKLPsbvlmRcHx8vHX5/fSlLEkRW7tsIvSxYVbkKbb0I8U+E/I
	 g9DPZCUQJ36TqWXQJ1tnncZK6uvnMbOcujEWZO/NwUFDyvJHr1XN2QC6Ky11svAL4muL9
	 o21OTWYf9LeEm2a/T76M+xUl2AzfByP8slgErQjE/RpaHmmWyb3sfFYXX95jKCUGy5PaS
	 2sDuMB6yS9Td3ClYAB2sCGPEyZMLKwbeQkDSH25nHSNiHGzyoP4Wt7XmCztyNr7YODR70
	 wUOrftGfg7JOC9k9GpxlcVNU+MWCLLpVWEThe6YSDXgHbVM8QUaaqA0A4YXTa85ySdQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 03BF81F000DB;
	Tue, 22 Dec 2026 16:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958472;
	bh=hOw7zwwhQCk4t+f25ahZ5r2v7t8aBGonNlfdPHEC6Qs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NYS6H7gh8zVWGxG1syxpFMYVkzzv3YxUi5NUuHZJ1JeXnBwLBzS7NLS4aHXBaNPfw
	 uVOq/ApIwhB9gfsMe7CMWqc4TBRVf29XjA+Y+1dQvyt2c7uru5aBvguGwSmAzFh7cU
	 4NyBHrMNsJwwYqg55fonP9kUWNbkA8kp/Avwni9PVv7NLcZA7l820UgrZpF74U2aBL
	 RHpOsmw0KEyhCKg2Rh5/qd2Cpg4Qx0/C8h2ID8V3CRaMPaGRYiWwwUFbrWc/c0c00F
	 ZjO6i1d/B0JZwRivfsPt9x4hTCYMsZas0DswkG95rDJ4t+Q+1rKSrpKDWWhuVJalKP
	 TvubebDHRQGbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 83B6356979;
	Tue, 22 Dec 2026 16:54:31 +0000 (UTC)
From: Thomas Roos via B4 Relay <devnull+thomas.roosesweb.de@kernel.org>
Date: Tue, 22 Dec 2026 17:54:31 +0100
Subject: [meta-python][PATCH 02/12] python3-pycryptodomex: add recipe
MIME-Version: 1.0
Message-Id: <20261222-to-meta-python-v1-2-c8dba9241292@roosesweb.de>
References: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
In-Reply-To: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797958469; l=1751;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=7Mq9cRQqS5TFM2k1xUe+MBOfFtrupRc3K/6mhr0Yvr8=;
 b=BAp9+LaUbaNfzRt8IiVK6OmviMDGIarUK3amzMHZkwzSVtnGukkuUisJoex6mrqlroq6ji8EL
 tWj9IHlsqEZBMRHUugptajgV+Wd6OP6y+nUTGZShk7lWpi1ogumK2UD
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134869

From: Thomas Roos <thomas@roosesweb.de>

openembedded-core dropped the recipe with the upgrade of pycryptodome to 4.
reolink-aio and other packages still import the Cryptodome namespace.

AI-Generated: Claude Code
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 .../python/python3-pycryptodomex_3.24.2.bb         | 32 ++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/meta-python/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb b/meta-python/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb
new file mode 100644
index 0000000000..782dc47887
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb
@@ -0,0 +1,32 @@
+SUMMARY = "Cryptographic library for Python (Cryptodome namespace)"
+DESCRIPTION = "PyCryptodomex is PyCryptodome installed under the Cryptodome \
+package name, independent of the old PyCrypto library. PyCryptodome 4.x \
+is only released as pycryptodome (Crypto namespace); the 3.x branch of \
+pycryptodomex still gets security fixes, and packages such as reolink-aio \
+import Cryptodome."
+HOMEPAGE = "https://www.pycryptodome.org"
+LICENSE = "BSD-2-Clause AND Unlicense"
+LIC_FILES_CHKSUM = "file://LICENSE.rst;md5=29242a70410a4eeff488a28164e7ab93"
+
+SRC_URI[sha256sum] = "e4dbc29e2575365d15e272f769329106277649aea081e2119cf43d66950f8f8f"
+
+inherit pypi python_setuptools_build_meta
+
+CVE_PRODUCT = "pycryptodome:pycryptodome pycryptodome:pycryptodomex"
+
+RDEPENDS:${PN} += "\
+    python3-cffi \
+    python3-ctypes \
+"
+
+PACKAGES =+ "${PN}-tests"
+
+FILES:${PN}-tests = " \
+    ${PYTHON_SITEPACKAGES_DIR}/Cryptodome/SelfTest/ \
+"
+
+RDEPENDS:${PN}-tests += "\
+    python3-unittest \
+"
+
+BBCLASSEXTEND = "native nativesdk"

-- 
2.56.1


