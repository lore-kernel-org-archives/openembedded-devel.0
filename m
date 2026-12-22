Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.76826.1797952032035283698
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 07:07:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=M8b+r+df;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so2136833eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 07:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952031; x=1798556831; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Lz5ZrWHlXpsxKWnP1YnxXic0hkM9+tUp3xFs+P9rayA=;
        b=M8b+r+dfG24np5wSuYSXpjkFhTOvg2vrbdKBeeg8JK/WCmOhc8mFtNK/To2xnjXtRh
         Lawx1AWUyzvbMBnFolpueQS5ANgDqXwaqwfhxYJDXStyvgtgqyhMqYwQOqc2INQM9ryL
         ef9IhfOP1CXKc6E0KjbzMBvgRbv2Ui1B8DgOAfpTvNsW+mgFNBMVibx9sLMT/p3oEFsI
         mZxeDwdXL0Fpkf5/8gYyRKehfEp9OkyQdbvvePo9k/+j7rjt81BV9OTY+mY2xZzoNgR0
         YIGoi+6SL/HYEh8A7YRWrR7XdS0INzUQDUp7T3U29ZpMbqnZMAa1b9gzTk42JTi891I7
         Rs7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952031; x=1798556831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Lz5ZrWHlXpsxKWnP1YnxXic0hkM9+tUp3xFs+P9rayA=;
        b=gGPp01MzsQ8pEmpcm8EvxKAQA7DG1U3uhWLZxErIn5llr9/tgbd6p5nXbdFiNV5qfS
         UzJ1L2dn6GNzIV2F3H5VZ2el/c9bLoo7JaEun59xxRO7l5M9d17jkb385l+THqGapUy8
         vbql6nms1qqnJDVK5mJdUhle/6Y1OvQJGRZ9/waOK0e6qJWVQHkatGjmIZV/kYUHIEcn
         bABTHRIF8V+28H+Z9UO2/UQa5VPsCI3c9vo5kqiPLpUB1CJwx7hLKcjy/uyYW6OHOWbU
         bfHU/3Itbl8mZ5Cz6kz7SaBrsbXVN+J9xwXgYizKEhxH2C6h+KF51nX5Lc+5YEgWafBR
         9RCA==
X-Gm-Message-State: AB4q+uFVAMzjOlRIfphEnbYyc3Cq0+iqeSf4Ju4v96w9OWnggKccNG+8
	O6TVuVlRunPiAqN7p9EuWw+OIpVB/H6hrNbfKZ1wlIJmtDXULUr/U2tk2TpXzhXbkEpnchsp
X-Gm-Gg: AZFdTZe0dFKTz/1L8SqLwVJ+/eFn6hs/67oG7SlZsrqZDnVuFDpZbSjAFvHf46TWfYg
	MET9KDBfIWJDLGw4nkxQOL6COZaZgoQtwkAJSvL+/zvOfrxsnlD0UdV7p8CnEzujl85BfJXfCyr
	Kbisxn0hXOQJp+DZGCwdSwex5i0bKz9obk4RlWIVNSrt/vPlvLLEV72b44lB9hE+8nvNbzvGj7l
	2rGHixkjzRGwuK8piPZhZ7eYpvDMBPUzIbANayTR+vm2Kq0kLhU9hKpkHyzQtzrZjoD1j7OZnlF
	Oz9GaRee+lqvJQ/1sli/XlhOL0w1TARWJAmlTfb79J10bpwgskQESHoJ48OAcmGq8+/9GdNmNVl
	JdRa4EBjBYSUxy7frvNIUmc34eNLIh0mhdXiRluQPXnsOe6x7rP04CWbMOPaMJtA+tgyeaskK3+
	6SF3LcZYQiHfwOIhT5sZ8NblzguPS7ZUy3lobofFL045aVySc0Fsyr50awIdyEvcxLRw41vshn6
	i0LLkAMQtjV1KO58KgWHvUWVdKxi4a+Krlz8SKk0p4T2Chc9Sn0PbIcAt8cUfCkhTBEProzQiwZ
	dzbxv/LsXVLAfE6FlP8VXEchdJXXHyMm1chCGvrWs+hORn5qekX+TKFUT2FGL6FizbII8Pu3P77
	5nF38CloxJAdW6Xzgz/dRF6WNyIyoEL2FaJu/dPUN2jHprVDyCFmwzLHNb3PpOfi+qWJvgoP7hI
	3Mzlod6LPxWrJBjWYWX3BM2ym+1qcNeEPwRlc+G7zL0bjtj54zx0WDzGbA2tZNpcVlnu3o46xtu
	tV+TxMud3t6CTLX/jfgdl1RIwTgdZECE8MYDlwIprEIkeRvd6pHlVwMuZKA2YzCLSnfveLNJt13
	qFKhRv5MPmsCOkrwE6FJ2mjEVA==
X-Received: by 2002:a05:7300:d70b:b0:38a:6aa7:1523 with SMTP id 5a478bee46e88-38b278d06afmr3535779eec.8.1797952031429;
        Tue, 22 Dec 2026 07:07:11 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm42883400eec.24.2026.12.22.07.07.10
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:07:11 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 1/4] libtorrent: Upgrade 0.16.30 -> 0.16.31
Date: Tue, 22 Dec 2026 07:07:05 -0800
Message-ID: <20261222150708.1731033-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222150708.1731033-1-khem.raj@oss.qualcomm.com>
References: <20261222150708.1731033-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 15:07:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134858
Content-Type: text/plain; charset="utf-8"

Stable release cycle. Download tick accounting moves into the lifecycle
callbacks, and chunk hashing and hash result handling move out of
DownloadCore into HashTorrent using thread callbacks.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libtorrent/{libtorrent_0.16.30.bb => libtorrent_0.16.31.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/libtorrent/{libtorrent_0.16.30.bb => libtorrent_0.16.31.bb} (93%)

diff --git a/meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.30.bb b/meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.31.bb
similarity index 93%
rename from meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.30.bb
rename to meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.31.bb
index 60a9afed27..3cd33cb5bb 100644
--- a/meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.30.bb
+++ b/meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.31.bb
@@ -8,7 +8,7 @@ DEPENDS = "zlib curl libsigc++-2.0 openssl cppunit"
 
 SRC_URI = "git://github.com/rakshasa/libtorrent;branch=master;protocol=https;tag=v${PV} \
            "
-SRCREV = "df9da5fc72e7c5696ccb0c973063af2ecdd9103b"
+SRCREV = "fa7056c4610ffb9158c3453c4f8539e13e06da50"
 
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
