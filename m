Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17153.1797695884160070042
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:58:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=UV1j1L0l;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7222891eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695883; x=1798300683; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGxpX0zGYIGR18GZOy4kzoqdfOy387zp77Zodq9DXY4=;
        b=UV1j1L0l6BY4/cHL/jW0GfZ2zqQmd5VziiXgbjKqOEUo+7V34TukNLx7Wxw3uWbwnF
         3BCKpfurEvLH2jcuS9s0DCGBsDhVi3dihqIAqI+lbvSGXGDoenL4KfQpkHn7kvU9+Bfc
         nDSlUuK7Uza/CVokbTMmMwx4hm+/dg3RFX9gBsLhCRmVatrJmfeFgSD6jPlqjSQlMnfA
         AK1AVwLwvLsU7FiTz8eQE5xn+F/UnxwpChA1yBxpawKXyQsBZl56vg703UdsKpSndh+9
         zWGgXPDUnmVzt3x+9zVvo1fawfyn2MWpQ6RXlX1584k7smOjEFtALHI3M7duR0XPqATY
         AbEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695883; x=1798300683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tGxpX0zGYIGR18GZOy4kzoqdfOy387zp77Zodq9DXY4=;
        b=tp+NhrcVtz0THENacJeEmy+nBTiNxYIZYS9fcsXCtCCu0NZ1FjJoeIj2/Bg5MKf2+i
         3jYtmcazOEqluLIGtvRES4LVDlAYRSWwPLMfyUI2nxup2WM9gI2MsZes0B6/dQefHy1Q
         sjgjRyNcb47CjW8Dtfu61dCJclrAqgF3faZFKMg2BmWtR4WKj4DqCXaOJF5FrPEiuzT5
         d7d6q6jyFufpOgbcLxO86gxEf6SYDBaWRUhVR2hBIebjzkUXHlCgQ5aM40UH+15YmYRI
         cAr14Q5wo9MTD1U9/LPzo2MDwyh+O5SYHCV9d0mMdIbk7pBXKBKrdKpXqbaVW5Lnpprp
         hz7A==
X-Gm-Message-State: AB4q+uGGS7yP5g1z4fENhvK26/THCr5GmRpu4IOtASfQwidZ6O9NTQXs
	pQPdKOHCi/7w+iorJUYzM41NfcNU1COPWCRxF7XTDu9HR3DpBiJ8HgAvkrvDjlmJh2Q=
X-Gm-Gg: AZFdTZeKWtSd1nyYPnAXtzesjAwVAXiHmULK4UouGTThpXM3dWgaFCqoj3KailXeA8S
	hdAAtKmrtscKccw+VbHgJR3S4M4ONgZg2K4cTGzAr9e5iUJ05k0qx7Hp5VfucXyAMNuJ6vqieE0
	QdOpwIVJT+dPY/FbtET0RJPWnnQvwlDqoMFnUiHbAB809QMXpULOjX8CGIwgFeriuEWCNhxfq14
	VTRqtCbO/JMStAeuY1GtGqIQnxWAQhjyZd4FDb93UmZJY/fjdS3GdcKHm8wAJgEv7qBOsEOuWzk
	vroycUrS81PmLHRu4d3kAsl0lL5jDW2aS+sJv5W5K+hfzzhKSWgJUrOJJmvbvb1YbMmmzp+Avt5
	VKt9T68Tca30pb8gJKEJL/lu1xPB2f4+CYyqeq3BBOyhFNRYcmwgKWdBjT63DmI022YF5vVcOcW
	kJ0kBg4giUWzl7noI9xKlZbCTm2ebkJ3mwK5C7tNqGReQUW5M6mf8yf4w2kqYfMJUG4QBCxAU4n
	pZrqZKPoqjgpG7Mok1r/NitBibvCdLQyhnF4rGj0bMl0lkGmtAPxkiZubHigIvv5Uk31ayXpIQ6
	TyWvD5LOQ74J6EMlwCrMcTz1iNjSkSSqaLEaalbF0Y3DgvY4tMQBmmHEWoqi3ZM4J+TYhXeUDlZ
	pIjmDeGfQZQ90jHJAg51gqoEOrCgCd3na148Mlu8QMyRT2oleMzo5zyTnOis7qAAD+KH/A/yWvx
	03PNsrbEdT6UAlYzdbaQ5yU2S5EbfM3XZobr9qDpEymoJzDYrADzVx4fXxEFAZkHdy/YlRsROwC
	UvdAumsCUbyKC12ALzRATNthPaj2zQwORFWjvC+oBx5t/Eswgpu82+D28gbb8zZaI6sXcPQwlva
	62JdDWmpjVX27sZKRSGXP9gizg==
X-Received: by 2002:a05:7300:6c84:b0:38a:6a3a:4f6 with SMTP id 5a478bee46e88-38a9cf769d8mr2555957eec.18.1797695883476;
        Sat, 19 Dec 2026 07:58:03 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fe9dfesm6904089eec.2.2026.12.19.07.58.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:58:03 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 04/13] python3-protobuf: Upgrade 7.37.0 -> 7.37.1
Date: Sat, 19 Dec 2026 07:57:48 -0800
Message-ID: <20261219155757.423015-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
References: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:58:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134717
Content-Type: text/plain; charset="utf-8"

Protobuf v37.1 patch release; it has no Python-specific changes
(Bazel, C++ generator and Java fixes only).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-protobuf_7.37.0.bb => python3-protobuf_7.37.1.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-protobuf_7.37.0.bb => python3-protobuf_7.37.1.bb} (95%)

diff --git a/meta-python/recipes-devtools/python/python3-protobuf_7.37.0.bb b/meta-python/recipes-devtools/python/python3-protobuf_7.37.1.bb
similarity index 95%
rename from meta-python/recipes-devtools/python/python3-protobuf_7.37.0.bb
rename to meta-python/recipes-devtools/python/python3-protobuf_7.37.1.bb
index 85112325ae..dda7394391 100644
--- a/meta-python/recipes-devtools/python/python3-protobuf_7.37.0.bb
+++ b/meta-python/recipes-devtools/python/python3-protobuf_7.37.1.bb
@@ -10,7 +10,7 @@ LIC_FILES_CHKSUM = " \
 "
 
 inherit pypi setuptools3
-SRC_URI[sha256sum] = "0d80590cc4d9a7b0ef96537fe9e4dcb5abc9219eea11c8f1db59156940a8ea68"
+SRC_URI[sha256sum] = "31850dc4fd9169be656bcf8f02821cf58f952e50470e5d528490e07d0cdf6019"
 
 CVE_PRODUCT += "google:protobuf protobuf:protobuf google-protobuf protobuf-python"
 CVE_STATUS[CVE-2026-0994] = "fixed-version: it is fixed in 6.33.5"
