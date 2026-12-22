Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71913.1797931760738990370
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=VDBY3Y3X;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=S11El49N;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9Bodk2187711
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=QP3DPHfZ+tu
	NrFSne2SFqdJF5LbL7qLdqFhgIO+YlOw=; b=VDBY3Y3XEMKHqbuMn0LICdfRmwW
	DPsrgpBFKAMA85Bg36e8slvm+e2iu1Y6qu8p62LzU2GYdqc2Z1vgAsxrSsvoNWQd
	og/uX5XSOHI5JZPxDsD6V02dnDrMvFrCnVaALkjVdSKpbr3jSLyOOUE8GMJeR8wb
	GFL4wZLic3mv3guIPdGOaGgeQjjxvQEmlGB0e6z6HUBA+KzDUxo+b1KggS4jNuNZ
	c2+fkIgpGlczSk/Vjiret1Ad8JjPMh4xfn0/c5Q8iH4cFpy0ts+RARo1Dz0zzWfL
	EkLCx4nOu+R6JxVCkT7geYIOWWTCa8YIPEL/BG4catqfpzoifJC0VnX5kLQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc40214-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:19 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5e0a8cdso232205c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931759; x=1798536559; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QP3DPHfZ+tuNrFSne2SFqdJF5LbL7qLdqFhgIO+YlOw=;
        b=S11El49Nt7+ocfAXUl/97uXzG4Fdgb+bVdj9iRZrBf164mgnz4jqbY7qjmTUB6k3j0
         nbdYzBV0EefSJ07wCApF8PFVWuvmiGNMJxzay4eg3jTTZAjThvp7WHk1O7/h+WvN9m75
         HH50gQ/JKZoKgFHreS+NS2vZV87EubEgbPqJYrFNex9V0TGN4NYwOfl2Xrm0tBIbrzbJ
         lXvzUleI4zaMEpPXR17YJLN13fetXJ3g79zReb/l+erCv5bXUNo3pOH5s6gNcIXWMQoe
         buDxBiscXdxBbT4kxxq1xJMzqy+Jauveie3RqyWaO1uUNM7DyYwRFQg/hElGQQtHUwmy
         XauQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931759; x=1798536559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QP3DPHfZ+tuNrFSne2SFqdJF5LbL7qLdqFhgIO+YlOw=;
        b=JaJNgUsdcj5Lary/M6DHY+ethoNyTKwPbzVEBlZ9BlAiVRcJGWnwDdb7wV2Dc260Ep
         fD9hBp70dR9SYnQZ2n20IXtfOA//ds6Ynp1Z8dbTM1nVkAM92OEYO2/INF1aWhrbnVOc
         GQqWSG8TF2x6SHJ8T7P7VKtdHyEhKxaFcW0GIubK3h643P7gYXYyKGVp3M7CP2ZxWNUv
         pPTBvWfgNoe13J+RWUlqLOf0jNVuk7OuOGqb7FNovYodSU4pqOfbZsq0tS71uaIutaE5
         bCcG2zsdzzTwqK/PFsOO5PCD8aG8+7vH8uM7Nej4fT3QgGNYg3fRj2GYc0y/S9q3MjvS
         83BQ==
X-Gm-Message-State: AB4q+uFguVoCzXAOlQkKZi3PYGn+JGPXI/EJnyF4Ee36e+KQGnF6cMXx
	7YaPQvJEjT5FHnex7ZPOQatv/GcYfLZI17pw/2z7Ihp8wwl2snt3Sz0pUYWprTmyodC7h9vHZuZ
	06UHNg8UnVzGRs5pE4VknBN1ZOCEZP46EHPMmoGeEspbqwJkp6j+R6yan2xkDDweOSqcTgUYMeN
	8cqCuDRMP09ni1l+w+uGUl6g==
X-Gm-Gg: AZFdTZe9pj5yhPlIJ1/6oBkIYQY1MZbUSnuIOQDp9VXADSgp5efdwGrlXNnwkfyRFh2
	4hop3eBGAXX/y2NuwNpBKU/68B/kfD5ckEwzq9DDIiiZdW4bL3rqNgdwYJhcvuN8ryqV1kyc8qC
	TMAN0JGTwJnE9YOug8UPbha5m8D98uiEC/GRY3AAuLOVmjGRrIBbeZpsPwJ9m/mACENkRU5OmTk
	akTh5Kir9GPcc+mD/D7QAkWLuHC3xMZBNiJdRN5NBRPmE7Ta4TahVxKhF1jn+sZtpM7R4/LEo1q
	m+SpY4dhI8OeV4xlxRJuB84Vcej45XMRDoeQBdHsZHJKRmPDvsnSjaHWALchTbOlYqcnPU29d3h
	rraBV+kL+Cf4/BdNWoqloszp1M8ocyXIwqLkhPk7hwR87sQzZagNXj0cNRZa30/h8BoUI4DBi8A
	7VjyT4ulr2kyr16o4=
X-Received: by 2002:a05:701a:cbe2:10b0:1b6:195b:e76d with SMTP id a92af1059eb24-1c9b8b31cfdmr1367528c88.22.1797931758576;
        Tue, 22 Dec 2026 01:29:18 -0800 (PST)
X-Received: by 2002:a05:701a:cbe2:10b0:1b6:195b:e76d with SMTP id a92af1059eb24-1c9b8b31cfdmr1367509c88.22.1797931758012;
        Tue, 22 Dec 2026 01:29:18 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.16
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:17 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-multimedia][PATCH 14/56] gupnp-dlna: Fix LICENSE to LGPL-2.0-or-later
Date: Tue, 22 Dec 2026 14:58:10 +0530
Message-ID: <20261222092853.1254691-14-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: umVQx30eZFrJQ3Hfy5mmvcknQbl5AxZ7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX0ML763Ni5NbN
 WnC7UUJ+B2alR2pc+6AVyAFhcODZGsLbasmkSxtVqb39uS9OxReLLI6aijFE3vDzZHDeFSjEjdp
 k4+sXp/duxbyCBYy0WA9GBqhgAk/UjN97tCmJ5hhCnHlIHySdVEKDEYZwCS0PleqwDxTlfwVgUJ
 qyb7iKT5toYwat7FZcl5zFmyZDr1V88wGAVfuyB8mSkMuj+9wzqKCYXyxq92oNqxnwcAcB/UMqn
 kkDhCk/oS0BjVvlO/jRRtDbxCuCdwgxeJydwuCO6f1dup4++TJAazn/VZ8AQX3ahruV6oLCoCTG
 NgEk7QyIrC7kx/+JSrkmRFjys5pVt3FxB2R0/Z8AenZroXEkrftCsCwCheO/+pIB5JATpj0qL2l
 wuOokIZJWczvoKoRdwOybqHJ+BJdr8v5BlRoUOip+qk0Eq2zfxeQEzTT+gk3IlKqOEvB/98AGNm
 PMZ1N30zk8nksZbg8bw==
X-Proofpoint-ORIG-GUID: umVQx30eZFrJQ3Hfy5mmvcknQbl5AxZ7
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2a42ef cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=_CcZJa7y51PHg0ApY8oA:9 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX845XU4VusS3r
 PKzUxsG5XrD+vLlQsahVw4w4AtxmaFjU5loCokwb5nYxsousjxXTgpsNKpZQ06yDsLeRS35NHTz
 x5stXbmv4SX4PerKnqtOE/b/jMyOGZU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134810
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Sources say 'either version 2 of the License, or (at your option) any
later version'.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 904786a337566a56a25667e4ddc6a191a9843e6a)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-multimedia/recipes-connectivity/gupnp/gupnp-dlna_0.12.0.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-multimedia/recipes-connectivity/gupnp/gupnp-dlna_0.12.0.bb b/meta-multimedia/recipes-connectivity/gupnp/gupnp-dlna_0.12.0.bb
index 8dc5fce199..3aedb699da 100644
--- a/meta-multimedia/recipes-connectivity/gupnp/gupnp-dlna_0.12.0.bb
+++ b/meta-multimedia/recipes-connectivity/gupnp/gupnp-dlna_0.12.0.bb
@@ -1,5 +1,5 @@
 SUMMARY = "Helpers for AV applications using DLNA"
-LICENSE = "LGPL-2.0-only"
+LICENSE = "LGPL-2.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=4fbd65380cdd255951079008b364516c \
                     file://libgupnp-dlna/gupnp-dlna-profile.h;beginline=1;endline=22;md5=1b85459f65cb1e73a885ca137aab6274"
 
-- 
2.55.0

