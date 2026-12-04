Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3740.1796409160359630234
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PObLxPIJ;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2856794eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409160; x=1797013960; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MkN6YJber2iS5SXFXHRqqPpRBWKlw7nL/GWPB/ews8c=;
        b=PObLxPIJ0AN2wa+eEF4R+lo8aeZSY8XDsOCrmdkphz8deCROCqV1xHBg8CXAAGPdXL
         isNJPVoGKdG7kt5pGMBs7XDjEMNYUMewDmtVY7w/dSQQ7+B4tAZ1QoUpX9on/Ymb1Xbj
         tqVugcXQhngMlmxOnQ0SScDuADIee2vRXmq8GVpRt9WiDoXy1rwZyTYXOTQ6lJEfmvZy
         YVtDwXrmqvlXRiOe5QrHpxKhLCusr8ujbD+hA5GCxKZ+waU1fHRkGH6pz7zqyRgATLxV
         /b2FImQpWfZvhvWpt0I9xXohWN0HR/fREhiqnyL0bEcDb8safMmfYnUiG5MNcaWaUadb
         Fr2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409160; x=1797013960;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MkN6YJber2iS5SXFXHRqqPpRBWKlw7nL/GWPB/ews8c=;
        b=kyb1Y/PKbTdeHnLaKEQ7CXaNiCLteFSOkX0+wszZ37QJv0zKdcvNoDhig2IlDYeEaB
         4HKUOeT4vsGbavs1uMVDvsfUj6Jwh45wzPTdcF3edehK9fhGlQGJauaQtjwMtro6ybl2
         pngdT3iYqD47vl9eLcR0dt/t4ekfqVdxxZ5yH3L1xm62ZIAUPHynNXrcIkl/aV/91WWr
         fKnOM1+kUTp48Q8Z6lhxNQVes3aqOtBnKTj6Lk9II0+J8yVeKf0wzBDK3G6oXDq6p3xY
         AYOpczSPaJ/I31OWKM0nM0lU1D50VB1D4WBIUfXjKJHev1m0inhcf5s9NN8n+0l4VuoJ
         dmUQ==
X-Gm-Message-State: AB4q+uEdpM1JXi6mwr0j5zpoKu6Mh0iGpkak3DwyrRT1UOjlxraPD+jd
	SpHSFHINNK0QIRsM3ipL+YqrCbcyh0n1sfp0xNW6G2zi9ha0DEX43/VOzn4tHJS+
X-Gm-Gg: AZFdTZc+qautJGgGYJnRGxyVis/qT7Fxff+iIMnftlk4t8hwBYHWIlb5e8W90//eMfq
	D9dS3Qd1kzAYxk615pxwjK4fmSSYqHauLlDYhu6J0KpNoVN0BiVJIsHQbmKupo1w6mpwufIA9L3
	7e3chNursMtY3u+sCU/WNQCrM0qC8v0eStmSFBV7KTTdpCyLj1EFAXK0w57oVYIeWH9KPIAZ8hv
	gl00NgpYLpT2DpIlaYBDcFQuIW81fbTeDNLPiWqrGndlPmXu2hBvUDNIk4liZ0SVStql/KyVixD
	Gid6wDBHYaLYrm2iXgVv79eUj6wPpuLBLC/yKS5WcTCqQAnltdoBhhwLqCm2EZ+agzbhzTZinlq
	t5pzO7FKz+KPobHGHNH0oquB+P0YzdF8k5tVrQgbdmjuBGsaZI6s95Jph1s8NY/tISJkDhHw9BH
	DWtshfsmv3ltx50wUxdJnq207wMmpFu7N8i+3vyMDe99DDMQouqCP6GyNWMmzGXZFBMVP9fuvjK
	DQEqsf6/MJb9OrPm2SWwU1+sw1+l03VWxIoMp2l84QeeEKdX+RmmLw8TvzdhFSohcVhNaJDKZLv
	Vzl2XPzrkzuY984XfzYg2gQ0Wimp659lY8MCrgCqKyEawvolSQXKnILoXj01DqRjlgJMnj0IMFi
	HKibcL+XWDBvJknOIdne0qZjkNYClOj30xSY1ABDmwYObActMmWn/IwSuoSUqmAf/hYDOMz76nl
	0UoW4sVoMVJNVzD6UHKTqvmiWQ0HOpasIg3FsTzoJK/hMINUeeWX0DFyKOf/NQhKw1UQ9wJpb3o
	uZPpOZI1/NZEMohr2CpxgKdJr4Z2w15yinizK0nDsOhinSnxoa8c52Pp3sVwkvAoPER4rRdSWJE
	mLO6
X-Received: by 2002:a05:7301:a28:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38752126cb5mr2563575eec.19.1796409159652;
        Fri, 04 Dec 2026 10:32:39 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm9535553eec.1.2026.12.04.10.32.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:39 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 0/5] meta-networking: Recipe upgrades
Date: Fri,  4 Dec 2026 10:32:32 -0800
Message-ID: <20261204183238.546150-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134060
Content-Type: text/plain; charset="utf-8"

Point releases. openvpn 2.7.10 is a security release (three CVEs).
ipcalc now fetches by tag; llhttp gets a tag regex for the upstream
check; cloudflared's Go modules and license list are regenerated
(License-Update).

Built for qemux86-64 with clang.

Khem Raj (5):
  cloudflared: Upgrade 2026.11.2 -> 2026.12.0
  libdnet: Upgrade 1.18.2 -> 1.18.3
  ipcalc: Upgrade 1.2.0 -> 1.2.1
  llhttp: Upgrade 9.4.4 -> 9.5.0
  openvpn: Upgrade 2.7.9 -> 2.7.10

 .../recipes-connectivity/cloudflared/cloudflared-go-mods.inc | 5 ++---
 .../cloudflared/cloudflared-licenses.inc                     | 5 ++---
 .../{cloudflared_2026.11.2.bb => cloudflared_2026.12.0.bb}   | 2 +-
 .../libdnet/{libdnet_1.18.2.bb => libdnet_1.18.3.bb}         | 2 +-
 .../ipcalc/{ipcalc_1.2.0.bb => ipcalc_1.2.1.bb}              | 4 ++--
 .../llhttp/{llhttp_9.4.4.bb => llhttp_9.5.0.bb}              | 3 ++-
 .../openvpn/{openvpn_2.7.9.bb => openvpn_2.7.10.bb}          | 2 +-
 7 files changed, 11 insertions(+), 12 deletions(-)
 rename meta-networking/recipes-connectivity/cloudflared/{cloudflared_2026.11.2.bb => cloudflared_2026.12.0.bb} (96%)
 rename meta-networking/recipes-connectivity/libdnet/{libdnet_1.18.2.bb => libdnet_1.18.3.bb} (91%)
 rename meta-networking/recipes-support/ipcalc/{ipcalc_1.2.0.bb => ipcalc_1.2.1.bb} (81%)
 rename meta-networking/recipes-support/llhttp/{llhttp_9.4.4.bb => llhttp_9.5.0.bb} (87%)
 rename meta-networking/recipes-support/openvpn/{openvpn_2.7.9.bb => openvpn_2.7.10.bb} (98%)

