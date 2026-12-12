Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32488.1797073463777218432
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uBARIdC+;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386d1859e1cso1322430eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073463; x=1797678263; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zv859QsWYiAj7QSSHSb5wcjo81tmKnfKQu+dtQXUAwg=;
        b=uBARIdC+QwB0KOhAObw5nQ6zsnjCrIV9TumRInZZPiCQKZyUmaY7GZtOG5TssII+yS
         WpXQU9J3nAI8a3ZyYT6/SSzYGyv90i2U4+1UZB+7GTC7xlH2Lg2p01dh8nvuQyjPSM1Y
         tWCPF1nTMGQDrCPlgt6gDvJ/sYXcesQ52ynFdXsVrTc6b6drCvpSoSttFwCCapacyOqO
         quzSyfAuMmL/dCklvE3Ef9Z7HpwA4IRoXuvK35mqfwPDKBzh6F6SSMPTG6LMslyeE4HH
         j74ENurug2PkErvN+TuDICRCvNdilN7H3+oSoXqEoNLCiVuwCqfBFhfpv0UdvgS2FcED
         wP4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073463; x=1797678263;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zv859QsWYiAj7QSSHSb5wcjo81tmKnfKQu+dtQXUAwg=;
        b=iFcpNbgtIkHyJVdsz9TI4k3D/fh7DdWbS3bJI2oWQaPvYOPZBOJCkBm1BUVyk+to7T
         AoiA2yVU2fOv6ZRL6I9EShLff5F9eMRUNhuwa++pfakKXpZ7IGxsZDio26ThNcX/ttEr
         MeYEY1yUBGyVSMjtZdkhDvvQIEuF10q/NlIZAxuHNlO4LkXM7DSMFioj1YZw/6F7jQI6
         ZXYCxM04F43NJtMnSjYhljvRKKbvTalWmuxCooY3Z4KEgUklYdFp3qkf1lq7fBzTVYOp
         JQxjeX422daLM/Lwgkh90egzf3qWratfzlxMmvEBx5EK5rRvUwAGpNcU0hKRSbYiefVJ
         8/cQ==
X-Gm-Message-State: AB4q+uH3r06o3F8FGifxjYgLATLCDYO35VCZABGIiZHylEqdjXFJG/KP
	3OifNjt0HwiQ/TVWzYoHiWmmGXGCanY8kjtMyHm2VG5MF8b20CAsUHRayKL3RoT+G3A=
X-Gm-Gg: AZFdTZdisl+P7KL5a3VU18prtVNgi/EdPEASLb+BJML3RLczm8VzPvlt1uCU4BG62i6
	oGeaRtW1h96f1jTCyMAgiP2Th9q8VyC5EmtOT9NXTkKSXnOjVlRX1KCHCpzNZFM+6LZvRLKOVzI
	q+2zJ6DBkGIVXlTeIweqJ7oHGGZEXn7fU09YLAXcKx/LjZ1Hau4J1dbBVj2+bkaqDRxYY2tNuC8
	1Z4/Nvgj96s/1fwiJPDeVXxwGOwv21SQTSjg9W0pdFDdNRFwZzvIDykfCUkhH4dGDFYe4gR/p/T
	0vOP2ny8hXl9Zl8J21V5+JE8tj2Iisk1p9b2N2Rz2jm2YICVQrK1PMTaVzbRb+KWgbS+3jjs7aU
	IaQ/uVANmZ/U1fXFQzH5wyft6F7L+1iv60ECY/r0VEPkWgzrABNVzujwB+iP8oEpK+MNQwxpVPX
	lPKGmpQW39p65SpAAiI2HHr6+L16wH2++F4yAFXV6KV17YDQG0S21gwANeewKtCkOTmV49GinDA
	APDDtXoZ2rGAMHDAUPqc+s7/h6w/dPU8IGxqwSfI1ApgnVG76wTnre7KP/wp3r8pIr/5ISvq0ct
	TxJq1wsKhT5guhhWOghWkLGKQuEMoFRmQcLQm6FDP9OvqbwU10eDMy8yoqyY081l4rz5X6E3I0s
	OVFVXKiIw7eZ+Qdl2hsqPBfCN548dIyzgkHSA6xU50HoOAYxnzsdXojvDDKa+4AWL2aLNSDX10j
	cik7CX2iUnDfeZfERVu1ZgwgPeHElCzT2SBJD+7mI1ksVm0ER0isLb+dev3+lDE/MTOznV1CYnD
	Y3B8e/dufmZDBhCRUALVV0PP2D5CSNeU9JiaqzbMqkC0/lsNFgDbD1vuFdklE1ypBSUVxoQv8bz
	Bkn7z7efV9Qv9lr0qxDahnmbsA==
X-Received: by 2002:a05:7300:d706:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-389f4bf0131mr2072667eec.3.1797073462959;
        Sat, 12 Dec 2026 03:04:22 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm7474970eec.19.2026.12.12.03.04.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:22 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH 1/2] libmpdclient: Upgrade 2.27 -> 2.28
Date: Sat, 12 Dec 2026 03:04:18 -0800
Message-ID: <20261212110419.3650853-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110419.3650853-1-khem.raj@oss.qualcomm.com>
References: <20261212110419.3650853-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134357
Content-Type: text/plain; charset="utf-8"

- song: copy the audio format in mpd_song_dup()
- status: fix parsing the third digit of "elapsed"
- send: format unsigned arguments with %u
- replay_gain, cplaylist: fail on invalid modes
- unit tests migrated to GoogleTest (tests are not built by the recipe)

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../musicpd/{libmpdclient_2.27.bb => libmpdclient_2.28.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-multimedia/recipes-multimedia/musicpd/{libmpdclient_2.27.bb => libmpdclient_2.28.bb} (91%)

diff --git a/meta-multimedia/recipes-multimedia/musicpd/libmpdclient_2.27.bb b/meta-multimedia/recipes-multimedia/musicpd/libmpdclient_2.28.bb
similarity index 91%
rename from meta-multimedia/recipes-multimedia/musicpd/libmpdclient_2.27.bb
rename to meta-multimedia/recipes-multimedia/musicpd/libmpdclient_2.28.bb
index ade2563be4..bba40b664f 100644
--- a/meta-multimedia/recipes-multimedia/musicpd/libmpdclient_2.27.bb
+++ b/meta-multimedia/recipes-multimedia/musicpd/libmpdclient_2.28.bb
@@ -9,7 +9,7 @@ inherit meson
 SRC_URI = " \
     git://github.com/MusicPlayerDaemon/libmpdclient;branch=master;protocol=https;tag=v${PV} \
 "
-SRCREV = "d783a769f8b486e247febaa0056022e4ca980990"
+SRCREV = "e8891eff18ec35d8d36b83c0816c1d913a319beb"
 
 PACKAGECONFIG ??= "tcp"
 PACKAGECONFIG[tcp] = "-Dtcp=true,-Dtcp=false"
