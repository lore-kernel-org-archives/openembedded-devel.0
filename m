Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7001.1796974424169506437
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:33:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ksCrCG/K;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1058875c88.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 23:33:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974423; x=1797579223; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ab6MDcUH+Wf0yOdlR9zoNpQrO7R8gSmsqZUFdAxiRg8=;
        b=ksCrCG/KWVk4L4fH/AjKUxZ9B7cR2dNRCyt1CXwaw5Mat84npy96HwPzsY77a+5Yo7
         iid65/Bhbb1QG+xkSVp8GZfZW4IrnL0e75PgWzRhQXX3HHS6o5qXEOCnRJH7nSb8YVAw
         b/E4f5lmSvD07G1YugYW4kOlHpfkspM4o/qGJnxm3tdouTjk1G2waVlbJsYEMNwPoR8K
         /VMzWrcoESEwE14G47I243R0cHvFSG5uScivHDcnnLyfMy2JWaepvXkSJWa5KIr2rw5Y
         H9PDyhKvjUhD/mcZuAtQm5IJKCud6NXV0+yP/Opj0EOkJKq4IhJLMQnLYcVSTiw1rNut
         XH8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974423; x=1797579223;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ab6MDcUH+Wf0yOdlR9zoNpQrO7R8gSmsqZUFdAxiRg8=;
        b=J8bGelSy98LO4BHP+b1Cj71kVd2GXCALMyezIiaMRJVnKWecLs9IRiW+IIo+vKjI6O
         At32zwKiElXdR6OOIYgdfZxFhg+mjNQZOCYztX+HTdMj884KS2Awp07oPVmj5LJLW6iC
         hS+a7sn/xqlOaiRiUZDtUJaOiujbasMEubmkF+O+8hhEIAT5oDX/MNTxp/+MaYkxemAm
         casztfagNlS6RtyenU8qrYjVgaxDgBJeCraBEXiqpu11aZWPSZY5OHZgRL/qy/w9TGHD
         ydLhSEwl7hWQEi8psucU3+uxvqnCqGTMrDJRzsfKlV8R7X6SahC5ebLY/jWlLfz4G4ap
         usMw==
X-Gm-Message-State: APuU4Z8V5Kf7urWZu56zZYnxa7ZRFwB+Pz1cxCpR03FT0ZAYtd5PLaUn
	nCinixnkvZHINvDbs0KefZn7OqkPZP7PwJzgFHFOxFTIM392zTeswHqHPCWcAIFtPkQNLw==
X-Gm-Gg: AZFdTZdMdHMMCT45w+5vOKPvdGOpKXiOiH0RXJyxHtRnAmHjclTjXyfU5jo8DwpQ/In
	gd0M+X6+kU4iR7kyLFzRapVMQtlBU8quqvjVDTist+A6kjRYB+BP/bVIKtefpG7FLLqIEaY12yC
	NjhB/D/Nfgm9PN9n0qoEp19LN/bjr73xhbD6WBBVZl08f9+S3P13bnMWU2rKRf1BXcA9xhB99w2
	VYqOEfQyBRx70tONK6NUdk7EUay2fJry2qo0XOB2483lgqLfcQ9sAUeGhrI5/1/WOkczroMy9Ya
	YG50CeAO3d1IZg/XBLBmcMjB0XWH81IHJf+xxHS+szfx8GubCT+T9qB7IaRhxq9i4D9sIp+gp/B
	1IqEkByodvTRXw3n0MxpY0sAa2VhVw5YQncDuIkP/xPZhgI+YRghSE2deKdi+GbRu69cQu49bD9
	P4fA8BaqCtcoghBuzbQ+3kCSq5PHtr5se6bdkjxF+T2yTHehkVBezyThXEOpjMvm1FHbT5agLrV
	ds3oW427WGMfzyTQE0nYPpTWmJFf6ofkmhRwn9nT0Le0QWePTr89jSkz/83tIeCuEGUOk91Umu2
	8xHiLj22GpYwYjAa76d7n5AyRhaiiCrryqBeOzJzYducMo2BPe1eaSirLV7ca39LR7LgbpSwOJd
	xL+b68ynt8DLT5NQBVECi7uFmGXKsNaxl6qhDcUyIkfDJMjNy8heOzoZO7pDS6btI8rN6KSCsYL
	m+i+Km1FwK/f7yFxK/bgKUiZKmrqDnBtQMrxxHToITPTRgcAvLV/uEGzBz42O8fIz74m9zqzxTa
	1I3Jow67bRiaGHj2smi2axHtJlBX4Jx4ISR4pCOROtTBi4pmDMmSca7qrdHoyumUQkTgHCIiWYA
	s7YOrmObv3lghJqPtKYCDNuYfA==
X-Received: by 2002:a05:7022:e805:b0:15a:4155:3d9d with SMTP id a92af1059eb24-1b614df3792mr1939356c88.31.1796974423410;
        Thu, 10 Dec 2026 23:33:43 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c384a3sm2891544c88.12.2026.12.10.23.33.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:33:42 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-webserver][PATCH 0/2] meta-webserver: Upgrade apache2 and nginx
Date: Thu, 10 Dec 2026 23:33:39 -0800
Message-ID: <20261211073341.2956120-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:33:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134335
Content-Type: text/plain; charset="utf-8"

Security releases:
- apache2 2.4.72 fixes five CVEs, mostly in mod_http2, and a mod_ssl
  SSLVerifyDepth bypass.
- nginx 1.30.9 fixes six CVEs (use-after-free, buffer overflows and a
  memory disclosure).

Khem Raj (2):
  apache2: Upgrade 2.4.71 -> 2.4.72
  nginx: Upgrade 1.30.8 -> 1.30.9

 .../apache2/{apache2_2.4.71.bb => apache2_2.4.72.bb}            | 2 +-
 .../recipes-httpd/nginx/{nginx_1.30.8.bb => nginx_1.30.9.bb}    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta-webserver/recipes-httpd/apache2/{apache2_2.4.71.bb => apache2_2.4.72.bb} (99%)
 rename meta-webserver/recipes-httpd/nginx/{nginx_1.30.8.bb => nginx_1.30.9.bb} (92%)

