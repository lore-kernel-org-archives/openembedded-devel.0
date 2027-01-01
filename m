Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4102.1798774277134396209
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 19:31:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=L7XREKTa;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso16225437eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 19:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798774276; x=1799379076; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y+JouJTWUl8+fi4ZmgpTFE3cFgbUOOUeqU+VDQpQVng=;
        b=L7XREKTaszrUMbYIsyIxB2tJisV5tbyvmfHG6oBWZhy+6KSQw9WgydNQBx6RoHl+Uk
         9V+25i/WpmD96MXuTbxkl1sKsO+9qxzrW03YLx2D6mbwm+ZkJS7MYGAyKegq6GTvz7ya
         ydcuKoYdKxeqPMbPVHgYLwK0othTXSMblcELzEKdrEXGC78X2D0x8hvJVIBKq961//h6
         +YjnDZINw+QkObpR522lfNg87w6BBA7nQF8D7XTy1nuZqArB0plSbyHcp4Fn/OpvANKE
         9ND6gENx08+fcsPrhT9I7oCCsGvp1WVH9xfB8dssQIJmPAZr64U3Y4VCWTmaB82Hn1bO
         hKSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798774276; x=1799379076;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=y+JouJTWUl8+fi4ZmgpTFE3cFgbUOOUeqU+VDQpQVng=;
        b=AtZQwzJNKtoF02+A03xWzrQy4CchFbuXK7X1d7arbI5mc3LhFIqn5fN9OEDcL1+xxs
         JsI2uFTshlnL1zE8/ZFVtYlTRUfiqGNh7tNtSqUD8f9ZXJGiDYhKb7oQxqm8z6rxPESx
         jNlKrPc6txtYm/ufq8j8/UVaGJn0AD+kuTxsmWETI4gVrpCrlOdJ8hTEHExKC6T644AW
         psT3DmK+IiRikYhmiTz42pNuIkwEiI0QfU9RqZ8iJ9wNR3KwRmBDa8K1yRTZfFMUmRfy
         /gftLg6/HugWe3UVjnrzcdsEPfFagdsA+2aynVwkvbaR4loqTUAFwLot75cKYgP5RPZZ
         RfTQ==
X-Gm-Message-State: AB4q+uH9Y64tgsSgCUmLYdPwnyt9OGCvM9OA3wBaINiac6bk1pP5gjX6
	c8LYOg0Q0PXLntQ3vNNjtS572cKmXlwFYshpMWEqV9Fd4PbvcBVroPoQ4EE2tMELJUs=
X-Gm-Gg: AZFdTZcueADvk98GXNHO5zZ/64K/jbgNXScZnuHT8c0MXkAAiqzzS2jIkoE9VbUUpv4
	g3U4lP9ThVn8AvkU1h/jTDJbFyv/gnfoQ/pi/uJsjitsirIp0R9EqAZw7AANmjDWd0dRtP4zlgh
	mK96vllTq/b/SiNDPi+axURr2QPOCxn8PFY16B3znFSRMqsjMaQGa4OO1SPb//ybPwd8rAWMErQ
	xzg80RdcRIlN2WQYbmTW9QI+R4Xo2bs7esfhBVvqeh4V7zrCGSKJXst0mVZeC+OqQgIp9jS9+Q6
	ybXN/RUs8UPKYpz/ik4HeLuaYSy/Ktr7ACxczwSvEMKdpQnhxl840auV3t3GIqdbb8LSJAg2J/6
	jezDVR4OX/CvH6KU4KaKTsYZgfBt7Yj2KaMwe7Atk9PJpZ0VAXaWLJOgMpHfaKAEX3g+toBI1+Q
	kVa+lynSnxkV8AG7jSgNgRY2Tt66Qiw2B++A9cuHdTt8IFBb5o0bWVlUu5q/RFPNqBBv3FWJsCZ
	9SMUDFFWIQwd1648mIOvGosO4w0thsWEdt1cJ7a+S4XtNDQf0Ixrc0uJdXS/JFsb35132ddJHPz
	23Mg3aKfBGs7ZEFT5aTYAxN36U8oR/CyOAK+M2UScoOqkquvrmD7RAdDVQ4qS273iV3MAj2zoA2
	Ph0irXDygH2vBvehzF7RazDCp9n+1uoFLFglk03psNI/6xxLhWrPZXHBmKF/DLvIlCD6FYwoT/Q
	H1zGXpppE+xKwP0Vi02KO7SWtLrQuNgwpdh9+oW7qvlzq5EbRPfuCWzmEbzrjBPos2gNCiNIrIy
	5u74TnlwogUqyEd5ryffR/mZLCk+9edowiCP+UbQyCtcKl9LDXosTTIQny1hDsteWdvbXjISdlI
	STZGYU2gGjiS3SAz+QOjNoBPYw==
X-Received: by 2002:a05:7300:434b:b0:386:b745:ac60 with SMTP id 5a478bee46e88-38b27831528mr43885984eec.18.1798774276353;
        Thu, 31 Dec 2026 19:31:16 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm70817359eec.7.2026.12.31.19.31.15
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:31:15 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 0/3] Upgrades for python3-canmatrix, pikepdf and xlsxwriter
Date: Thu, 31 Dec 2026 19:31:11 -0800
Message-ID: <20270101033114.501451-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 03:31:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135243
Content-Type: text/plain; charset="utf-8"

Point releases. python3-canmatrix 1.4.0 fixes two regular expression
denial of service problems in its DBC parser.

The python3-pikepdf patch goes on top of "python3-pikepdf: Upgrade
10.20.0 -> 10.20.1", which is on the list already.

Built for qemux86-64, qemuarm64 and qemuriscv64 with glibc and musl. The
python3-pikepdf ptest passes on qemux86-64 with both.

Khem Raj (3):
  python3-canmatrix: Upgrade 1.3.4 -> 1.4.0
  python3-pikepdf: Upgrade 10.20.1 -> 10.21.0
  python3-xlsxwriter: Upgrade 3.3.7 -> 3.3.8

 ...{python3-canmatrix_1.3.4.bb => python3-canmatrix_1.4.0.bb} | 2 +-
 ...{python3-pikepdf_10.20.1.bb => python3-pikepdf_10.21.0.bb} | 2 +-
 ...ython3-xlsxwriter_3.3.7.bb => python3-xlsxwriter_3.3.8.bb} | 4 ++--
 3 files changed, 4 insertions(+), 4 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-canmatrix_1.3.4.bb => python3-canmatrix_1.4.0.bb} (78%)
 rename meta-python/recipes-devtools/python/{python3-pikepdf_10.20.1.bb => python3-pikepdf_10.21.0.bb} (95%)
 rename meta-python/recipes-devtools/python/{python3-xlsxwriter_3.3.7.bb => python3-xlsxwriter_3.3.8.bb} (67%)

