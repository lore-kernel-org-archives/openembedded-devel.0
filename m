Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10346.1797657122206035024
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=q+Y/KW7Y;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a456f1491so7757298eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:12:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657122; x=1798261922; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7VzB3XRMtdOhmRHWsJPpf2osmOxOVw2VrL9mUlNDbVw=;
        b=q+Y/KW7YDsVUfX93D51xf4JwSllHjCtKzL0p0w2TJpYXoTILF3VmlNodsVw+/po3WJ
         KX6zAqsvH67nJLUxC42dRWXI0dUM0j5XdANenAmN7Ywuq1eupfbPviOzuXKj8v4KDilv
         Fhtl8mUOO3WiQqGIS2VTi1va3k1eGhOlkUA+f63Ik9UHbydk7oMlWj4vtxzsfj62vEhG
         3H+6PinO4YupKV2Xra95RSJwQwVeRfX1Z9uMCc/PBn5xu7Bj9693tMw7MF0UOvcyp6nS
         TLQGDrtjUY9Zc6tHI5u+UlkPIlxNj160Wr4DMqvAWzigkkGFmgoktHg8s7Nw4pPLoBbi
         +rRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657122; x=1798261922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7VzB3XRMtdOhmRHWsJPpf2osmOxOVw2VrL9mUlNDbVw=;
        b=TZ198LgUbBREbJRl603iEo9KJlEeJ6S/bPoMz0PgbymA9zOOcQSgRdWtgHgW2f5wcR
         cYNgh2I+yU/2NUZXDOB7VbWKJoKNNhR2qPSEImHkN8RtEx7VjxsDFqVPfPXUV4qJ9pUf
         ck6LuGOZujGUfXf1hf78kP286xsfDGBZLgb7foTRSvBKvJm0gz8nsOVB3L/Tn/RmIyqv
         392zb3AGw2rnKco/M2/r2u3koGEtZanfrFjWdAWO4K55+591ohgltye7Ql+gb+V8iE3W
         5IMPiyssTrKNFQWcJn3Saa7q0h28L8MgkXqmT444Spt6EhjmQ+m1Y5uG7zirLZjJ2Ct+
         XgDA==
X-Gm-Message-State: AB4q+uGh+Ad2Hj9WQe9vXcowxPCSMzq1Wk6FTByMjMxM++mIPa6bC1Cs
	JzIprsv39x43XJJnuJr47/k1Wztc8b5EyRGqCuGWHK9cwcRrk+LIKMATiM53tk1wUG0=
X-Gm-Gg: AZFdTZf+SH1uAdWRzTyN7RrJjP8RjvPTODyOugwXOmARSYUXAZvpWbvqWCBjnFcF7lZ
	9eB16VzGjNN96Sw1aSlRsZsbyI/SRWVw07ghdVq9Hw3lf2xieVoHLNZvHgIBrf6lXKPJpfofG60
	8stZwNCdyN2NXyI8xJHyYHUjH9c2VFLbw0nGUMQNK/RvGbdwPMJHAGtS0myypTZfiQVy0MWz1Rx
	YjIGnCvdbfuzDjo2FdMCMRXtLlBXIEw4HPSi5kqfnOdo7e+RlL7Xg8GevmB86BSF8VTNMMaawy8
	o+GyFc5VeyPrf+9XXSRvjVrB7QlyFyCO4S2/TIiqiC4fpyIXjk/s1tVOr+iGfErE3yvD/Ud6GD4
	MsI9Aig8MWKYn6IunvhjyyFZClvNm43A2w8ttdWjDZNw+5b55Pu5XNgRLq5/MxNQ+wlTNPiNUbz
	oiy1jAZtPOkjebV/epdrvA9Enxi66DhMoHJkAeDzHim2XYmBmOhlO83lsUSS0Tm12W3y574RHEf
	UlUhnnUZdfD7zx8/KOhAq9ZhInS2EGB1e4BTGmDhThNm6ZGoiNF79nXoon1CP8BEEWNzt6e6rDf
	RNmG/3l2z9iYwTQkfodVpPUNjLZg2Bf6a+Pd4TNECzPJCo+XvUEMnHWx3yaesNtQmeOaHtbzCI8
	wlPLldFMJH7J6dtKdyOhxCtXjjEUllKAKJr4ThR4KdBskDwZRcgwLiHj8hTCBYRug1leetHZ6LM
	FaS/3N5nfZPH4P4P2zAjNGN2In7drxDkbStYS/AK9acycs0lwczQltDsR/aqrGIwTfGDU1XgNeh
	7Aaw+0vmu3CCda96ItFqLYYJnxzfRSC4Oprcxp4jhorNUWn1RqrVw8tPUZAJQFnbf9UNi5RlPCx
	NeEAq3EclOTY+VySZwYkU2sDR5zqN2IRInNMkjp4dGHqERw=
X-Received: by 2002:a05:7300:2d08:b0:387:4975:eb1a with SMTP id 5a478bee46e88-38a9a0b1264mr1179848eec.29.1797657121512;
        Fri, 18 Dec 2026 21:12:01 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.12.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:12:01 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 15/32] python3-types-psutil: Upgrade 7.2.2.20261216 -> 7.2.2.20261217
Date: Fri, 18 Dec 2026 21:11:27 -0800
Message-ID: <20261219051144.75146-16-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134682
Content-Type: text/plain; charset="utf-8"

Typeshed stub update.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...7.2.2.20261216.bb => python3-types-psutil_7.2.2.20261217.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-types-psutil_7.2.2.20261216.bb => python3-types-psutil_7.2.2.20261217.bb} (76%)

diff --git a/meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261216.bb b/meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261217.bb
similarity index 76%
rename from meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261216.bb
rename to meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261217.bb
index 44cceb272e..4f8be79ebf 100644
--- a/meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261216.bb
+++ b/meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261217.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=ec038232ab86edd7354b091c54e190e2"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "679bd9e62e67b43f5ebcdc1f37f1442f25d5456e94a0223f156e5e2646c8101a"
+SRC_URI[sha256sum] = "750b33c29a19f4932df8de26f583c29220c2b830261a682310dc09520d468697"
 
 BBCLASSEXTEND = "native"
 
