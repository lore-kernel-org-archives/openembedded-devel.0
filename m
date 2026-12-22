Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71945.1797931814679646199
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:30:14 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@qualcomm.com header.s=qcppdkim1 header.b=LFpPxS3Y;
 dkim=fail reason="dkim: body hash did not verify" header.i=@oss.qualcomm.com header.s=google header.b=iaxonWKi;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9B8rh1076250
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OFJvIk2FW5f02SeuE2UlJQOxGba4KsQr23Shyq1sDWo=; b=LFpPxS3Yn1+SjWpm
	TbXl2pF1J9RTTsHDKCpDTDVpO1hh/Gr8rbk+ydilEV+5wqj0cq23VTh2UjnUQjTQ
	cVqE85OAKSY+RW68bFplVhoV7fVg9zSQQ2YNx1odp8hspdKFF/Cn8encIXbq+YA8
	781rDh2SoaTll/ILpUu5SCdJ/JLgH1Jtp14q/ttkd9vrZonfbknnUdYFBVcczN7M
	kC+Qte4RR26KsfA/Lf/lKV7ekYV9Fk9Jj2YtOgQHWUDak7ynd8I9166n63rdkRAS
	Uk0Fo+Bdxo+BDXQDCw6b+1XFlxl7AUmjHM9is2TuFJL1zWAnRkrff94SoCi2hDwH
	CbMJEw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0uan3w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:14 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b6202bd000so1338088c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:30:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931814; x=1798536614; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OFJvIk2FW5f02SeuE2UlJQOxGba4KsQr23Shyq1sDWo=;
        b=iaxonWKin/C4cgIqnlB5NA4PTZWlu1P5Rxq4QOvz/FWwmTsjqDCrtUnAMCACJyoOjW
         5/yfKd0uLXPVvriG69sIbJNr2Zv9sZ61+GgHh9CK4hukGuN4tY2JZa5o/+rchKRG5r8G
         sHXKt17LMX8+VimI4xWupi5TSuTjb/xK60+jqPQDQawm0GCJ/+lXmLfT2l0kpJ6b32Nk
         Ue9jPdadioL5l+wRY98+ZQf0K/vUt44sm2Ocin0bMqNb64r8+sLH5V88UznuGZ0Vy9aq
         C8Osb8WnH41kC1YCld9fkZ+jhFC9enM3ubbU++Lbk/VO2JPAAde9MCaZ5k1pLKmrEWVE
         uLYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931814; x=1798536614;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OFJvIk2FW5f02SeuE2UlJQOxGba4KsQr23Shyq1sDWo=;
        b=dVna9hhM+JfQyo/0Bs1myfACC/7e0aPrsVZsnU2Ul4JGnykgpZfgf+c0L1FvwQgU7+
         NSNb1/Dcf6vh44hMG4fydke/LBD53/qn6x2R15AAXBBo+LAzF4j6AZR7cihxsNicUphs
         52gJE2BX033Mwyu2nfYoBMzZ0awdgxbaBzlgrwjGEvfyLWgg/fsxktvsckYOWqwAAGFG
         Xri15q6AFrG5IOL8wlX61Mxo793Y5DTHjdUPQzrsp6fDFIIodVH7v9eFz87kV7ioQtV0
         /9Jg7VMvthdfUafZPUG8kx5yw8nS9vSkAdHkq9pG6AkLn2DQ7D4r90jg7MT1lgMnLeon
         FjvA==
X-Gm-Message-State: AB4q+uGRheEuiiZ0bGIb6LruJhWXJH9//42kKo64YUsiGQ/P+fktODhD
	8JMyi+V1kGY9W4uA9bhud4EDlA6BxAa+lohRENf/WeDL3U3WJebtxSZUK2dUbLXunxn7WpkuM3a
	/zEtyDaExYmdQIpqBd30RucKPlV1Zqvw0Y78MKnOhPd4MxjVoNWIlEQBMnswq+a7AZF6lenYBbJ
	/h0wCa1h0BGUn7oZIUmKe+TA==
X-Gm-Gg: AZFdTZe2oJ4JODSzuVdkyzybvZV6avnlMulGJv5IqjApgQlMlPj6De8mW8hrYmvfBjV
	pxYNvz+lxVY/6R3iHZd6Yp3yE8jB7HL3sfJNhIxZTnSmavkq4/BEZF4ywFdRERVjYx/jP8XZan0
	KJttTX17KOGdhea2aBYN5pjjJFMUqXmoIm9cdpeJ+Lwh/7QWH/oMgbp8UCNlRA7nL2Zk3jWh62m
	Y+TWyqvxSuT0uDW9OgNrfVBdkYlE4+s+QRjsQMVN+CWSlBqPUh8xBVtrXBGPks9LSQGJhnPB6+Z
	EwSOczk8sy55AfY8UFhGr7FdOM5m5PzdZZt+fxiZNz2ZPDRCYStX99vDCjOnBKXhXyyG/TMhSNb
	2O+erSFp2gFVHD3z5ZTRILtrQT5Sh6dj/nX6HaqCJMnxVcc1unylaymnXiMP5GYK58xvvaQIUhQ
	hAvgJTAdhOst25RlM=
X-Received: by 2002:a05:7022:b056:10b0:1bb:4f7f:1c7b with SMTP id a92af1059eb24-1c9b96ced6emr1430503c88.29.1797931813665;
        Tue, 22 Dec 2026 01:30:13 -0800 (PST)
X-Received: by 2002:a05:7022:b056:10b0:1bb:4f7f:1c7b with SMTP id a92af1059eb24-1c9b96ced6emr1430483c88.29.1797931813131;
        Tue, 22 Dec 2026 01:30:13 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.30.12
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:30:12 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-networking][PATCH 51/56] ntp: add CVE-2016-1548 to CVE_STATUS_NTP
Date: Tue, 22 Dec 2026 14:58:47 +0530
Message-ID: <20261222092853.1254691-51-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Proofpoint-ORIG-GUID: lAvBnHK1LQHrTLHLNaS42FRrWRwnhRDi
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b2a4326 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=xNf9USuDAAAA:8 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=YkCWoguavuo7xjMIMUgA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=vBUdepa8ALXHeOFLBtFW:22
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX8ATfCsa0IhJc
 p2I0fP12bkA19PNeqQUUAbViX9sRyGu7znatpEMpGCPE8km0+W0fp3hmbXhp8dk80ecerTcsh9f
 tFZG+R73XKWZ76ec9HwxvQobBWYeKgY=
X-Proofpoint-GUID: lAvBnHK1LQHrTLHLNaS42FRrWRwnhRDi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX+RyPZVGUQvmd
 Ye9VHkbeLIGrcoiriaBzLSvpU7JbLoMZboOTGJmnbKatRCUO6QntcU7OE3a+VeQVbjpoQ4GH0T7
 GmJzRDBJDXWUW+ZW3isvdD/afkg3WQ28M98twBLeDH74f2Q2EQMJKmTyCbuPSah4SlsR7SmCS2J
 U0v3vh1PJTWquFZ97pGWg25PPYdLRWn9D/42farMNbB2H6W9ttvo7N/9A7MjphKcyoVidgWyvbl
 WxAM86BW6kgiUQbHC+o2e1LDv0SU5YgntHXgTBriWBRcGCkxQnie87GLlUQUmgm++MxTT4qWvtn
 dUpC+gPie5ZdrtZlzVySWqHWRp1YxYMb/KX3oekko/NwQRF4hmGyatrLUVxfwYP0BWLdG1C9Xpw
 L02FPRC7BqNHRBOeKIOx2iWyaiFK4FDs5i8RUk30YZxgzDKayddxOEmbSO0xWhsTVLGriSj7bP2
 Zlt90Tz5EVb3BrH4EPw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220020
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0031df01.pphosted.com id 6BM9B8rh1076250
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134847

From: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.costa@bootl=
in.com>

This vulnerability actually affects 4.2.8p4 and earlier [1], and
meta-networking provides as of now 4.2.8p17.

Add it to CVE_STATUS_NTP so this CVE is no longer reported.

[1] https://security-tracker.debian.org/tracker/CVE-2016-1548

Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.co=
sta@bootlin.com>
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
(cherry picked from commit d90a138b1a8655f869db67895bf8c54453169df1)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-networking/recipes-support/ntp/ntp_4.2.8p18.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-networking/recipes-support/ntp/ntp_4.2.8p18.bb b/meta-n=
etworking/recipes-support/ntp/ntp_4.2.8p18.bb
index 6f9bb01c02..3d90d0c5ae 100644
--- a/meta-networking/recipes-support/ntp/ntp_4.2.8p18.bb
+++ b/meta-networking/recipes-support/ntp/ntp_4.2.8p18.bb
@@ -49,6 +49,7 @@ CVE_STATUS_NTP =3D " \
     CVE-2015-8140 \
     CVE-2015-8158 \
     CVE-2016-1547 \
+    CVE-2016-1548 \
     CVE-2016-2516 \
     CVE-2016-2517 \
     CVE-2016-2519 \
--=20
2.55.0

