Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7042.1796974419884028696
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:33:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lxSOu19X;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38747f42472so932198eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 23:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974419; x=1797579219; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L8o+vyp8VaazVxoLxwciw94gNDrlXgnAgaOvcKqppe4=;
        b=lxSOu19Xd88TYYHnfmUIn5mXz/6z1NMBhrqcfy+BoMV0jYOVtQhpUCDnWvf9yS5a+h
         s5a5+MEyhqyxr54UPVyOzQqCModVn4+1Pdc0htcmhsKS0Wfkk3dLPQUE1bm+22WunPNV
         5jhlz3Bt3FanDYa5loo+R/z8rBPeYTb4yL8A4j8UNZJuT8Y+8kb6iMuhDI+mOfKQ84o2
         K4RcReo+4ftme5je0BB2wOWTA98azZVXY2d0m8oCPfDtu03e8nuIAKlxaBGnSBrsHTXq
         0ESmoyGY6WdihP0JX3lbfJe5LVFHlv8OIjLW8gpEVd8aXAEcwBqKATc4n/iZV9qNvKi2
         YHZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974419; x=1797579219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L8o+vyp8VaazVxoLxwciw94gNDrlXgnAgaOvcKqppe4=;
        b=j940dSgbb2FTZI3G6tKkbuvbDPYkAKReepvgpVo+ZxhoMevPz02eZM3QQfx1NydJkL
         ufdXDfvB1OzYcon1GCbjWQ1HegKAq8lSkzVWalBmVbqNPILIpUH/c4+ALMHNNj1VMjy+
         BwUDgfm4y6lN1B5uURmxAKq+F82ZMvBb8wb7dTCH6IRRDW6S+7Z1LZa8ErXkL3/HNtmb
         qGxt7czfiHfOfodkEx9bvOXDLhus1ORcaTTQORBUdnJHrnvKW13R7rFMhs9XKnVfWHU5
         DsUlweVyo7Ig9rlCTxOfmyLr80L8Om6Vk+XqHi8Pc4ChgYCuSTnVlK0R0RnHxk2u0Ue5
         ObRg==
X-Gm-Message-State: AB4q+uEun/Bm2laiVQw1A5aXabMn6sJ93Mn3zzr3rFZ3zyUumnqIlb0I
	2SRPfrADTzgzdNN6sBHuGEJHWSSsAz4WuxxMexsn0Kuvgg3EqqDprAlDVteRHE5MM8Fcaw==
X-Gm-Gg: AZFdTZee77ww42wJSefJ0HKgSjrH5YjeXd49+F8CTf9nBFSlaYyYvgmu5AvSkGQIsBo
	VIb6Z7VHB4BBXBOEHmdTRupjCvVGqOH7PpLn+9qbGESbAA3TX7UFqtgbhfTY614xtjnD6zZ2nOT
	NBdsHvVmifwUXNh5JLqyexq6V1WzSrQUYzCoOdAM7WhQMjpP0Oa3D7O6zn5nXly8mL++aSmiClv
	0gfZB5UTfR8sdvunC+Wqsd65JznRfhXIN0vp7VurasMx3NJU7wSO00G8TCrh8zTD4Eh+oe/1mHX
	B1/0PG1+cSIvVWkomzupxoh9UsOFLrX8e467s/gA/jQ4PmGyGJNTMNmYJXb8cs+KJxC5suQcgmj
	NZXqU9D3wa/FuRrty10Nu/9sV8c8FpARt/2l59XGtgq06pmrmjN8kjVdkDSWLy6DAJjAN7UF0HJ
	pHm3isqaAPSt8MmlWuCWfYEKjfNdit4RTquin+A9QE14GkFurjbCzKYn+nBUfjHC5JFACw4HeKJ
	dqqvJJ8vIca/FLo0sdda30rQQ0MZL8MuLKe39F2ElTtJ4y3CB5FRyHNZATlg5UEF99eqqtnR7Up
	mAMQAJLHqoF2fgBtYeXogSTVn10DrG8a8+KupgMkHyOoTpilfPaM3/wD4OcIapceYdTq6zOenfz
	KXG+9fkTf8egNYYYAJD74TzJdYxmAjrkks1BcWpydQN+gkX1Q24GC31Mrhm2WEfTqVWecjMBNri
	iYgrbQZ5Ksa/DYZz7FFvJb0Pl4yDXNDVrtwclZgKy9gc+QSUxNxq9YbBxRIpR8l1+4xdbmd77i1
	B92hH2Xum+CeYj9tDtM4AUwD7pG3tcHFUZBR4rH6bcUFxJz2AKV1f54ES3zeaozykQPHx6qCiFi
	r68StAcD7CQ5MZ0mKNNajs0cIQ==
X-Received: by 2002:a05:7300:e605:b0:389:ae9d:d3dd with SMTP id 5a478bee46e88-389e36c863amr1703901eec.40.1796974419165;
        Thu, 10 Dec 2026 23:33:39 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b9345sm3324908eec.24.2026.12.10.23.33.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:33:38 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 4/6] python3-sentry-sdk: Upgrade 3.0.2 -> 3.1.0
Date: Thu, 10 Dec 2026 23:33:31 -0800
Message-ID: <20261211073333.2956062-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211073333.2956062-1-khem.raj@oss.qualcomm.com>
References: <20261211073333.2956062-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:33:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134332
Content-Type: text/plain; charset="utf-8"

- new APScheduler cron monitoring integration
- django: filter sensitive_post_parameters from request data
- tracing: support a custom start_timestamp in start_span
- integrations: set request attributes at span start in HTTP servers
- logs: use a deque to avoid deadlocks
- transport: always keep the last rate limit to expire

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...{python3-sentry-sdk_3.0.2.bb => python3-sentry-sdk_3.1.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-sentry-sdk_3.0.2.bb => python3-sentry-sdk_3.1.0.bb} (85%)

diff --git a/meta-python/recipes-devtools/python/python3-sentry-sdk_3.0.2.bb b/meta-python/recipes-devtools/python/python3-sentry-sdk_3.1.0.bb
similarity index 85%
rename from meta-python/recipes-devtools/python/python3-sentry-sdk_3.0.2.bb
rename to meta-python/recipes-devtools/python/python3-sentry-sdk_3.1.0.bb
index 4355154bff..98f7e5ab84 100644
--- a/meta-python/recipes-devtools/python/python3-sentry-sdk_3.0.2.bb
+++ b/meta-python/recipes-devtools/python/python3-sentry-sdk_3.1.0.bb
@@ -16,6 +16,6 @@ RDEPENDS:${PN} += " \
     python3-certifi \
 "
 
-SRC_URI[sha256sum] = "373f0a15aec8faccfac73bc5e2936224b3ed0802d4316065d418ff3898b9a2da"
+SRC_URI[sha256sum] = "f1c58b825e0399a75b79b624011ad68df74569c4da6b7095d938d5b04639668b"
 
 inherit pypi setuptools3
