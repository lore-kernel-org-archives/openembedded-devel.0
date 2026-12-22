Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71275.1797931766278088474
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=TzYveK47;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=Xg5SbO3S;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9B9ao3322310
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rqO1gsl/FV4
	LX/KXb49yYuHrqfy9dI2eMEhqvw6Lndc=; b=TzYveK47wU6DAI9YXNHTgf5np26
	Ov7tJwlk0RdtZqznjTKb3cJHUZC08kb7lWxw3MdWXW9nvAR8am2HQiPYImTMlgP0
	B76kX28Lv54hKi3Vt7/YdZ7DqXNEZKUngN9OLHwmHsTU6MlDBWgOyb7JYuP16Vzy
	pH5e6rkfPXdZSR30XoPK0TflsKOiBhPWVwwclohjCgKAMrzLRoIqNC2BKYkHSERV
	gFopJqYKvOXefNUTOPIZJi5hdfBMMI0USnp2862umiGL0nSCMQClEAJMeWYTBTwX
	W82LwkkuFlQRhKICsHXqxcSFHNEj/hIZFBnlvqVnhfHe3QF8bIJ+EGIAoNQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3gec8xq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:25 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b608b74904so623222c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931764; x=1798536564; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rqO1gsl/FV4LX/KXb49yYuHrqfy9dI2eMEhqvw6Lndc=;
        b=Xg5SbO3SjdTT+ZtUA4o1OJIctjzegk2uch5GZQm3nP1dp75Q9z7AjvqrTQH1bopJta
         joShSlevNWIYNLo4rPFYezn9JZ4EJhGvZhRJV4uwVpkoP66wyxTkdWDrPYM2qNyrwLWs
         utJ2B2be3aLP6jLpIIGl9ju4OdJ4KagULiWelcbGsdOrHR5dsS9ejh1ApMZB9dreasGa
         t4iZOve3ZkMbxwfYWb2efpWXWBVSLznZKr7rWMGSL5LLo3dRAov2sAKXLmzLnojuSbEN
         v8emmI2abcqj0YDPHA016wO5b/3++rm5ZCFZhA7knZzI2XOmVoKboNLFmWIJ85G4p4+n
         bBEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931764; x=1798536564;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rqO1gsl/FV4LX/KXb49yYuHrqfy9dI2eMEhqvw6Lndc=;
        b=eIC3u/edC6aD4IiyDgNd/Zgso6g6yGJjA6eh46m/V1OlFC+/Pbx4DRT1mdLtiLmdXO
         wTwinUCgIENoGWzyp+8neIsPma94285y8DzWdnNnKcaVcxlciokmUcmlqjQextAlfAo6
         AgP+9o7cEaUMmzGHk7qWtH2W1iEl1C8RcfxTZ613JiytrMdsKJ43BUo4GgAxOFVEyK3Z
         9f9P0bC0DNQ0neFDwbemDvxqWcSIE3QCgtC9KANcJe8ZTryFUfhArUm0o3prMmlqY2WL
         ri7UkYk36zouT/z+4hJW8CcP7yQ7sNqsp8SYegt6aHjeD7iBAW1zCjD+II0pu8ydlGl1
         dGmQ==
X-Gm-Message-State: AB4q+uEqa2LIMsJTseNnEE1GfICAVGXHehLIShL7u9VQIBmxEx6gxEwx
	Now3E4VblDUMsxrY7rXitc9GeePw3zzJW0d0rNgG9f6tb1a14ec1fIBJOguaCX8d528y2knK5Dw
	Hpqek3RZ5xfuotZnM7U6gPTfkeD8JuEDXcP3luoNOxkKXDSSsbDtEwebTHukYBYhc26TUqHoPCz
	wSf1akrGG7/DU16t0zaG1R2Q==
X-Gm-Gg: AZFdTZdverrenDMJZINf0oJJ1z8xwhns3/2JfsVX0moMtJtVcKRAnUDBKmyBIhf9LfR
	9Cn0i/qex1/8GN7Ae9x6vp15KulsLi6zgX8d7VTPs1E6W9FWOtuIRnCY0e13OyINNXyT3CtwGVR
	1L/vhezLyvd9aznWclj8x+c0z5XMXKFCzLvQ44d3vwTALsgtjii9KCew5QU8dUO/8r8DGWu0Ugx
	cb7yJrzEJalrBXMmQoMUmRgXi1p2M9VAOZvOcdyQ+dntf8MC8gyenVKWEuRP7XGW3zcUljkwgqY
	A0yXvyyVrsYKn8MmJp85lPNrSzZhnGSGF09h6RL81VE0FvZ3sYtKAhxhZ4m2/AlOODDrNiigigq
	5as4ZftndhtmM3Yddd2Wj7bwQGt2zHz9KjOnhwCcfdZmj7rzlKIUmbWt6umlSFpOXBWOzIfdKr+
	lkMglDpgNnn2z4+xU=
X-Received: by 2002:a05:7022:b156:10b0:1b7:75f6:3212 with SMTP id a92af1059eb24-1c9b26d24a6mr1261087c88.4.1797931764223;
        Tue, 22 Dec 2026 01:29:24 -0800 (PST)
X-Received: by 2002:a05:7022:b156:10b0:1b7:75f6:3212 with SMTP id a92af1059eb24-1c9b26d24a6mr1261076c88.4.1797931763660;
        Tue, 22 Dec 2026 01:29:23 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.22
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:23 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-python][PATCH 18/56] python3-python-vlc: Fix LICENSE to LGPL-2.1-or-later
Date: Tue, 22 Dec 2026 14:58:14 +0530
Message-ID: <20261222092853.1254691-18-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: MRAXrMD9DylnDTetr55uWcAToiueqRiw
X-Proofpoint-GUID: MRAXrMD9DylnDTetr55uWcAToiueqRiw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX/5aHw7sPxwv0
 8VjdIvYvOoi3pd16ctVq5uHOzxQouLzlbq8kgNggU1mtiKdersD2DhrbvNcCYrEgsyipFxnrsRM
 rcj0ATds9fw4HnHy8Upnc/ezYiAXZmJJZZCVErNZxsd2MkCWRe/+jslUFDaqVP399LZ3RU2NVPx
 tLhIhXBF/L8PeSKzcCxuOZyU5Qg75f0A/kHPNUm0LfgAcAesetRWruAyRb/l4iHNWQTpvg7BMRV
 FGVfqttZrhb0ErTxJTgJVWaTrc73YZtnUCjE5pQekUbW6ZgHrkW+3yILmfwb7hBUAHVikoZjvDs
 T4jEwKBb8fhcihA8WbMOFKgyKODUuYTovTXMF6ye+oTE2iwbopKlPlzke20uF+93iR5Nk62ULaS
 EeQeOLnMZZA+alI/VXEX1HcD/VC+rjUE21IIiyWckWDVNgq+7incpb+/mxqlFaWgwMpyWE8+pvN
 ArXlb/wCEZ+eL7MpHOg==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b2a42f5 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=NIfUrUhfAAAA:8 a=EVkeJIkU7U32T6vdNJMA:9 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXy06+c9CIA1dc
 Nmg82x5cTWNzXKM6wUtuj+zS1W8yVQNcxH2TOgyHqKXFNEv7FFf3fr40QTGkEdMv3uDUKL14IlU
 G+zAVOVQqo9IZeTYYMGLo3/TW7vWy2o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134814
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

vlc.py says LGPL version 2.1 or any later version and COPYING is the
LGPL-2.1 text.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit ad844d0f9785c5f1f9f3f9f34412d7753f1c3b8f)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../recipes-devtools/python/python3-python-vlc_3.0.21203.bb     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-python/recipes-devtools/python/python3-python-vlc_3.0.21203.bb b/meta-python/recipes-devtools/python/python3-python-vlc_3.0.21203.bb
index 44a14348b2..9373ed46f1 100644
--- a/meta-python/recipes-devtools/python/python3-python-vlc_3.0.21203.bb
+++ b/meta-python/recipes-devtools/python/python3-python-vlc_3.0.21203.bb
@@ -1,6 +1,6 @@
 SUMMARY = "This module provides ctypes-based bindings for the native libvlc API of the VLC video player."
 HOMEPAGE = "wiki.videolan.org/PythonBinding"
-LICENSE = "LGPL-2.0-only"
+LICENSE = "LGPL-2.1-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=4fbd65380cdd255951079008b364516c"
 
 SRC_URI[sha256sum] = "52d0544b276b11e58b6c0b748c3e0518f94f74b1b4cd328c83a59eacabead1ec"
-- 
2.55.0

