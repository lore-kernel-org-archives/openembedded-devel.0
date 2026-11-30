Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36148.1796056357131785414
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pJ0hXcRM;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3863db981d4so14895896eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056356; x=1796661156; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dt+IrQ+RYxsHBQl4GMhqxST+IKuEMw03BhKHUD4nhu0=;
        b=pJ0hXcRMvZK8E3e0WKhB8Ak4imS2JRuebFkUec9VQ3a62PNAEjvlN+JugnA+2v+cMZ
         Tr0oxOxpQaF7Y3o2TT4R5A64BG2leuEAt00Id9NmYagIoIa+8FozsecuHxuMdrRM1m6R
         MpxnRI0/t/9xjbjQpjrPdstfEe1qKFbPBbwGI6Tr65zLWf3J710XevJvpyXXZjKgy90x
         EAduus7/GmG3H7+xd96CX7zM3Zcq5Yz8buhh82KXLbMJyoGUYF5TzRIHh3UZN8S/iGmI
         GzHgGzwlbqd+rgTZQYn7ZCVagyM2LKwxAbHMlS8CkcNZZ2GbwdoRJC9cnhQ3L3x4zht6
         IOsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056356; x=1796661156;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dt+IrQ+RYxsHBQl4GMhqxST+IKuEMw03BhKHUD4nhu0=;
        b=g0LMCRVj+7TErevXYDnoT6WUGuH8hrfp/RxudeyaZhhT+otLAd/DCKhz5+XkhBdrb0
         pyhz4bUdAZoMG3Xi5rIst8PPYvT4bjQSxSl8LCr18Xm0adqPlMa3+xBzIFlhZkYs8/7U
         EydLRZWqq8Ah3NXzIoHRCSc1WpClNiZIYdE2wPDMHgNnuNkmGkg8e5UMBgqkzGetmTKo
         Jx93oIRluP3nz8U34FTFDyo63aNMjAVqeMu/4KzGJ6UWQGFIFkdrdx1rsJaCTH8a5ZQ5
         +3x1cp8MX+u+AQ4vhxfbA33hKUw9GsqL/1ocbXuziz590HkXQ7UJuSCFbAFdtWJJL7vv
         jbFQ==
X-Gm-Message-State: APuU4Z9crCcb8joWe/PC/UKgfuEImeEQBL8y0aJhGs25Bpft79wrPNv6
	i1NKPQWS2TjAuc865H5qoXb/wM1rUNK00yjeYXg9FyLsQQdoFVqz2e1iPM7C4xjd
X-Gm-Gg: AZFdTZcZchQKlnGhaqSu+9OXp7jO65H60ejE0E1GZPmCj9uWK1MfK2ox0r9fbU86smw
	RwdKSIRKLG6QeH3hw6ZPCbQEj1dBQqSMgF82GnjhjajB2dx2UT9iaNf01Skr9bd7t+s/DA96k9q
	HMfoWzeM2/9CYehS3TsLqc7Di270GW7MtiHRjUikN/3QO5IzXxTwd1CbSJC3oR79auJhOmI8Mai
	lNbVIyj0OrImUdFhpz22NGR6h6MNgJp1dPD/2AwGDh6Ot03FrhGN3imrDe/KgQmrEIszhAevXw0
	0kfMyu2PBFbo1vJqD4He05sp9Pjz+MIQsO/9GDjt9z48qw0UvsNrOTsCgMjd8admi+xoUNYmNvZ
	QQo+e0aioPrfcUA/skBrpoyuaTNz3URgvkQItfI872tSitBQm7qugXIIbsZxWhvZnnYejvK7TUb
	JIhZx+Bd/GQrzD2dv+laEHEe7CIi6c2sOtBSzgnl07Jn+Aev2XnNAnqmOfvR2Bvd7m8rQ20kOa1
	Xnzn4OC08BEyBU3rJ8bx2sz8O3HbF6mBgGQiQUrr40RlqUbL+TGXaj0gSEXjzc55RSrFTCRiRX5
	DiGd9pLwDEzq6s2gWAxCLtj+B8X6FqpxjMNnFSD6XkHheQVUkJeCSuxEH69r+GMAFTJB17yMYma
	KaaTG/MyDd+WPofps1xcmfZZTRsPB2Ddx8QSo5hhxTY5W3Dyqbo+JwTJd7DG9SHM4G+7YVmV8FP
	Txt8usQQy+WyiGZLZ9mtgH7UJBR6p6jbAY25TYW56RoXW5JjNvYXiOp3cuB3XwDQKJecaRwgiuJ
	ml5LKnj9AvgVHxLkWssqd2XoFKJyd8sz54mD/1NikhTWyu6VGD8bxER7Nrqpyjm6EmeXj2D5PDt
	F2RW
X-Received: by 2002:a05:7300:6da7:b0:36c:3b8a:8090 with SMTP id 5a478bee46e88-3856c9a302amr21497465eec.2.1796056356399;
        Mon, 30 Nov 2026 08:32:36 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm100921455eec.23.2026.11.30.08.32.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:35 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-gnome][PATCH 0/4] Upgrades
Date: Mon, 30 Nov 2026 08:32:29 -0800
Message-ID: <20261130163233.1629471-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133563
Content-Type: text/plain; charset="utf-8"

Point releases of gjs, libgsf, evolution-data-server and
gnome-commander.

Khem Raj (4):
  gjs: upgrade 1.90.1 -> 1.90.2
  libgsf: upgrade 1.14.60 -> 1.14.61
  evolution-data-server: Upgrade 3.62.1 -> 3.62.2
  gnome-commander: Upgrade 2.2.3 -> 2.2.4

 .../evolution-data-server/evolution-data-server.inc           | 4 ++--
 meta-gnome/recipes-gnome/gjs/{gjs_1.90.1.bb =3D> gjs_1.90.2.bb} | 2 +-
 .../{gnome-commander_2.2.3.bb =3D> gnome-commander_2.2.4.bb}    | 2 +-
 .../libgsf/{libgsf_1.14.60.bb =3D> libgsf_1.14.61.bb}           | 2 +-
 4 files changed, 5 insertions(+), 5 deletions(-)
 rename meta-gnome/recipes-gnome/gjs/{gjs_1.90.1.bb =3D> gjs_1.90.2.bb} (95=
%)
 rename meta-gnome/recipes-gnome/gnome-commander/{gnome-commander_2.2.3.bb =
=3D> gnome-commander_2.2.4.bb} (93%)
 rename meta-gnome/recipes-gnome/libgsf/{libgsf_1.14.60.bb =3D> libgsf_1.14=
.61.bb} (85%)

