Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7006.1796974425866350592
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:33:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xcskk3q7;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1058894c88.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 23:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974425; x=1797579225; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5BGhuoiGaqUS7mtSqb8pmvVv/DIEGqvyaGoWAlzcdTU=;
        b=xcskk3q7dY/R56dvtyzx8eNqaoE4BgzGXTrGkW0dKqBE6joGefN51NXTgMF7LC5PeP
         5R1az1gxbF3hVCuQ6FhEL31M4p4rlCgAjK3wklZd9PtfU+iPF5U4Y67duey2gtd2eDsj
         fgYeoJB+tV839pcMWLzqD+l1tEBnvKL7vq52Nkuv4TNKvgldAz6Pw3dP4MpVS5GG42TP
         CmgdLEqeCr8lqhGug5c+M9+HMsEqIPu6IyTONLsMXCXRTIyDvoGG0yECWQnZzBOMbnVf
         luMI06Y0iU2Tz67PRUFS6TuD7CT09sOJHOrDPNFJ7xUN3bF8tZkFso9/7pv7mIg1g1uh
         Evdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974425; x=1797579225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5BGhuoiGaqUS7mtSqb8pmvVv/DIEGqvyaGoWAlzcdTU=;
        b=KU66ovVFW0LRAUflRQa0sKCu7H5TrOjgT0UZQaWWFoB4Uig74DLjJPvG+c+m85qt0g
         JC5/nlc/99EbhIDT8ItMwsnxjcNvX7JU1jOY6P+vKCBeXHvvtKzthI5KOjuw31cSOZR5
         s4X2W/ichwalrAdVR+y2GbphjLIY1mQXBNHkUpExyX8YLmCULL1xsS2tnN+83YhQjnvj
         uGd8GlJhTCvKTtiAN9IGBghFGA4+MJtywvxiUUrFjpIJrDDshPnvdbENH75NMI2w19TT
         RutkYPitRxu5hiw5mt6JSrVa0v4uGiz7cFJ+64UO6+CGm/qmcnwZFIHWhFYMNj4K1dJ0
         Wh/A==
X-Gm-Message-State: APuU4Z86IdQUQN9cr99nUUAGqAaPdAWo+AXEywuv6mSejKK8nf40ElR5
	o4jBkAtLNWFxbHw7TN40BT30tPe42Y4tPTnxCBwMZu30y0xkz3iZ3WwtV2zq7ELyb/l6kw==
X-Gm-Gg: AZFdTZc+wzRO11xquBpOO2CYUWEndSeekCzJsWKkxrbZHML0EBjXxExbFkC9mQmJr/L
	4+/l5UGlt/G2VP+oLV3AiTsT7mO5i3yIFxMBX4LOc6VymqGCzwMGR/yeW00j48siN3EF5T+YnxU
	CghcXeCzaZTTRm2LRGubOwwlAoAyiItzrayNDN0sIyJuAUXGgshpwEMez1lxtmpfWu5q+DEs1Jm
	9VLrbdGBwKl0gXEDqMDuxlA+Du7A1L8tNFHD73OhcE95AdTJ2AtXawU3khCxRvPOpvgGksB2yIA
	oa0lz8yypPw80AHYUPjgJbG58ryyMCpkIsHFvMFQ0LoKPcCkm4tDsesICki4kaInhU7Xx1BxrsT
	rLxCT6r+Z8Lx5Gk7mz1YLdTNYKF8/CbLnpO5plUregLXu0c48LNAnBxRH1idi1A1qU3WM2n2Ofk
	/Ww2N3XzeJ1yQTfWaAaABtKM4R+sUGFEmLC6dZdYAC3udpFYAN2eMMXctA7Ohh/v47APZfIN51P
	Wu5gTdCc8Vbzd2+aCNMvo1gRHgrNqV9xhqvS1fyRdVjjZ9EhD5GWNVXEUqNHsf8WB27jI4Hau29
	KhJeHTBLdny9VBrkInUd63HMnBzEtk5vjnHa4sTIzWF48/BGnX0A9j6IdqubPT263EK77gZP4qj
	LyQn/7peyhY+ItESmyJzSVLQGiuJfDVmr3E0NdkUE0iIbQY/toJnN8Zai1MJ2LykOvCSGium7so
	6jaq7uJzE6RHJuXfjTHjHsWR94fZeeoWRUjMrLtGLpxYdWuSTfJ6VsDz0WEKYPeriNV5HK7p1lq
	hhNRNhU6fKVTABHzmHGJTzn2b8j0dn+l8exg1YI2bPwQktzcazVprhHFzgHqZuxwQG6jlsSNcrS
	csyK4tOetKcU3viuuy5xsTqDuA==
X-Received: by 2002:a05:701a:c9db:20b0:1b5:6441:a323 with SMTP id a92af1059eb24-1b614d9755dmr1535340c88.9.1796974425206;
        Thu, 10 Dec 2026 23:33:45 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c384a3sm2891544c88.12.2026.12.10.23.33.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:33:44 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-webserver][PATCH 2/2] nginx: Upgrade 1.30.8 -> 1.30.9
Date: Thu, 10 Dec 2026 23:33:41 -0800
Message-ID: <20261211073341.2956120-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211073341.2956120-1-khem.raj@oss.qualcomm.com>
References: <20261211073341.2956120-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:33:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134337
Content-Type: text/plain; charset="utf-8"

Security release, fixes:

- CVE-2026-137663: use-after-free when a subrequest was created while
  discarding the request body
- CVE-2026-141128: segfault with TLSv1.3 when a connection switched to
  keepalive with a pending write
- CVE-2026-141132: buffer overflow with underscores_in_headers when proxying
  to FastCGI, SCGI or uwsgi backends
- CVE-2026-141133: worker memory disclosure via $document_root
- CVE-2026-141135: use-after-free with HTTP/3 and OCSP stapling
- CVE-2026-141138: buffer overflow in ngx_http_mp4_module

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-httpd/nginx/{nginx_1.30.8.bb => nginx_1.30.9.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-webserver/recipes-httpd/nginx/{nginx_1.30.8.bb => nginx_1.30.9.bb} (92%)

diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.30.8.bb b/meta-webserver/recipes-httpd/nginx/nginx_1.30.9.bb
similarity index 92%
rename from meta-webserver/recipes-httpd/nginx/nginx_1.30.8.bb
rename to meta-webserver/recipes-httpd/nginx/nginx_1.30.9.bb
index ef737edcf9..ed67d8519a 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.30.8.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.30.9.bb
@@ -2,7 +2,7 @@ require nginx.inc
 
 LIC_FILES_CHKSUM = "file://LICENSE;md5=79da1c70d587d3a199af9255ad393f99"
 
-SRC_URI[sha256sum] = "f867314ada32e717b949930859656c48a72dc6657aec598db58af2f98a40e1c1"
+SRC_URI[sha256sum] = "ac9d2bdee6da1f98e12eedf25775048dab2ca2253a4979f54f0402eaaf414039"
 
 inherit upstream-version-is-even
 
