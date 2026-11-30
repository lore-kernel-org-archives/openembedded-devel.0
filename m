Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36334.1796056318435622923
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:31:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=OQ8xpjBo;
 spf=pass (domain: gmail.com, ip: 74.125.82.53, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b59dfe466bso3485899c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056318; x=1796661118; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Poqz0HQonkGH6UGhfZ9NRQXNSeR22vyGSAjnGqeTag=;
        b=OQ8xpjBoSzw1nq0x/H97h0jUEN2WWYvIsv28xCeWPftgxgLljqrcHLSHVPKbs88+Oc
         zXecC6NkD5NT9WY4apAv/7hvKSJd05d8eRx5NGE4Aof0cAhGYTV89PHJj4S9PpSoNm14
         JZTJhOV0yDTJ5ycp37bNtr2XymB7ULLq3HH5L4XN4PumvhDWpLWMSerWO3/Pymj6fx+d
         Eg9G5QlxBhS4NosNmCLAYmc4Er1JA2BODoQ89uoySfClinE+PmYw4MMPoU+XXomGBhcg
         VNJRH3KFINzzQyFwH/7Wnu2qlBqv3fT0v/SNIsFFzL+PEo0DD5uEDGbXuxe14KZ5RfHZ
         Rr5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056318; x=1796661118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Poqz0HQonkGH6UGhfZ9NRQXNSeR22vyGSAjnGqeTag=;
        b=hn1jJXCmgG6rjQWOf4bA1MbhjIDylxI/lakYDbzbAZJl4+7FeOW3P/S9GoGpig4VKs
         IA3wv+arpMfi77t0Bzkf39V6Ej4nQTtM/2RF+YNExkYbWvuhxVnEF4CnkuvAp5Vr1Kft
         zcjI4rdwLEdVqUd0usvkLTBWYQpWf7lOHzQ/VZY4gs/yMrgewg+R7PoHzttTrj2PiroB
         5HFM+Y2xuru7wEZ5lJMIev6HiPm+We5iEPcsjdb9RJcpOXz9RM2TLgjWpJAUf9pIu/Iv
         Xql99WCQDQxQ5VxOEDZNQbMfwrFj0NENW9KwblvND9CuqQELoq/tO1W5sacVjx9Y+eMc
         dZwg==
X-Gm-Message-State: APuU4Z9Z/eAq2ugzOxTX4x87uIbHsYCjXrxqq/8wqYz2bR6w1R+l1gUm
	AuzFYVWoVSS9E3oRzvEEPFUV77VErgcGrHr29WKX7kwpMeEB/1mPaJNnad0GSD78
X-Gm-Gg: AZFdTZdERU4hl+LC4lzCRnuRrDJYkq0rZEqrEaZGEqpsem23eBxBGr/WVb8Hl6ev/np
	mzNb1Ja/zZtjgNWXt7+mefyiqF1b9S0Wq2JpcdZQeXujA+KpVdKXHNx+f/HaOicXqxg9OlyVpAT
	mfz9y9kAZ8IEWHe6Pk9Fucs+eud0pOeXhcBCyHurbOq2mjbpQlGTezjGcUWhGN/LsTkAzQlYJWG
	hGFvAH+G7gPJ9LQZeQjYg/sxjdSTt2nsXulm/LqdcWqOT39SkLfX44u3x3yXyd2efftF5rG2DFG
	EYgKkF1MrBid0SrAa7a6q8rPsRzzQiZPy1jmONpU7veC6VR+/FIVK1lc5VBfEAzdM1/uOxM5K0y
	05r00jmtf3vb7Tt9+DfUD7OWYNSCMd+RPJcEAzYzoVTnl3WTNswNoWKhH5PEVD6sMS3wLtemRT8
	FtX3iWu9FTJcg5oXXfHGSlP5flisZ6sYo5ODyWiUl/T2rzwqtoE/+BQcVazXHYJxgJay5G6U+yP
	D8BDsyKP/OyTq/cx1fu5ed7b9+jbRF5flpCdDOiUbKuwTLTdV8TMcduWDcE5YjbBX3YLIh+Ic6M
	2bDgR8PJ9MXcPJVVn0x1YqO5LibKkrVXF12s0p3ssl54m12sXC/xfhla+4MszR5i8WmUp+6oq1y
	3WxvGVvh2rB5UQ/0m446KGXJ81coRxcjWO49TiadAtfnfugOREi19ZbzwMRIsxPf49bpxvusOiv
	AtI+yDz0JYjgJeK7n51iwSucULQBLXgsc0RscQjx1pw2V7zF+D1yDo+OSN39nMEViRpeKXwAicY
	g7UcLxGKVO0j1AyLneEVXviBqP/ltnUU/KJe6hfr5g3+Xh+nJ2PELht8p90aPjH0s9q/1URnUxf
	GzwaHDl3I6k8Y1EtZR3+h1Fv2A==
X-Received: by 2002:a05:701b:4213:20b0:1a4:3169:cb with SMTP id a92af1059eb24-1b56c5ffccfmr29043985c88.17.1796056317681;
        Mon, 30 Nov 2026 08:31:57 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm79143312c88.12.2026.11.30.08.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:31:57 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 02/15] ncp: Fetch from the Yocto Project source mirror
Date: Mon, 30 Nov 2026 08:31:38 -0800
Message-ID: <20261130163151.1629071-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
References: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:31:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133542
Content-Type: text/plain; charset="utf-8"

www.fefe.de and dl.fefe.de have been unreachable since July 2026. Fetch
the same tarball from the Yocto Project source mirror; the sha256sum is
unchanged. Drop the deprecated md5sum. ncp 1.2.4 dates from 2005 and
there is no other place to check for releases, so set
UPSTREAM_VERSION_UNKNOWN. Keep checking www.fefe.de rather than the
mirror, whose listing would report the mirrored 1.2.4.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-networking/recipes-support/ncp/ncp_1.2.4.bb | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/meta-networking/recipes-support/ncp/ncp_1.2.4.bb b/meta-networ=
king/recipes-support/ncp/ncp_1.2.4.bb
index 2b15693ce7..38dd0892ed 100644
--- a/meta-networking/recipes-support/ncp/ncp_1.2.4.bb
+++ b/meta-networking/recipes-support/ncp/ncp_1.2.4.bb
@@ -7,12 +7,11 @@ LICENSE =3D "GPL-2.0-only"
 LIC_FILES_CHKSUM =3D "file://${COREBASE}/meta/files/common-licenses/GPL-2.=
0-only;md5=3D801f80980d171dd6425610833a22dbe6"
 DEPENDS =3D "libowfat"
=20
-SRC_URI =3D "http://dl.fefe.de/${BP}.tar.bz2"
-SRC_URI[md5sum] =3D "421c4855bd3148b7d0a4342942b4bf13"
+SRC_URI =3D "https://downloads.yoctoproject.org/mirror/sources/${BP}.tar.b=
z2"
 SRC_URI[sha256sum] =3D "6cfa72edd5f7717bf7a4a93ccc74c4abd89892360e2e0bb095=
a73c24b9359b88"
=20
 UPSTREAM_CHECK_URI =3D "http://www.fefe.de/ncp/"
-UPSTREAM_CHECK_REGEX =3D "ncp-(?P<pver>\d+(\.\d+)+)\.tar\.bz2"
+UPSTREAM_VERSION_UNKNOWN =3D "1"
=20
 EXTRA_OEMAKE =3D "\
     DIET=3D \
