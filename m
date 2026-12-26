Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.39000.1798270078404779456
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:27:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gByh7kPk;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso7161695eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270078; x=1798874878; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4CiipeHEeSiRcfZSeesU3jmeU+bDRy2EU+0yi7MPsi4=;
        b=gByh7kPkpG6CdZqly7Ov6oPZdh2T2mkcz4igDm9h5CGAgI7pj1yWrnIWa6e3/V8tg5
         cEt9pslCd8n0F/ivCFMKx3J4NoUYDT2zyqTnpnEtk6gWgs1bpebdXYb1uo1LwQwq/pkt
         ixlYLXfJvf79y/y3x61eC33gvLIWvtYrUJitiJJothK3fOn7XIjfUp+aSTiJnBA2D0nb
         50TKbLBxVc3lqLQF2QvL8qy8CY0/dLpFotNphorIa9XRXZCF/iROtgLgobpS910DiEoe
         cn9l9uo9nwmKUWEsE3v+50DWih07Nnl4HFJ/qnJbQnsXpKYtMmvpSOTASI8sKmPGDSoX
         +5qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270078; x=1798874878;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4CiipeHEeSiRcfZSeesU3jmeU+bDRy2EU+0yi7MPsi4=;
        b=V/GC2QHlxWF7oJ2t7Xn8cJkZ27fbISUzt/fZzRrNh7mAuDxrTp68odJG19mdeeXATR
         w7016YA52rvLf+hKnlEvFKP0lSOmmqpBqk6hDisX3dDnS0HaCedOWbQf2W6TU8ZcgddF
         9D5H/fpWRLBRhK/TOK3dw+1TCLtIpNqgErNZEuDcNKkAhBeFVrku1HuJJSTy5KJMhSp7
         CDkLkRL7rr5Foc0uNwsecpWUR9QOA5YV9pmSL4EFu0h3lOc0OvvAR/nPFHnG8GaPys+6
         FBy885hCFTqmHokOS5HJiavm9e8JuwXjU1kEMiFPV3ZOA9u6518SUcRI3G2Y5LcVwr2L
         fBbA==
X-Gm-Message-State: AB4q+uGbQ+5c3+/4WPc9RRHYPsspdfjLaofwqoVBGoyYb7oTRQCdXoxW
	2+oZ1isSYng8GIfGvxwZMWrQQlCsby1TW9K0lkMcC1AMQ10uFHUgY9EjQerQl9Iu5nE=
X-Gm-Gg: AZFdTZdfWoh+9WVuqvsLOoKOAxH/jEjxV3xWYY8Loid9gAUo+PT8bxPL7AssvaCcA/I
	hYG3nxTPvlRr0Jikoy6pAd+S9aYHP7wummcv1KPbBFUKqsZCWlZkI5yFGqRDFwW8YWrcSDGwZc9
	DWEgLnPca3n1JZt2sY/om2+RRHjg9dqwaA1mHbCwJAIuopqS8o3mZNE8dNGE84jZHJsG9pvsZC2
	dj+0RBaWSeL46d2yG6ms9D37ytmSgvt1wO2bOvSVhrhNHa5AsLZzviS3M7TBZjhxtxf/AMHprAm
	Olt3OEovxTj4pDusELfNwSMN0feo5WVgR4rzN9v9df7nZwicJNM3jJScYMtofHDwGWKs65YQmRj
	eg9qXOaecIKxx2QbJS7wQDPSuxSSSjREvHFHwecJ/Ul5ZbSw65BwencBvOOiu+YzHEhWeUUo17F
	i2ecYTPHp8Z8HwsVi2kBppCiu1t69w7Nu2DnFdaVn0jXZD9lqViskXW/LLJ1MkoUu27IjUT1p8i
	MIYpHYmKK9GtqRuoiwa/2G/6yrneAsXH32UFEv4wmpK694kZJR0QPbvHlVaMms1vKEc9MlE3LOR
	KjJgzP2QTuouDuVn+GiTpYUD/t6RNw0NGIgRPIDo6TL2zzxnHmaeB7mVL0aK2KMAMPg77GH1WCu
	hyMdDTWNEAX15ppSHTAaR4nt6cFfna2drCUsfrFxQIIsElYg+Iuf6ZPvXgHb1o7+lEKAZThujTL
	ss1BLt2viwPUY5ts3DiAljfvIg3+wZLevkCdXJRIZ+As8zfkCW9CzOOa1W1iZ8a5sHsxOYhhZlS
	8joUDSO4A1WJx3DjKKln5g4yaGVE0xhKPnKK4+Ol2j7yqi3Xr4U2Vj9/kl3T155nRAPJKyjiM26
	iamkI5UtqgYze3QU4phzgRlQkQ==
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr19298252eec.0.1798270077538;
        Fri, 25 Dec 2026 23:27:57 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm22058866eec.27.2026.12.25.23.27.56
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:27:57 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 0/2] meta-oe: simpleiot upgrade and libgpiod ptest fix
Date: Fri, 25 Dec 2026 23:27:53 -0800
Message-ID: <20261226072755.648024-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135054
Content-Type: text/plain; charset="utf-8"

- simpleiot 0.38.0 keeps history by age, one year by default: older history
  is deleted after the upgrade unless SIOT_STORE_MAX_AGE is set before the
  first start.
- libgpiod: fix edge-event ptests which fail on a loaded machine.

Built in Yoe CI (glibc and musl, ptest runs on x86-64 and arm64).

Khem Raj (2):
  libgpiod: Fix edge-event ptests failing under load
  simpleiot: Upgrade 0.37.0 -> 0.38.0

 ...impleiot_0.37.0.bb => simpleiot_0.38.0.bb} |   2 +-
 ...-wait-for-the-rising-event-before-th.patch | 215 ++++++++++++++++++
 .../libgpiod/libgpiod_2.3.2.bb                |   1 +
 3 files changed, 217 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-extended/simpleiot/{simpleiot_0.37.0.bb => simpleiot_0.38.0.bb} (98%)
 create mode 100644 meta-oe/recipes-support/libgpiod/libgpiod-2.x/0005-tests-edge-event-wait-for-the-rising-event-before-th.patch

