Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71940.1797931804440211856
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:30:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=mzQRVTV7;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=URcaF1XM;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9B8rZ1076250
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=PofJ+7fTrbi
	tzHDBZIbvLVXzOVBwEx6D5GIPBXGdtKs=; b=mzQRVTV7O2pZ3+J+trp657AXIxo
	DXrQMIrLwf+WenPCgI7HfaW/7QLP+punISsuG7Hu+uGxF3SPc7C0tQcEjlXKx2UR
	ypeuXzBTb1HIXyqeBahc1dfAVgP/F2itBm+RLdk30sRb+L6RqLQnPRtoohu+uI3q
	rBGV8LdZ/XavTaTBgxxuMC9Z2GNpgWVxxHOBs9jAaRB69L3bsmuX+k3hq7dutsoo
	ERzCoQUcX13X3NJQssm0IZZXRQblQEAncGBkmTlvFLSl5k2gVeJADAT16dQB6Yzg
	XpCgcPSNKZBt2PmTwLi+Is09ZaEIA6dL4ovAblFb4mKfsLu8fRR6q9L95rg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0uan2x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:04 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1c68ac7feddso806861c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931803; x=1798536603; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PofJ+7fTrbitzHDBZIbvLVXzOVBwEx6D5GIPBXGdtKs=;
        b=URcaF1XMP9Zw1D6Rf79aPmpM5saVqeG70PIvzDPag2IzQ5A5hvF9iIJ9o4PhZRTLs9
         MHLRXPe+MUMyyBMqTXz57qmY+TKBYSnbx1NThmQfc2rvAX5+vTjX9peGHu+gE5aTX/oI
         n93Osla2tHwWv6Xi5p8Zos69OLBDKoaS5m1R3ti6d6fynDM1Pue79Ptnp55jsD5oDkxa
         beG9M/B8ysCXRIc8v3DOKnTKo7Pg8vBFBNUeOK3j2tu+xnJApCJDXfetxd0IFXjqdfyZ
         wpcp1xceZKLv6jg4ZcpQWkIBVZeiFDysk5955yBlpE8Ag1G6Sz7N66MRKzaQqkB5PMpl
         4ZRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931803; x=1798536603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PofJ+7fTrbitzHDBZIbvLVXzOVBwEx6D5GIPBXGdtKs=;
        b=kOOmlTlAcff6fYcOsmJP9zE8+zs0W5cYpKrNwH2SHsI0VTtkZ1idh+gCsqugUly8vv
         LxjJ3PQdB4bFNxLN5Bay95vSg1OrmMo6qKbgg/cACanVVpvtgNJBhM0x0+OysF+cvXfD
         AJjotN0kY8fyPW2hXAUoiFbtgcwDjeBJclGF+TQo9WItU0MfR/bS/+LdufsPNSb97Al4
         7AqVYQrooeFRt2IJPSCgLnYrvZp0P9MwCGxex8yk0GiUMw2cyjfh9pZaZUwpH/+Ow5qQ
         QuSgTqn0NvYZOOh0Yj45p91Q/ODFPwctDFR0LR50DZCvW/GhuXr1rLKTYLX3UY4UONnf
         QCJg==
X-Gm-Message-State: AB4q+uFEjS1bKaQpQQZDBRg2CXWQz6Fz2Dr4AAddJeQEgqPNBle7xxAc
	504a+7+TZoA8XBJKQdUxIdW0Uj6D0Yx6sm/HnTqKDeFzdJeK8JDYEMlo9uLxyROvqCpb7GofMnP
	AwQfbdNjrgJazXn5+5d3hE+rxyzCZxIRFDoJlB39B+ucBVC5bCeyUzr33zTXuyFfEoHaw/Lonzp
	4UPp12B1n+kvpKGOJ/nQQnYQ==
X-Gm-Gg: AZFdTZeJc8XRPTxq0adz3V/xf6MOxyo8YMl2FVd4BViPPItmfLLEdBZAEFRl2aRlq6H
	fUjmTmZ3anIAsJljcMQZpLe0y4g7g04AtPygprbX/Qx5zCZTQvzoVqLgigL6ET3/xx9evoLD9JI
	VqM+CaXG49mJ5DswCheOp8bJlwjow/I+/wEG3dh3UaI+WV9QhCimkTihbnxUWLeMMi2zQOzoxFh
	2qTvInmX759pW8YYBJikjj1OdWwpETXFpi2/YUiNJIxWfBxwiDqSH7gxNidA47EuJCAB3oJLBvz
	qP92Yzk1S27541QmBFz25qn5cSrqFpInYXRj0MgwkBhuMsX4JGczqBuFZsVZia8A/zW7himldQ4
	G9LiSYPIBIw9/A+WxXh/+Bn+7rk0MZK8HhBN/b29FKVPFzaP029A/1mzfWOwDJT/JVOVfxlIafH
	gV96qKdiqbnn3x3F0=
X-Received: by 2002:a05:701b:465f:20b0:1b6:1a65:1e81 with SMTP id a92af1059eb24-1c9b7db1136mr1399622c88.22.1797931803284;
        Tue, 22 Dec 2026 01:30:03 -0800 (PST)
X-Received: by 2002:a05:701b:465f:20b0:1b6:1a65:1e81 with SMTP id a92af1059eb24-1c9b7db1136mr1399593c88.22.1797931802701;
        Tue, 22 Dec 2026 01:30:02 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.30.01
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:30:02 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 44/56] bcc: Add python3-pyelftools to RDEPENDS
Date: Tue, 22 Dec 2026 14:58:40 +0530
Message-ID: <20261222092853.1254691-44-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: ylqy19bXfvpUBOuUen0X8Ya5xWioZ2NN
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b2a431c cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=t7CeM3EgAAAA:8
 a=EUspDBNiAAAA:8 a=NEAV23lmAAAA:8 a=Zqpz650ZGQFs3UpnrJ8A:9
 a=vBUdepa8ALXHeOFLBtFW:22 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX42ltQncbM0ql
 ogj2BeUdTnSQmz+GMuUaFh5JLXaQCU2d76VC7apIyUmJTAGWQAwSEITDMhQo2IjtBxPlKhsNhML
 ovT3PLViyvQhCbuK4LVR9w4UyraJmmQ=
X-Proofpoint-GUID: ylqy19bXfvpUBOuUen0X8Ya5xWioZ2NN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX9gIaWWkQf5bJ
 vJrs13iPDJhIH3ZrZw4rDcEsm6rHuUCGCM5NTixlyCCk3A2AaQFI0EdJSemkEWgSB3ozr0lO44W
 /5YDAf5TNRksaYGOeGQ4K7MxS/WfK8vb6iKBNdPUzSIDB1ot8kfcfr7Sw4QG+dIW6tVKHtSaxNG
 hxYielMYFH+R3zEWUEoPgCD7deNAZb4vUucceR9sSWupkEL2QPYYcfRUkFg9ARZZeuJpdfyjPwt
 lznXL6dAaBJ6xphOokni8nK7UDATXHZ4atZnIeGJPSoMcXO55XSYxNlCs0Lben4TxTCdy3FWIs6
 yU/Jc9dNzqtZbNpoavqsQqfCHaXSzy8axitu90XRfVjzBO/hsb763DEzRUVpKMZ3T0wY8Om4neL
 6sHAUTKx3SobNzM+eV1ZwUrniKVbPLJUmkiYqLIkeM/9iOt0bjPBqzDzPJrVYhnVNZLQJ0dt0dR
 crrh4EJbWzG+ZO+hGMQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134840
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

tools/bashreadline.py imports elftools to look up the readline symbol in
the bash binary, but nothing pulls python3-pyelftools into the image, so
the tool fails at startup:

  ModuleNotFoundError: No module named 'elftools'

This also shows up as test_bashreadline failing in py_test_tools_smoke.

Assisted-by: kiro-cli
Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit fb4a41e7dc53cee4839f9e92ca4acd322797390f)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../meta-python/recipes-devtools/bcc/bcc_0.36.1.bb              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/dynamic-layers/meta-python/recipes-devtools/bcc/bcc_0.36.1.bb b/meta-oe/dynamic-layers/meta-python/recipes-devtools/bcc/bcc_0.36.1.bb
index 69f5916f94..94a3fcc7e8 100644
--- a/meta-oe/dynamic-layers/meta-python/recipes-devtools/bcc/bcc_0.36.1.bb
+++ b/meta-oe/dynamic-layers/meta-python/recipes-devtools/bcc/bcc_0.36.1.bb
@@ -16,7 +16,7 @@ DEPENDS += "bison-native \
             xz \
             "
 
-RDEPENDS:${PN} += "bash python3 python3-core python3-setuptools xz"
+RDEPENDS:${PN} += "bash python3 python3-core python3-pyelftools python3-setuptools xz"
 RDEPENDS:${PN}-ptest = "kernel-devsrc packagegroup-core-buildessential cmake bash python3 python3-netaddr python3-pyroute2"
 
 SRC_URI = "gitsm://github.com/iovisor/bcc;branch=master;protocol=https;lfs=0;tag=v${PV} \
-- 
2.55.0

