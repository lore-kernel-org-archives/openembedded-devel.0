Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26177.1796172801487581842
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 16:53:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CG1X1Jwu;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a3c08d6928so19142705c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 16:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796172801; x=1796777601; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HAsHQPEuIq9IID9uuHJOItcLXPywaMGyXHNyXGyBj0I=;
        b=CG1X1JwunLf5ejNQyZ7KGEppaAjcJ37Xa5BLur0kwauJYuCe1/3c4DprnaD6ThcWI6
         JId2Zj5I3+VFSfJ0mU9SFVnMeFrmuQKbb6aWulBkG99tGl0MRr1pDw10mURQ9g8XuUfZ
         A6xlSsg1ZsRDWuVGZDNAQaDK10gUdAmvpnJev35VxQS3mYgjaBu3bqN0zekCEdpPFewu
         PVBrk3qh+jcpqoUeCuW4OVaBqz4Vn91cXPuJBjobs3Axsl+Y6p/HlvWw+xVnxlHGPROa
         ujNVFf6lMHLWmG84BeN4m9ddT18FxbxMIbgSSBMa55C0SBQOpixin6J2XuXIZmxrCcoy
         ubXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172801; x=1796777601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HAsHQPEuIq9IID9uuHJOItcLXPywaMGyXHNyXGyBj0I=;
        b=DOllMN3TnhIp6B5uF2iyiSgGBVIlkjZJnoFv6Bo8vCNDWwp8K0m+eDVT6PbcHro25i
         AQCAUpqCuLnjFCPSQUAkltFawe6t7ETbzxvSvmAqUm6rKiktqzjShVPWTov/IFQb/B9O
         aMsclMNv9AK2SaYeyV2jgo5HZCzNdQXT1yb/Ixn114rsB9kkczPw950kApnLtJRAkaOY
         cOhc8uvK2PP41ynBx5+0x9DJ41YnAr7h/+ii5AARxKEWcW6Lf5h0Dym7fQHiQnl/ZJVa
         wvBjy/Z6R9bLDpcb3nKjxsyOd0hUe5pHBALSWPywJwPOS9kIxNSWLGMwlwXJGOn7i8zz
         jMSg==
X-Gm-Message-State: APuU4Z/CNH/6Zi50m5vrg2BYu5L8aV9unm9nFr2L1V4uJyV/PsYVlXTq
	5ItgG+bBlsLVzxUwnxp5KrLkYzQ3dg044DMr0jtHOByNGnZrdPakgyxA4kjb9/aD
X-Gm-Gg: AZFdTZe8MYWMicczFhvTM7B3EiG7mYbtafbAc5IIchJfsYxcYI/IfAfEgWXcudzWnhO
	KJhvRHl0mrMsjz8z2fAV7JLfUUPQ+QTbEXsbX6CBnrKOq9xMs8zi+RM0km7coGM1jgQ/nv5ZXyo
	Y398KRDRxv4YbCFsKNlSqWYTbSv20qxx2m0ekdl5mhTjT4aOp80yDm1PiFhpY9qOrrOrJPQs6U+
	aa8ChiLMI6G1stZ1htLtFw9xMnIr7Z1UhpK6O0cW/8/vImrJuAPE2kEVG12sQYCGbfPoA2YEzu1
	heFzu1t27gWBpkBdat1/Q9MKJAm6Mlh4TPskkEoToVtCyhgUPdTGE9X7QbYtCe92vGuSfSZ3rN9
	vIFCA9zXoHtyZkTpvo/2MFulj40e9RgNaPkRWTH9Gc9+SZOW7C7NCfRNBHW2EjvPRl94n0BIV2i
	Mz+X7VSCRKDKSWzcMMDJJdOimjbcMu0zRehfDk7NehpJB3+FRH/meT1r8vBF5eUwFP5vyNtpq8U
	KDP9urqUkq5IuHwCZW9LjvnnBeoWgHwekybIswfJewprNmfNqRfMgcXzBtdEusRoA7VCiHaiIOQ
	tVsZGFbLjXkmxWjF1Mkm6TVcbndrFNFlkGhIvoE39lgPskHF/RBUlKwJc+DNh59kuwYy1g9cYw9
	VGVbj4cY7xk+ichvA3vSuy6AMRxE91D1HGT2m1mFUTTNg7aqssS2X032LbnJqYO1m3poZIplYXL
	1BL2OnOKnX762X3LysxPgHYeVWNBbEfg6Y7Ge6ku7gTIkrzaC8W/RxovZvDtZH9kurYwHkhPhx5
	Ww8jaRZI6PtDWqVFq45s4N30F9aDWH7pKT7m8iLZ2n3o8WzaREJsSeUfk12s12mgyErWpPrioUR
	3ZE+
X-Received: by 2002:a05:7301:7110:b0:383:b90a:3535 with SMTP id 5a478bee46e88-386a0ab67c8mr31956397eec.24.1796172800732;
        Tue, 01 Dec 2026 16:53:20 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm78070744eec.18.2026.12.01.16.53.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:53:20 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: Re: [PATCH 1/3] postgresql: package pg_regress in postgresql-regress
Date: Tue,  1 Dec 2026 16:53:18 -0800
Message-ID: <20261202005318.1352841-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201201700.7-2-bbnpreetsingh@gmail.com>
References: <20261201201700.7-1-bbnpreetsingh@gmail.com> <20261201201700.7-2-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 00:53:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133783
Content-Type: text/plain; charset="utf-8"

On Tue, Dec 1, 2026 at 12:16 PM Babanpreet Singh <bbnpreetsingh@gmail.com> wrote:
> +FILES:${PN}-regress = "${libdir}/${BPN}/pgxs/src/test/regress/pg_regress"
> +RDEPENDS:${PN}-regress += "${PN}-client"

Today postgresql-server-dev ships pg_regress, and PGXS's installcheck
target runs it from that path. With this change, installing
postgresql-server-dev no longer brings it in, so "make installcheck" of
an extension on target or in an SDK stops working. Please add

  RRECOMMENDS:${PN}-server-dev += "${PN}-regress"

so existing users keep getting it.
