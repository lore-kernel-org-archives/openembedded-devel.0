Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71926.1797931784399144206
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=gWrUhIdN;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=huKbGpsL;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BHjh3322524
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=LDydhjOoevU
	1+PpFxdFa9wWfSihZ7ylqk18VHLE9iAY=; b=gWrUhIdNgB0U7/kCItuBUbhNHhz
	9on7nioDOO5O4hJdrVSBBhcMJuttRhz85dBoU05i7s3wkF/WXi6/MHCZKhcRXnFa
	st13LHWWfMfZCiRYyALQgZzK0EsERdSeH8NfMyAvSjFmM3gOHS7jmOQDGTVn/Cox
	e24AAkpnyzvD9PysDnJbKIF3l7fdiUjxXxEEAqTQEdc4xU+dYk5+mBoMXUZQ4y3A
	KirhNWl+YvOIRbXCn5sO4yF/+IMaO5QYN4b0Xlaz65V5H1dCvaJ8rg0+tTAHwrOX
	7hXo1ECG/WXaEO603egzAgQopzaseoOJTubTXwFDSrUfVFjpwDGMY7Rntfg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3gec8yx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:43 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aa9241cf0so373085eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931782; x=1798536582; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LDydhjOoevU1+PpFxdFa9wWfSihZ7ylqk18VHLE9iAY=;
        b=huKbGpsLMlfGt8yoCc/jUUy2C48GWWGme1ecLycc7lC9NgqS4/tATYZzKs5GiQdgy8
         WbXfVVbtl5qHRkj2LuZjSo0CLDWVuSOpf9639HBcEWdtwOVe5+b9JWbrdeDo5pCulTiG
         4Bw85wAV9bU971K3zigACfiEnBil+VjFznThRjd3t6q0xBa228rKawWQa018ENk/HnK8
         RMPcTIMc59LEFh84QGJopMYRQLk8ZV8ZhCczguqd1S/dP9orafqUTBTYo2JUVee2joqw
         m0Qu7doxj/YOGBnA3a/zP83ikoEWg8xrkUKXQf3BU/iBI2JDw+UfC5NfpunlH0fLQ/ie
         TF4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931782; x=1798536582;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LDydhjOoevU1+PpFxdFa9wWfSihZ7ylqk18VHLE9iAY=;
        b=PZ1HJD3erSWz/wYjw9aXe5Krx3jteaGdvzaOvVRo47fB1H7FT63UW2GaI+Cv7ZRF7/
         TF3lgrQjyg+25cvsoadNzqwJgTDR4OlTWrQq5po/p7mlsEUNl9nXYxdUIFabFTErRnnb
         LKokNOWlZDGpZLoXHpW5RuibhGVkIRCiJ0P9ZeGmXRZXAR7p8fjvx2KJRJRPtFaz4buM
         azMCgBy2UuBM7/TEcv/uEXeai8YLmUVWKs4iV20i7Tud8r7xq5ZDEY2fgS2NxdAmV+9q
         8+sJ36PkcAjBZnFJ5VurvyjCpd4ddzUN7BC+QuuGCZALd3T3LzMgO7+ubFG+BvwUF/p2
         HygQ==
X-Gm-Message-State: AB4q+uFM4coCJk30IH79vwpjOOJjp9qyTtmQElZvOdadAgZlYPyerkt3
	uAvb9wwYA+5cgw+fsFwvxX/zsR9FrLZKjd7dlCYK2BOt7GDDW2q5cR5ywM1XSAJO8uy15CJptzL
	otEWGfAJ7knCDyou5Fy26l3gEHppzuGdEjy11oLf5loOqiZ3DB+bdxYrxPHop/LeSIJ9+lsXwaS
	aZokFVg5bMc/8YmSf7JGAwMQ==
X-Gm-Gg: AZFdTZdSePmGbodMnlC6jGW537+8iOTvIuoXrVg8hS8aEK/cdyNk1Jr8adMSfuzFMfx
	pQnGNAw+5BH3L/vWy46eVtz/4p08wAQMSGjfha3ygGyjLVfFAoSNORl+6e+oA26W2GK3V9LlaiW
	Ym2m6FXlLJUw+BefqM/gLKmhoEkd6r6m2eJmqM69D2n+KkskOdovgEqEaOEVV/zO0edlvC3ww96
	hGGk9v1y96ZomcJceOuDIeZxQifTPoqSk+NyDearmkKZ38Yf17Kb0hkMNpN4sRGGdaEVsLcWAao
	8d5M9+xuF5xEUzUbgeRn4f4ShAAyZlU65o1ca08qeoTMLy8yVyaccppmHNUFgBrAz4ueESuggnv
	hTVbiUFSo/jRb6ZUII80XggSruMyv0n1hNh9UADOW1zIr/s6RnEZOPhho3UYP3iQp+C2GXmKntM
	9Jx2rIoeu1SM2U24g=
X-Received: by 2002:a05:7301:da0d:b0:38a:a659:4899 with SMTP id 5a478bee46e88-38ad4ac3f22mr3221909eec.9.1797931782344;
        Tue, 22 Dec 2026 01:29:42 -0800 (PST)
X-Received: by 2002:a05:7301:da0d:b0:38a:a659:4899 with SMTP id 5a478bee46e88-38ad4ac3f22mr3221878eec.9.1797931781752;
        Tue, 22 Dec 2026 01:29:41 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.40
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:41 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-networking][PATCH 30/56] openfortivpn: upgrade 1.24.1 -> 1.24.2
Date: Tue, 22 Dec 2026 14:58:26 +0530
Message-ID: <20261222092853.1254691-30-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: yUBUCX2TZDBJfQmg4u9n0P-XlleVvWLq
X-Proofpoint-GUID: yUBUCX2TZDBJfQmg4u9n0P-XlleVvWLq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXzDaiekKR/OTu
 8cNVVdNgMYjrRrMcNzICUfTFmovesdRIyBgwwNhEYmwkQTRVD2Rr1p2873xA+N/Div68eEdZFae
 dvKxYpbYYWotnAMxDJwJVAhkSs6cQ91NiUrKiSMfOaEzB3nkOO3wKgW/mdS8Mh1HutPJJMizAFp
 nzi058aGCcbUxYhXvl5rPBlk8K5nI+BYaTxpi+aPu6vhiO3e1MaCWYEcmZOLAkAHIlYyfBkFOIA
 iJ+EG77WfGe37xatry+XMeudCEsNP2WQvhAAYuunnb71jJ/ti6fMqO40yH7aCwAlS5plWdm5d5A
 Uh3Yg+jFzpZ1H2bz6iATChAXPuJOpb305A+9nLEkEtn5PRH+a0ePwwkXGSHlw2wrGdWKzrFGvhJ
 9w++kx6B5UBAXFm3m8GiaXx0w3RSqPu6LU/Wru0XcVyIzPir0y/1agm5b8XnE2nb37WjNucFob4
 QeEgzk/mlllWFEmZVfQ==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b2a4307 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=NEAV23lmAAAA:8 a=qnhr68jQq_GTm4mn9i8A:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX9v1H8b2EQMmQ
 UwDzmGH7ojtCUOtHG/8Z372V5i+I2iL0GU85mNoNxajPfbEkfS4fku9Vu3WzZGPfhCDpI+pB5YT
 iMyK4IP+l3336IDaKrZ67EJk4jle9SU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134826
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Hardening against malicious gateways:
- Fix a one-byte out-of-bounds write when logging a bad packet.
- Cap gateway responses at 8 MiB and bound the packet queues between the
  TLS and pppd threads.
- Keep only printable ASCII in the OTP prompt and refuse non-printable
  characters in XML values.
- Check the authentication result.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 338871f410df1727411d577f86e98610a07a3e54)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../{openfortivpn_1.24.1.bb => openfortivpn_1.24.2.bb}          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/openfortivpn/{openfortivpn_1.24.1.bb => openfortivpn_1.24.2.bb} (93%)

diff --git a/meta-networking/recipes-connectivity/openfortivpn/openfortivpn_1.24.1.bb b/meta-networking/recipes-connectivity/openfortivpn/openfortivpn_1.24.2.bb
similarity index 93%
rename from meta-networking/recipes-connectivity/openfortivpn/openfortivpn_1.24.1.bb
rename to meta-networking/recipes-connectivity/openfortivpn/openfortivpn_1.24.2.bb
index 0ff2a31f1a..824425a25c 100644
--- a/meta-networking/recipes-connectivity/openfortivpn/openfortivpn_1.24.1.bb
+++ b/meta-networking/recipes-connectivity/openfortivpn/openfortivpn_1.24.2.bb
@@ -3,7 +3,7 @@ LICENSE = "GPL-3.0-or-later"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=3d575262a651a6f1a17210ce41bf907d"
 
 SRC_URI = "git://github.com/adrienverge/openfortivpn.git;protocol=https;branch=master;tag=v${PV}"
-SRCREV = "a40a2d588733d48534eb78cd17b90142e5ba039b"
+SRCREV = "decb38238e110bb144e866921f6c8245958aebae"
 
 DEPENDS = "openssl"
 
-- 
2.55.0

