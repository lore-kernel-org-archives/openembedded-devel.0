Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5876.1796107495501574462
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=nGwO1TXP;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=Pd1dAojI;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LItr2785671
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=K7VqV/hO4xP
	wXKZHmt2gJDHVDXwKthya6k0Kmx7cpvQ=; b=nGwO1TXPkAtRwMhzP3k3qO9nUL0
	4dL+veuTqzTnKQLpEfGY8MUxcS0cPSlaH0330th376oom9/ascpTRoclBeGe/mFT
	L6BtYwy7/IRgn4hclqboak7dp5hDg4XsyOJ29OZadLqc96d5Uk5+e9AXyMC47AU0
	QL4yaAIu2/VH8KoHRuuGQhx0ZqVq+7+Edo4ftJS8mMUaxdP/w6sS5NH/JBpqgOG/
	CAd5y8hnJrLsczMi1UslzK9ozuq/YztpNashlr0MUAgE3I1y4XAFdUA8BZdQ2328
	DMpVexiCqhVXwR6FFbt43B3r2tKND6AZORY7ew2hAIfVXavK738Ge0o1hBA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx29n1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:55 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3854627c1c8so14639173eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107494; x=1796712294; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=K7VqV/hO4xPwXKZHmt2gJDHVDXwKthya6k0Kmx7cpvQ=;
        b=Pd1dAojIZtgBcU6rPyXrTEfXTRjOxnXToMiPF5aaXNCQQuGtYiYCu6KiijqZQrwOsO
         LVGJiR530vo8SNtu+sEq16NxBIOj7ZfTp7UsVGamqfZyH8SY3KDLoZinjqrg9cVD26AL
         sMEHsiIGq0llUFyMTxckzypaGYYb1XSbrGcgU1Ai82leEmpLie6Dhh7OqwOU+DluXvSA
         U1kMKskpVXxkFSvJsQHku5osUykpO8XjRnThgiCoQbIVilAjOU0AXcq8tPAK9B01wA77
         GP2CLY+qXUMpg4Fl//oGQ/aFZTe+w5dY2FBdAR2dD0Ovteqxomgrv2f1Q8ApiSMFQQvN
         db9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107494; x=1796712294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=K7VqV/hO4xPwXKZHmt2gJDHVDXwKthya6k0Kmx7cpvQ=;
        b=dB8/BhdsI+zLzVHCpp7bMsFuaOOnckPGrg4ZriankQx1AOWlGYxW0SAQZALlg/0M2A
         40OmbGRb5JSmIzWs1qAS4jowCponB0nAqndoyTuZPrnUXC2wJddm+xpj7NUAcgZzPUX7
         7omLmkxzIAriVCQ5JjRE4PJXRACzifoa7TJzgwDKRDdbp6Shiq5N9KhHdesE8BK7iPWX
         1hOBpu3YjUIQpoAy7icNv39A4Bc52TP5fNTN9wUx8rPOxGwzF5Ini4GWasQ7ZytXlAlM
         V/EbwocLj98d1lsYKVCSECE9ykIuu8CJE6G0W/p2TDDdogvvOaYOBMfcx6cbatnSfMwa
         nSBA==
X-Gm-Message-State: APuU4Z+32ru9x9SI/DngbsWR0gZxH0KPldSE/qcFoQ1k1GAJ+qGTKauz
	YtW7AEODZxc9oRIILl9UD0vE8HUc6m8uZLuhvb8V4SkjiyOHSo3OkXuXyW+HZ4RdUzKlEVcs5OA
	V5qI3RRJdiBN2lU3Sw4eZ2O7wYTDJJEmTrHqTiWYre80OiBO2dELd41M6sOFt3RbICDJke1pzKR
	9QzIElW0ZLvZQrQJ+B+X6z/Q==
X-Gm-Gg: AZFdTZfUI1rTkq2fOcjl4ysTtVG9kVl9aea+Y6kG9xL2FVYu2Agtr51LiFMb2vWHZNz
	rVlOfANvgnhMz9FJPrkm0j5hT9UZze8AMvZ+uarufiSIGQXJh9mGeZrGL4Dni1rGGWKb0oOiC9z
	tC0wAssVJIwZeEMPICL+oMUAdLBmxcRMe6/VUXRM5AxYEZ/A2ASfkswpp8L6Ftkdu6JfB4sVYWS
	Pd9Uxcq3ZEh5cVOIrXU9ZXUXyYvM0P1T+81MyXahw9IIHUnTqKn1WahC+dIaKxgLUu5avRYyKey
	FrsYe5COEMewT6cgM6cW9jbAWkhoXDOE1lkCr6ztVMWy3ImYjqnMuwHT3jcUG4ji6YAqNCQmaAI
	8MQuHBmKH9kqgAdLE6liwkGb6l9etERL06QIJxQmmELTBvhufoJtv9UkxTXP0rjDvTrCu0f82u3
	sOarR7
X-Received: by 2002:a05:7300:8807:b0:369:5583:bf4c with SMTP id 5a478bee46e88-3856ff5bb62mr36566066eec.28.1796107494367;
        Mon, 30 Nov 2026 22:44:54 -0800 (PST)
X-Received: by 2002:a05:7300:8807:b0:369:5583:bf4c with SMTP id 5a478bee46e88-3856ff5bb62mr36566046eec.28.1796107493761;
        Mon, 30 Nov 2026 22:44:53 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.52
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:53 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 26/45] usb-modeswitch: Upgrade 2.6.2 -> 2.6.3
Date: Tue,  1 Dec 2026 12:13:42 +0530
Message-ID: <20261201064402.3934788-26-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0e6ce7 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=aSqzoybuAAAA:8
 a=k-42gJp3AAAA:8 a=EUspDBNiAAAA:8 a=J-syy-MTMLps_jcCZjwA:9
 a=scEy_gLbYbu1JhEsrz4S:22 a=rqiaGog2tloAbpvbAd-m:22 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-ORIG-GUID: YSXQ0JfuzGWr96oro3grP_jdK2EwyMn3
X-Proofpoint-GUID: YSXQ0JfuzGWr96oro3grP_jdK2EwyMn3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX/60DVuLx4naH
 8EF2wrVn17A+gAXjKjFt3NouX8Px3zHa0aachuv1lDhWH9BMvYdGojz/215b1mmsBog8V4tWeMh
 +vmb7FeiYjiQH1HFMiRjD5s3Raw2e/c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX8I+Bobjjez00
 JqOXxVy/R4impiHBW3A+9YwwJEKOsD1BuHs8AU+sIizbH6VE+448e9gLQ0Xes3IOUI/yWAPbIcJ
 W50J5jHwW3gBOLBPwnZW2GvtQRY8GTVCXM4HWmHI5gxsx85veWkH7qqXfyDO61fC1/v5368vJ9H
 NxQ8b1mY/f+D7bWRzZ7VvkKdqTSXHbgBKjop8u1X0mTuwC43+nhTbJhzSrdokzpUGZM+aOGBg2N
 q7PKujN6CHKueuS1WldNNWWBp1hXPLtNJ24KBPQdUoLLwV626PqVhCSnupSQE8znyu52Fjg+CsR
 lBgp7Z2PPZmXSdrSIZ+EcjqnTxHm8XVB7Oz6hotDNwULCLC1pGJQtooP3OwjzQzNvuG+FmEPBkg
 7YEoh+q0UWYLagntWGfx010hj+qIrcWO9f8yLefhAHsHJWDQ3VysY6JYZBJd9uiUXsLUPDfxyix
 0NhP1jYF4af0g3fpBgg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133720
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

