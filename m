Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2406.1797991268625871349
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 18:01:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=S9Njzr3W;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EC96161108;
	Wed, 23 Dec 2026 02:01:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797991267;
	b=R4KUhJKpWt3pVrotltVSuEng6tX+dwtA4w8xNDKAo2agCg7noPTHFrnMPF6xR5a2M4EV
	 X7SYr9g45dAOSf2NLQ6akaDxyMf/P91hIMTarbkPZZILCjZ1dUDG5W4bn1GzhktZpPoCT
	 Sbme/nQ2RzEY0ZoM8YILlJNwdt4Mclu/4Ja1xfUngVJupIJ4poC6jUXF2K3eI3IjKAlny
	 gNTA0PsxA/no6an5R5vqDBzyupn15dErWm0WMJFDBevLxX5cr5jMW08MZ/IG/fIVZ2ro1
	 M/Vnshw2hQ1KXr+bW9mkGYobg5NsApSmr2PCzRHtesvUg2mR27PQqAF/cR0oZhAl5zQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797991267;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6S9x4zaul0i9le+WVwECu/6/m2ZthyqtN+g4vLl3b+M=;
	b=BX2tUKKlQLViQb0/Zoir1J5yRN4klVXbHEp/w2+YpkEpd5FqCDEKKgn67s6Dbjw0IbH1
	 PbStltryXrLD0onahPoU/xiuodVA70YYIfmoCZGorzS7jyxuZ0k+xN/Rps9+//8S/wDQO
	 RZCQONZJsd/ODpQBHfiuDFX+eYbLUHhm++z5cKeAZo3GpvmQkUedD/Tn+2OGfJZjcIpq7
	 GNFukj1HoTQtcJyqRttws0mkCrNpEmJC4lrgyPtP62BESAIvCfUilkCL9lJB4kY3vyFDq
	 TeCOTp86utfNsAcnQges/QirNxuG2ikqNkyo02kHw9w30nsrdi15a5dpFFp9X4wMnpg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B33051F000DD;
	Wed, 23 Dec 2026 02:01:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991267;
	bh=6S9x4zaul0i9le+WVwECu/6/m2ZthyqtN+g4vLl3b+M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=S9Njzr3WlRiih4RX20fgPYulrFD9z7Ye2oiv0M9QdtOPPbFjX5YFaG8AZL4ooBuGl
	 Hpm2wwuqL+8sqlVugHKyKAK0AxhluBVZIA3FiqDeI40Mljr5Lihw7l5oQ4n94IN6fX
	 0qi4LTxM1EhT9hCRkWHh+6gykPb+dEws9fweskRqcrpnplZ7/tWgvouiTyxNkMsAcF
	 8t5pBFzLbqzAM446DI5Vl/ZWjtZW+PL/+XqUU2wE1ombr1wOHuc2klnysAWyt0Y1m/
	 /SqSTXU8VFb5U0HRjXCS+8Zm7ZMpnteBk8prcjwe5+RvPKGN4mQ5VL3C+/QgnIIqxG
	 nKHondrO+yPTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4193756CDE;
	Wed, 23 Dec 2026 02:01:04 +0000 (UTC)
From: "Thomas Roos via B4 Relay" <thomas@roosesweb.de>
Date: Wed, 23 Dec 2026 03:01:06 +0100
Subject: [meta-python][PATCH v2 04/11] python3-sqlalchemy: upgrade 2.0.54 -> 2.1.10
MIME-Version: 1.0
Message-Id: <20261223-to-meta-python-v2-4-e9ce0caf087a@roosesweb.de>
References: <20261223-to-meta-python-v2-0-e9ce0caf087a@roosesweb.de>
In-Reply-To: <20261223-to-meta-python-v2-0-e9ce0caf087a@roosesweb.de>
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>, Khem Raj <raj.khem@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797991262; l=3227;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=8ZuoHhKKOFIGfjPsPmwmx+NXBlfFQAFJjWbCeqVApmc=;
 b=zvy5SuCWn0EL47LNJKsplfO+DTZgk+G80noN3Dn2R0XBKqw0n87u5BKCQZ1w/ZDMzuZrUx+Xx
 j/pCDtEp4OPAcaQhhi45jmedLDBtGx/mTjenDBlBX06784BuxZq+sq/
X-Developer-Key: i=thomas@roosesweb.de; a=ed25519;
 pk=GZwKL/Qvq2KBmk/P/CZ47Z5bSM9Exb7p633PoRhVb8E=
X-Endpoint-Received: by B4 Relay for thomas@roosesweb.de/20261222 with
 auth_id=1967
X-Original-From: Thomas Roos <thomas@roosesweb.de>
Reply-To: thomas@roosesweb.de
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 08:42:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134965

From: Thomas Roos <thomas@roosesweb.de>

Add a patch to build with Cython 3.2, openembedded-core does not have 3.3 yet.

AI-Generated: Claude Code
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 .../0001-pyproject.toml-accept-Cython-3.2.patch    | 34 ++++++++++++++++++++++
 ...hemy_2.0.54.bb => python3-sqlalchemy_2.1.10.bb} |  6 +++-
 2 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/meta-python/recipes-devtools/python/python3-sqlalchemy/0001-pyproject.toml-accept-Cython-3.2.patch b/meta-python/recipes-devtools/python/python3-sqlalchemy/0001-pyproject.toml-accept-Cython-3.2.patch
new file mode 100644
index 0000000000..12059c192f
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-sqlalchemy/0001-pyproject.toml-accept-Cython-3.2.patch
@@ -0,0 +1,34 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Thomas Roos <thomas@roosesweb.de>
+Date: Sun, 20 Dec 2026 14:31:32 +0100
+Subject: [PATCH] pyproject.toml: accept Cython 3.2
+
+oe-core still ships Cython 3.2.9; the 3.3 upgrade is held back by a
+reproducibility bug (https://github.com/cython/cython/issues/8136).
+
+SQLAlchemy 2.1 builds with Cython 3.2.9: built with 3.2.9 and with
+3.3.2, the C extensions load and test/base, test/sql, test/engine and
+test/orm/test_query.py give the same result (11389 passed; one failure
+in both, from running the tests against the installed package).
+
+Drop once oe-core has Cython >= 3.3.
+
+Upstream-Status: Inappropriate [oe-core specific]
+Signed-off-by: Thomas Roos <thomas@roosesweb.de>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index a1bf2e8..a7e3b47 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -2,7 +2,7 @@
+ build-backend = "setuptools.build_meta"
+ requires = [
+     "setuptools>=77.0.3",
+-    "cython>=3.3; platform_python_implementation == 'CPython'", # Skip cython when using pypy
++    "cython>=3.2; platform_python_implementation == 'CPython'", # Skip cython when using pypy
+ ]
+ 
+ 
diff --git a/meta-python/recipes-devtools/python/python3-sqlalchemy_2.0.54.bb b/meta-python/recipes-devtools/python/python3-sqlalchemy_2.1.10.bb
similarity index 72%
rename from meta-python/recipes-devtools/python/python3-sqlalchemy_2.0.54.bb
rename to meta-python/recipes-devtools/python/python3-sqlalchemy_2.1.10.bb
index ce9553f02c..31661e6e82 100644
--- a/meta-python/recipes-devtools/python/python3-sqlalchemy_2.0.54.bb
+++ b/meta-python/recipes-devtools/python/python3-sqlalchemy_2.1.10.bb
@@ -4,10 +4,14 @@ HOMEPAGE = "https://www.sqlalchemy.org/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=53a9111717b305b0fae0d704a24925c3"
 
-SRC_URI[sha256sum] = "baa8521e8ee9f24e75dfc7aaabc08020e551ef0d48d7c3e3536f5cddf277586b"
+SRC_URI += "file://0001-pyproject.toml-accept-Cython-3.2.patch"
+SRC_URI[sha256sum] = "fea5643722303be9cd9a9bb18924fb451046522d3a83d9b1dea118411575b182"
 
 inherit pypi python_setuptools_build_meta cython
 
+# Fail instead of silently building the pure Python fallback
+export REQUIRE_SQLALCHEMY_CEXT = "1"
+
 RDEPENDS:${PN} += " \
     python3-asyncio \
     python3-compression \

-- 
2.56.1


