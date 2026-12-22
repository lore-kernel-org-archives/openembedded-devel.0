Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.234.1797958839461355045
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 09:00:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=Ezuhfsnu;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5282343512;
	Tue, 22 Dec 2026 16:54:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797958475;
	b=sQzR/MtE/t1WMPcBJqEW4A5LgQNPhoyzk+3DvgwAXLSi8D8hm4c/fP0l6VvM9x2UlEOF
	 J+T88lDWzfFx3WKvf+WNE5GajSs+XFbmX2b59z/1I7yc1+VEMIUTs8J4VBGYbq783oJJy
	 EGZZBDxF9lZ3j99ctJQhTHH0nU4sqA5fdCzBIeRg1sMRMw0rA/bPgAjb8N9UdWu8W54Lo
	 KD2q5itJHfZn+b7ovAgbYECCgwjbllq4sSjFwFSazXh0DbWLPys66ouv946X6vrauRh7R
	 Q3//14PMLt2wawWQ+Yt3tGmvFDqFmkmdoXYUF51AE22FdInNSpQbMh0ILF5UXK207Hw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797958475;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7Nqp7CejS7cAC03gABJW3pH8bMNMoFR+UjHl3LZc1ag=;
	b=x7jr/mcij3JuT+d9k2U4oaw8WAXolGtr0uAg7eb2ZezenRReg3KFSdh3DoHYEgOXVVJI
	 cR3GNtAkUeeuCi6JQICfE5tIJ7/fV1cYkI6OvZVaqoffeHswvAVT+0N4KyYlvs6xMeDPx
	 cLN6EIjS/1ikGsvnIJ69DMss95ztSN08iuCat+nHEo0xkR0vIJQDixoHlhGtSQaagU818
	 CEw1NxXc9hgG7WLuxf+TCabYocEdBB1i3ihg66zG7C5bZrlP1n5pM3RAmwdstznYpse7y
	 NlLD8Faalj24xTIRJmaH25s5aYVqPaop5EJNIV7UQ9mSpNhWBpl5f/YHwmlOFkufghg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AA3EF1F000DD;
	Tue, 22 Dec 2026 16:54:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958475;
	bh=7Nqp7CejS7cAC03gABJW3pH8bMNMoFR+UjHl3LZc1ag=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EzuhfsnuRPxFsW8oEeUlwZ0eTi9D9NbsWiGcnnZVkXvoTF4RTzszjPbh2nnE0nzBw
	 WCvxsen0vuGqHguGFzsnu1X5e39VgXfE4Q9bLJtywTPfbDmHTkPCpJsSuXZXCyqx9I
	 DyTyrAod2VAMgeKwKgkVKA4a5m0cjbTLuSQZKidC7H3fXVU6ZqrvwY56bsviuGeHya
	 X37b47DLGaXrj1cjWDe1ReHWUJmvkSoQy7QsjNoYyylTlGDM5E5OaiSzKcXko1PDQn
	 ZI1gx0u/CnAc8oNyvr9r/ZJgBSrXBJtboz7q7vRc8GsZ9nzZHCKsASkkJKXPEJP7Uk
	 F02paBKmmWd4A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 36640569A4;
	Tue, 22 Dec 2026 16:54:33 +0000 (UTC)
From: Thomas Roos via B4 Relay <devnull+thomas.roosesweb.de@kernel.org>
Date: Tue, 22 Dec 2026 17:54:38 +0100
Subject: [meta-python][PATCH 09/12] python3-pyzipper: add recipe
MIME-Version: 1.0
Message-Id: <20261222-to-meta-python-v1-9-c8dba9241292@roosesweb.de>
References: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
In-Reply-To: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797958469; l=1157;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=osM4jILoxBKQTftj0dsRtCQ+GOzbFETOGU7UaDmgPWM=;
 b=Ls05BtCgYUv8INw+pC1+yYix6dUbcWvSh2paiNFvD6wCtQ0rO3yaia6RxTkWe/RNcC6iFNNmV
 b1nHUuQ1AcTBihWGgmaEqBZKPFkwNGA4WO08vjb9F8wJW1hdDClYqIo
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134871

From: Thomas Roos <thomas@roosesweb.de>

Reads and writes AES encrypted zip files, used by xknxproject.

AI-Generated: Claude Code
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 .../recipes-devtools/python/python3-pyzipper_0.3.6.bb      | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/meta-python/recipes-devtools/python/python3-pyzipper_0.3.6.bb b/meta-python/recipes-devtools/python/python3-pyzipper_0.3.6.bb
new file mode 100644
index 0000000000..b25433a9b9
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-pyzipper_0.3.6.bb
@@ -0,0 +1,14 @@
+SUMMARY = "Replacement for zipfile that reads and writes AES encrypted zip files"
+DESCRIPTION = "pyzipper is a fork of the zipfile module that can also read and write zip files with WinZip AES encryption."
+HOMEPAGE = "https://github.com/danifus/pyzipper"
+LICENSE = "MIT"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=4a6ce89f8836606b2fa79b7d8e898868"
+
+SRC_URI[sha256sum] = "0adca90a00c36a93fbe49bfa8c5add452bfe4ef85a1b8e3638739dd1c7b26bfc"
+
+inherit pypi python_setuptools_build_meta
+
+RDEPENDS:${PN} += "\
+    python3-compression \
+    python3-pycryptodomex \
+"

-- 
2.56.1


