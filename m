Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28762.1796028516726842752
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xAjGDkM2;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3863db981d4so14271183eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028516; x=1796633316; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gjLadyP5VVFRu0oUO0Ya3BKdMXLBOetHGEeS8bGxn44=;
        b=xAjGDkM2XM9Qnf4k/7XIjdb+9idt50QEAr50SqmfYrP5F35adX6w2Ta/FHGQhL/09E
         gTV+FJhDQ0s/PJ737fvM7MImHLCjRGWzOModDuwtoY4cWDssDc32k9qswCe8Q0WDnQlk
         IHWkVMWIeflMBKEqXIEYF/qrIIVxEvPTkC9qR7jhWToXHOLZfrq81o2r/jmwenEo7ASl
         D6d3YPK7tAEfrUo2WZnFuquNZ+x5k0M4hFQ1+muAa1/5MzQM3gUSX0mSqr3zTKt7LxH4
         a9PqVCDjQszE3vrOMIzMhrsc2vsaCOrKewn0bHkZWsZPYkp8SW7NNgLE/jLgPXzIyoK5
         /0NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028516; x=1796633316;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gjLadyP5VVFRu0oUO0Ya3BKdMXLBOetHGEeS8bGxn44=;
        b=Kal4hbpArgCJOepAbRPNhSbZNf1W3xY1+0/XzYXw23cCe7WrUPDMGHbWRHKOXMIykn
         VUqdnWG4+YLfXeTi71HzaCDSXN26p/b+gSKDby3vh1RgXLigc0ZaFDcixFtclSXn4DmW
         ZCLaKT7p5LnOgBT/xHeK2Z2cW7jR2IlZpmhW+zFtdQoBT8nU3IGdJkTDQ2+lcQJHGzsI
         +255CHgdZ+1CeRmd7FO/x4gHJBFd4WWfpMeeOj7TwOZX5VADwFA0z6Beepl0mxNS0y7z
         K6cp5SNKAjxsU4ULk7g82oWWs1PICVNMWz6vJfj58r7FSLkyVigiIbkX268qLJn3/WL4
         LIzA==
X-Gm-Message-State: APuU4Z9rdgKg5vqO2gb7p/ZP52ek8WLgC2m+sDj1lECL1iy+g/HfgSEy
	cHmtIEY2bkoWpfXOGubLvWneI8tntGoLAyAiFq2c/XSfoIfXvv1BbgGV472B959i
X-Gm-Gg: AZFdTZfGRCoqsik/NAtP3huj6IOBpNnSWdmGtZZ5XC6hqYccs/mJ66s1Tw/nFH0mLmZ
	+C+uJqEwcVI8aKSkQtxhVs6X1pCCUfTGg2Bmo0BlXuyB0oB7Twi8JdUPLLMYDmXymfEROUDoVoX
	ydLuGSDHkJvricMlAVgZfp0Ff5GHfDHFeO9tdo4mbKdhSovSMMsTUqmP4SXiGfaTClGbC0U0dvV
	a7Ty+YJGQ3iVRldlwoaMvUeCRz0HNjIT3UC+Dptg/Wc0tVDDL7OJIC2ZehHzYNUnhzQPj2THLIy
	C3/OhValq+slyG2BJhdteFGGCGTsacHe1FrlKvHFNfW+MyQw1syoWckJtq36R668UJL66cv3pZX
	jW0X5Nhs+JupYxchR9wM2vZaGPG793njt3rRyZ5TDcBKFugYAJ7D82c1noYfFj9xnIUWZJSKqva
	c7NsUe9MuxA7HhJtxUTscxGHvUkl+wkKyoMK31a8R5BA7VsWVR+Xqtb1PFiLUW7G8QuP/EoD8oL
	NN8+0AOWAp2GD6Gtz5W6OZgNF6c7hxDD2Lf8m4wxEeMmF0hX7cJG8xHP/XIDjK59zwLcuojfnNI
	3e4wNz2JCS7Np7pPTfW7wR3GK6olM3Pdg7MVBI3GEoikPyYxjIz/aita2kL5O8fduvh6JsLdbEo
	3Hbj4GoQM+FOQVHdZHyzaDHMtpRGjmjias3nomNztfijzOBYKwsUNoouOB16Tq5vXRVCPprz71t
	wcvGbQrU+12XGxDjzoF7R/oA76EGccKKG+NTL7YkxYjjIzez1TVPFZoh8p7DxYuyZEw56SiTuKe
	1qENfoQ5+fuO/hFjAWBU1j9Zi8n5qRGnf/mxjLF2aMCP2aaA1JkH4vFqekEd3Uic8ph6lLoJ3Ul
	YPe/WUZXV3lJBhRa+eYMeztFIQ==
X-Received: by 2002:a05:7300:1c1b:b0:386:9d31:2d18 with SMTP id 5a478bee46e88-3869d313208mr25708965eec.0.1796028516048;
        Mon, 30 Nov 2026 00:48:36 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122382600eec.11.2026.11.30.00.48.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:35 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 10/22] python3-msgspec: Upgrade 0.22.0 -> 0.23.0
Date: Mon, 30 Nov 2026 00:48:09 -0800
Message-ID: <20261130084821.1501209-11-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
References: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133520
Content-Type: text/plain; charset="utf-8"

New features:
- convert() accepts non-dict mappings for TypedDict types.
- JSON Schema includes defaults for dataclass and attrs fields with
  builtin list, dict, set or bytearray default factories.

Bug fixes:
- Reference leak when decoding certain tuple subclasses.
- MessagePack encoding and type-first-use races on free-threaded Python.
- Invalid UTF-8 in JSON, MessagePack or TOML input, and invalid YAML
  scalars, now raise DecodeError instead of Unicode/Value errors.
- Fixes for generic and PEP 695 TypedDict handling, Decimal dictionary
  keys and Encoder.encode_into buffer handling.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-msgspec_0.22.0.bb =3D> python3-msgspec_0.23.0.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-msgspec_0.22.0.bb =3D>=
 python3-msgspec_0.23.0.bb} (86%)

diff --git a/meta-python/recipes-devtools/python/python3-msgspec_0.22.0.bb =
b/meta-python/recipes-devtools/python/python3-msgspec_0.23.0.bb
similarity index 86%
rename from meta-python/recipes-devtools/python/python3-msgspec_0.22.0.bb
rename to meta-python/recipes-devtools/python/python3-msgspec_0.23.0.bb
index 23bfac7ce4..e331d0769c 100644
--- a/meta-python/recipes-devtools/python/python3-msgspec_0.22.0.bb
+++ b/meta-python/recipes-devtools/python/python3-msgspec_0.23.0.bb
@@ -3,7 +3,7 @@ HOMEPAGE =3D "https://github.com/jcrist/msgspec"
 LICENSE =3D "BSD-3-Clause"
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Dc21402f8022478021f697044388b97c=
4"
=20
-SRC_URI[sha256sum] =3D "0a13624a4969159fe35d8c2a3d377b2b61bbd8585e327440d5=
e52725affcce38"
+SRC_URI[sha256sum] =3D "a0d57d3ca7734542eb6861e72d974ab051e6cf73ea6b01b263=
f77170593362be"
=20
 DEPENDS +=3D "python3-setuptools-scm-native"
=20
