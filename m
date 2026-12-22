Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71297.1797931805884721704
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:30:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=FhX5Zc3k;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=cAVoRvIM;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BJpS3259913
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=vFrSIv7mz+E
	11PLrxHFlDxEgFaqWMX7OzKf6dzv0g20=; b=FhX5Zc3k6S1M5vKogMGu988jx74
	+JvSSKvnM0a2Qpdbeeka7Tb6OEre3i2Mc6FyQkaEEWAOMFqrbQuY0cd19EzLGhZc
	bZoc9QmNx0ZDUCj27zqYbZNRc7VVI4zonFe1MSDy17cS8bCOCAJCohAQz0vpEcCm
	Q04Xh0nvSekc0A6NJJnUEZeYrdiVKOAKLZwqe/o8WlXjrAlvElvfYpdeJ0I7mqr0
	zewN/cI/m4ai6SN9bMy6m+58E/uVOw8quOh1CT5NvOsm+Lcf6HsrCBPLr4SjTQOF
	p0bU5dMEj4sLf6aTXFrntupTPVe0GGB7CVnb7WFAz6qpu7O/AxStihbPdsw==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbuga549-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:05 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-139b62317d0so1640032c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931805; x=1798536605; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vFrSIv7mz+E11PLrxHFlDxEgFaqWMX7OzKf6dzv0g20=;
        b=cAVoRvIMYJDM1waOPhCASSCWSRuH6MlQ/7GIxFxdZiQCdhT1sS6kH94BA/QKCuyNnP
         SzCmRyJXisaRunyzvSUsmxBNyyRREDgWNZy+Q87fyGUNkCShkWfTFJgs2wI1b7V32Aqe
         XDGbLbFHE/Y7de5tRyV+fA6ECuzT84uwIKdwYR0j32LVDCBwilu/fhmAQfuBrn3LabxB
         W6fCsI9+mjTuDsHyKiWqoGIpeS+585uOn5rvyYvwTwB+ZSGErIxtb0WulvQeqg7DLg/f
         oHQFINBCVosof8M9lF9Tnfq86Ehs2RjOMLLo/m2RdonNI2XMHIocYOHK+wFvZ3fPdMy2
         qYLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931805; x=1798536605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vFrSIv7mz+E11PLrxHFlDxEgFaqWMX7OzKf6dzv0g20=;
        b=dkIrtt7av4xOxhpz4nhX8vJ/bsFj69Ny1ukL5eimiR0Qj1aMY7yBRmAWAdupXVFntD
         79HwdY/9d87+sCHtMVqpR5KnFaa34b5jGj5gUD+lAAsvMzr9E5kO3mmOvMqt58/87GCz
         nTtxdHVvENWXoWFYqXesYX7F9RHZG7qFtltL1kvoqBZ2zAOcs8EM97dx3L7BiDSxx6kW
         RQ8GXiPw0csMkEtAQElepqOzyeaflp73W43qLiX3q+XOmnuVH5jOdoCM0OY983xdqB/S
         FfcTX1E2MWz7XfpLeCWd+AYR9HELynsxeLO2jA3I9WhiG7SYPN+rjwd4hWdFCToDiO+h
         wVTw==
X-Gm-Message-State: AB4q+uHML8nqrqRknERBIwnsugxXQ5JrWuo4b1Ciolzckdenm+Ga77NK
	PBsF8SBrOeUZhSU3YnsxJ/oJEI+wALj7VtRYRPlSN9TWBFbops++GNpvWrk0/xOHhIiABLI3pEx
	bfpOrKfwgajk0npu8dCj+ueRxXJd0KoiX24DLT+OdWmFtyTMtrTbQAqAhJVmkXbu0a7HxseMtHL
	i4ix9k+y6cvNQqowYbRFnJ5g==
X-Gm-Gg: AZFdTZdMqpi05A+wS0zpVN5bXhBL1p2iCsvbacqraw1NnAVp4OVNcAHbnWfpmGjcrl9
	MEkK1J4uJvt6ObjUs0ywm5yTZOb4lh5GHTc3AMM28bPPMpgNi/8pFK2yPqVsz4W7ohWmEpRnPOL
	Q1vZP1P50T5ofPXLKiF6qpk0dh+RWPFNd4pZP0I+u05cufZAvPll4kOu/BBzYigXWPjeof3FDA6
	R83LF98BZ8XybzUWqbZkH/pyyXWCZn45+gomHdyJUthZrdWDI+Pe71tPJTs4R+sMmOXOGvBvH1H
	b6P49ckNxsIyksACSTLWrfg8+/lrUe5P3HACE/0fkNzCYQSbeykGnBZNFU13rDL9SClocXU6aln
	Kj6chmrPV1pPJNjSfdL8AXb60x/8dThJMfKNTAjjA9qbVv4zwUJrsqOybTE51dD7eRCNAPFxvRF
	0aRLFgpgrGHMqIVUY=
X-Received: by 2002:a05:701b:465f:20b0:1ba:97e5:8d82 with SMTP id a92af1059eb24-1c9b96c8de0mr1435632c88.32.1797931804662;
        Tue, 22 Dec 2026 01:30:04 -0800 (PST)
X-Received: by 2002:a05:701b:465f:20b0:1ba:97e5:8d82 with SMTP id a92af1059eb24-1c9b96c8de0mr1435609c88.32.1797931804129;
        Tue, 22 Dec 2026 01:30:04 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.30.03
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:30:03 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-webserver][PATCH 45/56] apache2: Upgrade 2.4.71 -> 2.4.72
Date: Tue, 22 Dec 2026 14:58:41 +0530
Message-ID: <20261222092853.1254691-45-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: EkhpY1eN4qKfBuu9_ClX2Hv5rybxWGEj
X-Proofpoint-ORIG-GUID: EkhpY1eN4qKfBuu9_ClX2Hv5rybxWGEj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX8Q0QO/d7kq2U
 zHLgo7I511wgJ7whSAqCq72wOrdgmqaxA4mSP630TV1FukwPu2IPTATzclM5sN2M6QAn325GwNC
 0zeNgygpZc5daAugx78e6yhBhDLZ77s=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2a431d cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=T5iEy1BEXTgwuMSo6C0A:9 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX8hByNvnfALPK
 MspFHle5Zxy3EtX4u+T45/DKcyEvy+taWON9fbTDDnIRVoERGYEdP1NfADILZt6vCvX2QBSeYni
 wJAE2wRrQzAN7BuhIwSUwjpVl0nU5NP2sFpS9Y+s8r2wIhSbDolDZYYHax8gmmo9ILuk6T4bsN1
 oonkQkSpKgyql6gf1p4vef1YR5npDdek70bcH5+ZwmtgyLVBsX9+d0mUc0FWH2IXQhRfX+rZ1MF
 ssBJaozk8M/rylB8gg3JTTUUyudy2ehHMoUa1INCGLJhuviwcxNbqBTOVVNFoZBZjRkh2mlh5mw
 KiF1j94DVc1rll50ZFaDdRiBdsvbCv++0S76eHYgagdVkjFkOvNbQYDUooZ+YoUjAnFxxq/iHcl
 osdQxnd/mZH3MSiG0Iqatlo2Wk6SOuqzUlANOoAyN932OVGL9u0YgZVohikcYE9nxMTRf6eTghb
 YYO+UqKXuzSwMkv/Jhg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134841
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Security release, fixes:

- CVE-2026-58577: mod_http2 use-after-free in nghttp2 user_data
- CVE-2026-141404: mod_http2 reachable assertion in stream setup
- CVE-2026-140065: mod_ssl per-directory SSLVerifyDepth bypass
- CVE-2026-138785: mod_http2 race condition in the allocator
- CVE-2026-138782: mod_http2 NULL pointer dereference on an overlong
  :method pseudo-header

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 1e38744904889561de9829f8cc8b891c9b1e621d)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../apache2/{apache2_2.4.71.bb => apache2_2.4.72.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-webserver/recipes-httpd/apache2/{apache2_2.4.71.bb => apache2_2.4.72.bb} (99%)

diff --git a/meta-webserver/recipes-httpd/apache2/apache2_2.4.71.bb b/meta-webserver/recipes-httpd/apache2/apache2_2.4.72.bb
similarity index 99%
rename from meta-webserver/recipes-httpd/apache2/apache2_2.4.71.bb
rename to meta-webserver/recipes-httpd/apache2/apache2_2.4.72.bb
index 35c4b2f8b9..f8684d62dc 100644
--- a/meta-webserver/recipes-httpd/apache2/apache2_2.4.71.bb
+++ b/meta-webserver/recipes-httpd/apache2/apache2_2.4.72.bb
@@ -27,7 +27,7 @@ SRC_URI:append:class-target = " \
            "
 
 LIC_FILES_CHKSUM = "file://LICENSE;md5=bddeddfac80b2c9a882241d008bb41c3"
-SRC_URI[sha256sum] = "2bc5da5a33c247341de082717d4ebcb5cb49e8b73a05b7fddf7d5d6dc2f8de62"
+SRC_URI[sha256sum] = "da1f6afbe82a8f4425a0b1990c7faf1f8dc0432e12ed540680c6d9054ec37051"
 
 S = "${UNPACKDIR}/httpd-${PV}"
 
-- 
2.55.0

