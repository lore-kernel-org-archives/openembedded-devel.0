Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11865.1796296674281896062
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:17:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=HF6T37KG;
 spf=pass (domain: gmail.com, ip: 209.85.216.45, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso3614183a91.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296674; x=1796901474; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w8fr7B+GHcZC1JC8D2P/yKo1IFma4j3zYeBr37ZNbSI=;
        b=HF6T37KG8scb1ITlU6rLv7ZfiZdF2qqpTA2fLS0cz4h6KvlVDnQz8Ef6K0p0BTLpy4
         WPlZK6jjy7Pokg9xJw5p/l4n0fpqRTwBVnnrU7AfYOqYd1EhUR2dY4HfBNwY//Et+sIC
         DWjSWqhi0J4H5lIDaLrt3Jsfad/Tv4CxF7/kyEdCVmQT3cTdIgXOH3vn9I+zCffPPDP4
         aoB6h6qn6jcu7mSo1PgW9WTLxlZkfgA7hcTe7ucW+USUJfbVIpmamtMDyVaCWE0sOq7X
         jkPW6q5ACesZ/QbgbwAW/VIbxtfGnhKVdnI5y49tUR8QdyPaem95AHoJBj9hx/NtFVp9
         WRpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296674; x=1796901474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w8fr7B+GHcZC1JC8D2P/yKo1IFma4j3zYeBr37ZNbSI=;
        b=0UzOy2+UMKcC4/1FGw5L35Br+fp5oPbrwTAeStRwNL/ft/ZI/6VZAHG9hk6lpPnfGK
         PBb2ie17wmgNURtsaHFroWPDxdO4Xr6G94hgy02IcFN+zaKZ3V+eCXbi5nPLDjh4wc5U
         30Gk8jYAqGrd/HhFrQADGNSAJpYDKsA85htgRkWgZ0UnTUWzf5vR+/To59mOipl4NVQR
         NVrhLteLcAdax+wyM6R/mRds/vf9mM20fKGYM0GXIZVehyEAJmoh3RMy1gLqoK2gW208
         ++yZ0fdC66qQ8Dh+J6xHxKNQTO5lI6/IMW2yxGAVHn1+Vdkthe6nraf9+xc1DrMEbZWc
         DPXw==
X-Gm-Message-State: APuU4Z8H7jPoPbbOF1pfjOEdOUwmzeadpgj6RY3dkB0eRebyWYjxkAxG
	IGNpA5C1fdsfOuxH6/hCeQRaWplHwpWPyfi4bzbPx2lQ0lFDkT66ly8P8Rgwtf7G
X-Gm-Gg: AZFdTZchmobmu3BbtINpzKHmikJTCJefG3JZb2ap/fBYDt3H7F0dkHxkAXZ7ALJBs4o
	pbRPYAzEdXlZ3DmHQhPYjk5ajUWUMVazKtnmyYSWw0qvJbqowrzyRoetSmEc2B65V6M+pfkvdp6
	hESF2Qulfznutb3az/Y6LMURPxdl5nDNOEB/f6l/Vtsy2QbR0NatrZvuHWiKoQrC6zjG1Y3xHxC
	Yh+My3wduU6fA0sdIm5XfT68jaMc7Jgw+JBFZ+nIcR1d6GYp3SwW1rDXa2VwJNNJYqPWZdCYZPc
	/mmNfqmx14zy8wTTNKwZK3I7pALs4mPqJAnYupejXp7s7/Bmgj/Fc1rX39zHHuN+wc1/8uw1LuJ
	kwQOQD8sda4jTC11hMHqmKkGs741rddQKUtIDz0Nf3AisJi8r5DkFbLqmfv0WBqe6azzRuNLrhd
	GvkhYrNAFRobsxvnVa0zDW7LQj/eAVFceeQddiLpk6QHxbm/QRI9pc019fLf+wzdI8ihIVyxsD0
	tJlZrL5OtGbtYQYr/iV+yy0kRUxp8THORW25RVodhDk4ZqWnLvmeg5HzjkkHG34Jhvw5gENNHdH
	IfK3GPdq7VAXlShZigxnFQGGNN4ykD1CW19hMKVk6huChxAoiWnbFJdbOZhPpjg9L0TKYw8Xgf9
	gyOWkLeVMovkZXT10yUry1Q==
X-Received: by 2002:a17:90b:2807:b0:3b5:7d1d:8829 with SMTP id 98e67ed59e1d1-3b57d1d8ebamr15067630a91.52.1796296673395;
        Thu, 03 Dec 2026 03:17:53 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.17.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:17:53 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-webserver][blacksail][PATCH 67/95] nginx: set status for CVEs fixed in 1.30.7
Date: Fri,  4 Dec 2026 00:13:38 +1300
Message-ID: <20261203111406.4182597-67-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:18:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133957
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

All these have CPE entries like "0.9.6 < *", which tries to say which is
the minimal verison affected.
This however marks the CVE as vulnerable, becuase it is in range (less
than *), entry like "1.30.0 < 1.30.7" cannot overrule that.

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 5e69d13281e0861e9968b503a69d411c39b55ee1)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-webserver/recipes-httpd/nginx/nginx_1.30.7.bb | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.30.7.bb b/meta-webserver/recipes-httpd/nginx/nginx_1.30.7.bb
index 9c2ec8cddb..93a1e00ed7 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.30.7.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.30.7.bb
@@ -13,3 +13,10 @@ CVE_STATUS[CVE-2026-97629] = "fixed-version: Fixed since 1.30.6"
 CVE_STATUS[CVE-2026-42055] = "fixed-version: Fixed since 1.30.3"
 CVE_STATUS[CVE-2026-48142] = "fixed-version: Fixed since 1.30.3"
 CVE_STATUS[CVE-2026-90439] = "fixed-version: Fixed since 1.30.5"
+CVE_STATUS[CVE-2026-113425] = "fixed-version: Fixed since 1.30.7"
+CVE_STATUS[CVE-2026-121810] = "fixed-version: Fixed since 1.30.7"
+CVE_STATUS[CVE-2026-123007] = "fixed-version: Fixed since 1.30.7"
+CVE_STATUS[CVE-2026-123633] = "fixed-version: Fixed since 1.30.7"
+CVE_STATUS[CVE-2026-123634] = "fixed-version: Fixed since 1.30.7"
+CVE_STATUS[CVE-2026-123640] = "fixed-version: Fixed since 1.30.7"
+CVE_STATUS[CVE-2026-125283] = "fixed-version: Fixed since 1.30.7"
