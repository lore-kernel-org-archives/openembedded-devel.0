Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.261.1797958865680252086
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 09:01:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=Un+xwIuW;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3FF8B62354;
	Tue, 22 Dec 2026 16:54:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797958475;
	b=lRHDwkmuHrZJ0zVIegN8h1VbfE8RN8n9B6xoDYb83RTz5Kf/ts3Xz3x/aDcYAPFEV4U7
	 umnXTAfllwivizvKPnvBKe0KNQEeUVuyPCJlKQRLFWtuKZSrGIzmZPUS3tJLF5bWb1JWM
	 79ygdzReZll5O6MTMI1i0Ma5/vE1aETStkQuxufNlPY3697x2mGeBPAeEkRs9RoSOQEi+
	 DayHx+RJ6VoSnImxjj6OT87I8Djn4iksQYtvpOSUbn24KFxBocTu2QAW9j2xGEBEk8kgF
	 Kp522MvgTvpe2oUR+MI6jeapIxKYUFid6NyUlOcxmnPL/BA5Qb7RjY5fdKXsZIhxRLg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797958475;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dPSENp+0a/cmspK/3ooIs7k7IYnMlInz2I8AhgH3p34=;
	b=yvFuadvypV/Dp878u/SZM4DA9LskGnl1mvvwAJwpYnr+EfaIiP4W0wU5BCc+Aogp7Ps5
	 P04yVp9CD+1PENHH6Dc/5g+d7GTBI40ufALxKZ2sk6c9+VvH48WuebEjiZUqkNAg6XYho
	 U3LygbCJNlpAOc5Xc48W5oFbpxakc4Z4Yzkw1Rj5hrPdOY3o/YJdOYNIPHipjxLV3pVBR
	 ZfBZHbMmU5RMGWLPZG176ofaL7I5Luwvgauo84zKB2YAOCGAaVOROzICNVNQqjeScQ8dm
	 i5e9sdA1t4eOme+1c7gcCy11fCjL3/IN0cjf7SCv6Om+dNIvV+1dxXDc4GhDcyndBow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B92711F000DB;
	Tue, 22 Dec 2026 16:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958475;
	bh=dPSENp+0a/cmspK/3ooIs7k7IYnMlInz2I8AhgH3p34=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Un+xwIuWfkai2nIf9kzlaTrs1KfJO6yf+nVgoyDfKM+eNqB2x6NWUSzDudge8+jF/
	 SuwUSnTcfSeQELYNa/hFCUC+CJ3mABDFM4dHYscr2Jwhs04kU3qZeFjwza9pwFDe3Z
	 HyPL2sfLt+ae4NgpLrTdOPlW2ic7poVLFISGTs1UM8dBSpdbSobbC8STJ0qvn9YJC8
	 v6kvQxGZNYy1xa5u/XhZmmviSLVJdYQLKFOLmzZOHmvvw7o9t/GGN5HmmN7AE5hqar
	 EWo+eLj+aEmGX8P7P7WviSULBy4KR1oTTwlyhZ2cgOhe8PLyr6MYJp25kiHn76nZiq
	 ePmaovFkB0kKg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 420EA56996;
	Tue, 22 Dec 2026 16:54:32 +0000 (UTC)
From: Thomas Roos via B4 Relay <devnull+thomas.roosesweb.de@kernel.org>
Date: Tue, 22 Dec 2026 17:54:34 +0100
Subject: [meta-python][PATCH 05/12] python3-sqlalchemy: upgrade 2.0.54 -> 2.1.10
MIME-Version: 1.0
Message-Id: <20261222-to-meta-python-v1-5-c8dba9241292@roosesweb.de>
References: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
In-Reply-To: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797958469; l=3222;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=2AAhJSdVOQtIIDr9iofs3R8LwVdhJLxjrirwTDUQlx0=;
 b=xZOvPSiYmvSc1xBy8gwMc0pbA4ouQrKHzf1FXK33EuYwbQ6/rcl4Wvp/PXXs8KDQWP8xYF7pC
 1KXnC9XpeTIDP/UqVb+XDW0tkFknA1VJ18lP97yP/21CFXA4OvK3+Hs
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134878

From: Thomas Roos <thomas@roosesweb.de>

Add a patch to build with Cython 3.2, openembedded-core does not have 3.3 yet.

AI-Generated: Claude Code
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 .../0001-pyproject.toml-accept-Cython-3.2.patch    | 32 ++++++++++++++++++++++
 ...hemy_2.0.54.bb => python3-sqlalchemy_2.1.10.bb} |  6 +++-
 2 files changed, 37 insertions(+), 1 deletion(-)

diff --git a/meta-python/recipes-devtools/python/python3-sqlalchemy/0001-pyproject.toml-accept-Cython-3.2.patch b/meta-python/recipes-devtools/python/python3-sqlalchemy/0001-pyproject.toml-accept-Cython-3.2.patch
new file mode 100644
index 0000000000..045b7d7340
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-sqlalchemy/0001-pyproject.toml-accept-Cython-3.2.patch
@@ -0,0 +1,32 @@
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
+Upstream-Status: Inappropriate [oe-core specific: drop once oe-core has Cython >= 3.3]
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


