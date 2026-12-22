Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71259.1797931742213653042
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Rnsc8Al8;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=B4qfjHip;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BJMv1651847
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=a8yYND5ET+M
	Nyb1AHmkRQlHh2kNM3PY2Czv5pnKfHzg=; b=Rnsc8Al8U1/9OAhQYMhkLsBozk5
	50yl81SgeIJN8uLBreJy683qIg4rS7+JhKxyRH7mG5Qosuq+Ny9EemCpV7j1/lKk
	sBPsshRY5alm39kUizv59zYFPNE4FIkTl6hBs5RUm6Flnt8EzPUY1qOjhn4B5qr4
	Kd496orPwVBjYRPKtJTk8Pdvan91mm89bmSrfE3Vpi3fYPdFeYmeitmxk8zEGZiI
	NPapeKgie635Irb3+i3ad7B3r5owqSfm1B781krld+cIrjNtc3TgVFRbfHFPzWwR
	dU8sR08Z6WmyWDEqHw0JdbGhVLAc7nikdhJXxN1sTWtZvX3Zdef3JRlEsXw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnj5xs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:01 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d6036854so1213068c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931741; x=1798536541; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=a8yYND5ET+MNyb1AHmkRQlHh2kNM3PY2Czv5pnKfHzg=;
        b=B4qfjHipPU7SY1iNfaVhsq0efXUGHnExrFS4ikIA/CLtGLzMYa99WKK3lXTaswIFSb
         2SVGuBpT5otZNBcLWxOdmaZiIbM4p0X9H2CEIDasT0A+A1A4n7Xg3INjyj9e3+nVGdx/
         yawSrcjK7rfzO8RzW5MI36aFtUtGLCezMk4P4VCoR7Xf2omUZn8sX1ooPE2Zq1YzVZTU
         2GvWO5FpZd/TGQy4pSznIzVCIGOWs/jW9snPUv+F3KnUqhxI+vdtr65japU8l9XgjLFq
         x+sRREBTBqWOfUJqAcFertysMKkXuDzic2t7eTwq41jzRaifV8iOGW3rI5uFm+yMW4cD
         dvkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931741; x=1798536541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=a8yYND5ET+MNyb1AHmkRQlHh2kNM3PY2Czv5pnKfHzg=;
        b=pOZnvXGPgTgIkyHnVOB7aiPuppiU9yTEp8zRa+2bXfbLMOSsk2aAxV02fIscu2DcSl
         7igzuZAOohVeASwmHGTFFsrOW0mFyidyp8N9I+nyswgIgO9wp561XhsTdxLd5XcxDKs7
         iMYhQSBAMMDLTMV0bcEND4g5nUTNqi4E1oKbKECyTMxAjQjzZ+2aGn/jPkGRmgWZywmJ
         5kP5IipRTkeywIgRoyozNH5n9MoEGqaVhDPOFh0qYwOTiqjuHB8HxoqRI3ZazfGxnD5Q
         dvixsVqoJ3Ea/7ZrRCcOiQoLdMYb3dNmgdg9HaScFMv0InKZVsj8GGIhcAvwaNZnJgkw
         Jodw==
X-Gm-Message-State: AB4q+uFQ+43smecBXgiOQISrrm/0VTj4xfHZwae5MKm96Adfhflumh1f
	SrWuaxiCQZRAQerP8p3lVMns0W1i5YHDt73Jj5lFRdOCvBlpctD1NV3pfAVZfS0ubI1F2xo7iS6
	aUMFqUSYFkRB6GzxkQ+3SfUwmuU9QLM6RxWbl18FpsWsAfjp0JO/sHudVbdyWApaJx8nm2Z7BTR
	JuEVxJ2OMcWP262DQTcQsyhQ==
X-Gm-Gg: AZFdTZeQOPG5WljVmoi5gguNPBS4Fz12caTekPCYC5bdf24PQukcYY7+GYWrwfbdHzg
	CDbjkC7n3vDmYMAweL6inlG7c2NM/OJn548Bx1kApk9gd6O4GvpfUHVK23wzUeVzBk/3p633aWQ
	KsjaT+QSCddxqQm1Eq3sbJrmztibCTum9faw1m0xXPAcUwXnjczshD4MzXefJijQa0eLInCVgG1
	BWMyKpmy7rn41oek6TwLdgoyGNE8EvWcrXYbYJ3QXnJKXnr8mefdQAVK+PaRafbozo+SYdZQbTz
	97QQG1BcGNhDRUlPbaRkvDWpwZUsQPZfb/0GgZPutjXgnpUC+xa7XYDZXmV3yxHAEmkG7QfgD+8
	MMYvKHUD8e1ENQJHbqnL85idxHscYsi07rXCmXHeolnG2pLTWxIbiZiRNsFv+SZ2z6U1vrr9+Ay
	OqklIVHrzkPuuMg0o=
X-Received: by 2002:a05:701a:cc83:20b0:1bb:cd1b:cee with SMTP id a92af1059eb24-1c9b81887edmr1301284c88.16.1797931741081;
        Tue, 22 Dec 2026 01:29:01 -0800 (PST)
X-Received: by 2002:a05:701a:cc83:20b0:1bb:cd1b:cee with SMTP id a92af1059eb24-1c9b81887edmr1301267c88.16.1797931740533;
        Tue, 22 Dec 2026 01:29:00 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.28.59
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:00 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 03/56] ledmon: Fix LICENSE
Date: Tue, 22 Dec 2026 14:57:59 +0530
Message-ID: <20261222092853.1254691-3-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 2wLax1gtRJNSQdF4u2tVK3bg3T40oTUW
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2a42dd cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=NEAV23lmAAAA:8
 a=EUspDBNiAAAA:8 a=0qeZ62z55epNx88QlV8A:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXylhawFONlWd4
 lWspZDpWLC6YHJFo6/zNy52bj2yG8zuq17+FNq4scS4rHHzHM/60O99IOfGQDgXR7QqnWD2NorG
 twqdpWTm/8FQHq3eSPGTZl0+5RsNGMM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXyw/NvmmRteco
 Fd3db7kBucuvNXfNzba40xLrEf1JPzyvgndxxUVz/nPmwGx0l1DHVobvmBcdvYig3CJ2XIbAEMe
 fXYvnAI93GQWp7/Vcxn/bUUSIawn8Y2cXZBpPpHXVG9th2pQ/hmnxsRfqYbduvwRV8N95NojK+X
 721S28MUcU/QoNFVFY0dT5Fyj4v9lh/glcN1HlIGX278zyH/9pe96gl+LWU3eN/YWdaLZcCmnDN
 Iyce0HZlbIbVBqce3YAgnGUrdjIjo0zxFXhJFAcOJHRjBmH/r7b537nAw36VnE5dUikL7KCqoOe
 fxiokdpD2pehfw8ZbbujiF0JS3pJs5ttWqso3aW0HLPwzHdfGPinnkPNkJwij1kRb6pAu1RKTov
 7JfI+tKvO3B2knk8PbLXQ/IdGXE/HvXuXoiij6eEDhbgwLZ1e1asFVVypvo3unx8V+wv049O2rl
 BxAGqwpbvm2jK9oPZoA==
X-Proofpoint-GUID: 2wLax1gtRJNSQdF4u2tVK3bg3T40oTUW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134799
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

The library sources in src/lib are SPDX-tagged LGPL-2.1-or-later and
the ledmon/ledctl daemons are GPL-2.0-only; COPYING.LIB is the LGPL-2.1
text, not LGPL-2.0. Also track the GPL-2.0 COPYING file.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 42371c7366cfaff23491df6b874923ccf9411b16)
[Anuj: use & and | license operators for wrynose]
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-bsp/ledmon/ledmon_1.1.0.bb | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/meta-oe/recipes-bsp/ledmon/ledmon_1.1.0.bb b/meta-oe/recipes-bsp/ledmon/ledmon_1.1.0.bb
index 25f638be5d..0f51c12ccc 100644
--- a/meta-oe/recipes-bsp/ledmon/ledmon_1.1.0.bb
+++ b/meta-oe/recipes-bsp/ledmon/ledmon_1.1.0.bb
@@ -5,8 +5,9 @@ DESCRIPTION = "The utilities are designed primarily to be used on storage server
 "
 HOMEPAGE = "https://github.com/intel/ledmon"
 
-LICENSE = "LGPL-2.0-only"
-LIC_FILES_CHKSUM = "file://COPYING.LIB;md5=4fbd65380cdd255951079008b364516c"
+LICENSE = "GPL-2.0-only & LGPL-2.1-or-later"
+LIC_FILES_CHKSUM = "file://COPYING;md5=0636e73ff0215e8d672dc4c32c317bb3 \
+                    file://COPYING.LIB;md5=4fbd65380cdd255951079008b364516c"
 
 DEPENDS = "autoconf-archive-native sg3-utils udev pciutils"
 
-- 
2.55.0

