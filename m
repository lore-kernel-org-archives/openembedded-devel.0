Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.102471.1797348450862988452
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:27:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=yGfyNlLb;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38699cf08dfso1284245eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 07:27:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348450; x=1797953250; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Skp9avKt6SOGK8jwSn7u4ORC502PTSJkb/hM9luq9B0=;
        b=yGfyNlLbQ7ZKJyzfBt5G0MWlFZnWER0WM6UWuYx/eahlv1gb8Me5mPSTkSeSBCZyW4
         WshUsrPURPrGRsFjlnPVDSOMe0kHY2snNxY1iQhGBX+kQQQVhdfCEZHTWb1yg8EJHkIh
         MbTouJve/ju0EYIs4ix/lOOahHhlaerAEGnrdIAqtlK8yvlDw26ygRmqoV2U7gG+0Ir6
         vkw97Gx4OvYRWCqUzijSO8j7NOp3slkPTmmOlsBTcwOd/PxamovUHiZD9g1oypLXpRr8
         yHfUiK25z3PB2O5MV045ZzK5JhimuUd3LREaX1j2DybOfS+1g/RuHxnJ+lGkRam6nOoq
         OYhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348450; x=1797953250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Skp9avKt6SOGK8jwSn7u4ORC502PTSJkb/hM9luq9B0=;
        b=HSYQoGPrNBKhrAMmtZA5H2ZvFN7SeUDttu4QBXaz2Pcrjo2JtDSfNPOYWQ5HlJfh2h
         UzhA9oBw7HTwVCCCv4lBYpelZhL0e71OLxu8CyYt82SfLriPMhtHsfRUu8iNFPkLZ8QT
         tUTPlqQ4g77JPCuGSd6P/E4PK+OJ/LwDISEAbPj+U7RZ7zzF7yFA2w/fEYitL+nV5nBP
         m3eytfN3dWPAjI7iQ+odrMvvUER7H5cClwyw570umWTeNtDsVIYG+yUygKLCH3naJt+4
         J8+t4Qh80c8o3shqcnSyMs8HTJu7XMgiTcs81fLbNu+3i87VdpO/5RvhARkm3OtuFbV8
         CXkQ==
X-Gm-Message-State: AB4q+uEt+ogxcLxgxYiJh/ZE+7YaSwHjDbanJXyE9TSJzMoigLmiFZGM
	LUuVPklahsTvo2Nw36JC6dB+Hep7qaoWpmbVv8O19zP8MWUWyNmylV+tui/5RcS5xb4=
X-Gm-Gg: AZFdTZdA1u6Sn8redxZ5kEg4B6c/ynFtwIHXtpow+XOazROvvMrNtHyBS05jiFGicwG
	Cj1ysDa93PxNBPkmnZ9Ft35pPraiH5MCjrvVT6RzRf+rfvcDxsHZi1n8+TjZesSdneal3p7eRPm
	s9kBfxKZh5MTsad+Q0FqTIiSUgQtvkOsSF5FVqrym1fH3iEDtZXt5u9CY7pBOVGnhgm44SExGSI
	oRTL2LsuOJ0WZ2Vm+KyS025T85KqJjGpVSSMEqW2Gqz2O6cOfjhh+6+ymxG87CaVrzieLhvjANq
	1bLTQCK/DBYPvBjPttU/Q7O2DWaiU9UrCiwKqITQEk+RHcZ1SOi/2ufvabvoDe0W2cAp/u+2gPO
	uljTYGmEs0V/V7gNakO40L53mafwnlddiLjN2bkdh94VicS+41XaOJr5gsf/yNtXgXsvA43gCnD
	9042qFvhFafa0jcgnjKZMqL6D3zMT0gIPmw5NlINBfDoMVvMkbjpnLZvpECp6LpUW90feSjhhxi
	nXAbAos9RmYU+sup/1P2tjWb+lyHT4mGss6uI7a0nNkuSe7yVga7P1Q/yr4C+1t73Ko0iP59jxx
	58h1Ggt1cvnZ0C1IxmfY8dKsrskpFWx+5hZstXRipLtIOVeQ1YMr06xYMunDLPDM+exA2ItUBB4
	DvSMy2Te4cLM3mujH/GqM6Q/lBudIOklqZR8IG3RsMEAXW8P4s02Xkkds0pUGv2cq+ePdVMMvCR
	qSFueZAp619gWZEdv5+NotVNw7Bar8vC+OkUriWRNxHUTg34YjVsVc6xip4z2AXOPhWlVsK5gZU
	1FuREkDzSLbu2o8N0/Dyia6rZPn8M9gKIR2798e13Vd5ajCWGaJKpZWjG/pW6/VLYmM5wiw4yph
	DyoD2PeTHgvSDR2i+I6s67pCnysBavyNiOHIMDG5ITq9GEw=
X-Received: by 2002:a05:7300:7496:b0:387:4952:474c with SMTP id 5a478bee46e88-389fc93a796mr13664768eec.21.1797348450041;
        Tue, 15 Dec 2026 07:27:30 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a99329sm5009653eec.29.2026.12.15.07.27.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:27:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 4/6] python3-socketio: Upgrade 5.19.1 -> 5.20.0
Date: Tue, 15 Dec 2026 07:27:21 -0800
Message-ID: <20261215152723.3934674-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152723.3934674-1-khem.raj@oss.qualcomm.com>
References: <20261215152723.3934674-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:27:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134484
Content-Type: text/plain; charset="utf-8"

New server options to disable binary packets or limit the number of
attachments they can carry, and a server security section in the
documentation.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-socketio_5.19.1.bb => python3-socketio_5.20.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-socketio_5.19.1.bb => python3-socketio_5.20.0.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-socketio_5.19.1.bb b/meta-python/recipes-devtools/python/python3-socketio_5.20.0.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-socketio_5.19.1.bb
rename to meta-python/recipes-devtools/python/python3-socketio_5.20.0.bb
index 32e5638de9..26fb1669ef 100644
--- a/meta-python/recipes-devtools/python/python3-socketio_5.19.1.bb
+++ b/meta-python/recipes-devtools/python/python3-socketio_5.20.0.bb
@@ -9,7 +9,7 @@ inherit pypi python_setuptools_build_meta
 
 PYPI_PACKAGE = "python-socketio"
 
-SRC_URI[sha256sum] = "e89c43430d3e01d3705b773aed9b83fc2beca939d2e81ff0c5cd5bb50cf1a7b3"
+SRC_URI[sha256sum] = "095733dc7d6812ca26befdcaba3972c54c882675fd2bfc428cc6e66bbbe38194"
 
 PACKAGECONFIG ?= "asyncio_client client"
 PACKAGECONFIG[asyncio_client] = ",,,python3-aiohttp python3-websockets"
