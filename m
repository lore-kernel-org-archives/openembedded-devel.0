Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.43053.1796073576199572462
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 13:19:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=o+RsYFT/;
 spf=pass (domain: gmail.com, ip: 209.85.214.177, mailfrom: raj.khem@gmail.com)
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f066274caeso54347825ad.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 13:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073575; x=1796678375; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iv8gRvKSstP+ajqHsyoryFsqCgFl54Z6Ds4dlrabJ3g=;
        b=o+RsYFT/M/KbOmh43a3EDpyezVHYn9J1nL2ofEdR83+W8tdPE3ZUozkrpCRSXbm7gM
         yawWKZ4ua5g1mnGg/46Aa55kI/+ar1Sw+e8uYwbWBV1Z/ICrBEIe+baraIsPLgkUzBnr
         ihpE9HUQ63xQvRtUFKFC48DAzpX9olHG5zQrkYyX93T3XOzr7XQeASNe73OZTIO6hK/M
         VhLgNwFo902FVnPwOPjpmKafDLyhBvBURzsoXUsKOJYRntG9Q+Tw1e40/9cHdtRgY6EI
         CvU2203LIGzfThTCaeNjEiLGyn/gvjNFn7s/PJgZCCy8Uqj0eIE7ZE9OFLm/YePWkd7A
         BN/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073575; x=1796678375;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iv8gRvKSstP+ajqHsyoryFsqCgFl54Z6Ds4dlrabJ3g=;
        b=I4vs2dpZZYKicFUXuPgJh4RObbXF4QrUrkYy/CTDjssJCHyA9ID4ZSgc0TD3eb1ZRh
         8psXQzgMxAIHNpm9Se4LLqbFyCihBm6tD8+OpIs48SnVHMoranK3W0az/kulO9o2GvUp
         DEVHfQhB8xeM+nmQJeDCvtL/GAqfnPR6JOx8DZmi7fpv0S4ODW9CrFyFUb8u6iUJwDFl
         50XKio8iqp4HP8N5rvncN5BCQfIfiPcrDpllCm6dyzXnL3UEtCzoeeyS50w+AAcI8SrI
         w9A88iujkdxZFM7r9ItfENEPI178EDB8nG38AzfaS81nn48u9H4g+HfK3zUNbjYMQQq8
         oa+A==
X-Gm-Message-State: APuU4Z94cY+d8IBxY0KUkuL0LCeUDtFl+ZQuQvmppWYmpb8XGDrWKOER
	hC8EuZ9x5WGQADbnis3BJisv1bnT4iS+AtMK4SU8w0ORET2VU9jfjQTIbS/Vnq2y
X-Gm-Gg: AZFdTZfCWsPm+JvWEdPo4YRmgubYkELCcorY/20FWoigvspBAPUFi7lFEk81LKh8M4D
	TylwqAQuYus7vbw8sfpAFrsB7reCPM1yw5Xyh8wuxSRMqFH7BuhREivM+x0y18U1QFG52x2bnXS
	apZiZx7QNvjA9OAZs3M/FBwS7P2fXrImfeAP34WOyD4pZXgzCKB0RTuRTmq3GjV82Ng/MLa9RLI
	q8Z+jnbJMLtltmwyiYZzJb+9EjPpekRHeRnDYN3QaYA/0TlS1Xn37TcM3D1crdTzaNQvKjsY8V5
	6Bnt/1HL0NYkujcKSP8HmVd/OI9c9+hXnZwWLPLvSEWTi+W+MJz/dgJ0uqBK2RGfbmbk1YpwOSY
	ItOw4+55VCHFBLLbLzEVOZUwc3JQLsTxCbT149nNBODBTxNP3PRgzLqjkE3QLGM+vmoi8yqW0on
	vuMVun7HcMdjhYbKUbI1npBOrsUHtCCZDqGw1kOrUmdwzCX/87x9D2yJcL/kMfofIju8DlFsTWU
	Lv4Ef+VqiwRC9YJ7b1JiHK5b8y3k+n7PMLaUK7e0mY7/fIGNFhAqTPllQJg605zPddI8EbHnttJ
	R1dhIYfeZhMEtjvJ2bvpBj7H973GZy1qzLcpQwCC42AGxLKgczI6/mneDTIux0kD6weLMrvLAW0
	7KMchfHDs7IfNNha3xYXcUQ2SzFsw3ntvZcJxuT3YqKjYDlwezmnQ1EOlMda1W0+5hQ4tlfw4f9
	YyLb+rOI/9aKuRmhPnPRshqWIThc+fXgg8EOs0d438f9uGCN5lXwjYawGQTRpvsq8elij0JDjMs
	ctuLYpf0fiwDIHyIe6JZoQ+IXiWQxi2Mdh8lGnonmyX+9xPcthCuqEjUSXpRG9pChRyvj6OiJeQ
	3xq0O8M6dFt5ECyW+Kt8T8dFtw==
X-Received: by 2002:a17:902:f54d:b0:2f0:60c4:9cf5 with SMTP id d9443c01a7336-2f060c4a543mr336194645ad.61.1796073575424;
        Mon, 30 Nov 2026 13:19:35 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f13aa98101sm33997205ad.28.2026.11.30.13.19.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:19:34 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 0/4] Upgrades
Date: Mon, 30 Nov 2026 13:19:27 -0800
Message-ID: <20261130211931.1887381-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 21:19:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133607
Content-Type: text/plain; charset="utf-8"

Point releases. python3-pylint 4.1.5 fixes a cache directory symlink
attack on multi-user hosts.

The python3-flask-marshmallow 1.6.0 and tomcli 0.10.2 upgrades are held
back: they drop the flit_core 4 patches from Tim Orling's pending
"allow building with flit_core 4" series and will be sent once it is
merged.

Khem Raj (4):
  python3-icecream: upgrade 2.2.0 -> 2.3.0
  python3-pylint: upgrade 4.1.4 -> 4.1.5
  python3-sentry-sdk: upgrade 3.0.1 -> 3.0.2
  python3-xlsxwriter: upgrade 3.3.4 -> 3.3.5

 .../{python3-icecream_2.2.0.bb => python3-icecream_2.3.0.bb}    | 2 +-
 .../python/{python3-pylint_4.1.4.bb => python3-pylint_4.1.5.bb} | 2 +-
 ...{python3-sentry-sdk_3.0.1.bb => python3-sentry-sdk_3.0.2.bb} | 2 +-
 ...{python3-xlsxwriter_3.3.4.bb => python3-xlsxwriter_3.3.5.bb} | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-icecream_2.2.0.bb => python3-icecream_2.3.0.bb} (84%)
 rename meta-python/recipes-devtools/python/{python3-pylint_4.1.4.bb => python3-pylint_4.1.5.bb} (97%)
 rename meta-python/recipes-devtools/python/{python3-sentry-sdk_3.0.1.bb => python3-sentry-sdk_3.0.2.bb} (85%)
 rename meta-python/recipes-devtools/python/{python3-xlsxwriter_3.3.4.bb => python3-xlsxwriter_3.3.5.bb} (82%)

