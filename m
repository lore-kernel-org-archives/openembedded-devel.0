Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6917.1796713165610836782
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 22:59:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=pNjifcP5;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=OFMyiLBc;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B85oAws345432
	for <openembedded-devel@lists.openembedded.org>; Tue, 8 Dec 2026 06:59:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=K7VqV/hO4xP
	wXKZHmt2gJDHVDXwKthya6k0Kmx7cpvQ=; b=pNjifcP5eHDNaBpblG654HGdmU0
	smQIzrpdMSaQEGt/ZTcUv2UdrbpBwt6oBzKhDxyhPp/wJtLQl61sNIKxETVsoivc
	c6Kns/SFXvNGPMse7xMTSbivCmY0tPuG5cN9N3edvvuShpEeWMqLpGweX+IAmy3d
	ZtdVWAq9+DJbWo4ZnojWfA+w9ijIfY79blmUHIUKpCviPhG4D98VKP6klHQDfpyX
	j+4XHbf4drhmLk3ZYf08zxpSIgrEyyH6eA6L3vTYCzK5tVdZY2lib5hBKaeqEq6a
	KbAGtHn1vRtyqzDKrDgO0XtVy0+Qb4YfsQlcijSAIqynjX6ZaRnS77tgzZg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf44ggk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:59:25 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f0dbd5so3438756c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 22:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796713164; x=1797317964; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=K7VqV/hO4xPwXKZHmt2gJDHVDXwKthya6k0Kmx7cpvQ=;
        b=OFMyiLBcwxvsj2YY2X6Guw6wf1ZppcomjOxt8NlQ1jskksOdXQj+bV2Vbd4Zu4Cgez
         D7VlhYbK/3XelV41tI9CuDzmndqNUnrirzScSN+Egfr3O32iL7WnFetf9VeiriDFEobR
         LoqhGpy3NpeRaX9jSiXTv24Cde89Zh87fz0NUKiSJQn7NSWfKo42hp4G502WmBAeCK2W
         sapI0iN3ine33vo/7Y5MwCBhElZjrCYfhOURidJFeP/nGP3PtncCPZV0Gxa+qFKyXWQt
         WtGK2O3iWRpjCS6NpL/TmPJiermTAWTgnOwWmJgl4qEsd7bK4HVXPVN2tXbxm5H7FA68
         uQqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713164; x=1797317964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=K7VqV/hO4xPwXKZHmt2gJDHVDXwKthya6k0Kmx7cpvQ=;
        b=HNH0PVEEktORxGiBS59Wo+0He7Fv4EsyTG/CJOWiqbyIxa0CxbgrYlC7fcZ8xsyExI
         aH+1uGhMdBUCLaePyN9YlE0kSj8QaTh8vaBvM5AN5uYAwgK1GByWQ3Vs5McDGA3QPxtF
         fy5z/aacmlIgRWFr3GBe7r5N93CU3nom+1UxRLGsNJWn8NanpDMnNQRD+QLC78Km6Ql6
         9E+ozBcX/gIyb338wduZYDFk6a8MxUjjEXu/WPItjpOc0dbiZ2Tl5i+3mc2Cx1WzLIDj
         ZboQwjJh0BXIq9Sp97jR6TXrV1gASqu1FFiHGBFhE1/GujvnKxOEFTSK3FaGhEBqdoJ5
         tcCA==
X-Gm-Message-State: APuU4Z/sOJh6pCyzV+ZAyB5vYpEEaRbDdes1sZyex3aPDYmf2JXhsb4P
	92RudoTAAEHzgYgw0+I82Oz6KI8bYHjq907/RvR2dEqZ+TuaYJ7A1l6aOpEzJMJCRUreVaF/7bu
	NF8eamfl8zE6JmjNj3ZNtqLDwM9Ic4LsVRxFVjNrIF5GY/3vKsYNO1nX1AHTpjVVM1PEO/Jh3FQ
	UF0B1+6TXj3GQJi9DPgxPGLA==
X-Gm-Gg: AZFdTZcnAywwVxRAR27ttwzT/XpvDqyqyBTLBJJlEG369dBCAgtUtdoug8cQOWGbA/U
	lJ9TNcikw/rczD9qS+QndVou+HterreR844SYgZJ/wix3SMyjr1rxCLfJo+5QRHZ6bGna3RUCB3
	WVgr5sN+6khRcW3BwQ1PJvUedZvOne6BObV2Cs3/sbTnIoMRcHwfxM51me4RJVYtAqfwo/sdF7p
	4tGl4/WZRfOBH0clAIx9d72T3VzBa1GiQRPh2ZEkSYviIfUHXVgpEOzxrQhAMrUbQkd5AWmlRLa
	6WSJ0Puo/cmGVsXk1rNW0gi+IqsuYvwWboL2zj4SiWk0XSJOxkAbE/lFrVUneA2iY5oDM76Nmgk
	lkC8wG6mt1w0xCVzVKoAzssVJCrhXCBnnWb7x0PnU+BMmFM8y/uSIkE/w9kHE4Cb8BQ2lz37B6Q
	WUPVIO
X-Received: by 2002:a05:701b:2704:b0:185:b157:f271 with SMTP id a92af1059eb24-1b5d70f698dmr11613258c88.23.1796713164481;
        Mon, 07 Dec 2026 22:59:24 -0800 (PST)
X-Received: by 2002:a05:701b:2704:b0:185:b157:f271 with SMTP id a92af1059eb24-1b5d70f698dmr11613225c88.23.1796713163786;
        Mon, 07 Dec 2026 22:59:23 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm42483998c88.6.2026.12.07.22.59.22
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:59:23 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [oe][scarthgap][meta-oe][PATCH 4/9] usb-modeswitch: Upgrade 2.6.2 -> 2.6.3
Date: Tue,  8 Dec 2026 12:29:07 +0530
Message-ID: <20261208065913.3464820-4-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208065913.3464820-1-anuj.mittal@oss.qualcomm.com>
References: <20261208065913.3464820-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: ND9nm7RMvIufVFBrqaETb5mQipswDCwz
X-Proofpoint-GUID: ND9nm7RMvIufVFBrqaETb5mQipswDCwz
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b17aacd cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=aSqzoybuAAAA:8
 a=k-42gJp3AAAA:8 a=EUspDBNiAAAA:8 a=J-syy-MTMLps_jcCZjwA:9
 a=Fk4IpSoW4aLDllm1B1p-:22 a=rqiaGog2tloAbpvbAd-m:22 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfXzbJ73Y9UNirg
 0WdjInXaUhtOtPcMycyHROP5apTP8ikpLYm6LLBOOxfyB/rNfnT+AY3lUj19gqLUx08IxJkHj7d
 4aLdfoDsUFigYDRsu4hbxoXbAfAh/cc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfXzUf++eHCxbYk
 jZiAMj2YeJApHt109Wwg37rBRar0A6QY21WHtvz2T6Qnf/mlxVIqUqmG2lGX2rDoq+yxU/jLYCO
 /PpEVKubdy+1F1TtIX9UQ/PHFMQJWI/0tGtUBEUdz0SHUBoyUdlW2JDciDXCMtNoXWz677gaotw
 UwQqwd+JKYAE1UypC8tmj1SjE+czlFmtfxZ+mYhizI27opm1O4uMSSISYXbitKrkIAOkdEC+1dt
 l75kgP4bQAr1uq0ovb04W5V6GZF9n8vjKuvWYvQdWGFpd4L3i5m0SmB4nW9BLxsQm3v+l4x2pTM
 okq3UpFk9l2zdMVMsS5O8IvU23dI8rXjiUIMXJ95epzAROnOCssHB1d4yylZd9L0w9zIY7Rz8Bq
 INrd2it+1L89nwNGyK/Es5BHTpan0ztE3heKURdeoLOK0oocBdJNaab8btypvRzfUYbQiz42aHx
 x/Vhex0N3dYZ7MUqbkA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080025
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:59:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134215
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 2.6.3:

- Fixed linking error for static builds with jimtcl (static
  dispatcher)

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit e0eb53e82f5c71d19d3c65b7b0035b3efcaf81c6)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../{usb-modeswitch_2.6.2.bb => usb-modeswitch_2.6.3.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/usb-modeswitch/{usb-modeswitch_2.6.2.bb => usb-modeswitch_2.6.3.bb} (91%)

diff --git a/meta-oe/recipes-support/usb-modeswitch/usb-modeswitch_2.6.2.bb b/meta-oe/recipes-support/usb-modeswitch/usb-modeswitch_2.6.3.bb
similarity index 91%
rename from meta-oe/recipes-support/usb-modeswitch/usb-modeswitch_2.6.2.bb
rename to meta-oe/recipes-support/usb-modeswitch/usb-modeswitch_2.6.3.bb
index af2b5b6491..67fc5cd1bd 100644
--- a/meta-oe/recipes-support/usb-modeswitch/usb-modeswitch_2.6.2.bb
+++ b/meta-oe/recipes-support/usb-modeswitch/usb-modeswitch_2.6.3.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=091556bd6d0154cd4c2d17a1bfc7380a"
 DEPENDS = "libusb1"
 
 SRC_URI = "http://www.draisberghof.de/usb_modeswitch/${BP}.tar.bz2"
-SRC_URI[sha256sum] = "f7abd337784a9d1bd39cb8a587518aff6f2a43d916145eafd80b1b8b7146db66"
+SRC_URI[sha256sum] = "cddb987af80eca5bc9c364dc0ccd0e2b788de4d28626d017277a48c06b0453b6"
 
 inherit pkgconfig systemd
 
-- 
2.55.0

