Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.53862.1797871189734012608
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 08:39:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=Q6ZFNBWH;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.49, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd81927addso34279265e9.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 08:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797871188; x=1798475988; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HQnQZ5bbUKe4ITFvBMvuzgY2lGZDu0hR4oG8xtlCv88=;
        b=Q6ZFNBWH4dx0XndBYLsxk2IOFYYvRvD0G1TSorhU0POyhjAQJ3JpyMvXXlObRs4hPK
         C00563RJE0RHKN0tUCVc7Lm2EQauADwGajCi1U+eOOco8jI7Imv7hUh3tli9z1tTKN4j
         UMkl5VNwW4E4wYRhLGCXIKGDTT+Q860jRUdbg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871188; x=1798475988;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HQnQZ5bbUKe4ITFvBMvuzgY2lGZDu0hR4oG8xtlCv88=;
        b=KbwlzmJH/DwSQ3pSjtECVoiqJMDQOHT1qcmxfwNVLGIAttHaAr1IsCLp26vJmljKVd
         NofhLQ81ML5FGEhbsIkLU+WUxQ1pbyCvMVzHhYqOpPYWUq6zwT+13wkjASnEf+T75YX/
         15HwhzopFb/tHDDHRKTJHp/s+DA3JX3z4jCoMLLjf+R9s4AsV9GTo19KbvidbvWzKhAu
         8s3fsFSTbYUubPTJLsbTn2CIccvsjCrSk3nkj2it9A3v2wOfzPyn9QPgsQtikpcOTJpH
         82DJfBQ9QU0CBJbOBBPkh9uXuSsQ2wNhBBjsqOp9v3g5jn8QjbI9kv0Qo9bCABxvKBVE
         6BwQ==
X-Gm-Message-State: AB4q+uFvbtxf+5gw+kDQH8LbUfnif4gg+OLy9BjM+WHm7NfL4dymK8/l
	G57D5cn/xpQu7FmRx3C81xHiSM4mSF51AAl0qfW0p4gzHZLTEPZeL9G76dRSFdEiv32fZ+b3jQ9
	rnMVyVoA=
X-Gm-Gg: AZFdTZdPu5wdivB3WIEuDC6D+eWwWRO+mfZaLAZadvBybmY662NNJ5Cv/5IcJdROpPT
	R9NndT9aenfkPo8KNLlAkoDagkAtimXWNr+UB9dqPVaZepxSY9N07f9eUXmTrxUD+92Tm+gJKRB
	YHX06IQi+rhx1IOdm2x2QyEkEeTI0tAbq/EOVCSGnbbaFu4AEwofBhy6l+sNYtGIPuytFQtUk8D
	BEPTSm1jECg8ISKzXbmxI+vxAMDHHL6fp3K7QazR+8I7+0OwaVPOIphknwlcFj3t8n28nSYsB41
	kZhuiM/A86FzD4xoCWv/ve9RAx8gEXkK6yuvIxyrK3jP0cdKZDUE7KomqOlSw/Gmr4MeRIL88e8
	PmntJC0kahGnkUtWZ77fW7HVNkyP9hBPLySgU4WGbGHj0tm4jxs9u0D9tWImNz6QJrfjfmJs98S
	uEl8c4OiBoIj51EIoLNOHmvOv66/YGJ285SkFwniawh/tG1M2ZG2cZY3OVGy0PfyPLwq/M7Ry8J
	N6a2IBMp9CL10aTROig7bUNVq4nOnn5khaT06kIaWwbja6sK0c8Yg/kjper/CHa+uJMOddMn9vx
	5UlVyq+ALKMG7pRwO8YhwmetdDAf2iUmLC9KyE4HoLLOGlpA0Y569CwE6jSgc1wqYuADtTwNCbv
	DDA==
X-Received: by 2002:a05:600c:698e:b0:4bc:3ac7:ad24 with SMTP id 5b1f17b1804b1-4bdb2569bacmr142843965e9.19.1797871188301;
        Mon, 21 Dec 2026 08:39:48 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:5f8e:b058:c86:3e2f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm115636105e9.10.2026.12.21.08.39.47
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:39:47 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 7/7] meta-xfce: Use boolean for ALLOW_EMPTY
Date: Mon, 21 Dec 2026 16:39:39 +0000
Message-ID: <20261221163939.1258362-7-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221163939.1258362-1-richard.purdie@linuxfoundation.org>
References: <20261221163939.1258362-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 16:39:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134796
Content-Type: text/plain; charset="utf-8"

ALLOW_EMPTY can no use boolean values.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-xfce/recipes-art/cursor-themes/openzone_1.2.9.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-xfce/recipes-art/cursor-themes/openzone_1.2.9.bb b/meta-xfce/recipes-art/cursor-themes/openzone_1.2.9.bb
index c32c8cf2c4..b03ce93b28 100644
--- a/meta-xfce/recipes-art/cursor-themes/openzone_1.2.9.bb
+++ b/meta-xfce/recipes-art/cursor-themes/openzone_1.2.9.bb
@@ -33,4 +33,4 @@ python populate_packages:prepend () {
 FILES:${PN} += "${datadir}/icons"
 
 PACKAGES_DYNAMIC += "^${PN}-.*"
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
