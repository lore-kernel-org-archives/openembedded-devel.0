Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71274.1797931765113514594
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Xry2DT9M;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=KCjBRRLL;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BFRX2023111
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=CwWhXd9Mv3r
	59I1Opz9S7plz1NQcGSp/XRH5wwGPTCQ=; b=Xry2DT9MW3IU3F6yYJkpHm1T7XR
	j4lJVyhCFKb0H8J/ZFO5nkGclnR49w6MWaj2sQV3KEbAmc2g6WXEyYbtAAMpB9cj
	+jGqUCIPdjls/lqvZqKmnBHfvf3b0sRhVPCmNFO9FBX53DKwVHglrkz/vkSbbOsw
	gRD3X6O1Zcni8rTbxfZQJPVvp9A+YDj0Bgui5QkpNwZENcJQyJCc6t96DacTc3Sk
	JhlWxmrWi1hICAhwOfX6MkfW9PZQEGFJIh7bR7jOgHAaqdRKAgkkTUYrlOz3T495
	E8mI8LQ2RujSVSopI9YFpiUz13NXiDhYGSUhGnE1fZk4PUYlx0Nhx0ds3RQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvat578-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:23 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5fdc87860so777460c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931763; x=1798536563; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CwWhXd9Mv3r59I1Opz9S7plz1NQcGSp/XRH5wwGPTCQ=;
        b=KCjBRRLLRMiqEGQ7aw4mr2x7UVyCFyvGG8W7h3QXTazUY0xaWcL/mvrEaMRoGtmeR4
         /XaqA+sk8idslUbXMSmyFk9TdlxkhQxAjCVzYZJ2KhmuEPQ5cw4iF0QyG3I2cpEJMovQ
         lLe6ZRcBrkFvvsW08vWxf2wTUmkHibfhJOXj30WH/3nLc3RJL/nElsaE/ynB5QWfzZiO
         Zv2x593xW9ecACjXbKWQM+FZ+TGn2ceMRR1T/TYUN2oFGKxg8x9Kar7NkqyYHAvFNuLN
         op7zpg311yACsuy3Hg0lgzNfFX70dcfcNSj5YWzDP67com6TxsM6X22raC4WjTTABAhL
         WH6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931763; x=1798536563;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CwWhXd9Mv3r59I1Opz9S7plz1NQcGSp/XRH5wwGPTCQ=;
        b=rxpn8XavGq397sempDxN8qbZum2HwUP+y0YstB6NjSgllu7EYY7tdaCO4kfkft6WR+
         l9hbsAQIx/gpjVDSjxhxtc7JZchmJJDyk/ik3W1bfMZG9Ojf3h8xsIcxM5UTJ1ri395j
         bpQV9rCVc2wbIMKhcWdRRRzHxvtOB/sy1PXYzew0hxGOge7qntwxOahYVJnEW0OZ+Y7S
         tosOSS8MWBlCw/7GLZrIrpC/cOCSfiNUcRd/rRy7Fk1JnMeaqYQGw70ZCv2JTZ/33CwU
         ImQ9nb+WARAvmjAg6J5APfYx23CZLMvH1smPoffSl02MmVVjY2H7Mg6TlsawtOa36t72
         +rww==
X-Gm-Message-State: AB4q+uElP3TINhNya20/T0/Q/3mlvyDNXR9mQtN+IctdHzMHI/TijhuQ
	Ml9yu8VBcDBEPBDvaEhq/xOnVGvMYBMmQfj1ohTid6fd2AJOFw3T3CVcq63ErOCcWxHIiK0TrOy
	0vu8r6mamWLrpgDxKYEC0yo4BdxFWt55nmuIQBhcwOQztv41shU1hrGGCJ6vdc5I5Dand2ZGIgw
	5uKjJ+bGbJHXKRrxvLgfVAgQ==
X-Gm-Gg: AZFdTZcdGWDmUD9GtjQQE3EDW+zTYTxKs/X5aiS4i+lCmPsXkFtW2XA41ExqmdOrmb3
	ymd9Hj0YsuAXoNRrgNSMuIWzZihajRIZeqkpZxGTrWcjXdHAHVkPLlK+bosNwZ1e2p7VdG98szr
	cTsxPkGF6Qr9xJp7b5uAGY14BnDX9t8VEj/vgGt0cgGK7OlfJNItIAocgFr/R5mbxRz3UdMOalK
	inL2OB6JnQou8uwWQN6D81ffcyCOjXXeMc7p481clIQc6B036IMhsyzJg5xe7K0c8mF7/e6bZjS
	Ib+MCwpEWyGbRAa6CnWtW2RlXoPQ1rh7eT1PAY21BVtD6wHcHCz/j8uIRyr+PeaJ/c3GXG0/gvC
	/pzEQfKP8nFjOHRlTwHwSO0+wd3vRKl+E/rQdcVUT8wdW20/l4a/AwLCdu9P2loMhFa/w2G+xh4
	Lu1AKYMiqFFTLKOes=
X-Received: by 2002:a05:701b:4186:10b0:1bc:64fe:a247 with SMTP id a92af1059eb24-1c9b731bd69mr1344715c88.25.1797931762842;
        Tue, 22 Dec 2026 01:29:22 -0800 (PST)
X-Received: by 2002:a05:701b:4186:10b0:1bc:64fe:a247 with SMTP id a92af1059eb24-1c9b731bd69mr1344696c88.25.1797931762247;
        Tue, 22 Dec 2026 01:29:22 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.21
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:22 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-python][PATCH 17/56] python3-pylint: Fix LICENSE to GPL-2.0-or-later
Date: Tue, 22 Dec 2026 14:58:13 +0530
Message-ID: <20261222092853.1254691-17-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a42f4 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=XHfBerL2AAAA:8
 a=EUspDBNiAAAA:8 a=rqatcYsyWnrk6xqdoDcA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
 a=qb9JOAHM4hE5jB-puYrx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXwJIPG+MVq2QL
 iV9AfL3u50kzq3D7um8sl+v2I8dyHwwBSAqyLgz5vPiGakozD3rVdb0Nf8SLVxa1M5cMOJw5DjE
 jjs3Rt15S9bMnMSggHcy1Nv7mmUvhxUs1u7qZoDkzxgtooPqR0plQN291PR9OjQIitxoEv4tpgD
 Ajvij6VOsIUB3/KoECKQqZtxFDXIy8Wy8wAIA1uRoUUtzQElCgdixSGqb6cQJXTK183kJhLbfpG
 uRxvhq39qOPVKseKxXQ9A+GBa7YwwgPo/LRzy4vU0c30UVLVYwI6FwleCYLJx8iopQeIfGUkYmW
 1YxWlO2logDkvFcJBC8eQ+0hp0dzbSU0Ms8qB36boiTLXoOHKRCsXWscJFz8pzFQRkNjMb3mkhq
 1dEZwgY4n68iSz8PDGTAXk4mQZ7SD3SHd8S3jjFG0E1dBRxAOcI4HUlyVBFKaf3vUyejLkHH6xi
 k3zIt2AMIaxuAW7fWug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX8nL2cZsgSK8w
 gOkSWlp2rp1xjJLZikXIVSnn5Zws22O62sOHFrJIoUY881NmkPSbKLvECRUJHO07HCeNpHN+jZt
 z3fYtyRxPPREF9eS2n24OAciT/OjOlE=
X-Proofpoint-GUID: 1BWbkRy2_hw0_MZPmv0BchuDAfRYlbMZ
X-Proofpoint-ORIG-GUID: 1BWbkRy2_hw0_MZPmv0BchuDAfRYlbMZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134813
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

pyproject.toml declares GPL-2.0-or-later.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit c9db849074cdd57d9627720eca2ec6a2012852ea)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-python/recipes-devtools/python/python3-pylint_4.0.5.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-python/recipes-devtools/python/python3-pylint_4.0.5.bb b/meta-python/recipes-devtools/python/python3-pylint_4.0.5.bb
index 15d8c14806..ff2f7f745d 100644
--- a/meta-python/recipes-devtools/python/python3-pylint_4.0.5.bb
+++ b/meta-python/recipes-devtools/python/python3-pylint_4.0.5.bb
@@ -1,6 +1,6 @@
 SUMMARY = "Pylint is a Python source code analyzer"
 HOMEPAGE = "https://www.pylint.org/"
-LICENSE = "GPL-2.0-only"
+LICENSE = "GPL-2.0-or-later"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=c107cf754550e65755c42985a5d4e9c9"
 
 SRCREV = "88e1ab7545a4af4aea15c305a154c164a95ab842"
-- 
2.55.0

