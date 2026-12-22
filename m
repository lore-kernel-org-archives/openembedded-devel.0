Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71302.1797931816806391295
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:30:16 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@qualcomm.com header.s=qcppdkim1 header.b=XLeyPZwp;
 dkim=fail reason="dkim: body hash did not verify" header.i=@oss.qualcomm.com header.s=google header.b=j37ftNFz;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BKo33260018
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zmPilo6mRtCYT6aH4pVnoQKw1Ec0wOIPzMPvized8I4=; b=XLeyPZwpFY04kB2j
	4JcWkkhcBcdx2qBvjsSURflJqS8bSDe6vjQSEim/HwXLc9CePts4Q+iihCUFMR85
	MWuFIER87TG75IkwLehCttQVIaKwahxpAaANigJMDK1x57HpNgqhWZIKm6t0j4Qk
	gX7zgMiUocYFNYzBQClt5CbVFGkQrWj4KySUlOHFNZqaPYPrImXppzEl6BOIJ/Y+
	9ZG7bSd31X0bat7qm/6BtYk5pq5hL3EXfL+pqPQpQZbHjmCDBu3FGpBRzWwipnR4
	7xhsW90qmPpG0UXBEj5DSrWuhxEMZllf1WPVsrZohvS7EhdkukGrIKyDsqlnuyNs
	oTWOnw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbuga55m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:16 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b620482f57so529940c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:30:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931816; x=1798536616; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zmPilo6mRtCYT6aH4pVnoQKw1Ec0wOIPzMPvized8I4=;
        b=j37ftNFzIGoI4+l94YFzOcYjD+YqOs7l7lw35kYZbQ3VfuzFQnVITVW2iPuCZe1vIR
         yFSTnZeyL3/etoA/RypV2z/w0n/XazbjMbLvV0V+tzmD8matrlNpNzCVMI426tjypvku
         IabJazPP/7EjO5YqRamkaIZ5/ne/v9OGycPJlEXQHU2AZai0ElktWFHSHhAOx7gEtFrn
         1o6MvR2D4mb17fxyulqfD+eRZYS8pkdWfNXxrqNJxh+E8mSOikUZVfqj4/Qh9Fst+O5O
         ILIrlEd0MHYQGs9S8Mx5Pct88UFea4NpDYf4ZEhASoZ8Vu6EZqLednN6Sh0adjHXbHii
         veMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931816; x=1798536616;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zmPilo6mRtCYT6aH4pVnoQKw1Ec0wOIPzMPvized8I4=;
        b=r1h2+Ifc8mTY/NukNml71CLywJvZ846SGD5H+cws3+LbGy1pEAuKNQpsn0aYp0Hqi/
         +mZy2dBwi3/ojjOJ/LUCrsakjE/tIYoIWo7JdK6ndOHFudNESiwe6HTA+L4qtk7WejmD
         lRM+/zzAVvZ0sDCL0DsRgSix3xklXofziyGF69t/jdYbwZbbBAHEhQHAemtiZ3Xw3+ZU
         5UhjetO2EeEuBbLpQt1iygyjYx1SvsNMlGEutAYgVun+MM7Dcihy0+dJhbEVqmG0krCb
         BCaRP0+t6cqTBtYabSZLDjDyu7IGiksmt9T3LqVHdSdwL2jQ1fFe+kwZU/CDZ0txtezU
         o/Yw==
X-Gm-Message-State: AB4q+uF9A33G0iQKCZ6PqgQx1cPdmp0Kg8N4FIvos1+D1hPaWLJfHMNL
	Q+QvmXzbvlHJUCFHagvnpTmXlMlA6A2+tE85QAkuQVp6c0eaw2brnd2InmtapH2c1NJKxR3rxUV
	OYDODdilSAWnvN6OIzu6rEJbXlN+7kiAlkkimABwEsBY/4m35LA80KUrvgJTWFIS0jvHGe/xc0A
	JWOU5rzJ00gma95tlNJhFnhQ==
X-Gm-Gg: AZFdTZe4zG83kNi+jIvYxPyCB7HYuC+rttiwXMtl/A59fSQo14NxEFCS29yP4v7VZoT
	7pg1BgdHOUex7GldTbjXLDWqhugQzLKh12ZVFCITvK+Qvb3P7wlxl6cQ91Mf1/ytmFOmTB1jior
	qxYYXWX3cQt6gWPToBUNaKHdFqmI/FWn2Kaotb/10ipKWpTe0XYNuauCwFLKq8udA+hhRZVB1Yh
	No0f1IMx6iHmmNSR2LzIge+1oC2+kPeiNmOIABVYiSkqZwaQG2RiNeD+uoELWm/KH+mwzhc0PQR
	gFt4n/O5nSXP8siRQ/CLWWQO8LQQm9lvxOuvOwzZ1KDK0wjzQJs6QgfhCecAW5WzMv5p6Z0cLif
	PftjwLb11G1ngroGlzkse0iBLNam1zx5N14t/EqMxM5770ZWdHHb7M5aY5q9GELlEgfPxBQoKRG
	a0TBJohCCw5V289ZQ=
X-Received: by 2002:a05:701a:8155:20b0:1b7:7abc:76f9 with SMTP id a92af1059eb24-1c9b6b6c45cmr1320214c88.12.1797931815547;
        Tue, 22 Dec 2026 01:30:15 -0800 (PST)
X-Received: by 2002:a05:701a:8155:20b0:1b7:7abc:76f9 with SMTP id a92af1059eb24-1c9b6b6c45cmr1320184c88.12.1797931814993;
        Tue, 22 Dec 2026 01:30:14 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.30.13
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:30:14 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-networking][PATCH 52/56] ntpsec: add CVE_STATUS for CVE-2016-1548
Date: Tue, 22 Dec 2026 14:58:48 +0530
Message-ID: <20261222092853.1254691-52-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Proofpoint-GUID: Tq28xLblsojDYnYk_O6x_jnQ0oO_XqT0
X-Proofpoint-ORIG-GUID: Tq28xLblsojDYnYk_O6x_jnQ0oO_XqT0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX/lhHZuwAHbbB
 4CsWqul0P2BYbnZD8wukz7KVyamuZafH9UlgEsqrkks6XUYHERTXTR9yhB+iwWjFiS6CWkGHouU
 Y+nN8x+swG2jHMIAvThUZJDjCDkQJ4I=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2a4328 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=yby2R_YiAAAA:20 a=PYnjg3YJAAAA:8 a=d2pef_z3AAAA:8 a=P-IC7800AAAA:8
 a=EUspDBNiAAAA:8 a=5rDZGim10QFjQD4tIuEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22 a=ngWb_2aWTFnQvLyRU2d5:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXwc5K7QeEl88F
 4MblfTO2G+86XsEpjknqyC0yzPB+9YAwdYqlnGZ2/WXZST0tD+cZzrgmUaAD3Ng7J186sibS9vP
 p/a1YUe+i+S/lO+5V3RUlHJubQ2g8UzQlr0U9rO2+A4xCj5qEdjmTf59IoCTySISYa4/3qr6BGH
 gDvXI0LY7XQQYzuxQqTDPVMua47TWPhKsPZrgbjWSz5ZNljkZKroDNPH8b3HutdD0VXJsjiKi8s
 TbYwj6M54+JWdLkJYkNkEcbk2bds5FP4ay7gzQnmMIhB/5dbzRqEUf5GndDLCuO613qa6q7ocj1
 JQKTEdu5iPU92dXM9kbZh8mDtknO18/eQTeliejEVa4cqqUKD3Eo6mhwvDNnNOhBldSUv6Z8cvT
 uzmF1/dAPeHZaes2L7GQ93y4YTpgvoGWZU+iRz8t0toq9INEFkAChYYYRwmPkjO+MduiD86GjB5
 GCnEypTcBnkr4uHoovw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220020
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0031df01.pphosted.com id 6BM9BKo33260018
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134848

From: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.costa@bootl=
in.com>

This vulnerability was fixed since v0.9.3 (tag name 'NTPsec_0_9_3') [1],
and the version range is not well defined as of today, for instance,
in NVD database [2]. This can lead to false positives in CVE reports.

Mark this CVE as fixed.

[1] https://github.com/ntpsec/ntpsec/blob/master/NEWS.adoc#2016-05-17-093
[2] https://nvd.nist.gov/vuln/detail/cve-2016-1548

Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.co=
sta@bootlin.com>
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
(cherry picked from commit aaeb87a0133b17e6b863e672facc3d2d725a9c0a)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-networking/recipes-support/ntpsec/ntpsec_1.2.4.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-networking/recipes-support/ntpsec/ntpsec_1.2.4.bb b/met=
a-networking/recipes-support/ntpsec/ntpsec_1.2.4.bb
index 9704e2d15e..294a998602 100644
--- a/meta-networking/recipes-support/ntpsec/ntpsec_1.2.4.bb
+++ b/meta-networking/recipes-support/ntpsec/ntpsec_1.2.4.bb
@@ -19,6 +19,8 @@ SRC_URI =3D "https://ftp.ntpsec.org/pub/releases/ntpsec=
-${PV}.tar.gz \
=20
 SRC_URI[sha256sum] =3D "443e54a6149d1b0bf08677d17b18fced9028b101fc2ffd2c=
81e0834f87eebc7d"
=20
+CVE_STATUS[CVE-2016-1548] =3D "fixed-version: fixed at ntpsec upstream, =
since NTPsec_0_9_3 tag"
+
 UPSTREAM_CHECK_URI =3D "ftp://ftp.ntpsec.org/pub/releases/"
=20
 inherit pkgconfig python3-dir python3targetconfig systemd update-alterna=
tives update-rc.d useradd waf features_check
--=20
2.55.0

