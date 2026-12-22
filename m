Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71303.1797931818359503107
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:30:18 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@qualcomm.com header.s=qcppdkim1 header.b=HfEcoI0Z;
 dkim=fail reason="dkim: body hash did not verify" header.i=@oss.qualcomm.com header.s=google header.b=awbAEiPZ;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BXIg1973257
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4aSvQEm2dvtXWCkC+qO8QfBL3Y1CdL8qKlcr/9sX4Mg=; b=HfEcoI0ZH0iM1zRo
	dk8lfT/KU14mVyQO/2VLyj+JeiMyf0eSjkZpW23ENXoPqI9PYWtNcpNKlURcooBD
	VNmZgjAqxJcX7VT/4rqxjw64txFDYwq+qDQrFjIvbsEhPnkm83JF8bo3K6uOnzLI
	Q5Ju2lsB4YskNdhz6ASXsDsgfdD1Pt2kF80P8wiK1+u+bWGMjnv6btZ94sYWUZVg
	cSmc4FGSjbsz/nuoo56pyEEr6WI5UbftRS5G5X6BC6G5eD7PobmDTC1fZBZnJgXW
	3IkbVJpYrcBVrXpSllGVw5/t6qQa7iPLNxqWoKrI0FHvqbq+8ccsdGZNgfMMqMli
	vNZ4Dg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s3rm5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:17 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f5190fso270413c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:30:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931817; x=1798536617; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4aSvQEm2dvtXWCkC+qO8QfBL3Y1CdL8qKlcr/9sX4Mg=;
        b=awbAEiPZyGcXyM3cYRoebYqtv7A1IsXZEECWjQhIqLsqro0kM0gGyFDyMhwR/OXnK+
         u2Y7V+Oq94z8J+bTJL3pfacTJN71ggaqup7rMskaHiDQtDHc0tv2bj/U7mBIORgJWN18
         01BCEXWuD8koj1s41dpYF71xhBPsnqPKkSVvTMLGk5/6f/rOVFFThLRc2I47gRxesIS4
         yD68taWUojjhRLD/XmTvreaMY8+TwzsBoLTgBbb/KybouXMLOELBPJI1mN4CARnHwJF1
         JiFn9lFE235HPT++5KDArvfW1CDcYGSdBtrBzVP7yt+VLFwbrOC169KZE68EN5oVFxQu
         eoew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931817; x=1798536617;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4aSvQEm2dvtXWCkC+qO8QfBL3Y1CdL8qKlcr/9sX4Mg=;
        b=sCqgRsnz+PHtjXYz8wiUrnJu4FJeYksjkFxCT9qwCAmBQOWDcwuIjrFs1dQ3PLr60j
         vicGj4Iv/WclO9U2fdJKCKjU+df+MzT8/L9SEn2f9W3C4NLqXfgBz0QUW1EKYa/NreEc
         F+s10kpXy3ymeY0L6pdyHwBRJqh9fnohBGbq68m164bbSeADv5ocn4IUqh9TSlFLcCpp
         Ke6UkoeymN6CUhwARcsDoePayv7c6qo+5QITNqOXymg7t0f2jNoWl+RZMFP2iKadraz9
         6XMoCKY/sW1bqJ1Wcq2GFqIG4EZ1KMQwlnv6/8yY1OZmmwE8aEsTqtPGl9nD8Mco6ubX
         UIpQ==
X-Gm-Message-State: AB4q+uGi9Km2IfDO6sm36HhRtWe4tbOUkiPVDjC80HoM/pmdTNl9j+Dc
	i2i1Gn07ZpNNLQEJJHP5TcCXONbhHfRYxa4ri13a+A51BuBAjnFuCc7+zYemi0F5Xs5LvuR8YeI
	GBgoFeyXJQG0ki6468OcMytEfmUmpmXTkVygFBfGSyYIp4CqtAROmEk+c+39lmjhH4F0VOEIPI0
	h0b1zwL7OtJb3AE9f6wFr/Sg==
X-Gm-Gg: AZFdTZdAZ2rsWnI31h3z6g8TW/TlbfQdjAEFapjPCYmg8IlcFWqglh543Kxcq5ic1je
	TFcdQV+d+oS0VHYmvUyac1lXv8KsdrCQrLc1E/64e04byYs7NMSVKoW7vUr5bS2PR0am13iH5Jc
	TL6B9t4r5ipIEYdv4uMDN7o4mXMfuqTyKkfmAEEC4bAwysfGDQPgn03hWwO7JaxaCFjROKutxma
	yYU0aUrPghTy6F4ICk+29oJEQJD+1cAJROff8CUCfxeTFaRmMVwfghSd5x25kZexP7Jb+q4DEnG
	GeDmq9dgl+ySZk/2Ca4OOeW53OhScGEyZXXpwdjPlGU2r1Cqcqe7ybkzqn5bozWli5+EHTkeqCf
	8MAz3eKeuBQAL1js3lbzx2TGSsk/pFxeAGFtaWF+l9d0IRcB0jSGMKSHVHcy2PUJPNazm8yAuZt
	Xt5BSCs2KNrXO/aH0=
X-Received: by 2002:a05:701a:cb89:10b0:190:da74:2c89 with SMTP id a92af1059eb24-1c9b7132fa4mr1332074c88.21.1797931817018;
        Tue, 22 Dec 2026 01:30:17 -0800 (PST)
X-Received: by 2002:a05:701a:cb89:10b0:190:da74:2c89 with SMTP id a92af1059eb24-1c9b7132fa4mr1332053c88.21.1797931816410;
        Tue, 22 Dec 2026 01:30:16 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.30.15
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:30:16 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-networking][PATCH 53/56] ntpsec: fix CVE-2026-121506
Date: Tue, 22 Dec 2026 14:58:49 +0530
Message-ID: <20261222092853.1254691-53-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXwwjN/8d3mnbW
 1YDtgd4ys1kEjXn8wVKfXI5T2SSJShjoVW5uEI1kiweFqg4jGMnNDoBt83tYCxSFSCFBF/gkrK9
 isfvRAE0dPkUvxsCwTE2+rYeOOesOgcoTAHEAa0sWYQergsjDB0HrIho/enm7MzQO3rr8GicbXN
 Q/1MDboipPtyBiYMxk+eMhamZ47bwgMsLbnBzbZhCFjKrONjnnBPx9XCldKvqMV2c4edZWrJNi8
 aLumzZd7FpQggmlRU11h+hxfk7h1puFYb8LWFxwOUkKsutcAfz7ji5ev5htM8j6rNLsnlrdyjT7
 qdIDGhsFvwujvdonYDYxDrHQzdGKhLJ6pr+dtw+kAsk7vUguqBCc86m7W4TmPHMk5VLHfPOWrYB
 fdW1XyvOP7VPoUzhGHWLlsVsaa9H1413inZy00dximLbrLu5ejAjTJizWGZcwcwSYFObIAbIVSz
 kVTFCam4xJLYQ2T3ZoA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXwUReQJA6m9iz
 fwFCOIGrtuvOeLcEgPotBkhPY9+qncCjNMjNcpFtW31ZLsWp/BSFAdTELmj/sTPuikvFLMRJJhv
 QwlqZVifC4AQIRonhW3FOtqm0j4fBEo=
X-Proofpoint-ORIG-GUID: M8MLqWDGvZ6LUVtFYWUtYB8yNXRmLvur
X-Proofpoint-GUID: M8MLqWDGvZ6LUVtFYWUtYB8yNXRmLvur
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b2a4329 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=PYnjg3YJAAAA:8 a=xNf9USuDAAAA:8 a=p0WdMEafAAAA:8 a=d2pef_z3AAAA:8
 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=mHr6GJ5fAAAA:8 a=X-5F8_qCXQ_C6am_xpwA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=Kq8ClHjjuc5pcCNDwlU0:22
 a=ngWb_2aWTFnQvLyRU2d5:22 a=d3PnA9EDa4IxuAV0gXij:22 a=N127T80v9oXcZuUJjtVr:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0031df01.pphosted.com id 6BM9BXIg1973257
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134849

From: Joao Marcos Costa <joaomarcos.costa@bootlin.com>

This vulnerability, marked as High [1], was fixed upstream [2] since
v1.2.5 (tag NTPsec_1_2_5).

Backport the fix to ntpsec v1.2.2a.

[1] https://nvd.nist.gov/vuln/detail/cve-2026-121506
[2] https://security-tracker.debian.org/tracker/CVE-2026-121506

Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.co=
sta@bootlin.com>
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
(cherry picked from commit d843227266d58b5dff1ddd03e7ae528b981a62de)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../ntpsec/ntpsec/CVE-2026-121506.patch       | 52 +++++++++++++++++++
 .../recipes-support/ntpsec/ntpsec_1.2.4.bb    |  1 +
 2 files changed, 53 insertions(+)
 create mode 100644 meta-networking/recipes-support/ntpsec/ntpsec/CVE-202=
6-121506.patch

diff --git a/meta-networking/recipes-support/ntpsec/ntpsec/CVE-2026-12150=
6.patch b/meta-networking/recipes-support/ntpsec/ntpsec/CVE-2026-121506.p=
atch
new file mode 100644
index 0000000000..cee46825de
--- /dev/null
+++ b/meta-networking/recipes-support/ntpsec/ntpsec/CVE-2026-121506.patch
@@ -0,0 +1,52 @@
+From dfd436ee883e9df7c170b5d8e62f534a09f54be2 Mon Sep 17 00:00:00 2001
+From: Hal Murray <halmurray@sonic.net>
+Date: Thu, 1 May 2025 22:32:56 -0700
+Subject: [PATCH] Add length checks to fix fuzzer 393742176
+
+Also fix nonce length checking.
+
+CVE: CVE-2026-121506
+
+Upstream-Status: Backport [https://gitlab.com/NTPsec/ntpsec/-/commit/0a3=
6941e499d533dfbc3fb6b1fcd8c367679d719]
+
+Signed-off-by: Jo=C3=A3o Marcos Costa <joaomarcos.costa@bootlin.com>
+---
+ ntpd/nts_extens.c | 12 ++++++++----
+ 1 file changed, 8 insertions(+), 4 deletions(-)
+
+diff --git a/ntpd/nts_extens.c b/ntpd/nts_extens.c
+index 553b61b25..5442dbf1a 100644
+--- a/ntpd/nts_extens.c
++++ b/ntpd/nts_extens.c
+@@ -405,14 +405,18 @@ bool extens_client_recv(struct peer *peer, uint8_t=
 *pkt, int lng) {
+ 			break;
+ 		    case NTS_AEEF:
+ 			adlength =3D buf.next-NTP_EX_HDR_LNG-pkt;  /* backup over header */
++			if (NTP_EX_U16_LNG*2 > length)
++				return false;        /* garbage packet */
+ 			noncelen =3D next_uint16(&buf);
+ 			outlen =3D next_uint16(&buf);
+ 			if (noncelen&3 || outlen&3)
+-				return false;                 /* else round up */
++				return false;        /* else round up */
+ 			nonce =3D buf.next;
+ 			ciphertext =3D nonce+noncelen;
+ 			plaintext =3D ciphertext+CMAC_LENGTH;
+-			outlen =3D buf.left-NONCE_LENGTH-CMAC_LENGTH;
++			if (noncelen+CMAC_LENGTH > length)
++				return false;        /* garbage packet */
++			outlen =3D buf.left-noncelen-CMAC_LENGTH;
+ 			//      printf("ECRa: %lu, %d\n", (long unsigned)outlen, noncelen);
+ 			ok =3D AES_SIV_Decrypt(wire_ctx,
+ 					     plaintext, &outlen,
+@@ -424,8 +428,8 @@ bool extens_client_recv(struct peer *peer, uint8_t *=
pkt, int lng) {
+ 			if (!ok)
+ 				return false;
+ 			/* setup to process encrypted headers */
+-			buf.next +=3D NONCE_LENGTH+CMAC_LENGTH;
+-			buf.left -=3D NONCE_LENGTH+CMAC_LENGTH;
++			buf.next +=3D noncelen+CMAC_LENGTH;
++			buf.left -=3D noncelen+CMAC_LENGTH;
+ 			sawAEEF =3D true;
+ 			break;
+ 		    default:
diff --git a/meta-networking/recipes-support/ntpsec/ntpsec_1.2.4.bb b/met=
a-networking/recipes-support/ntpsec/ntpsec_1.2.4.bb
index 294a998602..14ac0b4fe9 100644
--- a/meta-networking/recipes-support/ntpsec/ntpsec_1.2.4.bb
+++ b/meta-networking/recipes-support/ntpsec/ntpsec_1.2.4.bb
@@ -15,6 +15,7 @@ DEPENDS +=3D "bison-native \
 SRC_URI =3D "https://ftp.ntpsec.org/pub/releases/ntpsec-${PV}.tar.gz \
            file://volatiles.ntpsec \
            file://0001-wscript-Add-BISONFLAGS-support.patch \
+           file://CVE-2026-121506.patch \
            "
=20
 SRC_URI[sha256sum] =3D "443e54a6149d1b0bf08677d17b18fced9028b101fc2ffd2c=
81e0834f87eebc7d"
--=20
2.55.0

