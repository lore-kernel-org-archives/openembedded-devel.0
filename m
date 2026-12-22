Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71278.1797931772567439177
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=U+Tbze/y;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=G1+Cc3Hd;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BIF9609744
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=yCqBMVvKKwH
	Lw8ydOrz/Y4GFo+mebk1q8C8S8P9eClg=; b=U+Tbze/yQ4shvbcKk3Xs4Hk833L
	sBXOCQp8NT0QJMi7IQdNvX2T7QL5Lh4A2ozx1QBtUb9xYl2c8WqozjvNRvcAMlNk
	MVwBTBO8S0HV1ZHgBx2h4M4FTv+cjuPVhUKmlXRVuizZmQxWiDTwmIVCBOpGLS/D
	ORS5qU8vyw2lvw/lv2yd1m1QoSTtVKdio966m2s6RfdRwM2bQ9BkdwesS0+QZyvp
	it+Dr8kOPCHJRtWtmKm9OQ988GEGqzTczsueASKA1SUcyHlV+GQodiUotWFkrJbo
	OPbo/s+521UlqMIYUmXjC2fkwEABwmtyIJpkfSb2nXKTOhHQUiIpShF3WmA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5t91gr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:31 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a9d455ee4so1419873eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931771; x=1798536571; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yCqBMVvKKwHLw8ydOrz/Y4GFo+mebk1q8C8S8P9eClg=;
        b=G1+Cc3Hd7C09YVDH6KfiSbWLbNwyRb5SNj+/Y/dZ/ARBAwtrskqCSbqFD/uywQmGeM
         7SRoF9yNvq06DhlBrMJTRFgrW9lMyawfve+3YDb7QMw1jnQM3mTAI8IRMfLzvF5cKy7H
         5E8Vtgo416ca6svF7FRwCGYiYF5EFN99xCGSbG9smOQ72Hxk77YRKS5EEeAZgnQ4vNYv
         /1nXPDwSbDb2fbRAzp4rIRAEko513oWzhlHfGhTMhDvH3+Xksx0D8zWCD2tGQ0S0VBPI
         wxlFFhkOhbtMrPxbSfXNtfGr4JeKjz9+FpJxBX1pOv1qE4hUL+SyniFCd0M8eiChRzIz
         xe/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931771; x=1798536571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yCqBMVvKKwHLw8ydOrz/Y4GFo+mebk1q8C8S8P9eClg=;
        b=CreLDxp67J5YVHEKLhdlmXh3Socya6HUyQsOkacYmG2Cjv5paPVjoxVHS95XP3pkn0
         j3qkIUWKmj4kVfIhfaif64slSovuDqI99zBj6SNOOMv3SZU03fwiXhNHVmU7DzTtSXLc
         bo2lDI0tVYTRm1gvgnWtkZYKo4WTBOFQstm9jb2Pw9xVEUgtZtK3CDGhvSY3HSry7iQH
         /ZxdcOtOZw3Lx6PVhHf2b55pqhE6dKQjf2X6QbVVs/RivnCBLsUz1Sr3hGxAro/nlMAo
         lCNh36fVNReMOwtX0fLXZLYf+4yb+/wrF8EqixV+gsAR2x8wWTf5aj7Q0ZL0HZPkEQUA
         WFZA==
X-Gm-Message-State: AB4q+uFcwFUcgFZZyocizh9xrA41tVJbMN4B6tPOO32Lso696aYLcARV
	tQIW4xTTJDnlxx9FoJYd/5FwN4oUcep8j5IgO+9T38yGz2SFL4vKK6sAe9kM1HqthDVqWpPIdoL
	XZfhUF4uqXmosy/u0KbdlUwKC1NZh3J4KMnAEzOQSnIgJ9vjDmuBCNRP+vvbM1gzDaofZQZJ1j9
	C2iKZhNmPMnzhPV+wHC6O0gg==
X-Gm-Gg: AZFdTZfhs8FTZ7svtSuUfRTNhqH9s8OHOLSZbHrbJA9hT5oMb6UVAUW15vIIciDLy0Q
	jgArGb9THDe86jGGauET0AFqO76ExHaNB+HwqcGPFtqdH3ra6scW9C0UHPexy9rv0TlDNqnxylP
	GhSHlr2r7ZQssGFME+QDPfeubCaEJa4pEuHui/8ypFqueCykxR8glZU+x0gtM6in0PGTxgkEHNw
	BSLrom4ocEjfLYzxus1wTcEUZN8UYzUqkZ+UAIdFxv5ckkKuwixphe/ZWfNzYNnIl5DnXcRcD3r
	H8zmVzBZfqnyaQpJLmEyf0OTzotPexWumdZa6TQ1WetEsdILmS9hl9hvki0jIcDVBLDJgDiysw6
	WRJhx5dNwPOVknQQFSPzRiFXnv7qBHWSfiaKAxW4IAETd+vZEIsm8CoMNofLnSNmJV6CC6VECIT
	OFRgsb6yEJmcTUDbo=
X-Received: by 2002:a05:7300:7241:b0:38a:cc6b:bb94 with SMTP id 5a478bee46e88-38b18205e4emr1856405eec.6.1797931770504;
        Tue, 22 Dec 2026 01:29:30 -0800 (PST)
X-Received: by 2002:a05:7300:7241:b0:38a:cc6b:bb94 with SMTP id 5a478bee46e88-38b18205e4emr1856370eec.6.1797931769854;
        Tue, 22 Dec 2026 01:29:29 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.28
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:29 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 22/56] lmdb: upgrade 0.9.35 -> 0.9.36
Date: Tue, 22 Dec 2026 14:58:18 +0530
Message-ID: <20261222092853.1254691-22-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a42fb cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=NEAV23lmAAAA:8 a=1__U1H5M3eFnwD4XsGEA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: iA_rQ1OCSzCwNFjX3ubXIlT9wYSBSXfc
X-Proofpoint-ORIG-GUID: iA_rQ1OCSzCwNFjX3ubXIlT9wYSBSXfc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX7nTldZ5sTisf
 CcO3EDRVe01RBfBCV1zb5N4es/LQjnizvAcBRBFU9VRUjfAWRHvHf72wgc4KpAxm54Qi4VE89p8
 CXIgatcuwJZ3Q+c+VYBygwzXl5gEm9w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX+0ntJhvbT+B4
 fS91yq3stikbGw8Cy5eMmhXFG10w2ptl7L4KgINFrxNEh4icMOzgua7fb4OEZm7gSdZpWpD9/C3
 ahUveS56aWvBpfrjNlfBC4eR/OvMm31f33o4ibUy1Yc9TlLvngR24z56BUqkb9+t2TRl7WcV1wK
 AHDnFWk49s+oWjvuLud1zPoJ9UtHjf3mhbD+HyUfyjN4K2R/47gWQf/fn/Ow0DTXrHmobXFtOWJ
 LJdi0Ae2ekAmR9ZX3w+KNtbLva5dMRJWvpGkEpOpIvV1xCLddxWi/XCYkXoMSKrwzXSlQraDdyo
 3LJ6ssR1dL3iRJFraq10D3h7qF4z3r6ZO4BIYwbt+FSGn83QUJ3XW0r/DQdjspTdn4H2KN5xGf+
 4CYT1X4cYshJx3XOlXGcRMNP2n1/hJLjh8q7LTK+aFCZJLb3hxCu67nUTRNDeYnK9MAqQP4WCQ6
 rvhXwaGgaWVHuWG8CEA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134818
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

- Reject zero-length values in DUPSORT databases and add more input
  validation for MDB_MULTIPLE puts
- Fix writes of 2GB values, limit sub-page growth when re-adding
  existing data and fix mdb_stat page counts for DUPSORT databases
- Platform fixes: metapage sync and SIGPIPE in mdb_copy on macOS, no
  fdatasync on FreeBSD 11.0 and older, large writes on Windows

Stay on the 0.9 series: 1.0 changes the on-disk format, so existing 0.9
databases cannot be opened without a dump and load. Restrict the
upstream check to 0.9 releases.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit bbc0439f5faf30f05c4f7b4ebe34bfdd968f56c7)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-dbs/lmdb/{lmdb_0.9.35.bb => lmdb_0.9.36.bb} | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-dbs/lmdb/{lmdb_0.9.35.bb => lmdb_0.9.36.bb} (89%)

diff --git a/meta-oe/recipes-dbs/lmdb/lmdb_0.9.35.bb b/meta-oe/recipes-dbs/lmdb/lmdb_0.9.36.bb
similarity index 89%
rename from meta-oe/recipes-dbs/lmdb/lmdb_0.9.35.bb
rename to meta-oe/recipes-dbs/lmdb/lmdb_0.9.36.bb
index 36f2056914..8ed1853500 100644
--- a/meta-oe/recipes-dbs/lmdb/lmdb_0.9.35.bb
+++ b/meta-oe/recipes-dbs/lmdb/lmdb_0.9.36.bb
@@ -14,7 +14,10 @@ SRC_URI = "git://github.com/LMDB/lmdb.git;nobranch=1;protocol=https;tag=LMDB_${P
            file://0001-make-set-soname-on-liblmdb.patch;patchdir=../.. \
            "
 
-SRCREV = "69087ced3cb6082f7dcfb4fc2dcaa3b68a7e2e8c"
+SRCREV = "028f61b6832032174f893484719ed4848d8d60db"
+
+# Stay on 0.9: 1.0 changes the on-disk format
+UPSTREAM_CHECK_GITTAGREGEX = "LMDB_(?P<pver>0\.9(\.\d+)+)"
 
 inherit ptest
 
-- 
2.55.0

