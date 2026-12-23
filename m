Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2327.1797991266204873217
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 18:01:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=aDcLL+ou;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D567461418;
	Wed, 23 Dec 2026 02:01:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797991264;
	b=d0gbi5ICYxHAXYoIRG/f1u+4ML+9UbngteFENw7n5loMxF7rKB3zkEcnXEPA0Tn5EVOB
	 PShznDeYBqju7LHuoiQyFP5weQGDbq01kvTkswLhV6HOu6cisAtK9DS9E1MmXFagx2MNx
	 Lk1mlegD7zG49VYKznXZdif0k/QXJMNbZlUMJjds7ITIr8m5FcqrNHkDkTodunkXWQ99G
	 kgmgpSH/wc05B5gB4ChV+ppNB8O6Z/4PXvPP7346eSJIwT9m+8Elib5GtiIF/QpAyr4HO
	 klbQgvmY/CAUuKpL1a//ddPa41eDcYTyrErrX0IUusutq85OqMDMYDw/i5im9JoSdFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797991264;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5+uiKO0d6elfoIe9dCzo2vglul1yoLu427R1vrFxkZ4=;
	b=MoZKM/EvfkvQjO8m3ICSKEw8MDTkEo+mkW/OAui8wtMOCx9rGb9VL01OupT0StQPDml1
	 7z6aBOm+gbIg0IUTh+lNwU5+0GQV8YOX2fFGDbGLaf0gVxdmY4CWQT2YuaGlKh2PJCjlL
	 bEBMCn4v4DOjDMf9TiOf8mWwNlmQFh5LJNpgPlu5iwBEpVoULC4KL8lTF51P46X9dmlzS
	 F0N3+47HZM9DZYAgaK5aGGLG1OXTAdQaVX1+HPZrG7I/Mq66SjQc3QaNUl9nqbQMK39EM
	 5mRbA95ThQOfffOVR+ojHNgO9AC1DKQMDwGadgv4QIHZ/V+LVquIaLg+UDJdyhFaZXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0C0391F000DA;
	Wed, 23 Dec 2026 02:01:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991264;
	bh=5+uiKO0d6elfoIe9dCzo2vglul1yoLu427R1vrFxkZ4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aDcLL+oubN+0CXhjmSY4w6494jrvsthtJ+3EN5dTz41ubaDHVZCJHQTQlKSZLRHQ8
	 j9r6unPp72Y7kg3ePgeumgxJG98Uij00QZMecfQASAZaD9hf65I2/a/V6e2cZ5n7od
	 HIoUe4Zt5k0emDc64ecxsse2vuq9o0rhjW8zSEXLLzSOgJkr4v0fEPK3tvt/fqqiHs
	 ULNqgMfynBzAWllz1iBgHS6pr38FdLi1yvI/8ox3gQI0Clvb/7jM6C1Tlz7vTazQNJ
	 NvJB6pyknBWhdZAQSnHec0f8Q5fpDf5iTPeWZIccKHD05KEDL8kBUxtVBnm5i0RDvF
	 EwDieSqUV+6gw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8E29856CC2;
	Wed, 23 Dec 2026 02:01:03 +0000 (UTC)
From: "Thomas Roos via B4 Relay" <thomas@roosesweb.de>
Date: Wed, 23 Dec 2026 03:01:03 +0100
Subject: [meta-python][PATCH v2 01/11] python3-tinycss2: add missing runtime dependency
MIME-Version: 1.0
Message-Id: <20261223-to-meta-python-v2-1-e9ce0caf087a@roosesweb.de>
References: <20261223-to-meta-python-v2-0-e9ce0caf087a@roosesweb.de>
In-Reply-To: <20261223-to-meta-python-v2-0-e9ce0caf087a@roosesweb.de>
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>, Khem Raj <raj.khem@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797991262; l=774;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=gC6N87522JkLiq7HsPDe1xFZu5DrYssKf43h1/sbGXk=;
 b=9uvk9gXKpbcok6jwIrTFjPbWgy7Xb+9nqqmZckmSJLEddP7R/LBwzzrB6pL7A2D7edNBKUr9+
 Yey7IcU4n2OAZZBkKB2YsaONJwzSWOqtFre7sI5+AGFGmPPM7yT9IDf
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134956

From: Thomas Roos <thomas@roosesweb.de>

tinycss2 imports webencodings.

AI-Generated: Claude Code
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 meta-python/recipes-devtools/python/python3-tinycss2_1.5.1.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-python/recipes-devtools/python/python3-tinycss2_1.5.1.bb b/meta-python/recipes-devtools/python/python3-tinycss2_1.5.1.bb
index 44bab1fd75..c0cdfbf65d 100644
--- a/meta-python/recipes-devtools/python/python3-tinycss2_1.5.1.bb
+++ b/meta-python/recipes-devtools/python/python3-tinycss2_1.5.1.bb
@@ -11,4 +11,6 @@ SRC_URI[sha256sum] = "d339d2b616ba90ccce58da8495a78f46e55d4d25f9fd71dfd526f07e7d
 
 inherit pypi python_flit_core
 
+RDEPENDS:${PN} += "python3-webencodings"
+
 BBCLASSEXTEND = "native nativesdk"

-- 
2.56.1


