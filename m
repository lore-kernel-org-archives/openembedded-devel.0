Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5880.1796107505329117652
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:45:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=ZcLRm6x6;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=Rg4tdG0s;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12KpTQ644287
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:45:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=DOIl6I02mZL
	aWdaLg+fEuld70ArDptvti9lWPfM1/Ng=; b=ZcLRm6x6RLGpWZScvIVbTFNznEE
	UOewGh1b6ta7XKaTqBP4Ng8SQD1imkvDZY3jUiPBOmpC3EBjrmLKDu7tzPNjna0I
	WCO8x/NpUdZBouAdAF2kGatQFPOFKUPd+oA6fhzBn+CZGHs5gzDJEdINROVYqXNf
	N3qDaqL6EviEwQTtplHFQSAFt35LsAho2Co3UKa+yN6shLcW5rps61MC713xLrfx
	Hke0hq+maJeb6roLbYZsEDiVx3Ne/ST7m3l4Jvba+QoHeFoRe8RFs6n7gQIWEK7H
	6rW2jTBsVdHPylNxQtNo3lFKoSrf9qZqv7qILO5Xk8mz7OjKG652ZqWXjow==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98udc1ys-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:04 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-375bac6bd21so10864403eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:45:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107504; x=1796712304; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DOIl6I02mZLaWdaLg+fEuld70ArDptvti9lWPfM1/Ng=;
        b=Rg4tdG0sPAMn3gqtyJ1/6cVhCXolYozPh0qp0SqkiwwkQUYKn67wI6Pj3sY+0X/87e
         j41Yo4xUDxSv3HE5c6kGGfFT1MuR/yethFzZ1n0DSbzsnykvkpuCrEDSOVxN9qkM5QF5
         Ixnzma78lZYHqXflTNKMZOxm5WCPm8oiVJEWo1TnTxAcssBbzW4ePPj2wZEJc2cdstUj
         exYax80EFam6+0083mqmcGYaPUz7eqGvI1yYFnwzza3UjfUXEuR9/5wcYqETbXNRbVk4
         K8UaunyEK5iOuFalX1b4WuNl2w6hW6YjfQuOr+/+ydFJ1/1XOL6Y3BuBG+1cjLZblQ/G
         3O2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107504; x=1796712304;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DOIl6I02mZLaWdaLg+fEuld70ArDptvti9lWPfM1/Ng=;
        b=BOivKIk/EL02K1GYbdbH4+y8s99XFkbOOEs1Iv/EeO8I2cIW0k6sXK3ZFGsVDCN2EP
         X8DMWGWATj1Rj8gdWOhBkCLdxIKUDqau+822naXWHu78qJWtWPWL1g+GA7WCC7JaAEbo
         VNDIFggsfpEkSr8WC6DsOVuPAhsP9X5jk5zSXWhSDM1to8gsh4MH5Htb/cBRMeX2DL1V
         MEt90ZKvYVSFewDZEoRwySQpVlrHYyoM+xxse9cmxYSbAomK+/Jx9Jx7Vjxn7PersrPR
         E6N0WT490cr/thx4GG6nUTGB2sjpgXTdBOfE8N+AA8n3aLeEmtEZLYRItdFVVDbfGYyJ
         VX4g==
X-Gm-Message-State: APuU4Z+/JzRnJqrWJUAby90O5mA4q8a6/hfSFEdUGoFgXcRZD8H+TpY/
	1nZQvXwkY4NSbBhocYLJSxjMmzXRPaqSk72XI2RABoC039fxGolsegq/6ADi9d+r07J16iTljuS
	Z/L0/MhZle5e7BsgxwViZJXsaZCROHSF7mb/7Yut7nodzeouAW5Ji0w2DEFd+1x8r2HInN4uNMi
	t90C+9YZdiB4/n60SgzASeEQ==
X-Gm-Gg: AZFdTZebTVuX0id7rdhlEJFRESXTcG+e9N2JvRyfQgMDFFaZ9xpD3Pf9XIG4M/uC4kV
	AQW9d7aRgLrr8kYJSU+tTV4cNkRTodTyxEfRku9empEZ/4g/64+Blt2+HYK2jLnCmzJCL8JT1VA
	0SpUabCya3sq7b5EMyqvlgWR+IFV8tbeQ0/JqnX/sJJP2XZcHS8AkpmzK3hNj3lkGo/QYj0MeY3
	M1j3ihgO5dziMQKOEYgzFlpWBCcwIICVJiKKXG0LwuKxX1EvSQJc5tA5kUERjKV6Zv049bVRDiZ
	XgkacdWKW2uDFxz1k0tThH/rnCCrXXzeaFXNIVBz4JeVEImDjRq3wTipgNbMoMz2Vx9o/522LBx
	lim7gulrJZYr6TmSYOhNj84o/nbsvImuydqgFcnnzokZOfXQIpFGR34XY9S4Dzd3IND4wGUKg6E
	1v29CL
X-Received: by 2002:a05:7301:d804:b0:386:b076:a940 with SMTP id 5a478bee46e88-386b076a9e4mr26569276eec.26.1796107504137;
        Mon, 30 Nov 2026 22:45:04 -0800 (PST)
X-Received: by 2002:a05:7301:d804:b0:386:b076:a940 with SMTP id 5a478bee46e88-386b076a9e4mr26569259eec.26.1796107503497;
        Mon, 30 Nov 2026 22:45:03 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.45.02
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:45:03 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-networking][PATCH 32/45] arno-iptables-firewall: upgrade 2.1.2a -> 2.1.3
Date: Tue,  1 Dec 2026 12:13:48 +0530
Message-ID: <20261201064402.3934788-32-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX+OhnssGzSfNw
 xIo995HVNswWzHIWT2Sp9Gwg09fzok0MSN88DU/OgQhRU6DgOxi3s0fd4ZA1VwrWXglRpnCFpja
 /aD6kKBHeIBNoL/NKSMmkh0ASDqUS2g=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0e6cf0 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=N7s2v3T-AAAA:8
 a=EUspDBNiAAAA:8 a=NEAV23lmAAAA:8 a=TC0t3U7eJSZodhP9CssA:9
 a=PxkB5W3o20Ba91AHUih5:22 a=6vR0BW5S2rS8HCHe8Leb:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfXwkbKdiG5Jv3f
 s59MBzGr3tJmRVH0znEGAWyUqKaI65L6ImvdkCgbvcUV7VkSaF+ci9OZ80rR5gz3kStbMx7QbJO
 bn+5CMlCGld7EqkjHD8HCIMxaBSp37lA2U3MmhuKRmARlJGsMlUp1RoumVugWmPcwwyYwNm+oIG
 MNN0fPr592qAxBhy0LXdLaVJU9kQDvWx3Dc84wXqxfU2DXH5UZ3YmKP/k7XRE008jrt7C249Kwq
 6ZTPbpKx1ALK6Jixn56tyoFj6cBhLGqwDz+qZ3QXedEtY+4o+lmSIbqUdYlkD/gRm4XkK7y/jAw
 2MYZVGEdmIornF+zRRNp70zZS5wn8jbCS6CZwaJeiEh4oacSfBkSLWrabab7bg0/RvuANnyTYZH
 voK5kp/0rxarnfXYunp6h+ZyzTVto1hF/tWO9THLwMPFPv1dL4Lk/MN1HtTmHwUjV62ykVZc52A
 rgke2aiaH5Q6yyYvwmQ==
X-Proofpoint-GUID: N7EockXQTueqYldqyVOFApUXF7rcB7A9
X-Proofpoint-ORIG-GUID: N7EockXQTueqYldqyVOFApUXF7rcB7A9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133726
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug fix release:
- Fix failure for multi-IP hosts in traffic-accounting-helper
- Fix missing colon that broke unprivileged UDP multicast/broadcast
  logging
- Make switching between ANF and AIF work without reboots or user
  intervention

The recipe needs no changes beyond the new tag and SRCREV. The existing
UPSTREAM_CHECK_GITTAGREGEX already matches the release tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 74237eb63dc3bfc5812193f6521e0c9d48761784)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 ...ables-firewall_2.1.2a.bb => arno-iptables-firewall_2.1.3.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-filter/arno-iptables-firewall/{arno-iptables-firewall_2.1.2a.bb => arno-iptables-firewall_2.1.3.bb} (97%)

diff --git a/meta-networking/recipes-filter/arno-iptables-firewall/arno-iptables-firewall_2.1.2a.bb b/meta-networking/recipes-filter/arno-iptables-firewall/arno-iptables-firewall_2.1.3.bb
similarity index 97%
rename from meta-networking/recipes-filter/arno-iptables-firewall/arno-iptables-firewall_2.1.2a.bb
rename to meta-networking/recipes-filter/arno-iptables-firewall/arno-iptables-firewall_2.1.3.bb
index e7c25ef266..4e3aa6b041 100644
--- a/meta-networking/recipes-filter/arno-iptables-firewall/arno-iptables-firewall_2.1.2a.bb
+++ b/meta-networking/recipes-filter/arno-iptables-firewall/arno-iptables-firewall_2.1.3.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "http://rocky.eld.leidenuniv.nl/joomla/index.php?option=com_content&v
 LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://gpl_license.txt;md5=11c7b65c4a4acb9d5175f7e9bf99c403"
 
-SRCREV = "4651194df5f985ebfc989da0a20d62b9baecf314"
+SRCREV = "842decce97fbeee4086dadba2f83ff74f31e3a8e"
 SRC_URI = "git://github.com/arno-iptables-firewall/aif;branch=master;protocol=https;tag=${PV}"
 
 
-- 
2.55.0

