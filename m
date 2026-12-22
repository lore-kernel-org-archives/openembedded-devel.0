Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71289.1797931792862511745
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=EdIAOkpy;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=fjhyywBB;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9Blju2187588
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=OgpbO3ep4Pa
	1Aa6Q3Bq6tiMgfmA29a5hgh7EaGirvfg=; b=EdIAOkpyViABR5VHxf7/vOAUjp7
	HpdzQ+DC+eL+zfRdCA4s/sF/THENhY43PGwssdOcN+W+tGozalvogEvka8ZYca1G
	LzY3aqyF/+Aslh4YQdjZLGKPaRtgvz4KnG/Gs+St8gRjVwWWlUtCdoRfgW3WhRAo
	UxqAv4Wm2ZHs8kxq47+rUDkwGimXo5Of+E+oWYdoBnQve1VSBV180FhiMBA2rpEK
	GxWfSa0e0fLJewQkFZ2Afh9yVNkRnJC1vie/E7wPpGKdERZtjJFO3V1fhAdX9Pqw
	friUZklJlAtFSHyp/GBis41F0aGD64qqWWDDwO/WHko5nj1FWct2jJMsUVw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc4022q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:51 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38ab915dc72so741754eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931791; x=1798536591; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OgpbO3ep4Pa1Aa6Q3Bq6tiMgfmA29a5hgh7EaGirvfg=;
        b=fjhyywBBFTpzUcQ4fGUmD4TZcIf++5qN7jhC/qK+z7af7d8APJAD1fqhdAAgRr08+Y
         LuQGFma/dMthgL6gBhWUPisIsjFNFAXN7/El5ZePXkztrETdh+tPO//hK0odIQKCdf95
         oc3SG6yT3uU8sg8mQ17Jy5cfX/RCMWQSVE95oNtVktOhwITsh06sxQPyGN4Wo33L+XO4
         IVbsp9V6hal04YX8GK3uoIoWeLe7adW9Ath9/Y83s9NjE7N17EcFJN8r8sVAiOY/iOP0
         A3Q6zYlkD7g7D63QHFero/0/v8mYwlHL9y4xc7nzKi0iw+SDqhyUoBLz9B8ukUalqHYs
         ic4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931791; x=1798536591;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OgpbO3ep4Pa1Aa6Q3Bq6tiMgfmA29a5hgh7EaGirvfg=;
        b=ZjFwWgwNnyMmQC1clpoPeAejZvfQfIs5VJrx73/RuvyN5Zmo9okMfuBLFQz2m95C9s
         oq8Bu8WpGAcRcQvUHgSW5m7qsgaoXxaF7XL7PLZjuebZy57w8o78/98vY8nt4ASC1nie
         VqHkOVS5uCeQhmxysDLISF2gRNrYIYxl8H9BSRFZjC47Y5uj381xGkrOk02yxZOrTsIB
         bkVF77TWINL2G2/kunB8mGqMu1QVN9N3Hni1TDdpNoT8DXLZCnPmq7tH370nBIMVUSbS
         YcmidZy1j4WPUJ4AN6pQQpM1DQJHckiPNTZZ/jkxYYLfx0Z1hf1anw6p40F/ijIfBLuh
         joDg==
X-Gm-Message-State: AB4q+uEnO3wZWrP42jO2Yari1K7lNmNAiGwF/tED5gJXfgcCTj7kioIC
	UL/rg22Dx+M3KW06XMiUYj9xENyLWqOSiTthWpH3KDipUcbjnq6hpmueLTyYyuU4J+IF3BXxEf/
	vMzh2L6/5BjheGbGKpe8DV/NhY8Lu2YnhyEoqSbo95UN9gZD3bxSDh5p6IM5X6TSyjDwpgSkZ/C
	+bf9tZw5j63AxQ0BfpwJ85DA==
X-Gm-Gg: AZFdTZcDqwl75VJvvYigWdATXY+2Cj8oDGsSx0vkrSx9aXvtXJgUDNyzd5yqDVLl13c
	Psn0YpcFIXgG2l5YKE6s2WlK0Z7NVU7PH49zDDVFg/Ofv3c498kBvAMAMCwFIxVqRahAvu5ya/0
	4UQI38YTLj9qFgCSuleHb+ZEdaYSw4W8UXTME/xGcp7jKro76UAu9f4it73wQFhdWsjdB2y7lt8
	cNXnvVWQUikVG7q0uwffbstYak2TNM4ShvJ4FdJMDMllmpMUmrlAm8AXmoxo26N9SByWSmLT2Cd
	QzQHS3StP+ZIVBjgVC4sE+mbxWO+PjNFzyYAImJH5waLV5aHGx0WbaJfxRDER3yN3kCeztVL52J
	idcGZX5lSfHrm6rmedC/GodRqfVrNvjMKLZdQwZ+fiAAX1+CGryatLl5FAdXdSYSfqWSbkx+rBk
	iwbXygcCyPpo4KD1U=
X-Received: by 2002:a05:701a:8144:20b0:1b5:4401:9d69 with SMTP id a92af1059eb24-1c9b874dbe0mr1239915c88.25.1797931790795;
        Tue, 22 Dec 2026 01:29:50 -0800 (PST)
X-Received: by 2002:a05:701a:8144:20b0:1b5:4401:9d69 with SMTP id a92af1059eb24-1c9b874dbe0mr1239897c88.25.1797931790251;
        Tue, 22 Dec 2026 01:29:50 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.49
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:50 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-python][PATCH 36/56] python3-gcovr: Add missing runtime dep
Date: Tue, 22 Dec 2026 14:58:32 +0530
Message-ID: <20261222092853.1254691-36-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: dGbFxNSVN15GIIXDKzUx5iCIp61Dtzih
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXyN2M8cLzpgoB
 0tnkWZbhiPlH/g8qyTWLBTmriKuHel1HGBvMza2CiR1pudI6w1baOyPozdiB4UTSg1hmgwb7OJU
 kcw+R4QAJkA1W8M6upJK7WVMu03QHGrUCIl/WV/Dt8B4EEoKUXJxuV7wDGjjRN+pvFbxdDcTNWK
 N/ofHUiI/31cqijrUkEeFm+xSJcDTew6GW2uCPpcX12esibRnhsQmtHBE8a2IlZQLJtgeOwV5hq
 lso4ep9PCgS7s9YhhD6ERQnhkQvFJuDrQYicorLh/TpsMYnSG6Y7gtQqqLfOAphwAtgLuGPE5T2
 9zaIYZuvg57BArAOgapulxgWzgVOgjSH/0fhxBD2e8p1hA+fWt4fmk5p8cbo1G411GVN5yd4788
 s9JBhgX0NxaBnHw0usIZORDnbIJpQ6Zch9I7pPOCO74Il2aHe6/ID1tH5J446gkHlAZzVqBKCHP
 mkTS5v0FYli4SZAjtwg==
X-Proofpoint-ORIG-GUID: dGbFxNSVN15GIIXDKzUx5iCIp61Dtzih
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2a430f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=NbHB2C0EAAAA:8
 a=EUspDBNiAAAA:8 a=NyIsHbORx7ssiVks2aQA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX1oN1tcDeIqUQ
 XxfvxJiGZxSlfrolsSmUPaDAWapjh4xj515LLAa7cVGAgNWEAezNdo0NxJv/HqpV6iSnyijVDFO
 iDjeTZD00QeaWYIk+9Jmi8cFZRMScoI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134832
Content-Type: text/plain; charset="utf-8"

From: Colin McAllister <colin.mcallister@garmin.com>

tomllib is imported by the gcovr module so it should be listed as a
runtime dependency.

Signed-off-by: Colin Pinnell McAllister <colin.mcallister@garmin.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 15b7e82e3fe7efe3a4d1f51b20984ceccf92e4c0)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-python/recipes-devtools/python/python3-gcovr_8.6.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-python/recipes-devtools/python/python3-gcovr_8.6.bb b/meta-python/recipes-devtools/python/python3-gcovr_8.6.bb
index 3098681bef..d6743399ea 100644
--- a/meta-python/recipes-devtools/python/python3-gcovr_8.6.bb
+++ b/meta-python/recipes-devtools/python/python3-gcovr_8.6.bb
@@ -26,6 +26,7 @@ RDEPENDS:${PN} += " \
     python3-multiprocessing \
     python3-pygments \
     python3-setuptools \
+    python3-tomllib \
 "
 
 BBCLASSEXTEND = "native nativesdk"
-- 
2.55.0

