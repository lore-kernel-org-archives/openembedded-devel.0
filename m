Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.260.1797958865679176193
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 09:01:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=Qk/gn0iV;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 130E762348;
	Tue, 22 Dec 2026 16:54:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797958474;
	b=3gsK8bPLjyppTvdUZMA2fqpw3nILNQA1vM6YMdN2qpQIBqcMKibJHAcFEp4yxZqVy9i5
	 UPFy9UKi+zsbIY18zO8YCBpk8z+kour9kyvmB+tFnDas4zU1mk+R5ghrxLXVbSmvDoHEu
	 +caRkK2FK0bsXWDKQfwagcu824p4Kl7lr34Pz5oybukN/TRz+uBmKf/UASeMtZHbfTEsh
	 GO+b4urf/cZU1c2ubEpbBASDN64CF/3iovIH+pZRZzPIdMVeqs9thuU1hxcoQARkLwKuo
	 Vu2o+zsTD8+CTcPZu2WSrrWCQJULFCSNhR0z7x92m/8A9daS5tmv8Mh80q5BfSxgTAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797958474;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y9E/deOhG++T7MgiGBUjXH8wN02EgtFeWKg4H+4+1Cs=;
	b=yR8h0RkKtGAlQsfAQJDaulQZ8yhyA+m2Oi5wOiu1soeYZgQ44WtMks4sWol4V6iyqXBz
	 lCinER3PfwWdu6dvPqi5LsC5ZeHkzOXS+uxFLgPweCbT8CJf/m9UwHlhsLV+ETqelRGYw
	 m7asBdXWLhV+cXANnkCaYsEvBJCEvC78IVo36S3Rh3b5S+4kFmYnUORG1V29hwDcdh8jK
	 3bCtvYNd5YGeXtDS5xzJDuB8bz31oBzTaZJcXBvIV9tTBj//fWOLAAO5w4A8fxqofiVvv
	 Abi+wGkQApDco+FogmTjh6w2rDnIKYmnVqvkleEVmBsDAbWtUYy3yIiSfYpHrnPMBmQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 34CF21F000DA;
	Tue, 22 Dec 2026 16:54:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958474;
	bh=Y9E/deOhG++T7MgiGBUjXH8wN02EgtFeWKg4H+4+1Cs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Qk/gn0iV3v+emzu9fvyvSVCoYoeHp5JD4CdQ/TDqdnPhKhClMc2ytk+rWSbykkIHi
	 o5NXj1Wp5kmDFs7oRuoUOv/fNPZCmW2EjPBQhlwLKZzS4Nw2jTdbdVUDg/AwuZjbJ0
	 b02pponCNMM3S3dv3OF9xwdi/loBNvm44UaE/3WBkjBZvXRkTBQKC5QKkgfb2FBI1W
	 9vvDoauy4yHEIuhgYLAALVZGUHxAMMNdYqgclSPokRY3TpV+6zcOH+QgdB71xFGtZO
	 lkk/nqkQGT2ADkw5neIWMeloWxTL9QFkMDpDrBgnDTP++V4P1B2/0B8VleRtVWgJoM
	 nN/MZHRFo092g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B33E6569AB;
	Tue, 22 Dec 2026 16:54:33 +0000 (UTC)
From: Thomas Roos via B4 Relay <devnull+thomas.roosesweb.de@kernel.org>
Date: Tue, 22 Dec 2026 17:54:40 +0100
Subject: [meta-python][PATCH 11/12] python3-pillow: enable WebP support
MIME-Version: 1.0
Message-Id: <20261222-to-meta-python-v1-11-c8dba9241292@roosesweb.de>
References: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
In-Reply-To: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797958469; l=1049;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=T7yOLKdhLX7kmvINFZZhvEeKePJ9znHRX5lBcHdYe2A=;
 b=dBKMHh7eXsk2pX5G7Wziw9jbAZ6O3jUgxvE3uR3GHxD05imdfD0y1Trni9b8ZU1F2lLx5ZCm2
 Q7v6MNHl/rhD8LySqlwjPo0v8rvFxjEY3mYUM//8XXB4ePsSzBXMvi3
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134879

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


