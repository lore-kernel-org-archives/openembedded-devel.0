Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5381.1798782753459181503
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 21:52:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=G/jMwDps;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=c97E8Puo;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: viswanath.kraleti@oss.qualcomm.com)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 70137xUO2845166
	for <openembedded-devel@lists.openembedded.org>; Fri, 1 Jan 2027 05:52:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=mDXV2mMmzq3BbUq4VP5hOfPQHHOZ9axVwqQ
	NpeWDJ/E=; b=G/jMwDpsrOaMsj3rkSgUoO6BTXRmrzRmUP7n7Ez9bHNvsgQd+zx
	DJwbNoyY2C19rTlrR54U8HOxk1mfxFzfzsOZXJx7drG5EjDJidFD9rSXic1qO89E
	qPr314p0zKkAVWrVALH22E6IhzH7S3qKSUuukoO+zPQKNhmXYVCJNgayvHr2UtYt
	OI+E+D0tD0JX0YRf2j38bATQu4nIEQyBFTJowwiGUUmkzp4516TtgUBvAtu3dH5G
	sTSiWNEzN3d+inEwKg50+6vglSQLKJiylycBq+AuvUeIdsjbM2cx0T9lBE06M0DC
	P92xl78gtMY0TaPhfrGDyzjld7VJDy3fTlQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw9bxbmkc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 05:52:32 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce4049e7ab8so7982119a12.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 21:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798782750; x=1799387550; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mDXV2mMmzq3BbUq4VP5hOfPQHHOZ9axVwqQNpeWDJ/E=;
        b=c97E8PuoDHq9oJ8WTxBRZPfJoImFzIqefXsg3J5wqTVn08ScRk91sTqhs7h3pND379
         bllneeso4eRGF/LFzpqg+1VtcuNL4BvO25fhc87nI9v9zzKnLr0Vtg2U65NG/9phBL3y
         QuPCRRoSII3PsIunLm9Ni7PV67KXO8ScW4i6EZ6LD+Fdsno3ZbCycbqZP1y8LMuyPZ6o
         lC0HXKDN9JtTwXoEyVZMmhAlXoyStcPputr+fPn+/cepRl4b9N9DUn94L6cZR6OThj6K
         Lh+BmEo+CUUwoNDr8c4XXnJRsHh5gyqohX/2ts2eA2Djq/rXvyapVde2j0xr/lK4LeYX
         JbvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798782750; x=1799387550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mDXV2mMmzq3BbUq4VP5hOfPQHHOZ9axVwqQNpeWDJ/E=;
        b=AiNJbSNqSUP2oB7appd9AAk7cUAOzD6E3RESU6dmolE/zOwz+wIDAQbUOPr8hfTlAS
         awpDaFQSIHyDeaYEVlRyNegpWScXFuRa7ZMpN/2NQ0DTyHlu8a586mddYDh1rQhkp1TD
         00MqPq5sBOZRo4ghNsj+LQOd8SRGd7pBIMWQ7y1RRgLSeEIBpm27OgOVN/Xdwqm5Mrps
         LjATrusJ/liZpzIUEKqVarS6lRUmVArbF01xsl9emsqr97OG6ivg8xxQG8niKdnrIsta
         ElHGh/GibfcAWsprRKL26Yd//WesKYt5nv+0mmfqEVfxAKMp6gIxCJhAGAUKP8EB4XsY
         OTFw==
X-Gm-Message-State: AB4q+uFbdVp1cH6FGp0cJTdURER9Bm3slJ+tOJ4co2ZvxEtaJvAH43Nr
	BnSKFDie/MmQguFm2As7S1yUXumoVkeY1kj4IKvro2hbYgUPpyufnr1wabRAhuxihtIp9jy9Z1c
	1//ejYHXQFn8l1DqA0nbeEqa8XUK780BNS4dEm2tW5vB9SJBB4vQseWQPlCGbJ7myhdloS5oseo
	HEl0SjhLkTIuReYwJl
X-Gm-Gg: AZFdTZcipiFNf7KQzeCaVxC0bIA57yQbRihCfWGzYslNWelPuOse3PGJL8h6qfm7U1v
	QE8ZaR8/MA4REUH9cbtPJOOMb/rtz8eG0JprHAVN9PH3b0rl8mR6II6wYwrO8SYN0ne7NndqORm
	Tn8lK/9+adwCDYKeP6eLtHfPqqyWPZ2jm+64ANkVmhAdhOJEIRAESMZBhg7Gc99Wvad1eV5Ecy6
	wZJSZMEQxuC0F8dava9kYOUYVeQNLZDtwgmi01G+YE4El6Nid2fR4y/ZPa+l+u84s7p+6skOX5J
	nIDzdrSntEta6wfcdSWg7QIgFmLnOijHNWW8UBAU+SBheINilPiL7ZPWCrHZtp+HUz1+7X45e8B
	Q2VaSMDL4lMrfz6mgflibcx3HLwJK6x2AoLo1DlpPpR+X0X0yjSvGFLMCow7ndSuR6FzW2fBZFd
	heVMXcRViP3wq46lVG2ErMHHxHTzF3LhKR39CD+twAvYmMS/etSY7urw==
X-Received: by 2002:a05:6a21:3b8d:b0:42f:fc38:2b49 with SMTP id adf61e73a8af0-430daddbceemr30111059637.1.1798782750021;
        Thu, 31 Dec 2026 21:52:30 -0800 (PST)
X-Received: by 2002:a05:6a21:3b8d:b0:42f:fc38:2b49 with SMTP id adf61e73a8af0-430daddbceemr30111046637.1.1798782749457;
        Thu, 31 Dec 2026 21:52:29 -0800 (PST)
Received: from hyd-e160-a52-10.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4d735c5bcsm1100743a12.29.2026.12.31.21.52.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:52:29 -0800 (PST)
From: Viswanath Kraleti <viswanath.kraleti@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>, Bruce Ashfield <bruce.ashfield@gmail.com>,
        Viswanath Kraleti <viswanath.kraleti@oss.qualcomm.com>
Subject: [PATCH] kernel.bbclass: accept ~rc in PV for release candidates
Date: Fri,  1 Jan 2027 11:22:01 +0530
Message-ID: <20270101055202.2670431-1-viswanath.kraleti@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: lUtk9U7wa_yKvnhrksdQVH7IoHWvCFV9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDAyMyBTYWx0ZWRfX8iIPB5Rl2EUP
 DAFaswxqwgBS6AcNXFvG5St5OKpKzdqZ4Tg51Pd06QbvuCjEwwD8qWixkJU7Bb3QfIX3tMMTLhE
 g8uGfsNpdOSaiOQRw0IWZ8Y0+0haw5bKimqJLFQxvBXzyzO9BBfg68dH+5/BRFSNwccBCh5s53l
 fkK2MGldKpTgtLrzNGSbe5khOP+KACNGgbNzYbqS6SWt4KtPIWSeEoGABR6gq8yi+eutKakdXHQ
 kry8eSfNNUAu6See4E0HD0UabXQXEBDpj4+Ss6BRZLuuzI5ioupmF+1nz+z7MROvdpLWYnYGVQS
 1NBt5Xm5FKFIScxDyJVVm69A7a0VB+hGlVsv0sW8jSQ81YTAsTAsUwy6iXSFaPBM+4lBB3NSb8K
 oygk+z/3lBBPON4hBrKLXlBjiV41FNCiOxtlaWhZGEh1MVonhm3hQMueq5pWeaAM9sDFr5czimh
 2t+LY64ogo7/gqA+FCw==
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDAyMyBTYWx0ZWRfX6+cu0C2e6HXU
 CmpPBQ0T82yl8mWPiKkRQyrvsi9H7oNvFb5+R2dz4IQiOlodYb1TTLws98okR6K4mgIDSqCm8ea
 sK7rK/OuzmkW1F64F28Ly3Z6JdINSmE=
X-Proofpoint-ORIG-GUID: lUtk9U7wa_yKvnhrksdQVH7IoHWvCFV9
X-Authority-Analysis: v=2.4 cv=e9qT2qp/ c=1 sm=1 tr=0 ts=6b373f20 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=g4xWmOgs_2LpSWhlapUA:9 a=3WC7DwWrALyhR5TkjVHa:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 clxscore=1011 malwarescore=0
 lowpriorityscore=0 impostorscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701010023
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 05:52:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135248
Content-Type: text/plain; charset="utf-8"

do_kernel_version_sanity_check requires PV to contain the version from
the kernel Makefile, including EXTRAVERSION. For a release candidate
that is e.g. "7.4-rc6", but bitbake orders "7.4-rc6" after "7.4", so
moving from the last release candidate to the release looks like a
downgrade to buildhistory and package feeds.

Recipes can use "7.4~rc6" instead, which sorts before "7.4", but then
the check fails and they have to set KERNEL_VERSION_SANITY_SKIP. Accept
"~rc" in PV wherever EXTRAVERSION starts with "-rc", so the check keeps
working for them.

Signed-off-by: Viswanath Kraleti <viswanath.kraleti@oss.qualcomm.com>
---
 meta/classes-recipe/kernel.bbclass | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta/classes-recipe/kernel.bbclass b/meta/classes-recipe/kernel.bbclass
index 28a595a973..b15e6b0dde 100644
--- a/meta/classes-recipe/kernel.bbclass
+++ b/meta/classes-recipe/kernel.bbclass
@@ -511,7 +511,8 @@ do_kernel_version_sanity_check() {
 		fi
 	fi
 	vers="${vers}${EXTRAVERSION}"
-	reg="${reg}${EXTRAVERSION}"
+	# Accept "~rcN" in PV for "-rcN", as "~" sorts release candidates first
+	reg="${reg}$(echo "${EXTRAVERSION}" | sed 's/^-rc/[-~]rc/')"
 
 	if [ -z `echo ${PV} | grep -E "${reg}"` ]; then
 		bbfatal "Package Version (${PV}) does not match of kernel being built (${vers}). Please update the PV variable to match the kernel source or set KERNEL_VERSION_SANITY_SKIP = True in your recipe."
