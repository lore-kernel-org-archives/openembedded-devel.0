Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71273.1797931763607601554
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=b83znu6k;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=LfYKhwo4;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BmHW2187617
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=TcpK629OfDv
	4ZHpX9gZeDrA6PHlc/n4aFEF5u7R2pNo=; b=b83znu6k1DFQYOtzJl3JkSvTcBK
	HM4E6kYcFGszlyGjKlZSPfsCCnT4i/dsf+Hi5brX8bGXftJWMo5I1DHlF3X4iS1H
	Lr68OUgyIpqBMj+21L4pGR4HzRKUPNNqKD6E5YJA3BfTFTaprP1x5GrgjFyyWg2N
	hgl8v2nr7nw2pkrgWw2j5gaZ3L7O7y2ed6lNn6U0lx/9nvR+GRmZtguuO00DW2Fq
	03V8epeiXGz53gpY/v2fXpAhGt+QCB0YJQIfvjmhxRVTarqulqkcT/EiYejXpOlX
	Q25LZGnJ2r1uFUGY5Zu2sPhlcF0Iqxv0koBHALDd6fcDQIBw7XPv4GkunEQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc40218-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:22 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1383723dfddso809697c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931761; x=1798536561; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TcpK629OfDv4ZHpX9gZeDrA6PHlc/n4aFEF5u7R2pNo=;
        b=LfYKhwo4wwjcHI2bgR8FKoZMU0My7Q0CR5UV7bbk3DayCEXHMfVVbXLiJJZYWR6h7T
         qK6vRRAMi7teZn1kWX6hQ+R6MDxJ2ql05CGURkd8gswIfdT3Vjgr0DTzlo6pNv/lHhQl
         5Ja9jWM5za57yCWcQbOpRRMirIA9gLGVDXuv80Uv1OyrxTfrGBFjR/BlqxB95bL09Q4+
         BHtwEoWA/rmBXLwn2186lcEGrLSMFyQPfEin4x/J2d4GZjV7+gmIoBsUE5rFE566ubWQ
         FU2wk2VcwzuDpfSqdeJkvCHMJhhBiJDkCihtN+GD88VyEQvwY1m5RsRuvO3RP42j+k/b
         3HjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931761; x=1798536561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TcpK629OfDv4ZHpX9gZeDrA6PHlc/n4aFEF5u7R2pNo=;
        b=ewQM0+o+nQps1OKkiNzkiP1TZr+fyYVJQ3Tvgsu+DARlNJz7prh61ytNh2nn2lelNE
         3e8ywXrFCMUAqjt3Tb3+ixW+P8Fkqy4ZnWhKyfyvpftV+CSxUyP5hCCvIfdLLotUwK4j
         a85X+TN5SgQZ9+21wKl72ah+wLbK7SIKUXb4+E4KC9Cq/FZVbgrnaUV4wzY0AJENnM74
         aNJCGzVJVXBFp0U+LjIONPKMx38UjCDn6nDwuu5c5Kcq7e/CoZRKnvYGaf0b/ykGMsUs
         BlaMfakN5Mi65JOrcMSQJ/w6PUWuEiNt1DPQln+QROlYu43Tf/VR5BPhDSJFcV93QiO2
         qODw==
X-Gm-Message-State: AB4q+uHkoqSgTb8SZ0fpvw/2fskDxJm9VXFNFhoyPGv7JViV8/VD8Cqg
	/jyPmTqftPWSK6Vmwm4D9M4TQFALpbXls/DBNQ4pZtwXcg2pZfH/6kFBSM3dmeEjAm/mk8JQo8I
	/XPVOR72oFU7Q97wX4FqQ289bFsjdf0Pk4MBcT3GRtKnTjQgdEGzQbFfcrcz+0RORGt1Pn39c6E
	9uq0hgnGbI+7kK9IGbxsvj6A==
X-Gm-Gg: AZFdTZc+XUl4esoXQoaW2KKX7ErIifiEzlh6VdbtT8iz0phrbFJhfejamoAOEtPWBV6
	EBVK5fvieGV2PM2hgC6dn6AyMAjIQQgJHgSuxJ2zfM5XYbqPeCivTHgUsurfykYjay5Gkide3rE
	1ZHvPSYPvGC75yIH8wfY1wO/wEEU2hAPGzJTyqOppn3LsCsblOzgj+B044ypkh60Ows1x89AR4a
	CVPo8k3rKxpOEAdWq7BRhfj/TMbegGP/JcyDJNiELqL3GA+OPXsrSIb2+P6eyDuZ+Z8e4wLR7Yo
	1cIXiArbxHUNK6/XWs0DvaKjeDm93KldiUlX1iMGLUr2FkRSK44YfeirGUUcC+apxDzdi/Mt350
	VDrpBDuZRoeXzCQaLJYFecuVRSqF3AFl6UDlPLkSRJjAUJkRSJBV5k5MTMWisn8ttDccUo3B22U
	NB75CQVIIIcnKhaMw=
X-Received: by 2002:a05:701a:6985:20b0:1b7:7bba:4245 with SMTP id a92af1059eb24-1c9b210a03cmr1329921c88.4.1797931761403;
        Tue, 22 Dec 2026 01:29:21 -0800 (PST)
X-Received: by 2002:a05:701a:6985:20b0:1b7:7bba:4245 with SMTP id a92af1059eb24-1c9b210a03cmr1329899c88.4.1797931760851;
        Tue, 22 Dec 2026 01:29:20 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.19
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:20 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-networking][PATCH 16/56] libesmtp: Fix LICENSE to LGPL-2.1-or-later
Date: Tue, 22 Dec 2026 14:58:12 +0530
Message-ID: <20261222092853.1254691-16-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: P1P1LM6-c1HrAjceMJW-9SsRRtrnJu8z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXy/un8aiW/ZI4
 doIAtPzj4WHO4nFJsIpusLqMwQOahmq0CGX9MzYc4ygieHgNunBwkXYQxeVF+MfytCH6nLlmngc
 Fh5ishdU94ZFPYBueAfRLilBIMz9fPn+RlxGA2L2AHOo4IXhzht0mOPoNotFnRaUEDIIJx9NO+z
 IEUYaurWEhHx9tK6747GNDJaHmqVY0oQOni+YqUA5ZPJzthwHLa3M6/xYjOOmvcOgIrMUjLYp9N
 YihBE3aJzHz8geqzfn8Y0yVx/9cSLM+6UeXZ+eBD90z5nkZQJf7OpvdZniRfSK592S2QXI/oJUj
 npniEK2Ie7OkMLZjcgSc1Bvpq1Xw4K7qvBeo4AzRpg1X5nLOi1rdfXBnFPriBYKvSu9NbO/JG4T
 IQCEJ4zhEA/XDClm23vw2RyCU+S2sjYXUNCDqxZ1XZEr8iIoqu3KBNpm8IXOnAT9VCJER+pTTS+
 AsV04MxmT41k0CW0eUA==
X-Proofpoint-ORIG-GUID: P1P1LM6-c1HrAjceMJW-9SsRRtrnJu8z
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2a42f2 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=GmumcQFWAAAA:8
 a=EUspDBNiAAAA:8 a=Wlf7p3I3yOauKUfUZ6sA:9 a=qcg49hLlgF0N60+LroqrWnV/Vu4=:19
 a=vBUdepa8ALXHeOFLBtFW:22 a=BC9yOnZeDE58sXu6GvTu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX+P85BUN9pq6l
 sZglgNNUQQCj28GIzQD/LEAJcJDkNRjlCw1mQW0rw9uPrqtk97TNstItUkKgxSF1ABecylDxHCD
 fCIK+GExxlNTBsEqV9MVsvRbP0YiCrc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134812
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

The library sources say LGPL version 2.1 or any later version and LICENSE
is the LGPL-2.1 text. Only the uninstalled mail-file example is GPL.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 44018bfe3688b2605f4ec5f43772c501fe110002)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-networking/recipes-support/libesmtp/libesmtp_1.1.0.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-networking/recipes-support/libesmtp/libesmtp_1.1.0.bb b/meta-networking/recipes-support/libesmtp/libesmtp_1.1.0.bb
index 50f83221c0..3946bf8c1e 100644
--- a/meta-networking/recipes-support/libesmtp/libesmtp_1.1.0.bb
+++ b/meta-networking/recipes-support/libesmtp/libesmtp_1.1.0.bb
@@ -3,7 +3,7 @@ DESCRIPTION = "LibESMTP is a library to manage posting \
 (or submission of) electronic mail using SMTP to a \
 preconfigured Mail Transport Agent (MTA) such as Exim or PostFix."
 HOMEPAGE = "https://libesmtp.github.io/"
-LICENSE = "LGPL-2.0-or-later"
+LICENSE = "LGPL-2.1-or-later"
 SECTION = "libs"
 
 DEPENDS = "openssl"
-- 
2.55.0

