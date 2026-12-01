Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5862.1796107465843762441
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=ag4RbHar;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=G8GZ81zv;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B14u1UU742536
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=I0DEOS6BNgn
	jsjtq1Curk1byQseOeZVcndaSWoS/HFA=; b=ag4RbHaruiDtNC2/zhsf4nd54Qp
	ZZOKJCwYwtIAIxi1jGdHUMMaTbikGbQQYwfrf4NmS0YK3vAM6HrtfK8SAXPCFZ5Q
	uGrsZYYmnm9fONIRAzSic6ZHVmN7CMvdMUW4qZlez7WtTj+6pNqR9ltXvdifsLL9
	OODWjBAZhFNA8P6gwI39QaJwWR+CjBc3vr+perauIDC2lnopP28PVJrSTvn2bxEk
	qqnQM1X0Spd6vjlNaJQnHeP0bjPxFZJXm0Q8rTa0Dt26j+iYpd66oL2RbD14B/k+
	E4BmW9wxKm4JlJRA/MugIlp96MZtU9iLiYaqmxMSkHc1GyosVFdyRYGxtLA==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4rcej-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:24 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b56c696405so3460341c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107464; x=1796712264; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I0DEOS6BNgnjsjtq1Curk1byQseOeZVcndaSWoS/HFA=;
        b=G8GZ81zvgmy9vdgObn1tBe+NnnWH7koTv444sExteDrPw6x1Loaie7TUbu1BGpm2RU
         DGMIzyPpmmGG9AKPZUhakniByF2MnF9ai839smKjVQPSyN0PVg2e/LySGwt6FVUgswhG
         S+8i3ytYW/5pqkZFSVklniYh5f3IYg5FwgWTyIgkvpUfRfVKm7EQCf6x3mUh8uWF26jP
         k3YmMQNLtdq0k3X67KfMyfgCoxdIHVtQbgO6E3mt366uhFUNJMGFJkBub5RCM8Ydef8k
         h9eu08CYB6dEksXElnAWI8Wurvat67QQNjBNwUxI+DzEc+n3KGvZrIk+l+idP2/V826b
         hbTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107464; x=1796712264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=I0DEOS6BNgnjsjtq1Curk1byQseOeZVcndaSWoS/HFA=;
        b=Tjy0TlgnlZqDLz+BOAEcnXA/wtq/74FpqjwqDiWtUzoTIU7xHVIBeSTwbGNN5iV8Gj
         gUX5hkRNkALtSDsyZIEcKiM/4XO/zThsoda2+JjFV1vg7cgJHi4IAt3UZwGiLLFk+of8
         CfUBvpBKMJX9UKTSAWZrANOw4L7WuHtcRTe6b8b2jYA0pJv+CSOU05+p5hPlkSPhM4C2
         W19g64lUwtyqouLlnqKwjbpj2KrWhQOISLfLk5R4iFtMMpzajyTT8AxOxx9QN/rKpcdw
         h6emK66mldgKpCuUFhBIDj9sAzOBarF7koA/TiFT3/wpHdHyxtdZ3otyLP2naJAfJZMz
         UlpQ==
X-Gm-Message-State: APuU4Z8Ns6heSTDthpOgwwk59Mh3EymW+ojMqgYjyjbOfYZEO4J0HRgU
	c3JFMApe1uZJ4FuTZKHIgToenhA31+20GR/4ZHHv82Wtm5Fhg4ToaV6ZJbFxq88yVgXEAiM1tlo
	xYHdNgZGz5QPMIG9vmoIX/jc02O1EeMKBkmUBKXlXvgNUj/2Usf3Q85SUQAas9McTBLdHHUP2bq
	X24sAselR15hUTJTSLnIG1KQ==
X-Gm-Gg: AZFdTZeB7w9L/EltChiq8rJ0eIRRcu+ifFK7TYBCJd+8H8rjuOfmYFsFoDYLUTbqCGn
	q3Kofdfe/Ya93gy0m97vLU4JiNTEnTHxOUenONkNSTJW9e8iu4ehvFJBJTN11YRfrKylTLaYSFA
	AquhACInULIGc7Dr8OU4H1uMimot5d7vUuB9V6MMjqJBZG9OFzdofWhBRhXrWjN/djzT63y5bi+
	fCNtagrfaYP+B2l5ATpXYYOghv3i+0RBisdnx2VVX+CCF4UD70oYtJRSzfR9Pvxon65FslazWK5
	31UEyFByxViwmUXsqw/AK8I8Ku+aMtbs5SPJOy28C850eJTwGBzleVOngbE2UF63X9V1vTNJdB+
	phnwGc9Abd9JK0uMgAFf5FPwxdDyq2A2KfKWpWOOw+FLngwvoODMS8GzypGcij+dAudFJpTvvml
	wvxVpV
X-Received: by 2002:a05:701b:4558:10b0:1b3:b4cf:8f18 with SMTP id a92af1059eb24-1b556926cfbmr36274276c88.41.1796107463526;
        Mon, 30 Nov 2026 22:44:23 -0800 (PST)
X-Received: by 2002:a05:701b:4558:10b0:1b3:b4cf:8f18 with SMTP id a92af1059eb24-1b556926cfbmr36274254c88.41.1796107462737;
        Mon, 30 Nov 2026 22:44:22 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.21
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:22 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-multimedia][PATCH 08/45] caps: Build with gcc
Date: Tue,  1 Dec 2026 12:13:24 +0530
Message-ID: <20261201064402.3934788-8-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX2VdFKmf+gBta
 Z95MWs45QvMzbR1DXtMFyRlkMidN/Bsu6s4eZRCjXWnYUIMgeOD2aL6aYg49HqsgFgumEHe1RZL
 9vXKok1bBAqlB18Bs6Pw5oK8H1M4bIn68N7BqdovAbniDvXAL0LNQj12u3qaCVBWtnsjqvwY2FW
 K0616j7+l6dnPJV076n7GtUha+lTklKYBGediA/z5QVSujd9BH7FY+yMqCufF3NI86k2ca0jwCU
 RWvoy1AWL4KQvOwP+drNWAzWCL55JqqsJ3c3cIqJx1wA4v15iEGrA2OfiaE+4NbYVlfNURDLWPt
 +ooCCxktnNbbrIGsZkWFti8N2PNRrsiJSI/9wCCS78hn8FLS1dCjcvelC0X1/iQFiG17LOerp29
 Le2SSFt4kgrGXQg6Le0QURzfQKElhRuybIlROeE1zeB2473EJ01z9NvMiCuj0e0ubuNIyP03Kxt
 NM/1ZqGHriBd18uS6FQ==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0e6cc8 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=hzHDKDL20vrOWdopExIA:9 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX1SuNYgEv8dWV
 fBoRbmR2bgboezOO4yqNqpPB2KFxq7SWkFgmbQa+Yh7wRNcJwavh3FTqH2CuY1r/H35GDHQ7BFi
 zvwTPn5Tn/pItMZbeCZa40pJop0BzcI=
X-Proofpoint-GUID: Fcg_YU64nQ-zXkmBDZFCnxYe1GgG_Yrb
X-Proofpoint-ORIG-GUID: Fcg_YU64nQ-zXkmBDZFCnxYe1GgG_Yrb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133702
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

caps relies on GCC vector extensions that clang does not support, and
on the register storage class, which C++17 removed, so build it with
gcc when clang is the default toolchain.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 151e674a724b7ffc79893839cf84228c0b41ce48)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-multimedia/recipes-multimedia/caps/caps_0.9.26.bb | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta-multimedia/recipes-multimedia/caps/caps_0.9.26.bb b/meta-multimedia/recipes-multimedia/caps/caps_0.9.26.bb
index f33d7ad582..964d18a5de 100644
--- a/meta-multimedia/recipes-multimedia/caps/caps_0.9.26.bb
+++ b/meta-multimedia/recipes-multimedia/caps/caps_0.9.26.bb
@@ -16,6 +16,9 @@ EXTRA_OEMAKE = " \
     CFLAGS='${CFLAGS} -ffast-math -funroll-loops -fPIC -DPIC' \
     ARCH='' \
 "
+# Relies on GCC vector extensions and the register keyword
+TOOLCHAIN = "gcc"
+
 do_compile() {
     oe_runmake all
 }
-- 
2.55.0

