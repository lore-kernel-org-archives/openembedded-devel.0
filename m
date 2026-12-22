Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71942.1797931808553092128
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:30:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=ggMNPoGL;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=cJaOiaxa;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BKhl3259980
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=xXAGcfno6hV
	acfkTQVUdTrj6zLybW/zMfOxOsqyg6MI=; b=ggMNPoGLhiz7TeVKijpTCRzBJpo
	aGPB2MXm7quvk1NJAGSB0vQ4oSq0DlROnRGgXMn2Ps18rIe0OW5QzTEt8U3mWK5b
	v0cx4MfGETXi3pbS47kxl9qLZKV1KjE4n2nk+vJOOba8VGgFqSLRjQJZ5cbciQ40
	Xrj/09oxzqDElLVXQZz41EB4Xw7Wz+XdZZ84nTv3owjwYpyWXkjjdlB0fCXoWZzU
	jqE5EMCoaJ+Ep0+F7Z8hRheKqIzgTPKAeoixgdRwLeRjkNJaEk3b2evW5UTNPaj3
	mcR8uLT9YDy5F4+UzfIfUszARO+trsl53XCRHIXDLJ/GVYXff644hQJpweQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbuga54p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:08 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1c68ac7feddso806995c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931807; x=1798536607; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xXAGcfno6hVacfkTQVUdTrj6zLybW/zMfOxOsqyg6MI=;
        b=cJaOiaxabyFx1GwmR62tlyenfBtBjTgDfNhzS9dDwsRoJW3Ze8hKhkv0xwQgxhqCX3
         WxrZNbGqLB8HT0M3R/LORR/IK2kbty9vn9QsIQPN1vCDCN7kGfiWJ4GXx76BlEQy5HfV
         hPoKEko2hYm39Yg45YQf2mS2ym734QKVXGPDfJVnAclRXWHVYhbsMh0bseP0K/MdbL23
         ScS7MF8sxHNNpweeP2t5DmJBNjs4zG9uzbLBSEIYOdlQ3cz8xhm+5RByUQ7V8546Y5Mn
         u7waipborH7e2D2+pmMJnYYIL/S4dNDUmWRDD//vN8Oek/D7cmhcFDGLWqcUXkbX0jJn
         RTAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931807; x=1798536607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xXAGcfno6hVacfkTQVUdTrj6zLybW/zMfOxOsqyg6MI=;
        b=I1P8zXwUhmA2nUvl+H28Roie4DOhZsqKNqxxfPBFINkDyyqKjutRCmP9ieIVmIM3W6
         hDeJ8RHnEjSXrxW4dVr77lO7BzeLezKi8/hxPAsIXlvMJ4/iNr/7GfAqkyQJwaGHrns9
         WC0cCRLWveZNm9z6KJAE3rXqwZWD6y0HyIslRaF78sDvDtotAmre9w7Zd7WuRvOT9Q0n
         IAciZHcQCr3wdqO+ULUnC28Lncoj84/t7eBg91Jpd7HEBEjaZTtblU7lX08llsd9CGGB
         azByDBTZQAERTIVECF5GFHk1NnGHZW1y15YmqIqfrCempMwj/x0M8gyLTKmKgbfuDATQ
         gjeg==
X-Gm-Message-State: AB4q+uHiL8VYivSJ48zSsrNnWWT3aTUiGIXyb4ogGMj6ne+G9oPcKmwx
	e8d2tVMIYlUDAl5gXW04P4ZdOK3dShtSN7BkUrIpJtk1KDkJbLb5y0nhwWjf0BVlAHgHBaAiEEz
	e0kOOGH7y05U/1rFEc5eEpm01tkatykPwT4bed/9/7Ph5YpTEjOh2c/slMeQfS15e/qex2GLlzT
	DHv6kFoBXBNeisphRCAa0u4w==
X-Gm-Gg: AZFdTZcM3s3N8tXkwuOVTYOfadDy6w3hFgn6Yfl9CflcJ0b0jZmcyF1GFGM+RukXQ/9
	IEBpTPfObb5EyV//eJGwPbc8qzR71/Q0Wy9J+nsUGZyip+xIlfl0PizBg/AKNdKyRZgfpe7aUmf
	rYj/hx6t7wdQYFRxS726IKHgHRtOxfgG6I6HEuJtGYPPWsPU97qUCAgVDNRFDerYTtRwvQ/jY1t
	7VohZXYcOOnmhUaPPmYBYMo1Py4GtvJt8qPlw7/ey+yOoNEsz8PtWltZfRLVjcVCyDh8171PSQ3
	cRv8v0vMUY1mPfNEJr7ya/mamEm2BSMctDqjLr+qwEJAFNdZmvOY5fQZ1E5SWcuQCg7zly7h46f
	fMGIT3O1CX3hUoW9ZX9cmN+JRnEpDl0rGl7ci4BLhNjk8NKI3bnhitMfoaHhoFqR1s4kJUWjJav
	b8Kxdp4MpqByxXlnY=
X-Received: by 2002:a05:7022:b185:10b0:1c4:52cd:f66e with SMTP id a92af1059eb24-1c9b669b75dmr1354226c88.10.1797931807505;
        Tue, 22 Dec 2026 01:30:07 -0800 (PST)
X-Received: by 2002:a05:7022:b185:10b0:1c4:52cd:f66e with SMTP id a92af1059eb24-1c9b669b75dmr1354205c88.10.1797931806927;
        Tue, 22 Dec 2026 01:30:06 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.30.05
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:30:06 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-python][PATCH 47/56] python3-pid: Upgrade 3.0.4 -> 3.0.5
Date: Tue, 22 Dec 2026 14:58:43 +0530
Message-ID: <20261222092853.1254691-47-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Iy4sCwYtkbWVnAmCQPc5If4D7fm9ofNf
X-Proofpoint-ORIG-GUID: Iy4sCwYtkbWVnAmCQPc5If4D7fm9ofNf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXxRrGLGvwlrGB
 v2hCNt9XfDeFlU9/dw/QbhTnf+vHLgv5k1QgL8YyIAtE4eSz+DtQsoT+lGabytr63BFeMa5nxSW
 nr/3ZcQSC8lDWqFJXCxENI29tDuTTKc=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2a4320 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=NEAV23lmAAAA:8
 a=EUspDBNiAAAA:8 a=HAE-ZXjKNkW6CBwjm8UA:9 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX+efCyBHqnIYV
 tjNnZqMkcWa4+cQ2SFAJrhTZR+LyRnwnM88AXhoNYHsonSFGzBpOGTVqlrs6oyj4p4M/Fr4uW4z
 Iw/QK/PW+GEnPN1jHk95HKyJm5VYv0M0ePfsZdzklfJ3Yz5XnZkYh5ebqI+quaZovPu9XuT4H1A
 GlF0WnqtyCzwbv6CdddHDkWqhFbutdaaItxsU9Bzqa+oTqE+iWQZiE244yfcl3lnm/cCJa2DH4p
 PRQM4veU6j/nJghsfX/wtylYaimhoc9dc8aiQBHhhadSLp7nL9eRhvENH6UPCnd5x8702nNwKvg
 drQiLdr3qmYkIg5OW5EUz+XIMUWXEeLHF0J2jRst2NN5VQwgRwYeMt2TMtTscmar1yFayfIcb5l
 Aug31/2By3hWbelHuq1RwnQMu+c5s+LdNXDQWUl1Tbs/2UaZAZJk2b8udIWu/j/M5onu7jczeOp
 tHIVKW+j5okDkQn3pxA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134842
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

- pid file handling no longer follows symlinks, enforces permissions and
  validates the file (CWE-59, CWE-377, CWE-732)

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 99fe2a37dd7e14f3d3156d38d34da950c0caf9b5)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../python/{python3-pid_3.0.4.bb => python3-pid_3.0.5.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pid_3.0.4.bb => python3-pid_3.0.5.bb} (79%)

diff --git a/meta-python/recipes-devtools/python/python3-pid_3.0.4.bb b/meta-python/recipes-devtools/python/python3-pid_3.0.5.bb
similarity index 79%
rename from meta-python/recipes-devtools/python/python3-pid_3.0.4.bb
rename to meta-python/recipes-devtools/python/python3-pid_3.0.5.bb
index 55667ac81c..be5b8be7f0 100644
--- a/meta-python/recipes-devtools/python/python3-pid_3.0.4.bb
+++ b/meta-python/recipes-devtools/python/python3-pid_3.0.5.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/trbs/pid/"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=83d53cbd3105063f20305bc313464e29"
 
-SRC_URI[sha256sum] = "0e33670e83f6a33ebb0822e43a609c3247178d4a375ff50a4689e266d853eb66"
+SRC_URI[sha256sum] = "b9493cb927de1bd67217b73b72bcf7b811abb2e819f216020d67c1dd391d5356"
 
 inherit pypi setuptools3
 
-- 
2.55.0

