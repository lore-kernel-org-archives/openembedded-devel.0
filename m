Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.257.1797958864815145755
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 09:01:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=M7fA6m6E;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A02626232E;
	Tue, 22 Dec 2026 16:54:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797958474;
	b=tetB9SgiCSlak+qCZoHAubxhHfqizmED3yw2J/yCpw2J3SB8/5oWV9dABrAN3FBHM8N0
	 C8HQlVFEFLOwBdfe5xnFs7acxHdSSpk7QIcTgRYTP9DGPTJFUqm99Fz3ZSbL/zFkNpfxF
	 K2Uoywy51UmvDPrAywhdMpvuHvmtryT7qnCk+CiTpQ6djm4S2GYPytCo0h1vNP9MciUsO
	 jifgniRa0I7DGHU8YFjEqYunGjMv9W4EnfU9ETTu7cy0TMlpbgOjuwbmBogBZKzS57T+g
	 /QPdWfpTxKJ9IOicoK6nZYK+GjjQSgENUf2Tbd0IyJcCMt8lDDC/o1o2jWcovzfdVFg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797958474;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IqjVNzw/o3JbKMz18xJ9RsbZpK+5idJcnHz1qQ2a+mw=;
	b=RmkQyQBZkATxk2BP60sCuf+HJNboLj6sRTu6XvZDSdYAfVYd1usfrW2Bwwg7rbPkDiYU
	 xg/a304XAa+Gch0NEVf9Q0Ua/GWKXW/nDnVGUnBBO3fMBMMidn9oAqs9KOG7VEf7COjYq
	 C/226emDzEO4GWvVsRjTru24FeG2CdOm/KEOyHP/aSvQLzom63ApRv8iThlwpppEhXGyD
	 mgs7hC6JUzPe0mMGK9jlKYtMGVhYXN63xcL6iS69tYiJjitbQEB2Xf9WG5tl0c8LGci1e
	 q5+hqva7u725wT6nBUQOkEC82fi+mEjYpa+jm2hJo//Cgx+2YiegPKkoFwelMjP/qNw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 70E111F000E7;
	Tue, 22 Dec 2026 16:54:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958474;
	bh=IqjVNzw/o3JbKMz18xJ9RsbZpK+5idJcnHz1qQ2a+mw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=M7fA6m6EpSpA2o5soG4GO8sjUelb5GdezukZy5hhDXaTCAv4/r+P70aMZ7Vi6bDVl
	 C18DthP7fXI0pPY0KmzgEapfLV6P1w4/AEWGURqqxdfdK/iraYt0eYIRxuRhXMr+RR
	 U6IRU2o8Gcilemlu+fexhDJurpYLuF5SWsIpjEDSOaJRzWQY+cl5iD3NrdpPN7oPTU
	 YINc8bw7EswDWSZoNsP/E9F+kMW7Ohxpr7afgs5YW1HrHZtk3ZleGMDzrxx30B7P77
	 hTqEb6EJvbdy44DU5aRsTFLIku/DIkBVdVBsUYAVrAKKf3hobEOiQtZ9cLN2F8BXbu
	 0gjqTWA038tig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EFD9D569A0;
	Tue, 22 Dec 2026 16:54:32 +0000 (UTC)
From: Thomas Roos via B4 Relay <devnull+thomas.roosesweb.de@kernel.org>
Date: Tue, 22 Dec 2026 17:54:37 +0100
Subject: [meta-python][PATCH 08/12] python3-pyrate-limiter: add recipe
MIME-Version: 1.0
Message-Id: <20261222-to-meta-python-v1-8-c8dba9241292@roosesweb.de>
References: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
In-Reply-To: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797958469; l=2287;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=G/U9042hdiuIHnNVDm1iJT+keT53NLYEQO8qBzh2U3g=;
 b=/PVD0q3fb9iBaB3qZvS7xUITMCshysPtIx9axuwSVZ4zbLNj2oaJjFP7cZM5fppf1sf9X7U5l
 1TijxiVt3+PCNWi5dlZB3mLNf1kOPXonVjOWz83wJo0J7coxB3QU4o5
X-Developer-Key: i=thomas@roosesweb.de; a=ed25519;
 pk=GZwKL/Qvq2KBmk/P/CZ47Z5bSM9Exb7p633PoRhVb8E=
X-Endpoint-Received: by B4 Relay for thomas@roosesweb.de/20261222 with
 auth_id=1967
X-Original-From: Thomas Roos <thomas@roosesweb.de>
Reply-To: thomas@roosesweb.de
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 17:12:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134872

From: Thomas Roos <thomas@roosesweb.de>

Rate limiter library, used by python-roborock.

AI-Generated: Claude Code
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 .../include/ptest-packagelists-meta-python.inc     |  1 +
 .../python/python3-pyrate-limiter_4.5.1.bb         | 34 ++++++++++++++++++++++
 2 files changed, 35 insertions(+)

diff --git a/meta-python/conf/include/ptest-packagelists-meta-python.inc b/meta-python/conf/include/ptest-packagelists-meta-python.inc
index a82b2772ff..6a241dd7b4 100644
--- a/meta-python/conf/include/ptest-packagelists-meta-python.inc
+++ b/meta-python/conf/include/ptest-packagelists-meta-python.inc
@@ -75,6 +75,7 @@ PTESTS_FAST_META_PYTHON = "\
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


