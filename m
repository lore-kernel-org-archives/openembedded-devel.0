Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1686.1797442313664390253
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 09:31:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pjKAORy6;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386d1859e1cso266734eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 09:31:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442313; x=1798047113; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JkbnqwAul28bSEoGWHAHmq7xMF5RWrkM7XiZ+tVN/KM=;
        b=pjKAORy6Xb89TNIMRUK455mgvhKMHrbkny+m0M8JvgAHufTgZexgTAXvPoIEEHInIr
         E5yTtyNC5uBn+flJkvy6a9+neEvX4Cl1t63mEGcuklrC7dZHzCaWI7ozkQh38klLxstq
         bn7gXxf0NXyP3AQJuveClfQlYxZQEh1n0NwGdJ/gxrYvO2QNNe+1gyG6B4CuPPa/vB0l
         nShwotLA2sY2/6+KilQkdnyLiUn3roIG41MsEtuuCEVOkmWYnDHMlgoEwTxwZuV8b/HF
         oV5rZ4qyfU9rw8T+v/GHQHjK21MblRMta/IgxRD6G0rJ+h7EAthTtCVtx2EIY6zA1Ttb
         M2sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442313; x=1798047113;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JkbnqwAul28bSEoGWHAHmq7xMF5RWrkM7XiZ+tVN/KM=;
        b=HwG8O5iwRDKgV5oLwlFZTEKKU08VWNBspnPlanwc6MY6flcbnVC5ekBetjqdIdPKhA
         /H1C6vk2f3jhZH5tCbZXgMmO2vSbHRecuo18Yf/g3wMp0WhcZrTTdyVU8pCt4Ok+zgCJ
         LaSRejZQArikSBtnIoc6jieJLBOgr08FjsHSQSsUx+LsUxGKRk4h63pS+E2OKESZzCvM
         gUUdqBJP9l5o7/RLBhfO6fKzO1k/nUjZ4OEFtCnwxGPh0L2Kn3Od4JsOjhMGQJPMlin7
         wcycMJ7iwn8fb++MMjc97i9I/HmvR1L0stFnLU9JQDbMMRFUmhWKS52vUhRwlBlbZyyv
         e2dg==
X-Gm-Message-State: AB4q+uHx+vbhDVknilnkLcedTL0Saf9U5BlYR1J9Pl4NyfCfe4WuNsxH
	SLNNQ4CEFitUcMbcgBLs51ugQbJy37aoEvogby5y0Ak4x+qV+IOUK9MM8nwL6U8lioI=
X-Gm-Gg: AZFdTZeC3W5JTcFFxmU8mgvyy22JhAJhzdWCn3rFAeDYy1apzuLbvYbe6lScRB3eb9A
	hsT5eySIJqYzfBiO4rTfVs1M+X1RVQhINF5hHJ/t3BE23YgMzfylaSVllEOODBzbdHO+ONZmKL0
	/eQwLK/G60Nj4u9AhhvoWvhE9H8dIJwj7Y5xPpJuvxfDMtTDgf3jJp0A4mlSnd8pw1I2owOu79d
	vwBltOFXJKNxUUmpgBo6re8Hpr3UJN9vRoUlvPfg8Zss6YgQyHqCize5+Nu6aardqB5u+5JfRW9
	DwCaDk3hBqIMNDJW0uwl7NnnDZoPFnkTepnIxoqpqvo2fzxtZgaeLnkX32GfWNNIxESghY1G4jL
	CxyrsDMNwiow6lKdU1sOxHbEUFYCxg1hNf7WS33ERRwd4YbG8X+Msrat7aIPWM5sK73Lvb7ao8K
	uAWMYPW0AJfmhPkzpy4fpIUGD6j6OAH7U7f/tRkmMtaZsngf3WBUNj7POapCxIZZlzV2+lj5NBL
	Z0wUJl4CyIvrauLFE4vl3TlLiL6hKAgO4ysIMqN2GS99G1v/kEzfTgsLfCS0FXIixAdkGBD1/u+
	wiZZTqBnVZgi67e2d3AyOsGmDWK7UOu6ZapwCFfuTlVvtON+EGuN9+iIhX0/HE2gpG83ZKmjnnL
	rjSD5CZASh+iqcKb/FXSQvh4bGZLzLbIxCgLlgtwG0B/ahoXT3xvcXGHtSDSqCdUZUDSSxfoLR9
	vj1Kqs07E0l1GoKAcI89NQwwMZ40D7qAR/DwnO4ThpoDVIfNlhChz4Fb+M/0AYD2oKMEzFYUxAm
	Aj+J/LmACSEFdVnCdk/lr8bWVMSTf6SsT6pQRGeEUFRwjS4vtA265AdVQ+m+WjHTfVzHh2cRGXM
	6Lh5SdoeHt3B/2Cta1Pd+xv/1g==
X-Received: by 2002:a05:7300:6da4:b0:38a:4653:4fd6 with SMTP id 5a478bee46e88-38a658a07camr982931eec.15.1797442312752;
        Wed, 16 Dec 2026 09:31:52 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm14281832eec.1.2026.12.16.09.31.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:31:52 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org,
	Marco Felsch <m.felsch@pengutronix.de>
Subject: Re: [PATCH 4/4] rsinit: add support for different build types
Date: Wed, 16 Dec 2026 09:31:51 -0800
Message-ID: <20261216173151.1907437-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216-mfe-rsinit-v1-4-08d9b28d87ae@pengutronix.de>
References: <20261216-mfe-rsinit-v1-0-08d9b28d87ae@pengutronix.de> <20261216-mfe-rsinit-v1-4-08d9b28d87ae@pengutronix.de>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 17:31:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134523
Content-Type: text/plain; charset="utf-8"

Hi Marco,

This depends on 3/4, so it is on hold along with it. A few things I
noticed while looking at it:

The commit message calls the second type "minimal", but the code and
the RSINIT_BUILD check use "small".

For "tiny" on a glibc build, the anonymous python clears DEPENDS and
deletes do_configure and do_compile, but ptest-cargo still adds
do_compile_ptest_cargo and do_install_ptest_cargo. With ptest in
DISTRO_FEATURES, cargo would then run without a toolchain. Did you try
that combination?

The /init taken from the musl multiconfig's deploy directory is read
directly in do_install. I am not sure a change there reaches this
task's signature, so sstate could hand back a stale binary.

Were small and tiny build-tested in both libc setups?

Thanks,
-Khem
