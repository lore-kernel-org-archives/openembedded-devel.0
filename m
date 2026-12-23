Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2404.1797991267592675287
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 18:01:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=jHwJWXFT;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ECE2061895;
	Wed, 23 Dec 2026 02:01:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797991266;
	b=AfjqMz5MYlUkFNMb0jxdjVHpk6MzSClPi3ePF/e3ClndVr6OwkiP4+HdjvR2lO1iEQvu
	 jiv9XfYg0MXl+L8p2ZEozQ9hUwuo0ytETmTh9++ReNREpTZCJHBnkW42sx76jypA8rH59
	 HCDJEGip61tcqINbjT2XW9QUbItrnH0j3tc8Qf3bz3k4WEWWoaObh6NXX0fm/kxC2UCLO
	 /Ji6LlxMaWMSyy2tdWKHPd8b6YdYVAVKuiR07k2nYGPJWvfgH1na0b4p2ox/ofyeLF4TU
	 RVtj1Gujc6759jPb2ZJpZze9LexF+yTlFc40kPtiYX7cUOGIGjuEjaUU8xqFynQJOUA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797991266;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3j3xp1R3dCG7rm9yqpwA26r2raO1bHokDff85rNx3Bg=;
	b=yQ9mJ89bZjFZGRgGTUYPdjxDxidFu3Qk3JUzVjM5q0DugB4fo6Caqlmryq+De3Bb0w1o
	 f60vF8+/3/KzW9tKh3BQ1+L9RDjYj1oFmhGhXU9jdM70knrkIbKPD0ZXOlAoP7J0OC8P8
	 tsOzadeM8VsovFgsoypy3H9Rvxfm331Y3WvEmRubJEgnD5E2SmO7JixBkwefinE/GJ2oO
	 cMl0XnY5uoJT6x6UGXcKhZEFUXEOoQ6sXcV5QyvHY1ig8jp/lsNEZFGRF5o3NKxcI8RSB
	 +qq7euO78jIFeUraFHJpY/5z54/W9463SNPnBiu4fJG/2Dl3Ik6+dI4+0Ke4+Ht1npg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D8A871F000D9;
	Wed, 23 Dec 2026 02:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991266;
	bh=3j3xp1R3dCG7rm9yqpwA26r2raO1bHokDff85rNx3Bg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jHwJWXFTFW4uJhUSxvY09oUyn9OdmPoTIv7w4AqpuWpKYVuaP13bqTm3txWhPOb5G
	 19sQ5bRGvxylQ/IoohcgTF2KmM7s3T+vZ78/nsLYh0RhoJkORj2LF9uYxOLN3StZ+U
	 pq3g54zZ+8XEU5U+FlI66wljCt+QJ2GWVwMWjWR49S4fDs3mkaFuGl0bBxX6CfQ2UN
	 nEWPkfoLbxVGvCQgVNV0Qg3Z2r74Kk2XrBg1t40MzgagLVUjr964lZsq2DbnwAkVpX
	 QfA29d4qUgTqiYaWovLlVWqNpOvZAYVM4clT3XB0nn/OU9jOVlJbsFCLy+geU/sdgG
	 hG12c5pEQdi5Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6BA3256CF0;
	Wed, 23 Dec 2026 02:01:05 +0000 (UTC)
From: "Thomas Roos via B4 Relay" <thomas@roosesweb.de>
Date: Wed, 23 Dec 2026 03:01:11 +0100
Subject: [meta-python][PATCH v2 09/11] python3-striprtf: add recipe
MIME-Version: 1.0
Message-Id: <20261223-to-meta-python-v2-9-e9ce0caf087a@roosesweb.de>
References: <20261223-to-meta-python-v2-0-e9ce0caf087a@roosesweb.de>
In-Reply-To: <20261223-to-meta-python-v2-0-e9ce0caf087a@roosesweb.de>
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>, Khem Raj <raj.khem@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797991262; l=1728;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=6Uz+g+DnatgZKsbOT7DC7apktpkunWsLMsK182K/wrI=;
 b=fzBzI9/KT357CX/0g4UOpPs24R8MqnSHJxv/1jyS18GJdFv78Z4EAjFcLbpDb56lpqG9KEjNI
 cpP4TZ9LQOeAAO6E2R+3CbK3GeEiS03/NCT5LaJmP+vniQi7pUr8JIF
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134963

From: Thomas Roos <thomas@roosesweb.de>

Converts RTF to plain text, used by xknxproject.

AI-Generated: Claude Code
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 meta-python/conf/include/ptest-packagelists-meta-python.inc |  1 +
 .../recipes-devtools/python/python3-striprtf_0.0.29.bb      | 13 +++++++++++++
 2 files changed, 14 insertions(+)

diff --git a/meta-python/conf/include/ptest-packagelists-meta-python.inc b/meta-python/conf/include/ptest-packagelists-meta-python.inc
index cace1f8329..213b16d686 100644
--- a/meta-python/conf/include/ptest-packagelists-meta-python.inc
+++ b/meta-python/conf/include/ptest-packagelists-meta-python.inc
@@ -114,6 +114,7 @@ PTESTS_FAST_META_PYTHON = "\
     python3-soupsieve \
     python3-sqlparse \
     python3-starlette \
+    python3-striprtf \
     python3-tblib \
     python3-tenacity \
     python3-time-machine \
diff --git a/meta-python/recipes-devtools/python/python3-striprtf_0.0.29.bb b/meta-python/recipes-devtools/python/python3-striprtf_0.0.29.bb
new file mode 100644
index 0000000000..04c6158443
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-striprtf_0.0.29.bb
@@ -0,0 +1,13 @@
+SUMMARY = "Simple library to convert RTF to text"
+DESCRIPTION = "striprtf converts Rich Text Format (RTF) files to plain text."
+HOMEPAGE = "https://github.com/joshy/striprtf"
+LICENSE = "BSD-3-Clause"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=7f34550ca55dff99b9d50c5b28f4c266"
+
+# The PyPI sdist lacks the tests.
+SRC_URI = "git://github.com/joshy/striprtf.git;protocol=https;branch=master;tag=v${PV}"
+SRCREV = "6365066867a5d94dff6d2d534e01138d34550d45"
+
+inherit python_hatchling ptest-python-pytest
+
+DEPENDS += "python3-hatch-vcs-native"

-- 
2.56.1


