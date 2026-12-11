Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7009.1796974428035135845
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:33:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uexi8I5A;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf7625cso607065eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 23:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974427; x=1797579227; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FP/GPDN4oexNyBkCIKa2m5t4r1TS9fWw/IVjwaATlmU=;
        b=uexi8I5AG2mR5arrFiI+5ZOnt6ohXVnFYn1/oav/3WfVI5ChHiRn0yZw3NNWlXNeTB
         t0yM7swQJARzrMaaeci/9oedFcvoUcncJAwS7iIWRqSZ9sqJQD5ecIA7QmZeG2p0xbUP
         2/zL0j1Ge65aOYM2GcOmOo7w2a/F/ZT8yx/oBKeZuHcdPZOr9ch2tnDczt/5lP03TpbH
         6B3RX19tMz68rimo4knUFW01U7ftilQoK25RP+hXfwZQrRcQdTgwx4OipSdvYurDJDEX
         XdcrglNJmei67PCFOnAXNnYbW70knjzCrseQXlKNtsQEa5RUP8t9S3pDT+A/OteErL6G
         U/1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974427; x=1797579227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FP/GPDN4oexNyBkCIKa2m5t4r1TS9fWw/IVjwaATlmU=;
        b=lrA0pElbjWRF9J5O8wvm35yJrbIWF7hN4E3EV+A7ZE6RFhCOUbYhMeFS5ksOo5q8a5
         9ZeDJrBym+Y0xmpqFHGDObRmYp1aHgC6uhRj9Vd/LIlQg4JoCeDw0qu8FCbU1peT9sj0
         H+rNPShfTD6jaNaoQiRXjhrtjJQEmN3Kr3PQ7maBtf4CjhWzMqQc7XRwqo1/ZuDpWSV2
         Z/4TJYGHBWMWzMyXz4FVtanCyU2Ol6dgoKJHwsqx9NzDoNZl6tvbS0cx94Ep6yzzYJjK
         GfqSi9SesiLUKN3HFEbgvb0a/51Qp4mfiBxj7zyQhpaEU8gl5xw7x+M6LNHkuuZ4cFth
         6LaA==
X-Gm-Message-State: AB4q+uGIdIjz4Gr4ktCCytg+M1+0F25A3/asPuolT0iuTsdT+5tamRDY
	KZvUXeZD8o1WqxYaO8qVxu3NsYIq7M9i82d7xwvrLN9cNRV4FdVBfGwd
X-Gm-Gg: AZFdTZfe9qlBFKKFYkdh8RC5LiRxQfIxOVMi9z2uGPED430lYgtqYfLVdmewMbTn0WB
	53Oq6sEVnOlfRvoDlUmUb+Jt2DsdJNoWlg/t5e5NUCp1yxdSBa8dlWF3LHC+bZZDYt+h0AjZnVw
	6fNXnmGLLH5t1ppv53vEjIg/jtOblxZ4FHUpa9Kotj8OVmKIcz774YiX5jt7cG02QrhS6SKGN8F
	KJJjSypPLRYPic0DDA+CvbnWiv5Vy9sDftbrM/aHenwCIpT8GUIqovfipkGAxG+SYTNUT838yI8
	d46p2oYLPuII6ceSBx7sGBQoNK68PmPw/WnoWzMfrTpM65sy8jeGGhUJ7KXcFPAD5K+g2KVThoS
	V2iuUuOiz3TaHWloQLc15pLoyrsFN2nToSEh0fkwZ5h0F0WHd3Sw8CgPmUUw9FTUgF2vnskTk0G
	B6VWeya57dq5D3CI/8k0/mzYOwfHX/GGkgDTA3kM6m9V1p1L7/B3hjhhl1DWRPiTBQfKKNz13WK
	svBc2Hn5vHT1txOieJn/CTGAnZlzSN2seoTa+0rXfCIpuUZ4Qr/wNU1SF45z6X4MnNBqOYujf5V
	+U5ZtOx1HaYYQiZTg7vmOKLTHMKNKz/hNk63vtmnzrxhpyrUZ/PbAx1+a0ouOht2jtJeWsdsf9S
	gU0a9RwVA5u174yig87s938l/dVfbB/Wd2bP1BGUrGtXGWkXF05E/dS0WBjmsmRneai20tWwB9F
	cKhDxm74Dt97+wxopLrRkIeCA70IHvRXlFFdY8CpsPTLbd1x6Op54eJHcwd/C4YC6z4pAq7SGmn
	BYj6Id4fVHqDaiiTuGDIC2V8/Xk2rQCgXJTbvzOzhFn/tMhAw4cL1tt/vcsngedrUES1+PU4Ob9
	1oDoKDy25ETggIJaLx+6DvxcMw==
X-Received: by 2002:a05:7300:e8a5:b0:386:d481:8174 with SMTP id 5a478bee46e88-389e368d967mr1826554eec.36.1796974427220;
        Thu, 10 Dec 2026 23:33:47 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460535sm3051396eec.1.2026.12.10.23.33.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:33:46 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Leon Anavi <leon.anavi@konsulko.com>
Cc: openembedded-devel@lists.openembedded.org,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: Re: [meta-oe][PATCH 1/6] gsoap: Upgrade 2.8.147 -> 2.8.148
Date: Thu, 10 Dec 2026 23:33:45 -0800
Message-ID: <20261211073345.2956160-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210160441.1619112-1-leon.anavi@konsulko.com>
References: <20261210160441.1619112-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:33:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134338
Content-Type: text/plain; charset="utf-8"

Hi Leon,

Thanks. I have taken 1/6 (gsoap) and 5/6 (ser2net) into yoe/mut for CI.

2/6 (libabigail), 3/6 (libspiro), 4/6 (python3-gammu) and 6/6 (tmux)
duplicate upgrades I posted earlier today, which are already merged in
master:

https://lore.kernel.org/openembedded-devel/20261210040434.1701628-1-khem.raj@oss.qualcomm.com/

so I'm marking those as superseded.

-Khem
