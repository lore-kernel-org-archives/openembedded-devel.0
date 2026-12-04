Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2322.1796366309647890843
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 22:38:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ZIzkgnyJ;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387504e1934so634892eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 22:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796366309; x=1796971109; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VHwtjTNw3G5I+8326SikJ0on3/sw6qmnXLhxFFK6Z20=;
        b=ZIzkgnyJpMZ/cl/TIxnY32KgG3P/7QbLx3q+u+joLIF6T+Yly4cisOA03DOWU9hrh8
         X9XhNWbRDLvMl84db2aA7jgamnNRsAXGYspvReRUNEssQG6xyMbyYP8eDsIhzYeEH1HR
         KpN1FuDQWtg4xpOzWcjOvKv6fZiasUesaiAHTJRPdtIFWI9kFbR6CEwBfaFfileOLaMu
         FYTU5lrZF5h0do1FoENRGKvg5qh8GCWJt8AU6PvX3m16z9+wTHJjV4qlBpXP2yyFo0J2
         2WyqBXmFntnigemOC2n57VXzKzxCH3j8PR1OUyfEy/j348OkvloQtMk8kotwfWtr1gA6
         sd+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366309; x=1796971109;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VHwtjTNw3G5I+8326SikJ0on3/sw6qmnXLhxFFK6Z20=;
        b=BTE0gsVRKnK0GkdfyUGTnonGdwWXdbXF0127Dhiyik4IPexXIs1MlRJDzWNJaWTgst
         cW7SAHTtM9seMxFUaI0ftHiwrOxGPK4hAsXTCUmg54a1uFTQzoMxX4lT22CWml1z/Qi7
         vE6UCfAMW6vfMI10sdbvM++DzzViGDj/5CflqtZCHZmZ5GfSlixFRYcsbIYZpYi5WzEk
         4PDK7gBgorr/MFqZbTqpUYK5WuB2M7SxLIzgyH3FEuW99p2ecbokBsCK4hCvkjmQ2AlZ
         Q9GCPQ5HkKyFnKOyNu7plirr4QmOsGdGw9I1sY3xhtia6td1pq2A/UOqOrfr7s+Y9CVO
         8R7A==
X-Gm-Message-State: APuU4Z8DkNPhQu/2rlugG3M1zzE/RPGVqcDTc41cV79/dryR1yvYwSEE
	6kExKh8EA4EAr9RRfk1vrRmNGpY8yS8bxytx63yKYHf4pXvmGaTxcSQm9v46KeMW
X-Gm-Gg: AZFdTZdE06nNz708EZkAhux0SUyXSebRSDWhKZ+QrJ/69lFI5Aw/kDzkTBlDYRbi6/p
	9TIM1VT8R/US29eeA29PBp3yFQblWxn97J7loI52LPNcBS6j62l+h0ZYQEIif+vFKEZrYsHCmof
	F9GI/f8CnFkDKabLu3loCszsZgL/+HXxLHC0Ua7LA5WCdf5THsD7UMd/iEoFx/bLttmj1VG+ANz
	OXJGpu7GYGzNQb9BEI3lRRJ+oQvwk/nSbWLgOwTv8o/CiGyz72KKWiWIj8w0B1B5uZVAN2iMXtn
	eBSfaoYfeIUEWb+bJSTSItIVApXBZqsaqMk4szWjVUo/8esRbdOc3bD/nQmAC3nxoqMTr4596y4
	dqvogUxvqvngIsnBd9tSDFouZnQ1I/S6A8eTfeSjPM+j8VTEtn0D3qBwoM3r/T4EV/pRJqCEGzn
	cKupNElaYyAf9eu0Dz7mMZb1B99XU/UjXUL34HGbkPPdhoGurcz5TSGUWJ5pB3zFc/irzTO9Byp
	DaoPOM6pkaefCoy+hrEHZW4g5k2MrGzHGCi5/kpxn41eeGDyOpiZcIDq07Yhe/20nSJGRXEtlGV
	94SrdM+tzozjDUyEvTKnbqplTVHtBXLwXpWtWf/1vpzE7kE7mLuRPrQVwHLKpKJsVAAYKsBIB5Q
	Y98xx+MO/l1CZDl/unkArMlS5v5cj1DS7LBBZJVGoivRt40yTTMIUDgQ1LoFBbXQVYeeNHoGTfZ
	An0wlIgpwwm4dIY70rvIWyMyK4DOI7o2dPDtrwlcmp+cbk2WxEEF54jstyrADwZmENMjj19JGsn
	nWo21CQMaM8BfGm31zepFNLCNXE7pV1rXR0L7u+x1hh/ZKIDoiftOHR65Pt2u0aGiGNvWPU932J
	QYpK
X-Received: by 2002:a05:693c:41d6:20b0:387:4c40:b799 with SMTP id 5a478bee46e88-387521e1c46mr1165483eec.39.1796366308851;
        Thu, 03 Dec 2026 22:38:28 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm6841805eec.18.2026.12.03.22.38.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:38:28 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 0/2] meta-python: ptest fixes
Date: Thu,  3 Dec 2026 22:38:25 -0800
Message-ID: <20261204063827.2452990-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 06:38:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134007
Content-Type: text/plain; charset="utf-8"

Two ptest fixes from Yoe CI runs on qemux86-64:

- python3-betamax: leave out a regression test that queries
  api.github.com on every run and fails when GitHub rate-limits.
- python3-wrapt: add the missing pydoc and wsgiref modules, without
  which pytest stopped at collection on musl.

Khem Raj (2):
  python3-betamax: Leave out the live GitHub gzip test in ptest
  python3-wrapt: Add python3-pydoc and python3-netserver to the ptest
    dependencies

 .../recipes-devtools/python/python3-betamax/run-ptest       | 6 ++++--
 meta-python/recipes-devtools/python/python3-wrapt_2.5.2.bb  | 4 +++-
 2 files changed, 7 insertions(+), 3 deletions(-)

