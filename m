Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33083.1798233557266623872
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 13:19:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=J/91aUEY;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a3a7cb097so7217529eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 13:19:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798233557; x=1798838357; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0G8/1TKj/Xexa9m5T150LqjIYkC2WZQ4TfQPcy/s+Gk=;
        b=J/91aUEY+Vx3xHM158b42xDsMSrKvkUBBJY9b4nP0TU7G7czWexKvqmXm0JpaDQ+LK
         QvUx7VFNptCJIRGiZkDYBHZQexFiWeBeoUaelRAJrZrNopXCLhwfZHlAeIwRfZ1Ag/K1
         OqgzHyDWM8VVQZmfKb5Eb3+qHmss7e6b3EmLHDNfOyEjaY2x8KJW/BFyCQj8XVL6bZAJ
         kPOyLfxHkK14HV34MvRn3cM3/GQh6KWXgEfshu07TMhTAtbraiC0e55Vo9EbCFOqrMTy
         FyRDEY3HchsDKztBCjnQ76qse8LJ8jGGOImIl7gKCNLMcFFLXE4gbyK0PHpaTtCVWqor
         jMjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233557; x=1798838357;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0G8/1TKj/Xexa9m5T150LqjIYkC2WZQ4TfQPcy/s+Gk=;
        b=Z+1mGjL78tqKcHiIhMQmDwrEEUeNNw+q4Dq6CN/xXu6KQrAEqBsPktJsoyW9Siniw2
         pMnUO7t1rHv6GR4GhYHoZBBaY56+N99dYFnGT4ygCs5UCIFc3fHhlPLvES1jtdFt263k
         IrfMLAzJyBbeRB/wMxwvoOkU+dkJeyp+P7eBuVPcKjtfCO5xMCEKp4D8ubD4XiwURZrn
         yvucca9HEOwykSNdlC5vAwggRHoSbCrPFqe+VsKYnhFt89LJPKQrMKMk69Unx7Fx7RtG
         2XplpyxhdLwuRp0/Q8n9Lhw89xSYfzPyhI/jCjz5DZlv23xOwltTipEQ+4HBdmtG3oTj
         yDjw==
X-Gm-Message-State: AB4q+uHyU0INMzrF+Vmkzud/+XCekt5eWi1mwAavHnjjiSTHTWqakC+p
	+x0buk1DlS3MPDnDoU3LxsOBUcO1g4EDVEks2D1pQ1ynAfKCzzxiNNVzKovDjVkdlkk=
X-Gm-Gg: AZFdTZer1VxbTnu/Ko1FoZjBHms+EU8BQ6/LX3HC2pSWjYBo2DuK5MG5q7s3NuUwsCY
	OCsjJQrWqp17q2jNWiNWo/q8E8kM5FShsjUINnXIGRf4y62SHsDZdEaJJqqwGpEthJo4OgITP5f
	LyzQ6dKW/rWUQZqllrK8ZnebKOQTYvZZlaPe8E7vNGIE14yx2Hy0QaSIAl4FCJlAwL7dZghEfJN
	6v8LT8Vtf0UVztQTcjxvRAaQHHlzq8TYMHfhYMeUftVUzUeNUZI2LzBSnih8y5CMN3Lzc0fz7t7
	LwjjMA8dMByK8XDWEBKBeI52Vnse1OU12pDY/vYSojLM9fj/MJPjOftA8amM21HRvD1CFl4xAyz
	56Rs3O2tTQa2d4qqespuQjPqMD05PUYlTnnN3Xj3E0lYbzstu4YUpVAtQvY8UStNTr8SQ0L9dNP
	bCVAWxGdrFekOI3TYI5A7j4waigvF7jppEfBV8JVgt4eJggUCcQhm5GEJukAnMQYZStRo1HImYo
	FMExSWreb47VM80cd7/6/ibVCPnDGJ7CJtBWPw1DuCt80D0FGnldzWnXgN9huz3bhrh2G5q1T49
	el7EbpMmgBaLe/rto9vmBcWsZ1XGt2Gsd+74QNhlEKarYcbx7ewRjHDy2Az5+PR/eWchTVk0yFw
	0x7vMN4jHLS9q1o8MU6Vy/FJzbhjBH/LdSn8Hp9JplbDCBy3LIdeac/PFPvFzXjDE+06cVo4MXq
	sx50Fvy7kEdvDnmCploIs/QeCTN0e0dpix8WO0xSrMWQqCFhJlMZ1sqO4UnwFIbYMfsc3iQ0hNW
	2cf7WHmd7UGJ+Pc1ofyJebpY8+/tA1lKkh/XkQReyrIFM24yxjUz6jGikOdieWo4l07udFrvRpw
	tWbnOBFCAfnv2B13LIZSB865MQ==
X-Received: by 2002:a05:7301:1691:b0:38a:a854:b6fb with SMTP id 5a478bee46e88-38b2787ec1bmr18034311eec.10.1798233556572;
        Fri, 25 Dec 2026 13:19:16 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm18896281eec.20.2026.12.25.13.19.15
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:19:16 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 0/7] meta-python: Recipe upgrades
Date: Fri, 25 Dec 2026 13:19:07 -0800
Message-ID: <20261225211914.3868265-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 21:19:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135046
Content-Type: text/plain; charset="utf-8"

Upgrades from the daily upgrade-status pass.

- python3-pikepdf 10.19.0 has two security fixes and now lists
  python3-packaging in RDEPENDS.
- python3-autobahn 26.12.1 adds WAMP-Cryptosign2, which removes the
  signing oracle of cryptosign (GHSA-c6c2-36h5-gwm3), and needs Python
  3.12 and cryptography 51.0.1.
- python3-yappi 1.7.8 includes both of our patches, so they are dropped.

Built in Yoe CI (glibc and musl world builds, ptest runs).
The series applies on master d092ea3f63.

Khem Raj (7):
  python3-aiohue: Upgrade 4.9.3 -> 4.9.5
  python3-autobahn: Upgrade 26.11.2 -> 26.12.1
  python3-pikepdf: Upgrade 10.18.6 -> 10.19.0
  python3-puremagic: Upgrade 2.3.0 -> 2.3.1
  python3-pyee: Upgrade 16.1.1 -> 16.1.2
  python3-regex: Upgrade 2026.12.19 -> 2026.12.23
  python3-yappi: Upgrade 1.7.7 -> 1.7.8

 ...iohue_4.9.3.bb => python3-aiohue_4.9.5.bb} |  2 +-
 ...26.11.2.bb => python3-autobahn_26.12.1.bb} |  2 +-
 ..._10.18.6.bb => python3-pikepdf_10.19.0.bb} |  3 +-
 ...ic_2.3.0.bb => python3-puremagic_2.3.1.bb} |  2 +-
 ...-pyee_16.1.1.bb => python3-pyee_16.1.2.bb} |  2 +-
 ...6.12.19.bb => python3-regex_2026.12.23.bb} |  2 +-
 ...-coroutines-on-Python-3.15-and-newer.patch | 44 -----------------
 ...ts-Look-up-thread-stats-by-thread-id.patch | 49 -------------------
 ...-yappi_1.7.7.bb => python3-yappi_1.7.8.bb} |  6 +--
 9 files changed, 9 insertions(+), 103 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-aiohue_4.9.3.bb => python3-aiohue_4.9.5.bb} (81%)
 rename meta-python/recipes-devtools/python/{python3-autobahn_26.11.2.bb => python3-autobahn_26.12.1.bb} (87%)
 rename meta-python/recipes-devtools/python/{python3-pikepdf_10.18.6.bb => python3-pikepdf_10.19.0.bb} (95%)
 rename meta-python/recipes-devtools/python/{python3-puremagic_2.3.0.bb => python3-puremagic_2.3.1.bb} (86%)
 rename meta-python/recipes-devtools/python/{python3-pyee_16.1.1.bb => python3-pyee_16.1.2.bb} (80%)
 rename meta-python/recipes-devtools/python/{python3-regex_2026.12.19.bb => python3-regex_2026.12.23.bb} (80%)
 delete mode 100644 meta-python/recipes-devtools/python/python3-yappi/0003-Detect-suspended-coroutines-on-Python-3.15-and-newer.patch
 delete mode 100644 meta-python/recipes-devtools/python/python3-yappi/0004-tests-Look-up-thread-stats-by-thread-id.patch
 rename meta-python/recipes-devtools/python/{python3-yappi_1.7.7.bb => python3-yappi_1.7.8.bb} (75%)

