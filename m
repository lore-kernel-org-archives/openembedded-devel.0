Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26178.1796172806020358712
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 16:53:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=bE7yiisR;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386c336eab8so9958553eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 16:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796172805; x=1796777605; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ka59s+v8Ae78OviTPbbs/NIo1Jq7FIL/NJ7qQTNGSsA=;
        b=bE7yiisRSXfFKst7Kb8CO/VgXAGqmPSKaqQaFtbsthDr4x8tq0giMpeFG7btyBCYRr
         lqv6vh2ef2RHZvdFu7YIze6S8l7rs3icyXiflTvWxPLCj4BFJsp3tiAdfGgt18khhR2z
         qwwwp2fGyku+fVZH1y9FJcpXpGJLsC0rYddzp0UZ1JysR4xYq2mSIeUB4FsB3VGWvsSu
         03exvDokdZmMgM1/gmQCxeYMZ7YXDhDty58XlGY3CL7h75DyW6ehvrMXILfWKfnKoGlt
         Hhx/YvzZ+CdfFqlYFVVB2E74+CrY48neoh9JhSelAzq7IljYKLRxeBQiOcP8jsl9i4nz
         NEtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172805; x=1796777605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ka59s+v8Ae78OviTPbbs/NIo1Jq7FIL/NJ7qQTNGSsA=;
        b=XJx20DtovteOHsJYv48KzEpCc1+mdtgDseW6RuYzxp8CRpmhfue4d3+O3zvmcPjQCj
         PV0z0HmyJeEqYgya9VeXJv0sjd6MwD0fARVxTcrlUAHcMHRvoSXA077UN8rnWlQEoGWw
         fwm7BBE2YTAQujw96vwWVkRL/Aw/jlUjlHIq+tp5B8FKA45REZj+Ujl+BOrR4imbgJx6
         +zxe/eRWYmacwaef45S2hN0VjjGfmd00/p1OiYt1DdEBh25Ts1+saOXOFjLZbAVoNE55
         UxN3BY56s9Yea1QL1jNEPV3//WAr4XlM07IuapKYEaeEUs9Ybw6WLKVoayFf6SD9eKsG
         eO6g==
X-Gm-Message-State: APuU4Z+FdIkDhf8DADlXb1Gh0qHNs1MOL2Yk/nCUqM+YC6XQJsMUKPaR
	IcYlQUaRLyDegaTRlypTfQXJL6IZTzV7jS1ny7tAlUNhZbfXq1MA+8jgCWIWSr5j
X-Gm-Gg: AZFdTZcmUH4eerGWYPKuZcnQMeRr8Bx+tBUaDG4vEIezKJRZ4YcwQf60u6FuDSTjbTg
	36caldI+otpUXBPdQDtxAbX+Tik2GuA+RKcySHZST7sGUbefpi7zhKnjadW/zsUrEOPROoLo3sE
	1hn1/ClBVUiRu8PIe2nL2VpScAjCwPqvuEJQDb1bXEJoqyla3EPuhOn15chy/UW95F5nBgzuJ9f
	dF/pINTiysqE1VawMLWDv4BfZXEEuxeQXFAdQw6GXTjdztbJ6ZOh8D83R1l25qeEdUDkNnnWv6Q
	PGxB8pIpjFu6M9y8GFfRDBbc3ooQkZnuycq0zWVkiEfCnNxVSg2Mc8iaDv8+EATpy/Ym9Z+99hq
	BlShgeuEoyk6hKcw6NqCCjHip+Nrh3DiO3VK4Vg3UxxG8lscPcF9fgoRM+rOu8f7S5MXG3CiuNJ
	hS9GzDBWKdyE2/nXHGbEMseTrtjXEoKC2I9Zon29/OGPR9zjQqW6saXq8ePlhJkRVTff1GpAXoL
	YFOaoJGIWJYW5ZIf1sSVlK321gsc+uHSkefrw4UCGE4LIUDjnAq55vJ6EztPV4A55vv306TdH/H
	AR7DVSjtbfnR9D7gTu+Ln6VsIUIsB77H7sRsi3d/ITwBRb6gaoi3UAYO3C6fVQoQQyDxdmlqe7M
	CTpwGr3ofgg/gKMOhoBlGrYu4j9oIW1w5r9xnNDhuNRYFoF4Sjwf/mKd6aMcH8TMZcyTYlqMG8h
	X86VR8cUoC+uEosDzPXpD6GvAL+9MOsTm0xnsKoXEqy0juNDAQaYN2dQgGAzMm0OQzXw3E0Tz32
	3w0HE2KjztTnXkQD2SzY+56B5TQZi8efcTOVN/pqtV/Uj9eYepWWAZsvOr5o3KSg+t1RQkLYNIe
	9LOcWg==
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-384b398741bmr54016140eec.5.1796172805228;
        Tue, 01 Dec 2026 16:53:25 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm74283892eec.17.2026.12.01.16.53.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:53:24 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: Re: [PATCH 3/3] pg-cron: add ptest support
Date: Tue,  1 Dec 2026 16:53:23 -0800
Message-ID: <20261202005323.1365943-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201201700.7-4-bbnpreetsingh@gmail.com>
References: <20261201201700.7-1-bbnpreetsingh@gmail.com> <20261201201700.7-4-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 00:53:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133785
Content-Type: text/plain; charset="utf-8"

On Tue, Dec 1, 2026 at 12:17 PM Babanpreet Singh <bbnpreetsingh@gmail.com> wrote:
> Test results on qemux86-64:

Please add a sentence saying what the patch does, the test output
alone does not explain the change.
