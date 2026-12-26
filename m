Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.39017.1798270104701533353
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=diHSa10U;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38aa42d64daso6449650eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270104; x=1798874904; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sT3u5tcG5/aIwxRSjJkX4/2NGdo2k5CTxrtyy3v15aU=;
        b=diHSa10UDAGFjilDK2vqfSP3LX09dNB1JCJV8AxX6fklzQqH8EJ0y0giUymLLJQbXN
         qBR0EFWiiaJkGqdkdzDC8UtUzCWltmBVFTUtqz8Epvm7P7jZAPnZ5hIea3g72vWbT9ab
         d+5/ZxRR1zsFvvMtePKsEd/J+Z0/nEmddFGQZXsTVYebB7WBTKnNoKuDE0gBHKHaW0c2
         xTB61d7AWcmh4PNuI/7XZClaSTTSs8N9+S2G+wTWWaH43POJXBSeCEu9oMfpfgtaL3i7
         J8dlnYmRSREapGuSwTMeifnnOZL8LMPsRJ1cGiW9tH8K0El6vJ7g+JKWyTfCqvEQ9Vyw
         zACQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270104; x=1798874904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sT3u5tcG5/aIwxRSjJkX4/2NGdo2k5CTxrtyy3v15aU=;
        b=XfVwHpcRgez5tG/VDffA5RtbJ47lSlejenIvDQkYMHi816nOJeybD/Z3TppaVOLJq9
         841mNnfW3AsWzFzcEqEvARtYxH4ufSmtj5cSWMDFsE9Zlb3ENj3EIL6hotMyYT1qcYe+
         kzy17qFCo9SKnNs9nDO6gJC5h3PFstw2/+XWzRtylEeGGcN5FEKzBQPMECXIUzUAIiTK
         kdY0rT0e9wq7xUFGd04xJ9M+PVhQzRKWOJ1Wphkacb5ODKv041s1BRQgld0tPI3imPaz
         9AmaD1O44fcvuo8lWPuargiH8kig1V4DqsD8ae4toF07Y6F/5C2UJhs9p7wlVciiJ+Uv
         mY2w==
X-Gm-Message-State: AB4q+uH4ATa586LE7dXQ/2h8MViWiECnfPiJCWKvep9wjNfHKh+EAC+L
	N4hKk5lpgzZWypLWo3Ht2Tsp6pT1Y977z6w3bwph+n8SLgznyD7+OVQE1mfX8ZLvXaw=
X-Gm-Gg: AZFdTZfMB33g7ZqfMFzx/5dYcxNx893UO9zD8konRkHihTdsPrxukeQDnPJEkNgOBOQ
	N4hm9JZGotFGs6bkY+GEEO/cnE/kihovfIwAbRPQ1DIOtN/9PkP46rqLYs4fUqsSARax57YUd2d
	62w1YdinJouCNiEuNavRi+KyoQ0bgIyAD1LoHIGq8fJGQQBHwgtPoJsG2FWeg60qq35oSGg8oCd
	B3iXS/7l3by7TiCQMUe91XzQWlyoDwxHk1bXxJvA7fw45K2Mgl6U51fXzfisdLlI0eSSH9fWMQu
	bubaTKeH8RWHZ8brZ40WntOIi0CT2f/qKt/CuP6VKOLVWIZpu0j11cNwdiUCdTG/Ozoe2gfgpTg
	p4e4d25ec8Yt2PLnVGC/ND1PAXcJ28KO1JD/GCi2Ja4M4EqZW1qCXtO8MJM/bRmi91k9rSaDw0B
	rPrFqiqrbBd5AgQPsu/vps8286ivqEXElU2cJ//aVUxuUEUkp1t4MTjRCK6rFSgNBJTDH+WImOy
	VT9TYtnZuQlBP0884BRwehAaODAbJrTQtuCz5vlN/xvG9oMixVff5lPo7q59Q/p9qtMti0r229o
	6Ws7c+II4VVs6BzzFKS1y4tMfYjaCeZJ8Lkc0jsqgR5Tk+X51yJD8qZq5QI36ZTmeqGaAHfeBiF
	LfJxQbwzxTZFmqvEfPHo/CzbYyUYUYgo7WnN/ne49XLYwhZqCfXOa7Hw46svyDMavyocCNACXwU
	djOvqehhc2TiWawThP+vUNIvsA/oBak9tAazxb8mRIVbYiT5HfOxh5j1apX+8S+gGkYKR/92VVO
	F/KqsrmGRnhgkGlYcwC7GvdyzqF6S8DIoBtKLj2e18WK8pHNvu10sOMHM3mthng23XiTedQJRal
	wQfBggNa8bxDtalAaSG6mcM95w==
X-Received: by 2002:a05:7301:e26:b0:38a:468a:3b4e with SMTP id 5a478bee46e88-38b182ceeb8mr20849731eec.9.1798270104015;
        Fri, 25 Dec 2026 23:28:24 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.23
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:23 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 22/22] ptest-packagelists-meta-python: Add recipes with working ptests
Date: Fri, 25 Dec 2026 23:27:59 -0800
Message-ID: <20261226072759.648047-23-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
References: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135079
Content-Type: text/plain; charset="utf-8"

These 31 recipes inherit ptest but were not in the lists, so their tests
never ran in CI. The ones that take more than about 30s go to the slow list.

matplotlib is left out: its tests need contourpy, which has no recipe.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../ptest-packagelists-meta-python.inc        | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/meta-python/conf/include/ptest-packagelists-meta-python.inc b/meta-python/conf/include/ptest-packagelists-meta-python.inc
index e8f67df2a1..5fd5362fca 100644
--- a/meta-python/conf/include/ptest-packagelists-meta-python.inc
+++ b/meta-python/conf/include/ptest-packagelists-meta-python.inc
@@ -13,14 +13,28 @@ PTESTS_FAST_META_PYTHON = "\
     python3-ansicolors \
     python3-asgiref \
     python3-aspectlib \
+    python3-asyncvarlink \
     python3-betamax \
     python3-bleak \
     python3-blinker \
     python3-breathe \
     python3-cachetools \
     python3-cbor2 \
+    python3-charset-normalizer \
     python3-configobj \
     python3-construct \
+    python3-covdefaults \
+    python3-devtools \
+    python3-genson \
+    python3-invoke \
+    python3-jdatetime \
+    python3-jsbeautifier \
+    python3-libevdev \
+    python3-lorem \
+    python3-odfpy \
+    python3-olefile \
+    python3-path \
+    python3-pybcj \
     python3-pyconnman \
     python3-click \
     python3-dasbus \
@@ -76,7 +90,9 @@ PTESTS_FAST_META_PYTHON = "\
     python3-pyais \
     python3-pydantic \
     python3-pydantic-core \
+    python3-pyee \
     python3-pylint \
+    python3-pytest-httpserver \
     python3-python-dotenv \
     python3-python-multipart \
     python3-ptyprocess \
@@ -90,6 +106,7 @@ PTESTS_FAST_META_PYTHON = "\
     python3-pytest-mock \
     python3-pytest-picked \
     python3-pytest-sugar \
+    python3-python-xmp-toolkit \
     python3-pytoml \
     python3-pytz \
     python3-pyyaml-include \
@@ -101,6 +118,7 @@ PTESTS_FAST_META_PYTHON = "\
     python3-requests-toolbelt \
     python3-rich-toolkit \
     python3-schedule \
+    python3-screeninfo \
     python3-semver \
     python3-send2trash \
     python3-serpent \
@@ -115,6 +133,7 @@ PTESTS_FAST_META_PYTHON = "\
     python3-starlette \
     python3-tblib \
     python3-tenacity \
+    python3-textparser \
     python3-time-machine \
     python3-tokenize-rt \
     python3-tomli-w \
@@ -125,10 +144,13 @@ PTESTS_FAST_META_PYTHON = "\
     python3-uinput \
     python3-ujson \
     python3-u-msgpack-python \
+    python3-unidecode \
     python3-unidiff \
     python3-uritemplate \
     python3-validators \
+    python3-varlink \
     python3-waitress \
+    python3-wand \
     python3-wrapt \
     python3-wsproto \
     python3-xlrd \
@@ -141,6 +163,8 @@ PTESTS_FAST_META_PYTHON = "\
 PTESTS_SLOW_META_PYTHON = "\
     python3-arrow \
     python3-asyncpg \
+    python3-bumble \
+    python3-discovery \
     python3-django \
     python3-ecdsa \
     python3-faker \
@@ -149,18 +173,25 @@ PTESTS_SLOW_META_PYTHON = "\
     python3-lz4 \
     python3-marshmallow \
     python3-meteorjson \
+    python3-oletools \
     python3-orjson \
+    python3-pika \
+    python3-pikepdf \
     python3-pillow \
     python3-pint \
     python3-py7zr \
+    python3-pycurl \
     python3-pykickstart \
+    python3-pyppmd \
     python3-pyro5 \
     python3-pytest-localserver \
+    python3-rarfile \
     python3-scrypt \
     python3-traitlets \
     python3-typer \
     python3-uvicorn \
     python3-yappi \
+    python3-zeroconf \
 "
 
 PTESTS_PROBLEMS_META_PYTHON = "\
