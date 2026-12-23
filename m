Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2333.1797991267801908665
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 18:01:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=OU+DdqJS;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2B0A8618B5;
	Wed, 23 Dec 2026 02:01:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797991266;
	b=A4OfpINkwVAvp/mJkUrVN2YfPk0TF69+Pf88OQ5G8CBlF2/eLIOET4bGZCh18BJ8MgHI
	 Pe8GPcdgtUNMrklclisBnIgtFzb8dbnQX/yzs0mQDc4nZvOItPTlTfUBBe/xGIygfP2ei
	 Bh4+CMjnYw6QUo651nAXdIKqVX2emW40tdXdwfvWPEq/pyUUcqBW0AMyRtfArR7nNWprJ
	 lh5padqWiDb2nsIjNa2Z9i7t8S+FaQWLKKV5y3UAnuIt2DNHxN3ymRa/Y/vSGRHu8xnbE
	 Rchmck0RBreMtSyjpllnwH1LEQLDlvukyT4/xMZKKrp4TkxAiVLV5XqSDonguUdO6tQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797991266;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y9E/deOhG++T7MgiGBUjXH8wN02EgtFeWKg4H+4+1Cs=;
	b=oRbfX0bhGoV4XuRh/Wik+HGjBiKaVFpnIxwlHcQDA9+ZGV9Z6tz5GnZxzO5C3Qw43eXR
	 BevbP2gZSNPAZy7ooPyiFoi3OhNdj/+TCMHM5+qvAWrDRlEDouMeoryqwhhZhEt13+5n9
	 Tgd+ETHS4bq8Jofeyv4RvnVzcHNMF47wDdm5K+WYhOzIAnrHeTHKzV7JNpFMzYyHsSrRG
	 VHcY+eJfRzSlxFcaLq3mQD2KWiAYjkO0Z1RhyLpb28F2kYLgNaRDKEupVo4HkBT1Hcr+W
	 /j1PVh56gyukzRHUa9zHxhgZQTRDi3nloN3eGaNW04h0Zg/rRJK93tPSew4o3qwgaJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 219351F000DA;
	Wed, 23 Dec 2026 02:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991266;
	bh=Y9E/deOhG++T7MgiGBUjXH8wN02EgtFeWKg4H+4+1Cs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OU+DdqJSNNYhpdrzTyOd/1AjrI/vGMOaQVZ5GNF9T0oawMbIfpBUDNi7V6ckXCLBk
	 1lRGLz9pdA/li6EnQLcdOXgN0vRtYaaFa7lZ2rLWroRRssa61Gw8rh4GcLwzx+Jesw
	 4aE4dcIyRTcyt+1yu8GmMePaz8wDcQlrGjgaPCONb1Rd603NHpSwbXm/EGMIo89SiQ
	 yN/uWNPbJRT6UMQYp+r48oU24FTlDyxFzjxAQCFuyxlBwTaW7pvD+adxJp50wCmRVQ
	 xFUrNn8omjoSqtR7QWNApjTaZw1Ie0hBmq2qhXm7855X+AtDuXrXtHcUkms/4AYM18
	 iuIFP21lYIhPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A3D2756CF3;
	Wed, 23 Dec 2026 02:01:05 +0000 (UTC)
From: "Thomas Roos via B4 Relay" <thomas@roosesweb.de>
Date: Wed, 23 Dec 2026 03:01:12 +0100
Subject: [meta-python][PATCH v2 10/11] python3-pillow: enable WebP support
MIME-Version: 1.0
Message-Id: <20261223-to-meta-python-v2-10-e9ce0caf087a@roosesweb.de>
References: <20261223-to-meta-python-v2-0-e9ce0caf087a@roosesweb.de>
In-Reply-To: <20261223-to-meta-python-v2-0-e9ce0caf087a@roosesweb.de>
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>, Khem Raj <raj.khem@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797991262; l=1049;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=T7yOLKdhLX7kmvINFZZhvEeKePJ9znHRX5lBcHdYe2A=;
 b=LZTsPpUguTzHMWKTBLEgANUst1TIbp5+N8BVwpbviALRKr1uGmyj/pRbDzIn+PJJhymRFchrE
 euwfOkIK2hGBrR1Qd3ZIP3NBtyipRFQ9qr3F5BYr4S0UC73bPIFNLRK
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134964

From: Thomas Roos <thomas@roosesweb.de>

libwebp is in openembedded-core. Home Assistant uses WebP images, for example
from cameras. The webpmux option does not exist anymore.

AI-Generated: Claude Code
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 meta-python/recipes-devtools/python/python3-pillow_13.0.0.bb | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta-python/recipes-devtools/python/python3-pillow_13.0.0.bb b/meta-python/recipes-devtools/python/python3-pillow_13.0.0.bb
index 148f59509c..9b643618e6 100644
--- a/meta-python/recipes-devtools/python/python3-pillow_13.0.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pillow_13.0.0.bb
@@ -22,8 +22,7 @@ PEP517_BUILD_OPTS += " \
     -C freetype=enable \
     -C lcms=enable \
     -C jpeg2000=enable \
-    -C webp=disable \
-    -C webpmux=disable \
+    -C webp=enable \
     -C imagequant=disable \
 "
 
@@ -33,6 +32,7 @@ DEPENDS += " \
     tiff \
     freetype \
     lcms \
+    libwebp \
     openjpeg \
     python3-pybind11-native \
 "

-- 
2.56.1


