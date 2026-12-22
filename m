Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71277.1797931769095345329
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:29 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@qualcomm.com header.s=qcppdkim1 header.b=AkoRepej;
 dkim=fail reason="dkim: body hash did not verify" header.i=@oss.qualcomm.com header.s=google header.b=VMFYlINY;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BA963322316
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0YWujCqrqPPbACSUN+iuHRz9o7ypurQBUNnemyp0o7w=; b=AkoRepejzw46GoFT
	MMnTS7LUWsHau1KgS2q3byOBHiZ10Eht/2eGTszWCRNeSQbfsgoCWQLbz6M9hyIJ
	d4PW2nbHt9HlVVnqw5EcRjQ8Vpc0c0+8cbkG+2WJspsB3513We4zqjEhQEYOm2D3
	tnmzj7yQ8qvQXd/3EGqiEyk1T3XMIRUDYGLCINQMDWOhGEfg55TZZpy23u9/Dyig
	0kXzwlIKstzrFuts1kv/yCueXqhFbO60VQeZTUw7b/9TGRc+wq940NzrSpmNaUrt
	8EatV7gA+eVTM/6Dc9NuVLRV3GPTW4+pzAwV1anKpFW3nwlh70E5V+qkShnB55q9
	yCxq6w==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3gec8xv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:28 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f0e191so364639c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931767; x=1798536567; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0YWujCqrqPPbACSUN+iuHRz9o7ypurQBUNnemyp0o7w=;
        b=VMFYlINYX0lXh6hkWQXYwfR6fbvNXoaw5HYxCY/yeqvkP/VTMqhTX/Z3lkjhrRD5+2
         LXQ4N/WRljMdwsg5Pmh/TvrRQZ1Y9C3xQslK9ZQs3NFgG3Q/kgUc+mLXuZA3Prtk6O5W
         V6e8SSuVLJfahokL1JvyH97siOdy8wkMCS8ECj6GXdYinU6rj4wo0acc2f4/Bqx38ala
         qQACMoIKz9aCkyvK99H5Lu1vUR4PE6ErKxBnHbzYzTzxOwflA3fyXlAmM+On3Q1J6nak
         JcIQrCYU8MmfcT4Zfh/6gk5AyBl1vfnJHiF4/EkVLqTQCyRi1M0WQNlRcy92ihqG3Y05
         5GMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931767; x=1798536567;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0YWujCqrqPPbACSUN+iuHRz9o7ypurQBUNnemyp0o7w=;
        b=uDHLuwn6A02QIvaIEi1CtVUMs6vjJEzT0KuaOZazLJWp++SaPdcCTXkreuv6JnS1xy
         S+uc621DJ3l9pzmaTNuFatlJyB6HayFH+VJM+uOaV8snQRyhmuwVykZr+j5drGbeujMe
         ZpND+jNEsXqyATMoHRu+M4RWD/WVFkhf6CVaAKtrZUGkllYeKk132niM65Rlz9S2q/h3
         WppRw/6KG/wjUmkH63796a6LUxWOOh+TBwtcI1SXk39kqW+FZGbBpUm0aHFSu50KaSgd
         lI6siYvbtWaEXgy1bp2Wz+Wt9aH9VutplvtQ3MdRXktv7s+hhYChMjT7y1Qd2u6s7bTD
         7oXQ==
X-Gm-Message-State: AB4q+uFx6lP1MdfsnTZPmC6dBk7pyyJCPFdFZ+/snkBTCiF8KoY70rtb
	Kzrf4/+KrwCpZxlt2eWv1p2ww/3FTG8TkhLZ9eKkoEtmkmB1UnKvJDZq/wsMBHOnFHbEDpCsh7g
	fE6rFA68qrv463Wxn4wTE79l7e5Su27x79Z1CvZMtw51T/aB593RVeq2+I2RxiKMR4MDvLfSwJW
	lkpPCb+hihlAgHt3hTMBZu1g==
X-Gm-Gg: AZFdTZd35LViObxYLEauJLsatfMd5e4og0+M0PaX5AsWvR+TGi4t2MCzN018GCEkv59
	xC8wpyMHUcS1toFf+NHrzkBs7Tr6tL4aLJedWeEMoNH4DBaUb+BpiTNA7usks8eDrGim+SUk44t
	ChcwkFAoBl9mJc/UdzXibxiagjmxhk3K/Um2v1wYRZDBViAmyBGpejiP3Ul/8zpdTpc1GsOdtOv
	HFBrEQdJIRCJ6ezkfqgXy3Nogjm1ORQiscPgdBz4LZ/znRTXFemB7wqfNbJqli59slZvwqwLisB
	+BzIjw1+vxMf4s3QtI0QxKgg7UXP6ttc5OSR3iGQ2DxJCtT8+vNLMoTPtIx/9+ttHG1iYtoEfOo
	aCUqyK2p9P3ykHH0ug7w1cM0oSP8g7O9Imz3dIjv2zlqXzGQaZliagKAi1a2cTXy5VFuR9c0kPF
	YpXfGgi+EWwO/3Th0=
X-Received: by 2002:a05:701a:cc5c:10b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1c9b3734a21mr1266640c88.1.1797931767032;
        Tue, 22 Dec 2026 01:29:27 -0800 (PST)
X-Received: by 2002:a05:701a:cc5c:10b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1c9b3734a21mr1266624c88.1.1797931766435;
        Tue, 22 Dec 2026 01:29:26 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.25
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:26 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-multimedia][PATCH 20/56] mimic: Fix HOMEPAGE
Date: Tue, 22 Dec 2026 14:58:16 +0530
Message-ID: <20261222092853.1254691-20-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
X-Proofpoint-ORIG-GUID: 7Hs_RpJIv1GwO8-tIc8Ln5gKi6lW0Mil
X-Proofpoint-GUID: 7Hs_RpJIv1GwO8-tIc8Ln5gKi6lW0Mil
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX0nqFOLlGBway
 JKStZDPMijOBCZfqTk1WgOjKZdiHz6aqv8dUiKsY95DQMRftQ1OQzp2FTY9cfUMCcRihR3L4o36
 RN3ktdodB/6zmEmkWHtLPBdVeDvmGuVQ/k+vGcp5SKJu8vGx9oSzXs38TPICUywdeVj7Pk+hXd8
 V8IGK8MMnNLOWsI5qmFP3wbXEdt31eL1GDKobh9W2hBv3KBZPqXSxvqcvScXIS/Cv8UacS/GMb8
 TbX3ZNavLQiKguqI7v6gN5efMTzzxX5TpgMqUuZhcLtDNvdLsJLm8+MJT7DXLjYOVHrr4mxkJdt
 4jpL8vp82lDYCeXUqcEYGLPaL8vqfZMad65bEpeDZXYWJ+SxCmPGhG+AzMjdfufILmouvf1mllb
 LXW+VRfH0w3JfGEjJI4sFQa8OLK0oXW/XKUu0hFoPSA53HjMlFNK0cgy2kvTjV62JI8O0ZzUaot
 Z8kC+xVyzc7AXoSr/aQ==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b2a42f8 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=_KNr-vLyAAAA:8 a=NEAV23lmAAAA:8 a=k-42gJp3AAAA:8 a=EUspDBNiAAAA:8
 a=KfzoGBhoQHF8AEvRAnYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22 a=1-L1VVbigBprqXc_wznl:22 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX+JMln9GwC53m
 KeYlvN1ZPLsZmIBxr4IvXujU5KlQ1lOhozxqxcMJogFj3OzokaF4Z1L/vJi0aXxE8RQ/SRGTBG/
 K8mqh09Ph5p/Dwc++JgVtVV/mfzHfcc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0031df01.pphosted.com id 6BM9BA963322316
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134816

From: Leon Anavi <leon.anavi@konsulko.com>

Replace the value of variable HOMEPAGE from mimic.mycroft.ai to
the GitHub URL because mimic.mycroft.ai redirects to
community.openconversational.ai.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 8cfbfa5a626926326c9617d175df8080a139d242)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-multimedia/recipes-multimedia/mimic/mimic_1.3.0.1.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-multimedia/recipes-multimedia/mimic/mimic_1.3.0.1.bb b/=
meta-multimedia/recipes-multimedia/mimic/mimic_1.3.0.1.bb
index b9093d19bb..5ebc8fb499 100644
--- a/meta-multimedia/recipes-multimedia/mimic/mimic_1.3.0.1.bb
+++ b/meta-multimedia/recipes-multimedia/mimic/mimic_1.3.0.1.bb
@@ -1,6 +1,6 @@
 SUMMARY =3D "A fast lightweight Text-to-speech engine"
 DESCRIPTION =3D "Mimic is a fast, lightweight Text-to-speech engine deve=
loped by Mycroft A.I. and VocaliD, based on Carnegie Mellon University=E2=
=80=99s Flite (Festival-Lite) software. Mimic takes in text and reads it =
out loud to create a high quality voice."
-HOMEPAGE =3D "https://mimic.mycroft.ai/"
+HOMEPAGE =3D "https://github.com/MycroftAI/mimic1"
 SECTION =3D "multimedia"
=20
 # "Mimic is available under permissive BSD-like licenses"
--=20
2.55.0

