Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28731.1796028436890783396
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=bjO39Fvw;
 spf=pass (domain: gmail.com, ip: 209.85.210.175, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b5c3288e6cso3991709b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028436; x=1796633236; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i875ztXsqmYrUvtTNzreJ9FVgAR7MnBki5t/64h/zvA=;
        b=bjO39FvwzKhJT5OHhv+BoNzpo0pE0sk7hZIM7f8Nr9ha3+rvuAohYTPJK76AApzcA+
         AZ+ATmnrYv5r6HecvTrtu3GhF7EkVfH4iI4KzwJOZ8pU+x64/szPkZ4SDXF9LCXh8183
         5zUQ5uXDvMI3IBJB8twCb6pl/jvwtB2+4sbBxYuxm5opF1ZCpc/7bK7/besHD8AYA2ef
         tX6JGcBBnoyLT7QBm27IRzTNVlJKRbNx/7utge62aDxKZQhKwPaQUtuNfI19UDLIFjZG
         kRrjzurFcnPb3cVGmvWaVi72VhCX2WRDmcOPaWfgkObBbNTTDL+UnbmMAZY08lgXON0k
         5reQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028436; x=1796633236;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i875ztXsqmYrUvtTNzreJ9FVgAR7MnBki5t/64h/zvA=;
        b=Hw+tWqoHrDHVSI1Mbz1fLo9ltsT9wRrSfRpImnoCR+v0tPiYwNG9AU30sa9yOf9H+v
         rqbbEJHywFJqwKB5c2h19dQNhAo9pxkyUnN1IaXCouvU5FyGkyBmoLWmk8Ej5fAR1Oc1
         rytDstFJke2VXl7gB6o8kNgF7dwAF1YFUPPn5NrpKwUMOEse781qq0Hs+8ZfbVFHAQHr
         jriZwNP2mgt40s/FuAqpOFqSVYiWEPxdiXQ8C+/VRhumODktXMYAtQJsHFZXOWr0LcCf
         PFFZwdRX7O0/vh8DsNjbWnLnN4/l09WBOPoXfIpd6AiXuf0HP9Bl6XdeOLVRfOcJa7QF
         dGJg==
X-Gm-Message-State: APuU4Z8nddH8OewE58fVqPVaYGarb1XgVXKhKCyUWHWtRxBlZH9c0qiE
	teV4vMXfxvScZg77vMgRElCrOb1Z2IOGWaoc8i90Bu4fExe/cSrap7y34kzlxb+5
X-Gm-Gg: AZFdTZfkakyTLtUWgememD84gzM8jgerl15NOKjsfZbdYwMAD5rNOfqUJO+uJ7309Wg
	v9G7/dhN+lsZmxOBsbWFjWKlwhOoJIc/2aegOSFEITQUr9/+/joDonQ2s8jOZwh8sAyWExs6ZCt
	uEoo6erCu+mrp1UoRSD727YiJOrQH7YOkFSP6ft2fQL8pF1ehdhMjIli/UGpfwpXMBBuwdGd13c
	SLMXOnxmmbf7cXS7uEnb3S0z5RzpBPzUlguYSzZqEQXZ0mlmPUfhxhsubXA5ALSwF2oP8x9ymkI
	1J1iM/d2UWUwDhgxiW/KHPuatQgIelcr7C/hoUaI59nAS2U2p/C7evVI3ALp3NHqo6ppkEucNXo
	k756QbfuUTFgDdT/2MQi2pDNFn+qdxFapJAruQF2ecpFxgT/N1Z0m/SwzFDMdr7mMcaHnxIa1Sx
	1vOxNWz76dAa2SakGEVPcHqFfzxS2syqvSvcOSSEU1/Az3f7+M+7jWdAPs6yC5zwlBTYBgJykVL
	XEzrfWFyZZFeppNTuBxSjK6w/auVX+p7rpPyWeQF47xmhF+k15Fq6q556fHmOJGhcdPWt2xSZOy
	iv+hNHoqLTq8bLyh8CzXEu9TGP+8FhlPds+rftkP3GYOPhK9FKj1vRwFc1dL03EHaGglflYcU8Q
	ymo/DpGISQ6ePVWwHwwcv/S9Lvws3v9uXWp/4XNrDlc7RaUt99+Q8zIxjxsvQO3IsO+RhnH0Ov4
	IJJzUDiZvII2+L0Bv+lgpovwQEtVBCO65Crf62/opq7IDm4HhN5N1ybEVphzKTjCTd9ZvPaLwXe
	SliEBaF3eJ+aASGh4qRKizvxdEZ0/okbIIuLZPN5DzEUW8U3WuXzCpwmZCDke2X5l7taQ+rLR8+
	cIFl
X-Received: by 2002:a05:6a20:4305:b0:3f2:acf8:6ffe with SMTP id adf61e73a8af0-4014db57d9cmr37837345637.35.1796028436254;
        Mon, 30 Nov 2026 00:47:16 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:15 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 30/72] linux-serial-test: Update to latest tip on master
Date: Mon, 30 Nov 2026 00:46:01 -0800
Message-ID: <20261130084643.1500716-31-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133467
Content-Type: text/plain; charset="utf-8"

Move SRCREV from e3461097252e (2025-11-06) to 6a28493a29f7 (2025-12-15), 2 =
commits.

Sets HUPCL by default so DTR/RTS drop when the port is closed.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-test/linux-serial-test/linux-serial-test_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-test/linux-serial-test/linux-serial-test_git.b=
b b/meta-oe/recipes-test/linux-serial-test/linux-serial-test_git.bb
index 6e3df371b1..2837a1c7c5 100644
--- a/meta-oe/recipes-test/linux-serial-test/linux-serial-test_git.bb
+++ b/meta-oe/recipes-test/linux-serial-test/linux-serial-test_git.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM =3D "file://LICENSES/MIT;md5=3D544799d0b49=
2f119fa04641d1b8868ed"
=20
 SRC_URI =3D "git://github.com/cbrake/linux-serial-test.git;protocol=3Dhttp=
s;branch=3Dmaster"
 PV =3D "0+git"
-SRCREV =3D "e3461097252e51fc527839884e77449cfd976701"
+SRCREV =3D "6a28493a29f7b941172bc58cf4fdabbf8109022f"
=20
 # Upstream repo does not tag
 UPSTREAM_CHECK_COMMITS =3D "1"
