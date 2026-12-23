Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2402.1797991266171075600
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 18:01:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=ZKImlBwP;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 730D361874;
	Wed, 23 Dec 2026 02:01:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797991265;
	b=fSwIw7s89pTEZGKzZCgzvVMBu6kPueX/MX3CSgKRg5B2cqp12n4aA8OyFGu419S/EC2z
	 IOP7mEma3Dm+itFk6GEAuBy02KEnFycIssMDVJzjjDi6e8FOOVgiZ54rIxN4WkvBFCbrP
	 F5/uGY19z98gWZyOU0SkDfZRCEbds76sjiT5OO5G84D6kr9K489r/Cy2b3oj8+1jl2zzv
	 B1QfHT48qYLoWsURyJkkhQmBWbFK/snnaguoNnfcjl2GajqGrNLCc9vHwLxJxvQY905ue
	 FeOgzL9G+5YiS4dx9+1ofSvIFBzBr0N+bl8MLs7/unYqgyM0ldwjKwHhMjauPTQuOiA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797991265;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EZbsDDtXIGgyGbQrtXzXVXitF/xEDiSxuZJMoDZ7aqo=;
	b=2gplYVGxNADA6t1Qd1yWOzQ01v5EZU/VWwHOFzaMHW2OgNCl44SkkB5eMPFf2y9ZU8Bn
	 yKKynmJa2GmuyLAXN/HMSOfKkGD/XI7Rp/pAEyxgIrY6O5LDjp31vcNYJehQ/dvpfncf4
	 IIx5RVNHS/hrhekDyaDc1SZZAGkgbOy8mTt+4TKhTKmCBKCqE+iJd9rILcUAnOY2zhDOm
	 +NI9FHeh9UG8vd+M/xQg4+t85Ds62apHUm1705b5mtDUBuYaBMjQKO+GJ5F84wv7KeSm5
	 YVrNCgdoVpEBVLvMad0+uqsYvOxS0BSep0bIvAq1SVp3+RdLJNaJ2eAWpq3eoLGKUpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7BEFE1F000DC;
	Wed, 23 Dec 2026 02:01:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991265;
	bh=EZbsDDtXIGgyGbQrtXzXVXitF/xEDiSxuZJMoDZ7aqo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZKImlBwP5P1aRj1xWos8KhK4Z1nTfxEBLcIyO/fWCrtC+yUbrD7hvywfFBdMqigez
	 F8rTiC2vqN3EBrh+oKT3z84O4tKotrSspQb758jL6kWf8M55h2oyh5vwdOnCivj0vg
	 53wjSWpF88C0/JrbLrRtqODkrSy4a85LXGR/vY59AjL8KzNWZSixR9kNWlVfnjIFqf
	 PDN9SopxZ02xDtQp0gJMwDkjKygjEjzhFYP9ls3Bg25IF+LyYm3zZFddLIEIWzF7SH
	 IWWpF2+tYpxtStcVBcH8hssXZ5ShN73uvIYx8aJf4RfjWpRBY9aGHEcpsjt8qzQ1ma
	 dNQ40XvacLmoQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0A39156CDA;
	Wed, 23 Dec 2026 02:01:04 +0000 (UTC)
From: "Thomas Roos via B4 Relay" <thomas@roosesweb.de>
Date: Wed, 23 Dec 2026 03:01:05 +0100
Subject: [meta-python][PATCH v2 03/11] python3-meteorjson-orjson: add recipe
MIME-Version: 1.0
Message-Id: <20261223-to-meta-python-v2-3-e9ce0caf087a@roosesweb.de>
References: <20261223-to-meta-python-v2-0-e9ce0caf087a@roosesweb.de>
In-Reply-To: <20261223-to-meta-python-v2-0-e9ce0caf087a@roosesweb.de>
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>, Khem Raj <raj.khem@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797991262; l=2785;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=T9iKgwJiqLNKztpEuIlqmGf4FW4BeKZMA9yRVMmBdvk=;
 b=DmyITJj0m+e9kKPM/tLbRDsiFG1J2tjqzzMigM9OSwR2zFw30qzBRUpHQ7fA4qzB3lE3KHU8X
 dkaTvyQtkVHC0Qd8BrMPe/oP8+ACRNZkcuLlzNdaM5JCe1G4hU2O70J
X-Developer-Key: i=thomas@roosesweb.de; a=ed25519;
 pk=GZwKL/Qvq2KBmk/P/CZ47Z5bSM9Exb7p633PoRhVb8E=
X-Endpoint-Received: by B4 Relay for thomas@roosesweb.de/20261222 with
 auth_id=1967
X-Original-From: Thomas Roos <thomas@roosesweb.de>
Reply-To: thomas@roosesweb.de
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 08:42:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134955

From: Thomas Roos <thomas@roosesweb.de>

Provides the orjson module on top of meteorjson.

AI-Generated: Claude Code
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 .../include/ptest-packagelists-meta-python.inc     |  1 +
 .../python3-meteorjson-orjson/test_orjson.py       | 12 ++++++++++++
 .../python/python3-meteorjson-orjson_0.1.0.bb      | 22 ++++++++++++++++++++++
 3 files changed, 35 insertions(+)

diff --git a/meta-python/conf/include/ptest-packagelists-meta-python.inc b/meta-python/conf/include/ptest-packagelists-meta-python.inc
index 3bca840e07..05f4e57cee 100644
--- a/meta-python/conf/include/ptest-packagelists-meta-python.inc
+++ b/meta-python/conf/include/ptest-packagelists-meta-python.inc
@@ -52,6 +52,7 @@ PTESTS_FAST_META_PYTHON = "\
     python3-iso3166 \
     python3-jdcal \
     python3-jsmin \
+    python3-meteorjson-orjson \
     python3-msgpack \
     python3-multidict \
     python3-netaddr \
diff --git a/meta-python/recipes-devtools/python/python3-meteorjson-orjson/test_orjson.py b/meta-python/recipes-devtools/python/python3-meteorjson-orjson/test_orjson.py
new file mode 100644
index 0000000000..cb2ddbd1e4
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-meteorjson-orjson/test_orjson.py
@@ -0,0 +1,12 @@
+import meteorjson
+import orjson
+
+
+def test_orjson_is_meteorjson():
+    assert orjson.dumps is meteorjson.dumps
+    assert orjson.loads is meteorjson.loads
+
+
+def test_roundtrip():
+    data = {"a": [1, 2.5, None, True], "b": "\u00e4"}
+    assert orjson.loads(orjson.dumps(data)) == data
diff --git a/meta-python/recipes-devtools/python/python3-meteorjson-orjson_0.1.0.bb b/meta-python/recipes-devtools/python/python3-meteorjson-orjson_0.1.0.bb
new file mode 100644
index 0000000000..1068e6e8a3
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-meteorjson-orjson_0.1.0.bb
@@ -0,0 +1,22 @@
+SUMMARY = "Makes 'import orjson' use meteorjson"
+DESCRIPTION = "Installs a startup (.pth) hook that redirects every import \
+of orjson to meteorjson, the patched fork of orjson, including the \
+imports inside other packages."
+HOMEPAGE = "https://pypi.org/project/meteorjson-orjson/"
+LICENSE = "MPL-2.0"
+LIC_FILES_CHKSUM = "file://_meteorjson_orjson/__init__.py;beginline=1;endline=1;md5=dac675beff0095248c84229fa957e7cd"
+
+SRC_URI += "file://test_orjson.py"
+SRC_URI[sha256sum] = "b43973a9496bf1c36de33bd3a065e1031f2fc6e3c6779024d774e8c3ba02a652"
+
+PYPI_PACKAGE = "meteorjson_orjson"
+
+inherit pypi python_uv_build ptest-python-pytest
+
+do_install_ptest:append() {
+    install -m 0644 ${UNPACKDIR}/test_orjson.py ${D}${PTEST_PATH}/
+}
+
+FILES:${PN} += "${PYTHON_SITEPACKAGES_DIR}/meteorjson_orjson_startup.*"
+
+RDEPENDS:${PN} += "python3-meteorjson"

-- 
2.56.1


