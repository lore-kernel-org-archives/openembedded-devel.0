Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1959.1796453664601277890
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 22:54:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=R0If3WMR;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so24256eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 22:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453664; x=1797058464; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hozpfv+n2JbBRQfnTlNewlDLG0lkEXUrrvlburFNr4I=;
        b=R0If3WMR1lzgHOHlHtABsXivj5wTb/qEk2y8/iNAOHIYK6ZJxMzl+iOXCCfgTVQJ3y
         D86c0Uha0bNo2V9ofO6D2P6ShaopKAQCXqXZZR3Wbhjct+4IIvept1cx3WcxwL/0M3s/
         VOBHJKeTf+Zop6YKABNWsyK1YI3Q6OhnJekPhLz1GLxEXJOvCEeBV34bcHKo9p1IjLKw
         PvUO3GhgxSXwv+2DH0CehjHV11VG+1ssHNIm+g5Bah4jKEqaCWbMIO4BXYAOMcFtn3A5
         TtIoki6R6ltW7H5cNNdbxQtZjn/oS4QJuUq2Uj+mFn4ghHQMDyy1H+od6BBIo2xHf6ZP
         0CoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453664; x=1797058464;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hozpfv+n2JbBRQfnTlNewlDLG0lkEXUrrvlburFNr4I=;
        b=UH6c62KgXLSafBgWD7q2rCpC6PeZlOdMqLv9+N2/5MEofq+GyA41YXHZoCbW3QRue4
         8QaDktKQw3kFVvntEG/b1ygKCP4ussxrHCx521hILof+Gswh4Amxi//rHVSC4Ux8DG67
         9oxm0caMLKgPrwb9VgtmyXa7OIk6uD9YErpN/SXnum7tpL6ZiG9QgjOLU9tOXtZEtxFX
         Vavt5U/aM0EL1wDFgKZT27D0HJU/OY2HUE2xLWhIxy2+Pp5v4j99QHfCc1Gy9MIq54Ta
         +7NeM3duLkU/9SGm40uk8tmH4kX3fskDajWO8g2CCb63/c+rBZAvINMKVdvWkoti0cQA
         T6PA==
X-Gm-Message-State: AB4q+uFRhhAuVN2UaYK+JiZb8FbE6Ewgck+CUMVb5+MJBUUO6l3Pa9dz
	1FmtChqwu9l96uMtCv/iRtEkAkZDQhmKhsqhFvMGxLS2N4mPPf/6ztM/YnRnB9Zc/XM=
X-Gm-Gg: AZFdTZfIfyFyoij0ixMQ2mnNh1KBwU6vVIgFwH958500i4Tbx0BywyXcH7Ss8nMOoen
	yFN+D+9cWF6ZgE6IVobHuBO3VILygltbqFcyoSO8FDlcH4cOONbBmx4qlwKPGEinMI9N5Kd0L6B
	efMjUZV3e7u2fQTwNLNpLeqrH9/H8dUIDC45rHwdRvdZPs54yuhxrbmJopxc2+UWKjz9db7k0aQ
	fRnvMLGJiTL4A9PCJndtXmYbHJ5bZW8pYQVWp8XP5iXK+dZWufpCa3SdmrBPHMp8hy36JrF2xbj
	CT80w1V4Z7IXzaD7tonYtJihWzMcl9kfiPo1kSh94g0VLoYIYSxl9Zn0TkJo6SwjSxdrCZ4jKXo
	J2aprSydTSDAKokhm9qMvqaNM4qnycFjYzfsGgfSR3wGrUzbwclI3oarddhEA2R+yqlwsKyf4eU
	CKF6uLdBVFlSIE0sdxFaPmf/KRWSmzfISWOW9f/Nmx7OF9BYLcOT7HimQK8G96MmbVGZOmHzWFz
	3DeOIDAwN+tiHNJ9nppbR+wZThHDHlsQ1nNpEr8aLhwMOmf3LR6IRbTpyJch81o8zFVxsIk+gR9
	ml2q2pRc9FXyTkGtLzEEMSCKZKEGJZWxsqkqxcqYKTffAppbbpOsmm5KrBneYuljm7zh17tEmWB
	VKz8A8B3UYPOEumeCjxCMImvKRkeVbATjYV0ZqlGXJevz9GmDRw6rfr/j6lWl8f4pBIVEtiLwVZ
	FK7f+WUtverhwwk35RmTjVJqYxumLhjv42lOZgtNXSVkdQJJ7VkkdHMVc3BqsKYdrkfGNffrOij
	Gql9C0R0u49oc2dwM2at3WZ0bJ2ry6DeuavqxxnUGiCP6yIbvT18CtH5F+xIIPWuOvn/pohPIq3
	7T12
X-Received: by 2002:a05:693c:8846:b0:387:48ee:d9e with SMTP id 5a478bee46e88-387520dbb31mr3888103eec.6.1796453664007;
        Fri, 04 Dec 2026 22:54:24 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm15681528eec.8.2026.12.04.22.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:54:23 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 0/5] meta-python: Recipe upgrades
Date: Fri,  4 Dec 2026 22:54:17 -0800
Message-ID: <20261205065422.1022757-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 06:54:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134097
Content-Type: text/plain; charset="utf-8"

Point release upgrades. python3-pyhsslms now fetches by tag.

Khem Raj (5):
  python3-eventlet: Upgrade 0.41.3 -> 0.41.4
  python3-filelock: Upgrade 4.3.2 -> 4.3.3
  python3-pyhsslms: Upgrade 2.0.0 -> 2.0.1
  python3-pytest-env: Upgrade 1.8.8 -> 1.9.0
  python3-tox: Upgrade 4.67.19 -> 4.67.20

 ...{python3-eventlet_0.41.3.bb => python3-eventlet_0.41.4.bb} | 2 +-
 .../{python3-filelock_4.3.2.bb => python3-filelock_4.3.3.bb}  | 2 +-
 .../{python3-pyhsslms_2.0.0.bb => python3-pyhsslms_2.0.1.bb}  | 4 ++--
 ...ython3-pytest-env_1.8.8.bb => python3-pytest-env_1.9.0.bb} | 2 +-
 .../python/{python3-tox_4.67.19.bb => python3-tox_4.67.20.bb} | 2 +-
 5 files changed, 6 insertions(+), 6 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-eventlet_0.41.3.bb => python3-eventlet_0.41.4.bb} (85%)
 rename meta-python/recipes-devtools/python/{python3-filelock_4.3.2.bb => python3-filelock_4.3.3.bb} (94%)
 rename meta-python/recipes-devtools/python/{python3-pyhsslms_2.0.0.bb => python3-pyhsslms_2.0.1.bb} (78%)
 rename meta-python/recipes-devtools/python/{python3-pytest-env_1.8.8.bb => python3-pytest-env_1.9.0.bb} (87%)
 rename meta-python/recipes-devtools/python/{python3-tox_4.67.19.bb => python3-tox_4.67.20.bb} (93%)

