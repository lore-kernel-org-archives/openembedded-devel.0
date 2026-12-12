Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32578.1797073478984149605
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=o4SUE9/5;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38699cf08dfso2518672eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073478; x=1797678278; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EIw8kmMHlfDV5DMD/Iw7c2KxWQVnRxMw+I/vDDELmr8=;
        b=o4SUE9/5Xas5kNmNI0e/dF00C8tAljuwGhnqho4RhBUOcSUBCjZ7EGgjBE+PqlP11U
         E33rD9n09NaKdWJZaRhMTahpqhPdbs7HGsWfmRZnWGotCp2Ia+F1a4UZq/ebSsUeoiny
         h9D0q3jpwYlafP59R8JBWlgKOIgrvhpL3kIQAnjjkjmijaVjbJwI5zDfHTMCyvVvrQ/s
         acD5g9YWWpbnZBm1YFo10DLdQ2o6tFwci7TJJ+sZ3lJwSnrf1vuvGzalvcYtQSwZEbUB
         6cLQo3TpthzAVM3g7la/CGV0/iwJIJ336EkWCvm/lu0Qsl6axpIDcq9EsmCdMhZp452p
         Y5lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073478; x=1797678278;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EIw8kmMHlfDV5DMD/Iw7c2KxWQVnRxMw+I/vDDELmr8=;
        b=GLOWBdc+FdsG+I6wUksCrRqWUiMGzZUusCfZDgk333lBbubORmh+ZbQu4LG6ACckc4
         G5wCZ3GvTW4vc9dZIyilMcwaQGTgTLRnFz43yaYhe4NCMmyJn7XEv88ebt9Me4lKTqG9
         7TtPw+KSq2hZkGrvpmIVZ9E94he6JQ7QKDfULOYAazbisc7OqDyFMPaFL3fSOjdQneJZ
         SNuU0C3e90h6NnLRc2UsEXbLGRsWOZp2YbTIqYsf4VeJPinbU4hgtypUUOZ2P/mXNUmr
         CgYRzoV56VeNu3UcI8iRU/oPQ3V98y+YrrLm9VMADiUVIzSVzlQmCdN81te6Y59hf7o8
         Yqyw==
X-Gm-Message-State: AB4q+uFQd7xIPulNDsPEUnuQKhmHTyAPPmWSCSIi3bRi9DJozW5tza4d
	fFGXL9v3pJsT8aYxt2QCs4GRCnzVDQvDzKEoRp7K0EUivVOLozoBScm30AGg2O996P8=
X-Gm-Gg: AZFdTZd5wSlyY83opIMsz7Q+mbPKom5+RULF2FhqXEXoWYhx8nEJ5Ian3H1EuUS8/n/
	tZUdasANh9d6ziL2u2e/Wo8SRrYrhKYxLwdUAv8+zTVFbWEMeZ9uDHs9WS6OhBRdtDiVwPRYjCP
	d6oKS76Arpuhn1CT6juxuOl3ckqnKcL0OKBSXX4DRMjaCbNniajRHCQYmnSnBsDUCM77qP9qF6h
	nAPuImAPmRFviGj25Gc4tVieTTGNOq/40iHQ9v6FsGtlHiUDKicxw/j6GeVLFjlcBrVPt/GiS9k
	y13b09wR8V2slnhlIDEzzYL7A3a1pZVLmzSALG0JgbG36N//oHtJ3UggwZ3EzhJTosVUOwfkinq
	qmo5tHCj6zYHWaDnhn8CU1VEGglAaffMeU3//OqBQtYUv1rfF4XPxp/F4NJPQb7+w6KD3/D7AP8
	tBJKQmmB8E25GBSmD9FQgTXG3mN/Tcxs/Agc+7hXhSwKws3j5VJUbY83oYMt5vC9+dO/41lZiLV
	OIqz470pzoZjtQHe4kxikD/D+3SISkx5HDQBslR2/px7XvoZ/uxKhkz4wzprSe8oXH0BDqKr/Hw
	yII0D2YSh+Ib8tyxllKyFq0jmIEPOsJf/8/WK7vUhYD4p3CDCDD4BDVc1q/j3UxqUvoNaUwx3Yo
	zhCEULN4MpM6cjPENVFK+5QkRxSC/G5cFXHFQ3yEn/Gx9qXGbOeaPGwKNljLhzawaEkpRDWYOaU
	AMdJHZJG2bcgeh7NlCZuAzv77FLy6GM7O/UPnyTRfrTCiAONs1thXEhgRpOYUtTw+VD5N96KS3t
	LSdSxI/aosDdXCDBYDbyQmF4m9SCyg6XhQxJOe9voctFfhjwPf9mfLWvsvndEfbSdOP1MNdIo5x
	JwvuE1IS2pQ5K/Pue6x4HHUuGw==
X-Received: by 2002:a05:7300:4313:b0:386:ea31:7123 with SMTP id 5a478bee46e88-389fc953202mr578206eec.25.1797073478310;
        Sat, 12 Dec 2026 03:04:38 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm6881000eec.25.2026.12.12.03.04.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:37 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 06/16] python3-google-api-python-client: Upgrade 2.204.0 -> 2.204.1
Date: Sat, 12 Dec 2026 03:04:21 -0800
Message-ID: <20261212110431.3650968-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
References: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134371
Content-Type: text/plain; charset="utf-8"

- validate universes for custom http transports

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...t_2.204.0.bb => python3-google-api-python-client_2.204.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-google-api-python-client_2.204.0.bb => python3-google-api-python-client_2.204.1.bb} (85%)

diff --git a/meta-python/recipes-devtools/python/python3-google-api-python-client_2.204.0.bb b/meta-python/recipes-devtools/python/python3-google-api-python-client_2.204.1.bb
similarity index 85%
rename from meta-python/recipes-devtools/python/python3-google-api-python-client_2.204.0.bb
rename to meta-python/recipes-devtools/python/python3-google-api-python-client_2.204.1.bb
index aad93bda4b..c464a1677a 100644
--- a/meta-python/recipes-devtools/python/python3-google-api-python-client_2.204.0.bb
+++ b/meta-python/recipes-devtools/python/python3-google-api-python-client_2.204.1.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/googleapis/google-api-python-client"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=86d3f3a95c324c9479bd8986968f4327"
 
-SRC_URI[sha256sum] = "383e30162a18d39854ef119163b624cf31ae40473842ccc5baed2375c67abafd"
+SRC_URI[sha256sum] = "3ceead4353da46a8f9ee8b72e8685a548e9def14ccb4bb98b53d5f869c2f2391"
 
 inherit pypi setuptools3
 
