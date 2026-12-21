Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.51246.1797864969650897138
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:56:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=njMkFpzT;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38ab585c86aso1512936eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 06:56:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864969; x=1798469769; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EQh3chnfnbgoDuRR5szPXulr97gd6NZZX9kvX8d+EYc=;
        b=njMkFpzTwYeAMQ8GnEgUVxRDT/2sItXNURVh3cI6UCDdI82VbaK45L6EcB72rIiYBC
         N+rA361JrQ+eBsQzloA+8pRKRSJ6nRRMTPe1CHdOBlk6SQ+UPl16+6GME54tuPHo+Rja
         MwcBbJnv+GPmEJAYfMoM7nDTV1l8dYeonFaawRX5zz8PW0iXKtKCwngTxCrO/20zVWVl
         9f1zWepTw/U+2vIkOkc756SAO9L1JLScLYoWaNoFsDB7Z5hy+ld/syLNoBVD+gpAwc2e
         cadMIDUPtSpC/uoXo/Jj4WUSJTR2kNzJTeWxevQiAMEz5+lG9uVKaw6F8XAr/tZRDn/L
         vDYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864969; x=1798469769;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EQh3chnfnbgoDuRR5szPXulr97gd6NZZX9kvX8d+EYc=;
        b=xhdTZH5dm3nwaaFbSkYLrcFZf6iOWxLG3qvJ06D+JOdGFeARgKOqlTTQt6W435BPdB
         lMs00ol9Cd0HUFy63aao0Vges0YE3wdMn8yLLM17CIXcWWyOghJrBncbED/Y9uyXKg5h
         mKIi4hrQVaX90RqroOHDmqs8gtoNYcQdXHzXxthSht7RlbOHCJ7ln2yWGiKVjY11OL9O
         /VLuAPWNU+EtQHJoDdzfv1fx51UsOaTfofEcw1gs0Ht5sZZednv5ueMMzhh3vLQ1HSLM
         H9mkqwxYINAy6TcfpftnkH1ZkU0aNt2mEP0SRz6TqRv4qU/s87r3/v/JUXMtzCzEpblH
         XCRg==
X-Gm-Message-State: AB4q+uFIDUcZ8g6LBI3s2P+TNy5khrfMjMsh3NdZmkZkHRuxaPVkffAR
	UTr9q8kq0YzRG2/J817LZSbaBwtkXmT/71UX9y5OJar/ahBLJ7WHg1zFVLtm40eAEjeaGNcO
X-Gm-Gg: AZFdTZdJV8wgMcs0ikEmEy/ugvUKzk0MINRHRAf9PS57mkAPV7YAuj2Yu5dEXXVm5WZ
	ZoOEYmp/aR0q7dLX5RT/D7mbQ/CpryoaP87d0LYNUSOGR9IJ8R6kjaxhCRtt+KiXfLZk9sLFeo/
	40PT7K3bBNRWulknojtnrtLML1dpVm9exyzJfaR6x8jjYMk6/GDWR2hGgnq8fGrydNAlpPrMjSk
	BCYRSavaE2bCHUmhm6n5kNqqtLXVTibsIw2c30+H/CjC27M35AX156oV46veruNEK90JlFgAZZX
	+rqt1L/4H7PiBSs/FeSmzWLfwuizuw068jhOGkQPeySYnH3Iyv86bargHH+yN2hN01EIfKWFsSc
	o3bebdla6Hj6joYeUgiHisPNrvG6fOsXvxiJxE9r6uXdRsjC+oP5psgUIrY5VbPTCcR7BUBvqZ0
	kxTz6UvCKdFZP08mskV5qAC9voCXXib9eGysQhUao0VOaDrrcjotvQKBHJ3m1jdIxR0EwQ4lu9c
	qyvA8yocv/JueFsLjYjjbFOBfp27o6U54XxtaGFlff5tZZCchcYd3a9MbLf6cRA2blfchJn9kIB
	hruUImybyX3RDQH7gv6fFXpf0UHtIlWAJGT3ZbdUWWQPFqpCGqx7BSP0BSsGeAKXKOROKpVeONx
	L9ehQpxsUkUYi50+dF4OeXoylhtV7wPlobhTA5SNuFklLQCYtIxrvfn5gNurIVA+sHBqJjgZFFa
	3wJ5FYOvU0HA/11uSsh3GWoqQRycezk4BFn55R/NVJqXTdwkG6YVkdKA4j1kSA5B0v2vdB/RpZm
	OI6aDJLKSBLP8CMtc4X5w97t85z/cmo7ULI+wmW37pAkwyqYYSKjVbGd0I3azxm224U8sh1kTaZ
	qehavBA2nShsSrWi41X1rX9KJQk=
X-Received: by 2002:a05:7300:8c14:b0:386:a70b:75dc with SMTP id 5a478bee46e88-38a9a32f316mr10631445eec.11.1797864968842;
        Mon, 21 Dec 2026 06:56:08 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99cd3e62sm24349362eec.0.2026.12.21.06.56.08
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:56:08 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH 0/2] meta-networking: Recipe upgrades
Date: Mon, 21 Dec 2026 06:56:05 -0800
Message-ID: <20261221145607.4042757-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134775
Content-Type: text/plain; charset="utf-8"

nghttp3 1.20.0 is a hardening release against misbehaving peers
(QPACK limits and fixes, a QPACK table index overflow on 32-bit).
ngtcp2 1.27.0 adds robustness limits and connection migration fixes.
Both get a tag regex for the upstream version check.

Built and tested in Yoe CI (glibc and musl world builds, ptest runs).
The series applies on master c2ec8e300d.

Khem Raj (2):
  nghttp3: Upgrade 1.19.0 -> 1.20.0
  ngtcp2: Upgrade 1.26.0 -> 1.27.0

 .../nghttp3/{nghttp3_1.19.0.bb => nghttp3_1.20.0.bb}           | 3 ++-
 .../ngtcp2/{ngtcp2_1.26.0.bb => ngtcp2_1.27.0.bb}              | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)
 rename meta-networking/recipes-protocols/nghttp3/{nghttp3_1.19.0.bb => nghttp3_1.20.0.bb} (89%)
 rename meta-networking/recipes-protocols/ngtcp2/{ngtcp2_1.26.0.bb => ngtcp2_1.27.0.bb} (89%)

