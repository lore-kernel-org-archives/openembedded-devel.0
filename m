Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17766.1797503757329815617
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:35:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GIZt07fl;
 spf=pass (domain: gmail.com, ip: 74.125.82.44, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b546061d58so1484368c88.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503757; x=1798108557; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=onCN7AVUVE6YORfZywn/Q9D2CPhdzuswRcq5i3J9xak=;
        b=GIZt07flE7t9JzOUAuBKLcl7IJtg0C0wS+wPoNtNd0+urFo4A1ZhQSRl/4Tam52whO
         Q9s1H53gsswUhh8sEDv5G5qvC2308H2VCFW3Xd4m1pjc64hBTkMCjcIb0JMh0wKkIZJs
         ZPWLz7oA8lE4VLGw2IGyR6AOI7LBfAPVhKD51G58xkefyZLohiQjFwVAnRXJ7UbvqaWd
         f9iXNrhBHUE2Xh6wxR+5aeuTqKCGkgz/LZ3W+yRfWuyMzKf4aMQtt5BsPVOCmG7saYaB
         TZUhbP6v2zGUc/fLTk1qptk5IvPdFxabU4CKaz/FKDxDMnyXByF3LTaXRwmuIsUaMigK
         J5VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503757; x=1798108557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=onCN7AVUVE6YORfZywn/Q9D2CPhdzuswRcq5i3J9xak=;
        b=MN0dAxoVv9e3PndP72bDusSPancfEzU0NzhPFzj9I5MEnOH6kdGr3o6TB3E1VAn21e
         j29oZgDAsd+BgdLYEtqcmewywddC7k6V0B7OyUq+sIS6D8JlNW3dD1SGLjxzDfS7lJtF
         +RMbXfMaxtotktM3hlwjijqx6FBK+7qft5pGusSQM5GhDRrhweAm7Z7lVKQbGL1pyxmt
         l6dRDr0lEdzWtDXjaN/SoxBTehakzXht9oWaEHvmpKLvPgNs+vkli41vrysmUt38fMW3
         LL4c1uMvPCgK+JiFvVZdygKKqb4Nv61TiOiCpnXukYNZ7yW6ajoHNwzv2tnFlSiFb9Zg
         f+Mw==
X-Gm-Message-State: AB4q+uHpqklkKvXsLMSGyEEo9AR3d2bPsbmTxr6b4J9byxx9pjxbeIg4
	XknxmLUsCrHIFd82eUrA8PoN3r7vPedQhq86lnnEx+1KQwTVgTp3O8Z+OvSuJv7kUh8=
X-Gm-Gg: AZFdTZdwLW8aFIxhbIkg5FrTgpStXZ/kWyLJuiKZALOP/H0mHQUDxXofMB06o5/N6TS
	VwxM7ovKQ8CWycEAhoLXsIbXreOlut8OJWbUgKVv+3oo60h7EnpwSOpCTWkTFmVWGsdPw0/ZyXJ
	SiQDTt6rOtdfJ8NKcYyA6yaYhZVWqMmzY9dDb5eNEmjjUoLHSzhxMS5w9666uePvr7BYzCJjKWH
	m3fRxLxVARS/my7RoV0C/S3s7SKiQAQNgm0Q+EOwC64stE0Wf1WB/bZz3fAkyELB39KIiEYUnog
	+Ls1RnOC0kMgopdVP15gqTsw6+1paALDQ/GU8GzNEpBNNRNVbd2jKOO1PkGtkNUJTGypuyGyImH
	mxHgHflyzyhD950cfFroMqkFNGGdZLA8nhqdDicDFKl/E9l9B4q2+ieY2ftSfq9ydvyGpkLiRjQ
	ZdqUMpGgKZU1SL1ZGAz1DorURK8lrufHR1fvC9Yw6WDSnISqc/hMypiTPum6/++q9Y2l4/moLTt
	neW8CdiQAW54KHJDMYcwnGtSdX5/PeypQnA0AQ1NzQ2XjyC3PgDjXjFX1oXPlpJNK8tWO8jhzEi
	CyiWwksHE5FUj8d/xLz4svaxmAvIzmjAERLal7d1hlPRblgED8PJwm+9ru3ZsSqKTGu5roJlWfu
	2tJpgKLUjRvoXuYwUJP9FXA6wskUbd5D9eXQVaAwmnS2oTRjeSRblQfp4yNdzV2tGm7qzjNeg0+
	93bLSftI9FQh2iUXm6AHtdYHLzBqWtqz9I1EJM6/fTD+u7RJm18aGwDvw/4vmMBFLlfU3ImYrd2
	vkdPhfYBntDkjD8x/XYzlRkTrgkOL/xEx+sPSeQQEaMf9sAt+2MF/1VLOoAtdhbSE+ICKWVUppq
	5oxay8ufp4jQw1eMNhG47fFvDlbJSS8pvoePVCmX9BleKH4=
X-Received: by 2002:a05:7300:5793:b0:378:314:4042 with SMTP id 5a478bee46e88-38a725b3236mr1838910eec.14.1797503756540;
        Thu, 17 Dec 2026 02:35:56 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm6008358eec.25.2026.12.17.02.35.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:55 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 12/21] nanopb: Fix upstream version check
Date: Thu, 17 Dec 2026 02:35:30 -0800
Message-ID: <20261217103539.603366-13-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
References: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:35:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134555
Content-Type: text/plain; charset="utf-8"

Upstream added an abi_version_1 tag, which the default git tag check
reports as version 1. Only accept X.Y.Z tags; this also skips the
nanopb-X.Y.Z.W duplicates.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../meta-oe-python/recipes-devtools/nanopb/nanopb.inc           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/nanopb/nanopb.inc b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/nanopb/nanopb.inc
index 466167f3db..5f85af9f4d 100644
--- a/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/nanopb/nanopb.inc
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/nanopb/nanopb.inc
@@ -4,6 +4,8 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=9db4b73a55a3994384112efcdb37c01f"
 
 SRC_URI = "git://github.com/nanopb/nanopb.git;branch=maintenance_0.4;protocol=https;tag=${PV}"
 SRCREV = "93550bb52a6216a7396d0a168a42b3a88223d811"
+# Skip the nanopb-X and abi_version_N tags
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+\.\d+\.\d+)$"
 
 
 inherit cmake
