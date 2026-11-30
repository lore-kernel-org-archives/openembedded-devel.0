Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28537.1796028423673779723
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=SlvA77SO;
 spf=pass (domain: gmail.com, ip: 209.85.210.181, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so3756428b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028423; x=1796633223; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qi+hGzjXr45ZbqL6VWZmVeBip1bmvBt5Yd6ViARi2vk=;
        b=SlvA77SO32tNOE0OTf8EhJnEtaJ+gOyZdwNdwy1ZdZrYMzSePeoKPsxFQiWqNcgdh2
         hVs1cdkzjcphUdPAK8eQgdK+kIEZ6d8OYncZzRz2Mtz5KWV3+l5w/fd6aw5FIyGeZkf0
         phCHQIo/UE6xH5rIwBSoahssInZ96Av4Ouq1ZfSxcr8H5ncfa7iTx5lDIw6yoYQsWqgH
         /OIdtoLQzzXNHQJbOEDbRueI//YG4LGaLxqGhfkoZv//Wwx1MXSkaZUJkIB8+Bs934Ir
         mqA8GB6H5L4/ZyVEEe8vhJ2IRNPI0j/DwXF+vtigBxyK40HU+0k8H/g4TROtPaRDD1r6
         VEhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028423; x=1796633223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qi+hGzjXr45ZbqL6VWZmVeBip1bmvBt5Yd6ViARi2vk=;
        b=kLcroR2+zKWwZ23ZaE1/iDW9rM+XIck1+yYvX+j3YGrU4rCcpHuur/3Tq8XRlXEmVx
         iyCFSyE25hYy/mznve4ftylOqZF/K+hAQTZcNqlwdwseuc51ddT4bD41Z2gGEcYRLrQO
         x+Dg3T1wkz4oTI8BuiL9CyfsTYMb2DwRrxBXQ1Jmj61zdoaEJoj6LXqdaIgPWFQkddOh
         cisFR5zDKYnVXmzMK95kcr3YbtSM0xg8RZCrgYmZZwYnnAkMueVrcXFSWvwBzBg/yy8S
         4IpVqTJ6HB7/W36Rk+yumeh6jqHf4Tf/hc71ZymFceLTvn9JXt0oqTpllMI1Fgf985US
         jpQQ==
X-Gm-Message-State: APuU4Z9hDdotig3VRhnmVN0ShPeInb8q/8gEF2T6WM3QVWqlp3P03lIx
	t0a0T/2HxceUgr2CiXzoL+FEYU6IahUfZ1Ks9O/G/Z8QtXgQ1Q8mr5s4CW2y0OZt
X-Gm-Gg: AZFdTZcFD+doQ7G3ygn9/W/FyMelDXxW9gkaUPusKsJJCYG8w8zLG50ennOENhZWmSb
	8+a7auOokUwbzdgnprogi6CCMXFWgzEbix6ieURYcIq/1awLy+UJwk0M4KH8MwtBFp9p5CRc/Zj
	IPN4FRmZ2DRBUmW2Vw8sWh6P57DxUb/jclR/f7xajzASdtCOOw/m+LF2h5lpfc2wYf5BBFruCn+
	UKCJQJFZyAFM3uaavbMZvSViUildTaDj6iVhQaniyxlxmw9S9KDUpoiuvZlHI8kIE0jYhYCV5DT
	YEMD30FLpIKxZJBDNwwv9GtsAx3/GGqRMDRVQ4t/kPUps4pY44YXFpWM2DXa9C1R2VKitABdF8x
	NggpoYC0jWs8GcDtVwsDFnbgVUKDqkg2tfp7XXhbknWIeVn91ooLFeItPaciiy3eZHXG75++zAF
	BCDjQWbi+WGCycezXc6vQebO5urh405RVW7G7XKsZB0nWZ2kpF5aZSJzL0a2iZA05Q8t+FnSORj
	CNJZEX74iA0kGOovh5d/hhK70R79FtptkUB/ppQ6iIKGCS/2MsI9sg/iztd2Y/xhb3zmcYCvJ0N
	Jm8ZchekX7iFykL8g1VonpCeFpXVZrh1BcusFwSvcAofsbV8G+LJd91wy7ODzamKRyGygTrinyC
	GEHj+yvLAXubaHokIMHno5w7dVGBIUfcumInJUFScZRid/8l6qDCXirBxbFiIBOcPHmUskPPgZ5
	NN9+Az+IWcFqhQqY6X/4uxOvBz/8r0oh7dWqOmdfeEVavr6y1tAPzTJnJipAkui9eqy4uP4m+Bt
	HXoYELOY90bWCQhgFzz9Dq+FFNlNc/C/wXrwkG1YN7wInDvtMp1qQrQgC0DNmrGq9Bt33mCSlsN
	dI3J
X-Received: by 2002:a05:6a00:b56:b0:881:8b53:f64 with SMTP id d2e1a72fcca58-8c87d9fbdd0mr30264546b3a.59.1796028422960;
        Mon, 30 Nov 2026 00:47:02 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:02 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 16/72] pstack: upgrade 2.19.1 -> 2.19.2
Date: Mon, 30 Nov 2026 00:45:47 -0800
Message-ID: <20261130084643.1500716-17-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133453
Content-Type: text/plain; charset="utf-8"

Search executable-relative directories for offset data.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../pstack/{pstack_2.19.1.bb =3D> pstack_2.19.2.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/pstack/{pstack_2.19.1.bb =3D> pstack_2.19.=
2.bb} (83%)

diff --git a/meta-oe/recipes-devtools/pstack/pstack_2.19.1.bb b/meta-oe/rec=
ipes-devtools/pstack/pstack_2.19.2.bb
similarity index 83%
rename from meta-oe/recipes-devtools/pstack/pstack_2.19.1.bb
rename to meta-oe/recipes-devtools/pstack/pstack_2.19.2.bb
index c791354307..9ab5ded11c 100644
--- a/meta-oe/recipes-devtools/pstack/pstack_2.19.1.bb
+++ b/meta-oe/recipes-devtools/pstack/pstack_2.19.2.bb
@@ -3,6 +3,6 @@ require pstack.inc
 SRC_URI =3D "git://github.com/peadar/pstack.git;branch=3Dmaster;protocol=
=3Dhttps;tag=3Dv${PV} \
            file://0001-reader.h-include-cstdint-for-uintmax_t-intmax_t.pat=
ch \
           "
-SRCREV =3D "6bb443b3fe8f6515cdae33b908780627aac92b96"
+SRCREV =3D "fafef5aaa5986db7c131bf4ba5241f9652c55d99"
=20
 UPSTREAM_CHECK_GITTAGREGEX =3D "v(?P<pver>\d+(\.\d+)+)"
