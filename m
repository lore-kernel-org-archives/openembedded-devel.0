Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12337.1798908061058182337
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 02 Jan 2027 08:41:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0QqmvI1t;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38af265f23cso21105723eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 08:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798908060; x=1799512860; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=atWOhh2jy1hb8tgK91SKQ5Ut5yK8ETSXaIeAw8TBn5w=;
        b=0QqmvI1tVVR3ox0QEQvo5OA5ByMVniH//xtXhRar7xxn0gj0n4ah3a9kXI/VVqvpFF
         MpKpKTLeP6yUmgoUiWcAnX6VTH0S7SuNVbbC4+1bKhxCnBiqq4wYyS5HhQ5nFWkoTUkQ
         FaGObGrHsRWXVKEqwrC08z6cLiUzVFHX+6SonItYqxfl5NFvSuGrVyy8xsJeNWKxxBik
         hU/mHuwgYL1AAlLYJdpQlv2ElM/ysLRknG3H3hYq34UhbGdhvwvY5XRVIgv6nayd4Ca/
         guA8aA7v12gUIxuwlnK5b1DuasYPg/xAnRduoKTENKGg5dQu49Z8muFosr+i1sKN+6KQ
         5Gsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908060; x=1799512860;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=atWOhh2jy1hb8tgK91SKQ5Ut5yK8ETSXaIeAw8TBn5w=;
        b=tubWXsVZzPJi3WN9gI1phsnIVfikeh6NCdS2KxeyafkQS/Dc8JuHGnawyoXaAVETHq
         f2MyLtkuZWt+2xjFoFafT/aOD8VggUHaZ7MRqTy1iD0h/3ZMJpPxNVDf+NLxFjSQzl6z
         c3pOE/VNzgqnpzMte0zzzmU/CNxBLvNpSyPff7hieYu2QwwE9LsvjcSJefiVpOuC8aYc
         3fndml+gaFgdosVhD0FPt5BSKk3LvX+Fvccjl44rLfximdLspAhPzLjsei5yffQmVu48
         WiMr+1mWObW2EFXC0CqIWDus2ahKSVL6idMlT0ML8hVHIVSBiKLZKqvMjFRSQ8A/YCGh
         Z+tg==
X-Gm-Message-State: AB4q+uHwI1YWluIPPNP+y3w/kOciecNg4+AYSJkVqA0nTlbPFJliSymf
	m1dgfUUsmzZ3kpnCnYmhvn2wJkqvkOKmRi1cPKs8tSViW2wkd1A/JApjdntVjMIcYAk=
X-Gm-Gg: AZFdTZdXMfsn67tNX8O+xNv/6GVW3B4WDv87FlcawZMoTvQR9V6JgzxVs0LsuCkl8EQ
	qDfPJmiS7yOQ3YWMGKmgVIna15Z5vSFsDhF/VLKQ3PCuL8tbJihG+LDUndTtbSYjhWaYIUiyDgR
	Sjf1qejhTv4cn4CvaTbc9xXQe2Wsu9f0xvelKaVV8OPDMgDFcdW9ThYpaColGVPyiH1uVA5oIeZ
	pGouU6UXX4M6gkKkGm42EaW3HbvGtyonxvNU0bqO5rg0iQ6TEHv5NJHBk/Pix12nOnidl3+G6/p
	oVzfNia5vcUPrKq69FnjgBd7ZKhzucxWkb6JVIXPnQi7dLVk2Ip4/YeoqP4lxb5GMnizEVFimB7
	EfryP7jcqf6NtDhwXBbXmp0j5A2dks8jEhIjhH4JquwCq9vPJ5a4ljR27Q8S/QGnphaISK6tDtr
	BGGWMqLkm+1dwDcbfJLV1o1+SsfqeRv3O9TpCDbjedtwy4dqfOashTsVWysvau0R2ypZx+ca6f8
	CWtRCZhsQrc5iUCmES1XvOk5woCZeSUbBpVn/jORMNp18HasadElg+YlngYFOT72UG0xzqQZysQ
	6mqXl5NgvzcLAe6CWAYWb8z6UBmxDvc/YKfKONuNKLbvfdqIATur+37pW6HHn++WT8/Putweh/y
	6QqOA8UBRqUAse43f4hoGVL7q4F01DcOcQvbzX1w/deCigSUQHE6ypC07Y8xKX8aAWFl1tLL0aE
	W6Lj+TCrMZa/BnNXmIuPjWtx3MsJGSf3r3cUeykG7i1A3GxP0n51502bhhjGKQBdERxyRlK38GU
	N0WWUKbexkvuFAMaGEQKgYsAcJ9wTcDvV1BMQrRvtMFA7rcj6aVuwKDs/+1TJKq+En4KrlD7ACr
	QobckumaJICZ1i+VNL3g69QpsQ==
X-Received: by 2002:a05:701a:cc4b:20b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1c9b75feff6mr31905863c88.6.1798908060321;
        Sat, 02 Jan 2027 08:41:00 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm131995207c88.0.2027.01.02.08.40.59
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:40:59 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 0/5] Upgrades for fastapi, fastnumbers, huey, puremagic and send2trash
Date: Sat,  2 Jan 2027 08:40:53 -0800
Message-ID: <20270102164058.3684578-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 16:41:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135270
Content-Type: text/plain; charset="utf-8"

Point releases. Upstream fastnumbers needs Python 3.10 and C++20 now.

Built for qemux86-64 with glibc and musl. The ptests of python3-fastapi,
python3-fastnumbers and python3-send2trash pass with both.

Khem Raj (5):
  python3-fastapi: Upgrade 0.170.8 -> 0.170.9
  python3-fastnumbers: Upgrade 5.2.0 -> 5.3.1
  python3-huey: Upgrade 3.6.0 -> 3.6.1
  python3-puremagic: Upgrade 2.3.1 -> 2.3.2
  python3-send2trash: Upgrade 2.2.0 -> 2.3.0

 ..._0.170.8.bb => python3-fastapi_0.170.9.bb} |  2 +-
 ..._5.2.0.bb => python3-fastnumbers_5.3.1.bb} |  4 ++--
 ...n3-huey_3.6.0.bb => python3-huey_3.6.1.bb} |  2 +-
 ...ic_2.3.1.bb => python3-puremagic_2.3.2.bb} |  2 +-
 .../send2trash/python3-send2trash_2.2.0.bb    | 19 ------------------
 .../send2trash/python3-send2trash_2.3.0.bb    | 20 +++++++++++++++++++
 6 files changed, 25 insertions(+), 24 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.170.8.bb => python3-fastapi_0.170.9.bb} (95%)
 rename meta-python/recipes-devtools/python/{python3-fastnumbers_5.2.0.bb => python3-fastnumbers_5.3.1.bb} (73%)
 rename meta-python/recipes-devtools/python/{python3-huey_3.6.0.bb => python3-huey_3.6.1.bb} (79%)
 rename meta-python/recipes-devtools/python/{python3-puremagic_2.3.1.bb => python3-puremagic_2.3.2.bb} (86%)
 delete mode 100644 meta-python/recipes-extended/send2trash/python3-send2trash_2.2.0.bb
 create mode 100644 meta-python/recipes-extended/send2trash/python3-send2trash_2.3.0.bb

