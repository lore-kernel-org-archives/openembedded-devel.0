Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71944.1797931811660823264
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:30:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=jl17U2z5;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=iCI8LiGv;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BV5X1973219
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VeuXQjbmDwG
	AeXYZFxHR+U5bIk84zql/Rk6Ld4VmXHE=; b=jl17U2z5zDCo2/kRF6UGDJpNeKF
	+CdnFtpVk3soPdRVkExDRCdmacXqrZxWPaPv3+ti9XnIK7Omm9tLW811uTeiWTK/
	aE8ZF3yqx89gbygptV+BsDTR7eHt4GBFAzQrysn95mDTDd6KcFtyLqh1TVJO/f1u
	94tjoCR+ve8Mm8N7czrHqZlCA8+WzmgUaEfUNAR59RxVr7HS4EPAGKjfAKZB5uYU
	lsFGUvinK+/aDAZQ0iYJJ2xI31fQItZ1sSWkH1lQldWwxFVl3drV/qrlPIdpV41Z
	31n6GwXkpCbMHSPVVagUOoQQg7W9e0lf2e5p2P8kopnxHbnWs5yehDrOybw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s3rkk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:11 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aa8523538so588125eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931810; x=1798536610; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VeuXQjbmDwGAeXYZFxHR+U5bIk84zql/Rk6Ld4VmXHE=;
        b=iCI8LiGvYAMmBQ/vJlMepA1INd/mvg0CdQZB9j2FhJleivLLzHepCIwzAw1aXlrQz7
         7NSq9s63nu0yFToB/51kha0KB9I95/TWAKY+I3ozxHG7cY0PpzwpuPHo3PTEo6I5HM7l
         qBkD+YDLH3CXadfL5oegyOXlYXGsLGWB82UxLiLcYb2uKfj3KQIJBwmF7oijT6A2mM1y
         xegtwqBqMgQR/Dav2DqWRuk1bJHIlTQGlflZYv+3xW/pRVsJ+J/jksNvtsRFkRZgsQ3X
         7UYGojQQNL/vt/sgFfH+hpAqg8QruQOcpr7xQ06QjzEZrlKlallNVOPefeqXqSQm6ZUE
         a1AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931810; x=1798536610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VeuXQjbmDwGAeXYZFxHR+U5bIk84zql/Rk6Ld4VmXHE=;
        b=iM4VXn6aB386My9Tw/x9d/la7JKDTwQ4e9VntCqfwJMjQxaN1ftZsDN3jTbOl8dzGG
         wpzdYPuQMWjpycy1YmFaKYvTai1WMiEUz+5l0/vvJGdUr33BW4MfO9HR+79+2eJMF5Ph
         JgJ3dPJvUuWWlcAVwzfr1wONPTB3U5YtdfFLpN054X7f1oekaiczRTqE/RQpb17TtGS3
         r9w7864zxXVKAJ9EHnoc7yoHQjG1uNORU81A+Qpjzi/bf0pPMSoYrmJSKaMl8RVD3VvY
         NG56jLX5tueNiOQ3ZAsgrYOezDLpofTijeky3Sf3YopfODnyz0oIFVpdW3379XRui1ap
         SjEw==
X-Gm-Message-State: AB4q+uFkBwOinxJPwFGeg4hqUzNdJXe4z1xTNu8SHWePElp+PbOBqzoj
	wphiitrMv2cVP8Y17jUmFe9q0UKJJAY4a8V401MmS/gDm3ubjgBkrB2b//A8GyveWsNQ5dk/In4
	Aatpyb0oDPF1A5A49iXonArA8/Juhos04pAJ/wAR3h/q+IF5SjFPKm+0xqPESlk7H+yYtSdMTeJ
	T3Z8a4ZjFc2G9+DV8n6jg4GA==
X-Gm-Gg: AZFdTZc0X0JIFaooOJSsFd3I03SpYL/84hG/twoLsulBDH87tioaWd7CBFMNu0nUtIX
	Fozt8mncrnTLw/+FAJIKF75vVgtBfKt1tQhdp20wjQ+ij7988Owa5yzvXzk/eqjBaw7CzZwqDh7
	Ju+kIdGITHfsI5KnCjlw/kf4SHnIX/3NRfbc7jieufJrcrqsT7uWjo+7l488wbtPqaI1nJ+FRUH
	9zRa+UAKqlDUIsCaCJdArIyyg2fDkSQHsU6PZoxapn9He6hyThwO5vG4y1Sfey6rCd5SL4tYraF
	l0PbPojbJAaPfqA0WUm1vQepGnlODA1w4n4++Dwg2ITn4cu76qZTFRVBIJ7dKj/EhtPx92JUWHL
	jW2YwrVjJzPt6SvRoxx8o3aoYMjyL6rPbnDKxmuBsQ6PjD7dnfOl9784A6qtpoB8ug8D5Q4r1G2
	fqs0aXENS9qRBuAgQ=
X-Received: by 2002:a05:7300:238f:b0:386:b526:251e with SMTP id 5a478bee46e88-38b27845c59mr1974071eec.10.1797931810415;
        Tue, 22 Dec 2026 01:30:10 -0800 (PST)
X-Received: by 2002:a05:7300:238f:b0:386:b526:251e with SMTP id 5a478bee46e88-38b27845c59mr1974046eec.10.1797931809790;
        Tue, 22 Dec 2026 01:30:09 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.30.08
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:30:09 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 49/56] paho-mqtt-c: Upgrade 1.3.16 -> 1.3.17
Date: Tue, 22 Dec 2026 14:58:45 +0530
Message-ID: <20261222092853.1254691-49-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX/eK+selVsdaR
 NzkzqNNyjnKhM5C1mKNYmJaWdQSrwNxRl+masXSNbF+hZaoeyeCuN7+5t/CEV8a+2ALADXgl1rB
 K/aA+SQNleYPq+x3r4RIfedIxnJkbtBfbVU5mliKqR8uFjScynpn6tZrC6gkrJtodfEk3YG7gd0
 2R4gZ3491Andgs9QUf1XFDL/YyHfDhmeYkLuZ2+EXpZDELDpCg3HmZ0DUo3C/4JBTFZV8f+ejew
 5lw8vnZU1I9pINhHwDTAotemG21Xc5rsL2bcKvguW0enQmhKX0N8Yjoeneg31AdwkRk9V+aZCNE
 uvFfEWOmPydoYYTefeedDYA4LuXbFVhBTYzff1tSaa/2SyV8vR2x8dhA9ow6eBpO/XgKVcdLn65
 2PvODtyUElbz0c5JI1FehKFJAYpn4axQmdZlra89/JY7cKcNr8Uh0OEhLOjvYKlWszj3QGfsM/V
 D1ETFuhAndSghmuR8/g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXzEWHt5VXXTS9
 +jZsYOXOBmOhWA9wi5zv0rFdQGioa2qpyfqFeZXj9jC+eAxDew6CgCWWix8uGMEJ+ZU0TKcHwL4
 75kxb37u0i+cLeGw/adpRTPpd/sn2co=
X-Proofpoint-ORIG-GUID: WAfRGYVAcYga82LykTbbwycShMfX389R
X-Proofpoint-GUID: WAfRGYVAcYga82LykTbbwycShMfX389R
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b2a4323 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=NEAV23lmAAAA:8 a=r5WcCw5xDnlWh0J984AA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134845
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Asynchronous client: outstanding subscribe and unsubscribe requests and
partly written QoS 0 publishes now fail with
MQTTASYNC_OPERATION_INCOMPLETE when the connection is lost, and
persistQoS0 is read only from MQTTAsync_createOptions version 3 or
later. With OpenSSL 4.1, hostname verification no longer falls back to
the certificate CN (an OpenSSL change).

Add an upstream version check for the v-prefixed tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 114427e468c34a3cf444afac5d2cdb559a1b0ec7)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../{paho-mqtt-c_1.3.16.bb => paho-mqtt-c_1.3.17.bb}           | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/paho-mqtt-c/{paho-mqtt-c_1.3.16.bb => paho-mqtt-c_1.3.17.bb} (90%)

diff --git a/meta-oe/recipes-connectivity/paho-mqtt-c/paho-mqtt-c_1.3.16.bb b/meta-oe/recipes-connectivity/paho-mqtt-c/paho-mqtt-c_1.3.17.bb
similarity index 90%
rename from meta-oe/recipes-connectivity/paho-mqtt-c/paho-mqtt-c_1.3.16.bb
rename to meta-oe/recipes-connectivity/paho-mqtt-c/paho-mqtt-c_1.3.17.bb
index a3ef667db7..cba4432293 100644
--- a/meta-oe/recipes-connectivity/paho-mqtt-c/paho-mqtt-c_1.3.16.bb
+++ b/meta-oe/recipes-connectivity/paho-mqtt-c/paho-mqtt-c_1.3.17.bb
@@ -14,7 +14,8 @@ SRC_URI = " \
     git://github.com/eclipse/paho.mqtt.c;protocol=https;branch=master;tag=v${PV} \
 "
 
-SRCREV = "4a939ddb01eea581a32fd6f0adcfee51b91d2601"
+SRCREV = "3d4c01fa50d96e62f13e8a3634105d90379e79a5"
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
 DEPENDS = "openssl"
 
-- 
2.55.0

