Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.76827.1797952032962670413
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 07:07:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=KCjJRjGn;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38abd922fc3so1441525eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 07:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952032; x=1798556832; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1EaQF6c6YcTHjMJ6O1l55EaJi8D6Wtz6Tvgf2WMj5Q0=;
        b=KCjJRjGnUC2++6Zt65cEaOjAvfc56akZOg/UgenVrOlM+6zgyvnVY1Qm0iyIjKT0xd
         Chw9PP99hzc/oI8HiDLqfOQco6D28es/8S59a97Teeggqc2fpSw6y3je2V55sG3z26Qd
         wJQeRBNZ1soSu2xQJzWr93Vs3gSap716a2NVerhyi+DSyOnHYH4iaCZasuDqYXsVOFI5
         PadYI/5zo3tJkUMllLIj4+ZgnXgZaIkTO/78/CoOi6DkeODLf+nceI4TygMri3dOM4Ba
         b/ToTOEwkNHit/1yJ794s5apAa5nNoT5LGYdoZ8v9tOmrNKKPmOq+PSHCaIQCgPo4p5E
         r1AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952032; x=1798556832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1EaQF6c6YcTHjMJ6O1l55EaJi8D6Wtz6Tvgf2WMj5Q0=;
        b=pZ6QALxeArlITcxJ66uZmTURTIENGtqcZvJF7qx34DPONyXdYe0EwrKocXNaMwRQZl
         OhvqSbFB28Fn04lnICAGMDkqPTHtEqDuEhZcNS+72zN6eY79fyhA1hFi/A/hsI1ACRil
         RAd49Jq2pr87m7XBhppR/foT6B24O/s3HdC/KnfLkBGPoJmdR0UYk3rHUC21zava7qex
         nyV8ORVPrs8oYILkwFxAsiO+WTjBanKWCcYd2qy4t9L/yknNUP7SCaFsPyLShJCaRmCV
         hRFyTznph97Bawyu+YuqZOp6+zAlWXwwSDoUiRJG9bFjY75mq7wJmT2S/f2+uTR/ABmU
         0lhA==
X-Gm-Message-State: AB4q+uHbzL8JVKnfeEb3h8SYnuJfH2XhEaZC+dMDNK7dc9qpgemUCHP1
	YatogeKuvahYsrbuPWVe/eMBxVoiX0w0H98DKkyWQcBFMnpRbq2ugN5Q5WJubldoUi1iTlEI
X-Gm-Gg: AZFdTZdRiwikO0RahZKks1r245qDvWKh3py/qx8S6/6rIs0BdB6RzoDEHcDuLyFmKQJ
	y8TQXDF1XBCtK5dt3ti6M2dSc0dU6fygScOXE1BNHFBsESiPt+BMU/WH4xths00XxYzwsZR1dtE
	YjNjA8UUKJsltZAb3DkjPuZZQttzDn/7/AqYdcp5feQHxGfCLL1wLuFYCmefu7G8XhcE7Ix10sc
	x2RKBnxB8O9wBVLA7aQKZpi/beorYYM2vZhd5C/Wt7GhFn6e+67FULciHMhVhNQZK7LoPAgbsFc
	eUQ6cvDkRF3RAw9+xqIwrQGT+9DAN2MSPt3hJjXQafhqXUdbqhp8+K2XTRc63u/a2qQyrbidzIK
	l86Loomh4uJACZ8ZlIBzhpvQqFYMZ4AEZ/P47b03cxvutOBVdJI64XpISwd96UpGZvic4RtXcc7
	OmeaRSD/zyd1hdpFml/0YxwnUd2IuA/81/ezlZOys/eOYIOysjdX1Q/9upX7SSjTJKq8RRxOfK8
	whxH5lBdwp7Gaj7WNefEkYVkqcdAL1sgZnndyrtJxYY87aeamM6WS3BpwQEAyu/dhmk0kaSAV4i
	PdMxU3KV3jka5vrrS3P9jYTH/T3cUc21I5Ps682oMicRN2iNERQO8EWxuvCYRQNgT+469jxNfYX
	VUxMGEHrCTcRyn5+QREpHpwzY0miHVP7B+Qqu3q51lxli+kJFLdsrT8U8VsjfNBcO0rw+NYkjyL
	XHnSXqylMpcNL12+I4onV6h4+dNiodk6fNIcHePSwH3uTjjeNROv6kyOLXcggn0ZHtGoDzHUnjN
	MLvo9wQhs6xxRKRJMMU5tQrxfGUrMqQgi4AVOxdUQd1a5zvXtLluhzfnsbIvL7JM2NDBLJQ0MkP
	zriK2eYcMz0L2z4Z/wg6qXxKjKtILoi1qPWFKKxNhLMJzYg=
X-Received: by 2002:a05:7300:4349:b0:38a:c775:11b8 with SMTP id 5a478bee46e88-38b278484cbmr3130336eec.7.1797952032226;
        Tue, 22 Dec 2026 07:07:12 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm42883400eec.24.2026.12.22.07.07.11
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:07:11 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 2/4] rtorrent: Upgrade 0.16.30 -> 0.16.31
Date: Tue, 22 Dec 2026 07:07:06 -0800
Message-ID: <20261222150708.1731033-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222150708.1731033-1-khem.raj@oss.qualcomm.com>
References: <20261222150708.1731033-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 15:07:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134859
Content-Type: text/plain; charset="utf-8"

Stable release cycle:
- Fix the directory blacklist handling
- Allow single-file torrents to use directory.default
- Use thread callbacks for deferred view and download loading

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../rtorrent/{rtorrent_0.16.30.bb => rtorrent_0.16.31.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/rtorrent/{rtorrent_0.16.30.bb => rtorrent_0.16.31.bb} (90%)

diff --git a/meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.30.bb b/meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.31.bb
similarity index 90%
rename from meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.30.bb
rename to meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.31.bb
index e2a96f5952..6c3e99fc9c 100644
--- a/meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.30.bb
+++ b/meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.31.bb
@@ -8,7 +8,7 @@ DEPENDS = "autoconf-archive libsigc++-2.0 curl cppunit libtool libtorrent ncurse
 SRC_URI = "git://github.com/rakshasa/rtorrent;branch=master;protocol=https;tag=v${PV} \
            "
 
-SRCREV = "b0f804576fbcebeae9c90dbf69a1a8becd80aa07"
+SRCREV = "8f75bb11aededaf5588bce3a0678d21e40ca2637"
 
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
