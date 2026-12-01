Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5866.1796107476536648934
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Dgw0GF2j;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=iJeJ8rj8;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LUPr1946705
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=6E8xclnNxk0
	nIBKNzQ0QoBCO9+Hr/PauHSC2hgGsEiU=; b=Dgw0GF2jN1jS3w4wiLW2TSOOCBn
	92Vz6h9FTS0oY1hlH7E+uQaBfwunUdV0gAE0gejmPXmlhQZMepjqm3VWi33mRQQW
	uNlcn80TVwj51fb6KVdDbpp3sAf8mlf+zwpsG1l8UobnP/bihOLz3RzqHSpkNyT6
	8Htln9b2vXi3r8J4xQUaio3K7JhfJpoDIvFCo6T1lpHDnzX6Kk49hPWKDbh4xdSr
	9pm6VbPT2YrQdLNskPMlBmPi7Ofgda+2xRzH4qQCROAK/8ITWq9lLHYMa4ZlusGb
	9y6clYZx2cjDLN2a88pN4xZeyadBngjEdBK09Lku9vyi0TJwEHyPy2l7GKA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphtwwq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:35 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso11260548eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107474; x=1796712274; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6E8xclnNxk0nIBKNzQ0QoBCO9+Hr/PauHSC2hgGsEiU=;
        b=iJeJ8rj8G7onmylhXGRfxcGgvjfLfc58rzCv39DR+u9xRjrOSYUlHGNJxs/LjG9Q5T
         kKXvd7ykLbkayXI7SyUZ0Z+Nm3XfB2lH28ipGqvLfqFvBgH0m1xsCxccINBDwoDd1Vg1
         PHnFpStQbmvYjhws8eYYptgzz9B6RUjywodnu3Zbfstm3Dyz0mEDE5fCc1ShPUlufBni
         I3rz7ZzEl7STMrvenFsQCx+i/nmT6kcBAKE7I1VXPsPZKlXbwySnhhxrtx/jfQSzEo24
         ZqrjOKF56Zu5DdY1xpexq5We+Mar+l6kGgUYolQen4s5TWjsw128kOLE7wn5bqChtjgV
         I4VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107474; x=1796712274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6E8xclnNxk0nIBKNzQ0QoBCO9+Hr/PauHSC2hgGsEiU=;
        b=gevSlpXtqfvTAE1BOSC/1pJfPy+3m2bX18EY57ryvjQEW26H9ueNv1wnrXrmm8YbxQ
         OZV7tMFUjTcWVxuiR2+Ezh4CoQixxZvu8bwCLO1tnTz5XIo4eOh3Isk+D4pgxeDb5A2F
         +jr81D4GiNhdjjsnykjpPRqdvsm5kZl/ID/Sq8pxsyymRjbBw44FRAPNG6qspItelTru
         lUiwsICs31/Vzs4RBqzQis48xbf6ZR2jb9AZp/tddbzWP9RbH2lYAY1W9tzDtPfjdWot
         Y1HjwXaArRb6fP8CBDNss7sfvouhEQWXNnzVN455tufA/a0LxPuzFV6CgOOxRSUqYX91
         336A==
X-Gm-Message-State: APuU4Z9ZU5aHtgnhiDu4mmmrPaPtBeHhqhorIy4AQv2eDxSYuJ8C98T/
	fhX+v0vAYXmdWUEEVC6HP7LLRIFZrNJWoJV2v1f5ibOeU5JyIix9L+HtubMn1uLe4WF+1G2ZzWb
	MSKy5uwfSbeNLYF5KJQ8y0OkkAXuZha8hJvy6WQha47Zr1JM0moA0d9KGPeQuf82aVvUR8+dT6w
	uypXexTIPU2jIeEuVCA6ed5g==
X-Gm-Gg: AZFdTZevxBE6NLsUfY0LYw2rF/cJnt0bUuiYrjB/91sjz4hdo1VhYJhPrCbbIyMQFuo
	PMk74o5tSF9YkSS2gHGvHOsdH9wNwqA4SIqFcaBrdpOwb6Bol+qCyqVuKAqIdnsfoRk/iflWDlF
	0UoeTvG1Jw0dEL+YWeh/1bloz8GqzqjCjZsFOluxyOXIgdMvRvycQjtJmEX8ERP3g2iJXNLoA8f
	v9pK7DS/nxhVhV1CfLWRtjZ/qeX/fW2Bc6firSYH9K8WFJelQUBJhBlzUv4nMI8X78F3ujvcGep
	ce9cfKiXvx5i8djE0McRy/21nkT6MzZ3s8xhVGmK0Sewtf3S/mVuRyDBMg96gTsACBVn8y5dJLf
	lqB/KrHrcaIRhkJOXBXQgIKTO92nVjkkOnSct4MW4EcuLvxY7Fwr1Y4dH6ygQ8844n+9WUjx8jS
	cB4T0e
X-Received: by 2002:a05:7301:6e9a:b0:37e:9a3b:76a3 with SMTP id 5a478bee46e88-3856f14b9edmr34970368eec.11.1796107474016;
        Mon, 30 Nov 2026 22:44:34 -0800 (PST)
X-Received: by 2002:a05:7301:6e9a:b0:37e:9a3b:76a3 with SMTP id 5a478bee46e88-3856f14b9edmr34970353eec.11.1796107473504;
        Mon, 30 Nov 2026 22:44:33 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.32
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:33 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 14/45] libcdio-paranoia: Enable linker version script explicitly
Date: Tue,  1 Dec 2026 12:13:30 +0530
Message-ID: <20261201064402.3934788-14-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0e6cd3 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=iTciPGMSXKlRyHR6BNYA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: VIHqlDXtmT21CXk7LtNJeKqI5pNy94mn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX+5iTMKoGjHdC
 5IfeeSx0zS00Z60dgzOisUKppHSnVsJ3ngbl7Wz17PLOnzAvA2D4NFzqdox7mMxCrt8yLEhlmqj
 oyrT9BfCZb6/QWH/yfE9UbAr6UPUoB8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfXxGAYUaSQZtqL
 iztg0RO9SKQS0V18Wm+rXS93ky9X0jvfDqd+BPMpkeQDC5gsmiKVDfQSAxgAmtAXt56TXDGJMJM
 0PpjSm4o+3NZzJecZOHHfx32gomET6tFMFzPnMRqc2eGRNvoTPtmhAfDhVqgXrp7j4Fy50f5sek
 fYYMaHndlHWHoSPBz3UGKEnsVF6+J9GJNU0UQE+KSfOU5/2K42m/cEX1cMhu8MVfvDcGHt2fKVX
 Eu1vVKMaTnjezKOA5qg2q6gbq5tHsH4MrGuEm18i40oM4+nGPe9uvz8aWkLOunNvLIYQnbZlr1E
 LRJPsAiSFruZgkmQDow64G4ePh/m7gdXqcZUqORCXwrwvnm/OC2dgChK2JkqjFIdY6p+HLrtJ9D
 yhTPt0Zoqizu6+gMNxXf8GfhAHr0N033ucrrU4E4r7IF9cSNIKCbpZfQyNqWgjvxxV7pdynoO5q
 GPwB+plEnMPQybG8VPg==
X-Proofpoint-ORIG-GUID: VIHqlDXtmT21CXk7LtNJeKqI5pNy94mn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133708
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

configure's linker version script check links an empty program with a
script that assigns versions to an undefined symbol 'sym'. lld defaults to
--no-undefined-version and rejects it, so with ld-is-lld configure
decides version scripts are unsupported and the library is built without
any symbol versions, silently changing its ABI. Consumers linked earlier
against the versioned library then fail file-rdeps QA, e.g. openldap:

  libldap.so.2 requires libgnutls.so.30(GNUTLS_3_4)(64bit), but no
  providers found in RDEPENDS:openldap? [file-rdeps]

Every supported linker handles version scripts, so enable them
explicitly instead of relying on the broken probe.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit a433a50b22627a5d5fcc5a8385b231481729b307)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../recipes-multimedia/libcdio/libcdio-paranoia_10.2+2.0.2.bb   | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-oe/recipes-multimedia/libcdio/libcdio-paranoia_10.2+2.0.2.bb b/meta-oe/recipes-multimedia/libcdio/libcdio-paranoia_10.2+2.0.2.bb
index b880f3f090..3fbd40e7e2 100644
--- a/meta-oe/recipes-multimedia/libcdio/libcdio-paranoia_10.2+2.0.2.bb
+++ b/meta-oe/recipes-multimedia/libcdio/libcdio-paranoia_10.2+2.0.2.bb
@@ -15,6 +15,8 @@ UPSTREAM_CHECK_REGEX = "release-(?P<pver>\d+(\.\d+)+\+\d+(\.\d+)+)"
 
 inherit autotools pkgconfig github-releases
 
+EXTRA_OECONF += "--enable-ld-version-script"
+
 PACKAGES += "${PN}-utils"
 
 FILES:${PN} = "${libdir}/${BPN}${SOLIB}"
-- 
2.55.0

