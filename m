Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7040.1796974416314814829
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:33:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DuVrQmBq;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so591706eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 23:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974416; x=1797579216; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3i75BpRXiV4n0DOhlRn+rBkxGivbD+GjWdVk29QAzNs=;
        b=DuVrQmBqzfe8ZB4jZ8nJAmHrdLVUTZ2NMU6/lDT+CH2OybSB/hPCuN4aR+aaL8yhm5
         AGwHDJSvybNrVqYlAMsxBlgeAAkdXMI3I4pLiqxx/5XJ4E2uXoNBJV49AgxxjEqcGiUN
         KPP1zPFAeY4n0HrUL5csAXKGGx1VKBo7Tk/fp5HdrYPmGfII5YiLjAagv33brD3MnHvj
         t7SLpDLOWSzTeg8xjJBa+l/u4z/Irj3t7qFSvbniHdWbNBJp1GMdGuGPfZe/5H6vOI/Q
         QIBp1OKJ1ClNpaYYeUU3w9WeZIahlIOdShbRMAQiEtYdZwSJIsRLr9dObAvm9Y8bwK8y
         lUyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974416; x=1797579216;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3i75BpRXiV4n0DOhlRn+rBkxGivbD+GjWdVk29QAzNs=;
        b=dJVUEJECEK9850OMYrlW0isFRntSRCiA5mfzGGkSZtmRNEgutAYAto+dAPcMnK8vHF
         vrHQw0WFhLjAC75jy8LavoHoIoGhIIXIKYFqW7dHvcdOzWIhYecxi0WPE31+xpwXPBeh
         cclNA4O0WU/QoriKF8tG+VDWJbDfmgbef63z2vpv1GtXYahEO2CdkwmzEiA/9Y0NXMeb
         jRWvY7nFqSplXut9lo5eKB+v9mXim5SVR2h7Dxa939UfEZ1rdUT2BNWQN1tmnI+dcI6+
         /uwKfv77qBX8H83BOgZcL0Y0Rh6zsTtQObPI5EFV95OdR6SU7SZLA3X8T+rSXT2Q9K9t
         WsQA==
X-Gm-Message-State: AB4q+uE4ia4UZDmDbFMs9JDT8+DPV1COV/4H/ngK7252OfhxiLyPbtV5
	yeQRY2XqPc+s8nTM2MblK7Az8JZ0jdtVsNOU5gUrIGBhY+047LLclnH9PfhiM2ZNv+LdqQ==
X-Gm-Gg: AZFdTZews57RBxzS0OyJW18O6m3r6+nAw/yhhSz0nVlmLsRhmgBiVGjRgigw2hjgFx0
	pBl0IkppMi83bHDPhruzngIWcTbVYT5z6FV9clpgjiXLn42IV6XR7ANDkOkDQPDVedgXMeDfbm2
	gYPZA1S8Pf5XLMfO1HgF6KNSQgaqbn77TIOU+PNHUXkT5uehJ5beHbRwgax+eHgJd9JzBtK4Xn9
	9Vo7Q3ESbrc0PN8++tIWSQHg2B1GRHwo440md8HMzZBr1cqd5G6ULhp+v56Q3hIouEm6HiunHxC
	nW0NOaw6a85KWBgzXBDaaO44qCQ3pryV9TG8AqBXz36tjg0azgTCWuaksOB8++gPN6QFyC+gYYQ
	SHKnZ6yVtGl6lE3D8/SCO6bKTig46TbOPEoSZvXvheIreeXm8qpNmSTvUzcGMMlXD6T2zH8l/kf
	zUQX5zNy1TJVG2M0WzEXSkH9V3sL3IYUl6OeoVqujlI/fLiPHeWoArkb+WFmvMdP7lrOBigOYZx
	rnV4rOMHr1C0ELhbdsdoXvUAnuUxLQBCCtXa+LLn5M2D3Itt9TbPAq8f4G8aYUxh/PD5/aFIrGl
	tlMWLlhnhH/gRdMO5po/qKS3d1tpsKZCOTGLy3kAZH5EMNngJUNHcmUkH6+94aBhit9eqs6psPU
	/m7O29k65VTv3ZIm6dzDOjtHdTE2TrYZUDBTniutRiM0/jPnUOi5BwCqa5jpNfyai3trmeIiJys
	CCACGKVveFby7LDK4fujj5XWF/I6rBIyCaAIH/jmXChgdNdOp0BX91tVd1YBAGkw7WK3UhS+Ap1
	C7R5/DjhnUcerSyLOivRvvkXg07ygAlxz3yof7r9JcuPTCDxc6hplbJTrfSdYcPLjHGx78Wr7qK
	wsW6CN2kDYZIlpCze942BdrMkA==
X-Received: by 2002:a05:7300:5346:b0:389:cc12:c59b with SMTP id 5a478bee46e88-389e3652b89mr1845657eec.24.1796974415501;
        Thu, 10 Dec 2026 23:33:35 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b9345sm3324908eec.24.2026.12.10.23.33.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:33:35 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 0/6] meta-python: Recipe upgrades
Date: Thu, 10 Dec 2026 23:33:27 -0800
Message-ID: <20261211073333.2956062-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:33:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134328
Content-Type: text/plain; charset="utf-8"

Point release upgrades of python3-distlib, python3-filelock,
python3-portion, python3-sentry-sdk, python3-tox and python3-virtualenv.
No dependency changes.

Khem Raj (6):
  python3-distlib: Upgrade 0.4.4 -> 0.4.5
  python3-filelock: Upgrade 4.4.1 -> 4.4.2
  python3-portion: Upgrade 2.6.3 -> 2.6.4
  python3-sentry-sdk: Upgrade 3.0.2 -> 3.1.0
  python3-tox: Upgrade 4.68.0 -> 4.68.3
  python3-virtualenv: Upgrade 21.17.0 -> 21.17.2

 .../{python3-distlib_0.4.4.bb => python3-distlib_0.4.5.bb}      | 2 +-
 .../{python3-filelock_4.4.1.bb => python3-filelock_4.4.2.bb}    | 2 +-
 .../{python3-portion_2.6.3.bb => python3-portion_2.6.4.bb}      | 2 +-
 ...{python3-sentry-sdk_3.0.2.bb => python3-sentry-sdk_3.1.0.bb} | 2 +-
 .../python/{python3-tox_4.68.0.bb => python3-tox_4.68.3.bb}     | 2 +-
 ...hon3-virtualenv_21.17.0.bb => python3-virtualenv_21.17.2.bb} | 2 +-
 6 files changed, 6 insertions(+), 6 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-distlib_0.4.4.bb => python3-distlib_0.4.5.bb} (84%)
 rename meta-python/recipes-devtools/python/{python3-filelock_4.4.1.bb => python3-filelock_4.4.2.bb} (94%)
 rename meta-python/recipes-devtools/python/{python3-portion_2.6.3.bb => python3-portion_2.6.4.bb} (89%)
 rename meta-python/recipes-devtools/python/{python3-sentry-sdk_3.0.2.bb => python3-sentry-sdk_3.1.0.bb} (85%)
 rename meta-python/recipes-devtools/python/{python3-tox_4.68.0.bb => python3-tox_4.68.3.bb} (93%)
 rename meta-python/recipes-devtools/python/{python3-virtualenv_21.17.0.bb => python3-virtualenv_21.17.2.bb} (88%)

