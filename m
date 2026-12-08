Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7208.1796713161210978163
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 22:59:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=WjnKP/CV;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=Hp4cU5qn;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B864uO53223334
	for <openembedded-devel@lists.openembedded.org>; Tue, 8 Dec 2026 06:59:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=jKrlCKEGrB3Z5VTvIY0EfL5S0Ui+bsiH/Lv
	1jmUTbeM=; b=WjnKP/CVTuy+0hWLn5mUfBhC4CnM96xfq89A+jkDhNLw4t7g7pt
	bS0wJ2Z8C3q0HStLEMsUAc2mEvi7XJYwZnOD3NC0eQJtH+MpjrjIPj01wLUY/X5G
	zYlIUL4IWctyByNEwX0KUbm0g+C/u7Syh6b/hxtCRG44JMjdO9lcKvd3LP+5pUO5
	59eWwcGLzZe3eDX+AkBEqa0iWt/wKE7LL+ZaRfM3J5lcjodfo7gr5hWCjMuuXWJO
	2KSer/3TrfdKfR/UM8R81qGH8cUy1CkTq7kO0SrFg6L77DJo8JS2U++uc2S9BivQ
	qAqATs/i99tNO/7n863tZu27WNNtYPiVm+A==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsmpxf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:59:20 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a65fca25so6841534eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 22:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796713160; x=1797317960; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jKrlCKEGrB3Z5VTvIY0EfL5S0Ui+bsiH/Lv1jmUTbeM=;
        b=Hp4cU5qnl1h9bUS4f2YWlHJzxHN5yWr5BFFlSactj8D3OsLHRWJBhIrDCUvXYRbiUg
         hmEZpNaQ0d5g60O9A7UKN6SOsYnvuPfVQbLPuj16r5sd6aWf+fjpJnp9FmpUSlAIG8pV
         zFIbog5XxsnmsgGxlT1vb0M1aD9IiqgwOaP6ztKWyU5G+L5XCOd427NE9JtVf9rrOicX
         Sslo899ysJvZGbl+crNG2Wyy0hp+HgLWQFZysu5WYyCu3p8SSq8y5z9BH80/qke5dxgb
         FsYE9utV/e71whr3MegilXEnW+sBaxC2OnFEFJ6ahUe48QOL1ADb/iybok9aS/TBW6Qu
         eLhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713160; x=1797317960;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jKrlCKEGrB3Z5VTvIY0EfL5S0Ui+bsiH/Lv1jmUTbeM=;
        b=A7QzR58/JjhQ5dufA3C9go7/XYN6QP+V+X0j/lT9TqnKAobB7BmZwvRht79r3uXArp
         rcPKG3fx3paYANi4gnbdtQnwRvxAfdFquUiiomNfokSQ+W1nH/k4JpRSe675psjYG9RI
         r1wayYWenhsPOn+EZAuVSQuPEvbVffsKIbm16hATNfwy+eLaLU29lQfOONmCrjPsuNlt
         aceFPsbZeX/zFIAt3dmoJQSrlqPt0GFfBqghengA3ibnXGaWvTKPnPygKj368GSJ73fk
         hleFv8nzK5r53YG77l6LwO/9AhcDja8oNeR7mLh8R7nWYU6s5ObVqTLpzOOUGQVMgMaw
         UbRQ==
X-Gm-Message-State: APuU4Z/e05WrRYtqfHMAd6mAU6/80zuDWzF5vSX0HkksS7E5Ys+wYUY1
	/2ufJ/o0VUu+/iY7ijotow8D4x+n+Qlqp0zs5T0sT047l8LW5UKJi4fMAtxFpO905mJWuiSKIei
	pAkoyTRj0rKb6YGLAUJI4ZuL6jbCWTl7t5TQoYYhH+3vRiYmGLyfICENEXJaE0ga2P6T5wthQ9L
	rgaZjOwit0X2fqBMJqb4H4fA==
X-Gm-Gg: AZFdTZfYsJ6w7RVhy2kdLPbAkHsa8Mny5WVVu6etrSXcLPDmRDb5Ak8zXGfZ1Pty/Yo
	8s4YNBKhYjsNSDMGzP748cwuQdk4p4/IrcvruuBO6Zi/hUCcxVWecLNVeqvg9VFfdxANKlkYEOV
	WXzXv/WQHiIf/ldOWa5Hakh2f4ZtwNTKLaZ/TH6NpwP6Mbgb/D4MNJEoII+D9NfR0JIPrSNn0oX
	EVZnn8yXM6kv/Q+IOb2ictt5FqLI/AALlkJvvoipD5C7O6u706byHH24jAhMMb/S1nQABztFM/Z
	GzyYxyCeyy5xVSuJ9HpDxS8kY6VFr+0PVo7AzudWBTBlZg1cf4JLIDbaxxaP+BhY9GnfYW0mYeC
	f3S//cStkHKNdaQJni4KG51J2rkshZ9A2Q/y/V2Ntb7nI51nLS+1jhBHolnJ44PiP0KrvOXrCnp
	vdB4zs
X-Received: by 2002:a05:701b:2509:b0:1b5:aa3f:5ed6 with SMTP id a92af1059eb24-1b5d70e16d7mr13175630c88.18.1796713159912;
        Mon, 07 Dec 2026 22:59:19 -0800 (PST)
X-Received: by 2002:a05:701b:2509:b0:1b5:aa3f:5ed6 with SMTP id a92af1059eb24-1b5d70e16d7mr13175614c88.18.1796713159251;
        Mon, 07 Dec 2026 22:59:19 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm42483998c88.6.2026.12.07.22.59.18
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:59:18 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [oe][scarthgap][meta-networking][PATCH 1/9] mbedtls: upgrade 3.6.6 -> 3.6.7
Date: Tue,  8 Dec 2026 12:29:04 +0530
Message-ID: <20261208065913.3464820-1-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX5S6QB7R4Ce+K
 2AwcZWVs4eikxt0Y6HB2SD4ORQyQkhTHwYJQRYLYkNJpXasYGUiWbsdGYnETXee2jebARMU/Rqo
 WfbjDpG4P0VxyUMjTkUGjeop1rkTunI=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b17aac8 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=cxqtKC-Sn3MA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=NEAV23lmAAAA:8 a=PsJg-IlK3o-RfNxA5rsA:9
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: kNXcUFlZ8nOPC7W9PsG5NlwY4HbMqV1e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfXysmW7HMCfL7B
 3c5i9PPQr3q2Ib8WDQq1rfhks01YaeaXD41/2/1Lc329dNZ3V82r0HlgooO+1/2ESL940oRTrKA
 eRVzzUqLzO/+zOZuJqGE0ypyB+8ZufhdDUmCDTUh9jh5Vak5Yvd8JhhlKG5OSoNFTNHtKgAvO5i
 DEAio4JGTUdJzK+3m1UW61eyDeOBelwN3ujra+PFe3NJaV7HeFkohq0e1ApGf4ZDkGPTRkIRrE7
 lMciPLnj1MckRhaBWASqrQjOuo9A2WR9LGgAR9seHNJDcYNOU3rnDbZJUedVd3obmS61JjCrh+b
 RG/vIL7xmcPnfcVCx5oE/I/FvSPw5TwZE5QCiWN8d0+NlrCQgkWzgkT3k1ueArfdgn+kATmkRzD
 6068SCu7ERljI4TzSWukCFdR2GZ9xR08tQ7wSrrV+tn8NKGXMyu5/3onxKKr+olVYwaG895cWNP
 6u/PbXFnz/pM3lOMkRA==
X-Proofpoint-GUID: kNXcUFlZ8nOPC7W9PsG5NlwY4HbMqV1e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080025
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:59:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134212
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 4effdf5c136c5c1821da1152ef88cbcdf1e5a819)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../mbedtls/{mbedtls_3.6.6.bb => mbedtls_3.6.7.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/mbedtls/{mbedtls_3.6.6.bb => mbedtls_3.6.7.bb} (98%)

diff --git a/meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.6.bb b/meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.7.bb
similarity index 98%
rename from meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.6.bb
rename to meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.7.bb
index 67f522f415..d55e2ed488 100644
--- a/meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.6.bb
+++ b/meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.7.bb
@@ -27,7 +27,7 @@ SRC_URI = "gitsm://github.com/Mbed-TLS/mbedtls.git;protocol=https;branch=mbedtls
            file://run-ptest \
            "
 
-SRCREV = "0bebf8b8c7f07abe3571ded48a11aa907a1ffb20"
+SRCREV = "068ff080b369adfac81509f9b57b2afabaf82dc5"
 
 UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
-- 
2.55.0

