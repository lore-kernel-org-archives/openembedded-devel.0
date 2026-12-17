Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17939.1797503734938902166
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:35:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=joHyaS0e;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386ab9ab619so947208eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503734; x=1798108534; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZ9mXk46Z3yxf1r9zm5PPPeiyVIinF1vMBoN7VeF15Y=;
        b=joHyaS0eK/UvkxjXEr7Xvm4D2ax7OD25bXKB3JvuyxOxVuV8seNp5uiFmZuSnBkvTz
         mSVXDldP6kNERpe3/Sb7HWgEZJi/TZWBO8EC1dbkJubroZWk0YHdMLpOL/XcE+V3bqrR
         qeOj6NTkgwfsIzHAvwAqBEdKGGCpBB2SBf+PyLmhdaMPp0sKlg9yAJHDd/C8v9P4aSDr
         egojc/loRngBKb05fVL13kOOomTGSvL9yw4KhwGwz0l2JsaVcSfGdavbZkG1Ib+PJ9+K
         Ip/V4MlfPocb+Qx30XnGMHNtfgzIHyOfbEf6E6iQTRGAx8VXKFYMSKgEbpWwcC4w4WPr
         r+ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503734; x=1798108534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KZ9mXk46Z3yxf1r9zm5PPPeiyVIinF1vMBoN7VeF15Y=;
        b=jd4SYT/zTWiyia21DcBjTlipHs6ts4mdCSwsnwedE9sZK52hzNTu/EwDeOQug6pG3b
         saV540DJDZvTIDvlpnxdZNv2YnnXJEZGNdksfjmfCu/v85vSf8hrHrWrn5Kz02pee9DQ
         SdssgqOblmh4GAl7XSIkj5hDScwZKJ0lW1MCMWRsY0DRC1JlIxd5Y8V7UwpRx76I8bzh
         udmTMJfYrxKOhc4dL+i272zCSMP5FtuZ6MOu5iRStRj0LGfxJDdZmay4SN0J7pwAhh6t
         sewS3IUMT6K4RL4GeP3kok8kL0zw8plJ/kCH5ZA4O8pZl8ELvsz5w7HEXapDORhvYFhL
         T1Jw==
X-Gm-Message-State: AB4q+uE1DYdhsn1DSv7OVRD+UVZ+vHNMlaXKEDEGrC+pAYNH9XPpnWEi
	3kKJykpblB0SoFyQYiLKN3hMvje552/tqLLLb/mfHuYdLwsdTePD95nMDEtj+1RL01k=
X-Gm-Gg: AZFdTZeAa7rWftCkmxPCx+MHpr6BER+iqjiGslxFMmDOuEfYJsfTNrU65n6bjtNdWai
	UTUzWoBm+QO26aeKEKtjw1K87Bu3Fm+FgG3j/5c/2/3lel7vW7q0to9HquYsvmIKzbLKXJDomOu
	pSLXrmUguFaZ5Qj9vJf53lHtElTc/Zck7vEGowhA/ZXuiAGfzzhFUl9ZKKIdFyRY2cnWTAHT3+D
	DRFy7s9XtcDARWWaoFx0pRKvMABp8o0X2hZRZp8Zk/mlfXLJEP+E/rd2knskIzSshsUIIWoSvoT
	0O6HUKmukztxn7le22Ol6sjRrsiTNUyBzlWf8AuBR/W28w6i+QDUXuhERY21azUuysR4P/+8l4g
	/Z0zgnfWjockN2EbG76oHbgmXPON/hWdHtu232iQu7bsZRAkzHkYvmqTpBN+M/6QWEZyC1DgdXp
	UxJJurjLcf025dppw7CByBF+FFkspPA1e7yE8cWflLLsRKmN95hUNBjqPBxEKWknQnPwzz0w/VK
	9wr+4xK88SH5+dB0kCM8pDMjwVe0Z/Z1OOm4qXLxY4AEswR2X2qnbD9ugWoNwh1J7HczxPlcxi6
	4kFNqiekeHCqzGqqBX0p93RAyzLg7udFvotF3zTfAdLfmQrjlEyQ5ECWgiEZmAaW7lHsxiz6fKN
	B8OdJ4fsULuaDSSZH52zzK/KoqdLwMZwLXvUgRtCeebjR3v4OlTj2OlZPDjWdOqOwbNbNJRDhMN
	kXa+FjJTZkexTpb28qZ/7SApsiEPtEH3T/zR33laT9qZrqFFy6F1OSKSKW0s9DCkFd4klAsAytg
	TWzp8UsF8RnJPMrmaq7q1GN7YObLjyh4wnieNjLy9QqbhWPybBT10HIZRsp6o1h1OUwekH9FttQ
	U1wNZOQ4U3FMoq25zrsYhJhZZg==
X-Received: by 2002:a05:7300:2148:b0:389:c077:ce9 with SMTP id 5a478bee46e88-38a725f654emr1700916eec.10.1797503734149;
        Thu, 17 Dec 2026 02:35:34 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a66bd1sm19533700eec.26.2026.12.17.02.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:33 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 1/5] miniupnpd: Upgrade 2.3.12 -> 2.3.13
Date: Thu, 17 Dec 2026 02:35:26 -0800
Message-ID: <20261217103530.603318-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103530.603318-1-khem.raj@oss.qualcomm.com>
References: <20261217103530.603318-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:35:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134538
Content-Type: text/plain; charset="utf-8"

Check the RemoteHost argument of AddPinHole, AddPortMapping and
AddAnyPortMapping, stop the PCP and NAT-PMP port search from checking
every port, add a log level option, and drop arc4random_uniform(),
which musl does not provide.

Drop the arc4random_uniform() fallback patch; upstream removed the
call.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-to-random-where-arc4random_uniform-.patch | 40 -------------------
 ...iniupnpd_2.3.12.bb => miniupnpd_2.3.13.bb} |  3 +-
 2 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 meta-networking/recipes-connectivity/miniupnpd/files/0001-natpmp-Fall-back-to-random-where-arc4random_uniform-.patch
 rename meta-networking/recipes-connectivity/miniupnpd/{miniupnpd_2.3.12.bb => miniupnpd_2.3.13.bb} (91%)

diff --git a/meta-networking/recipes-connectivity/miniupnpd/files/0001-natpmp-Fall-back-to-random-where-arc4random_uniform-.patch b/meta-networking/recipes-connectivity/miniupnpd/files/0001-natpmp-Fall-back-to-random-where-arc4random_uniform-.patch
deleted file mode 100644
index d2407743d7..0000000000
--- a/meta-networking/recipes-connectivity/miniupnpd/files/0001-natpmp-Fall-back-to-random-where-arc4random_uniform-.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-From d1686fcd3c5181ecfe38290311075ad719d3b5fa Mon Sep 17 00:00:00 2001
-From: Khem Raj <khem.raj@oss.qualcomm.com>
-Date: Thu, 10 Dec 2026 12:18:13 -0800
-Subject: [PATCH] natpmp: Fall back to random() where arc4random_uniform() is
- missing
-
-Commit 349e0953 ("natpmp: use a high-numbered external port if the
-suggested one is zero") calls arc4random_uniform(), which musl does
-not provide, so miniupnpd 2.3.12 fails to build there:
-
-  natpmp.c:358:22: error: call to undeclared function 'arc4random_uniform'
-
-Use random(), which miniupnpd already seeds with srandom() at startup,
-on Linux C libraries other than glibc.
-
-Fixes #999
-
-Upstream-Status: Pending
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- natpmp.c | 5 +++++
- 1 file changed, 5 insertions(+)
-
-diff --git a/natpmp.c b/natpmp.c
-index 358296b..1cc2ab6 100644
---- a/natpmp.c
-+++ b/natpmp.c
-@@ -355,7 +355,12 @@ void ProcessIncomingNATPMPPacket(int s, unsigned char *msg_buff, int len,
- 					 * then it should set the Suggested External Port to zero,
- 					 * which indicates to the gateway that it should allocate
- 					 * a high-numbered port of its choosing. */
-+#if defined(__linux__) && !defined(__GLIBC__)
-+					/* musl and other non-glibc Linux libcs lack arc4random_uniform() */
-+					eport = 49152 + (unsigned short)(random() % 16384);
-+#else
- 					eport = 49152 + arc4random_uniform(16384);
-+#endif
- 				}
- 				while(resp[3] == 0) {
- 					if(eport_first == 0) { /* first time in loop */
diff --git a/meta-networking/recipes-connectivity/miniupnpd/miniupnpd_2.3.12.bb b/meta-networking/recipes-connectivity/miniupnpd/miniupnpd_2.3.13.bb
similarity index 91%
rename from meta-networking/recipes-connectivity/miniupnpd/miniupnpd_2.3.12.bb
rename to meta-networking/recipes-connectivity/miniupnpd/miniupnpd_2.3.13.bb
index e923942b42..c9b062f445 100644
--- a/meta-networking/recipes-connectivity/miniupnpd/miniupnpd_2.3.12.bb
+++ b/meta-networking/recipes-connectivity/miniupnpd/miniupnpd_2.3.13.bb
@@ -13,9 +13,8 @@ DEPENDS += "iptables net-tools util-linux libmnl libnetfilter-conntrack openssl"
 
 SRC_URI = "https://miniupnp.tuxfamily.org/files/download.php?file=${BP}.tar.gz;downloadfilename=${BP}.tar.gz \
            file://miniupnpd.service \
-           file://0001-natpmp-Fall-back-to-random-where-arc4random_uniform-.patch \
            "
-SRC_URI[sha256sum] = "7fefe64e8a2135230b8ec85a6dae89852de9f97265014c284bb41edadab4d895"
+SRC_URI[sha256sum] = "59d9a9437dd2188993b40bd1c26e913930b9ff10056acd66d7293842b68250fe"
 
 UPSTREAM_CHECK_URI = "https://miniupnp.tuxfamily.org/files/"
 UPSTREAM_CHECK_REGEX = "${BPN}-(?P<pver>\d+(\.\d+)+)\.tar"
