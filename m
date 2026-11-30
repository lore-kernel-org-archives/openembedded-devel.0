Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28559.1796028453861470667
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=apbpZ0yc;
 spf=pass (domain: gmail.com, ip: 209.85.210.169, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b2382bf051so5232504b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028453; x=1796633253; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PgM/h16Mkk1wbdI1c9Ct2Zk65qyVZhQF+vKheS65qew=;
        b=apbpZ0ychfquZ7mPP98Y8A7sfemUGBAwwfpGdLZ4zFia9MRhjxFW4h7NMnpIJl+Z7z
         ZXn3LY/fJd9iKIdzirOmjIjJWhBOcBXKslCXrr+MdTKaTZlwUiachF314XH5+X3wbe0O
         4Gh+8NfSxXWPZmzJPzoi4XkKcyPBAXWsAMxDEi8qZ0hBHGdlhgtXIix8lYh1MGA9fVbu
         ysrtOcQziQXJh/Gr9o+NVvdlIVcvtUFcrUMq0J7Mj/Z1EYdJWCbsHLfrVL70eom0c8jJ
         156KZViQKyoiJtt2kNIb8U0jEjgy6x0z8dOOY6bElaXx2Hx0SaZokJxnsBaklFALA/sj
         sLBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028453; x=1796633253;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PgM/h16Mkk1wbdI1c9Ct2Zk65qyVZhQF+vKheS65qew=;
        b=yEXlWlSavjdoQR0b0gJEyUjLbQKA4E1IWomqEZleIZSGnDxoeP2byc2aN+QY00kDQ3
         NmT8ZKpmD+9v7OWN8/xt+8aUtLn9iIaDt3RE65Es741mWhnq/IIIOQr/aB4dR7bmc2Yc
         mLgOXgV0K3RB/RLhkwyLh+dtz+Aj3+EnYFu6/rRCJZC0XlKEne8e/TZHjOy6tC1jMZS9
         9OJiSELdSBKQlTZI31yfKUZLwFe03F8rf2fPPqSO6OuI9qq074EjLb70i9Y2419B/QK/
         FasGcMfS1cZ5yNUFIHMxlz/phP61VS6DSYGCLnKVp/iWWlCGjui+NIUny+buuvho8nMS
         H6DQ==
X-Gm-Message-State: APuU4Z80RSeWPmiJpfBV4sqCdVbNk9vUayZ317FtW+cWvG5Lus96WWWH
	O11WJRaACRbhsy+YLkQsmH5qyT749Pk0GK+mmiuE8PCCAUccbCDk1QGHt2StEFTn
X-Gm-Gg: AZFdTZc2zTig+Vm6Up/cw3AeODDYW6mea50y1Os+pj8FyLcUodWm4qJZZ9g0eieEqh8
	6yJFVwuKdZ4V1t8yaoTpaXf3j0cu3/Skrdi/70iiCvecW3J2z+5EH4+U11T4IAjybrViMUCRCfJ
	NYUcB/5DAZywc7FBp2ZnHHKJfzkqLQ5UUE0AwYWa+dr+9hG+MiFA+cDr7eDT/jWOQIGk17u7IfC
	/7VqmTbJPUpnX+3fG3miBWhVUGy04WzHmbSTsmh6HYKBAIrVZeQI7huyKy978LUQ0qCehoWUOKa
	OQOh5NfC/8Pbw2XYCFYWJkiGKQhLV/fJnC115My2oshCVtd8YmkSJS08LkwGDwuF5GKZrkKw4X2
	80zAFfBUTEwpRJdWhYUGFpctIh88SiDPa/kRjQBo2HEcmoFzV7LMLaJNLie+fJYTnG3EUIdCfbg
	ZvVLCaNCOGzMT1V0sjJMyw3zE5o1ytD3EpsGW3f+PBMh3CMx1D6m9serwUlcEWUbOWjnx4KuZH7
	/SjUEKO4VQdt2Sp6mhdXXK36CjH7DgYSBv1KeuJOC3IkL2f2LcNJ9H1IVaSB96SoTNUE8srbDUT
	TVwGBBE0uUDEESXda3zkekV/4KYfLb4gN0PHk+3f2dc3T3PKJd15qDXaGPcVl7SCgZwVB+oJ/+x
	hl2NFenV7s/VCybNfI/Lx2VY5UZv8DZWWDRKfUCYEYnfa3e0v/TH0AUex99PebHvOJ7Wjo+erQ8
	duoneGjZelZLemERANqvLWbPVi8LqC2TS+FoTtQ4pYafL5EvhP7e/yXLQhajv16mvJiDFRnOy/2
	7pTvMu2l/yBP0oR9AvBMWIT/dK5rWCJfyYNjq6oJdGd0zGcdgKFIYqqHWJJYHhRkWqrcfVY7haD
	k4hh
X-Received: by 2002:a05:6a00:188f:b0:882:1b4d:1840 with SMTP id d2e1a72fcca58-8c87bfa7677mr31444152b3a.24.1796028453189;
        Mon, 30 Nov 2026 00:47:33 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:32 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 46/72] librelp: Upgrade 1.13 -> 1.14.0
Date: Mon, 30 Nov 2026 00:46:17 -0800
Message-ID: <20261130084643.1500716-47-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133483
Content-Type: text/plain; charset="utf-8"

Security fixes:
- GnuTLS: tls.authmode "certvalid" now validates the peer certificate
  against the configured CA; before, any certificate was accepted on
  both sides (CVE-2026-132888, affects releases since 1.2.18).
- TLS client: select credentials by auth mode, so a client without its
  own certificate still verifies the server.
- OpenSSL: the local certificate chain and the system default CA store
  are no longer trusted when no CA file is configured (behaviour change:
  configure a CA file for certificate based authentication).
- Limit the number of values accepted in an "open" offer.

Also reimplements local client IP binding (relpCltSetClientIP).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../rsyslog/{librelp_1.13.bb =3D> librelp_1.14.0.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-extended/rsyslog/{librelp_1.13.bb =3D> librelp_1.14=
.0.bb} (98%)

diff --git a/meta-oe/recipes-extended/rsyslog/librelp_1.13.bb b/meta-oe/rec=
ipes-extended/rsyslog/librelp_1.14.0.bb
similarity index 98%
rename from meta-oe/recipes-extended/rsyslog/librelp_1.13.bb
rename to meta-oe/recipes-extended/rsyslog/librelp_1.14.0.bb
index b7d64fcb9d..55dbef2509 100644
--- a/meta-oe/recipes-extended/rsyslog/librelp_1.13.bb
+++ b/meta-oe/recipes-extended/rsyslog/librelp_1.14.0.bb
@@ -11,7 +11,7 @@ SRC_URI =3D "git://github.com/rsyslog/librelp.git;protoco=
l=3Dhttps;branch=3Dmain;tag=3Dv
            file://0001-tests-skip-tls-ossl-connect-failure-vg.sh-without-l=
i.patch \
 "
=20
-SRCREV =3D "bedc657e519568b25f611c8efc83eab6ac1068e9"
+SRCREV =3D "87a447e3f656d3e4d6e5f9d1f0e72a16527d342d"
=20
 CVE_PRODUCT =3D "rsyslog:librelp"
=20
