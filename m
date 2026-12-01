Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5878.1796107500593116558
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:45:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=BkjnUNnY;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=kb6xd6aw;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L2pm2784607
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:45:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=DjJvGQpZHlU
	fq6Q5aLrXKiR2FccKOyBDUpSlfjGWsnU=; b=BkjnUNnYGmoWbab3UHJup8v7hxc
	VI1dj1Aj8SyzX9rIJLQOCYInHyvxYJtMfsAZTB+XMltAHmDWv5td2bzg2uugTOI0
	BtXbZ36gWC1ic5O8vek6rjdtLe5BWJXzs3BHpZJrV/CwanKTbq+CFLzdKJcfSJrT
	yjvXhqluBAgJSQwvBjeaTLuAJyTMnm7uJwEuw8Uwc1eAHoCaOVn/ayJFqdj8fQJi
	NnKyRRL0SzgjT9dWg8MtQOWHxJbGR3WFTSvHT5/09KMeXIYobOKBlLDrI5Pi2lca
	/vmdlwwDJrAl75SFyNJ4zLqdW5Y3hjMJ5ia7rErSotXPV21fM9ZNvAC89fg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx29na-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:00 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-382af5cfc58so2923656eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:45:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107499; x=1796712299; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DjJvGQpZHlUfq6Q5aLrXKiR2FccKOyBDUpSlfjGWsnU=;
        b=kb6xd6awC7SAi4B9zuIOARaTBRyqCjT989o48foALV/uBbIy+CTXEpLe0aLRPVfFq5
         GdBpKpZd5v9AFZHwCRXeVo8H8dK/E3+60GxrFG33QOcA7Xw+je2BWYXk0rTUVZjgK48o
         B6kPjvgOqm0IGAKV9Y4oajexqrjT8tVnuWQX/bdGcmkB5dvgkB7tT9Fh3InyDT9uAtp+
         A0okv3V6RjnIWXnYnCxTEGAk31uQ79e8Me826HI16QcObk00PaFco6gLgY4pDDOG7R1Q
         DR+kqYvdblsKWyKfvLqBiO0N9CgmWDb4bjHu8J7jeuPKtTD4ng0l9U3qaH1WGTcxjts6
         finA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107499; x=1796712299;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DjJvGQpZHlUfq6Q5aLrXKiR2FccKOyBDUpSlfjGWsnU=;
        b=oh12CLDBGB5VnTg8AxUeimCtD5p8H76HwMnutaYjDqvF+pJ4SRCxoCcpD1kQyvon5i
         gJkwzwqK18GqEDrtENtczYkvyGi2mLqDU2b+TOe53gCA2HC4gJXJv2Jj4A0/sceP/gs0
         M/SuWc7JJnKxlI7dwuzDFvc+/GLkCmRycFabsAbwGmU+NfSNP2xO1vlZ32/SXiz1l9c4
         VuXURxkhdZCGZyz174XcTp95oSfDCsEKLT6dVmf3nXT2bDCeKwPoi6Lq5XGYAYPvkApS
         zTPk05bqVSVqS4YkTSFLhZsYDFhFRlPaBcVYIOswntMAoRnsLkwqY2Zcha5TLp+ecFww
         xjlg==
X-Gm-Message-State: APuU4Z/GvDW5OfIw/x2GuLEKNSOHvviMZ4M8Ys9F0QrCo+qa6GX3NzHv
	VogZJ4RtzH08p5MPnso8PYAquWURW7qQpvWb/X5ens6BDH8t5aDgtKGVlpdnmrpfqAENd5fJQYH
	tpGoRxJW6WBgNRDhntCYCva4bywRVe/x0kC8H6JWopI3JFKVb0YDSNDPKeM0v6XpDE3G7Vdmd4s
	IUG+OqqpY+5NF8P5N9C61OWQ==
X-Gm-Gg: AZFdTZehK/DoAYWLWGeNbSRyGnfn+8xBKGYObp+cq90LMzSNZ2aDoBIB4JNIURWrPF/
	j+ZMJQjw6M+G5FE6ahtgYFemw/LtueALC1PXH4hy90fjzJfoTk4qswtHP7jYRYw9xOhtShFwvRw
	v5525AG0/6RuMCUd0sbFzOAyZB3UJ7pHp93nlPD+qhDOcNzjp8WTl2/DieLaTZ9q+lp7bDNiBOs
	P3rsxk+i18HXcb4fA4eyuBuguLw0e4KhaPp+4GXY1C8fPQaX+EijsrOvBtWsW010A89R5tNgQOT
	cv1asABj53Jcryih12HcKRXH/hRNXYhrhSQ4Atob7Ud88ns6jdwiuqIbbwG95PPobVgszAEOyJl
	edoCQNR6XjRhMdjanR+9qczxDY5QJ8Axb2BNd//UOuhU3ZQCoSrT6jWaOXE4OUZS5W4RJH7kEQj
	2hmVVM
X-Received: by 2002:a05:693c:87cc:20b0:358:3426:d601 with SMTP id 5a478bee46e88-3856c0d0961mr35174297eec.2.1796107499478;
        Mon, 30 Nov 2026 22:44:59 -0800 (PST)
X-Received: by 2002:a05:693c:87cc:20b0:358:3426:d601 with SMTP id 5a478bee46e88-3856c0d0961mr35174275eec.2.1796107498671;
        Mon, 30 Nov 2026 22:44:58 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.57
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:58 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-networking][PATCH 29/45] proftpd: upgrade 1.3.9e -> 1.3.9f
Date: Tue,  1 Dec 2026 12:13:45 +0530
Message-ID: <20261201064402.3934788-29-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0e6cec cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=xHmGWb7dAAAA:8
 a=EUspDBNiAAAA:8 a=NEAV23lmAAAA:8 a=LqvfdhJvBHos4B2HkMoA:9
 a=bBxd6f-gb0O0v-kibOvt:22 a=dUxtNc5KqGcdvnm1qQk7:22
X-Proofpoint-ORIG-GUID: 3VZaaow55PpiH_EjqD6Ocxsq8ycmvcbm
X-Proofpoint-GUID: 3VZaaow55PpiH_EjqD6Ocxsq8ycmvcbm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfXwauVXzpAKFFE
 BcqcXR1EtWHFMRaS32J1GuIC7+QfgeR61rBJeSiQv9rmJGW1xGxMY0SjAn4nE/kVyXxX2gC6dbq
 HO5gBmz1MBhHep6PdOqqkRpUdjitHgk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX0fGzGqnMNhcb
 0w5yjIaetM0w+2btoM2HsMyjYFhXpa8Tm6D/cGxxE2QQu/ruoW0n5P7LIujogpr2G170y1+ufmE
 PTnLDbVuWeuXy2k73dhXlnAX7G5qCtVo0ZCLu3dxuLuTZbMUsA6CXq7Q4KpitDia6ADiQRq7lD7
 3GBS/yyLFVyE97TsEXiEuJz8k6qmfUhNKn4KFWfC5JGerYn//narRfx+YuEy98B5hC1Y0YcIOVr
 v7sK1IAC5KkUHtwcArNv+nBEDzJoc1RbqPKxUeA80EFAvLpQeQtsHs1tPvrNi/qVsx5nbMLvIsC
 JxB1KHWdXz8+gJA8Mu2Ogxn9fZHmpODT9yGRvw5D2Lymkr9DgJ2sTC1ASewgRS+LOdF9L7HTAhY
 aaGQb61KiSHHLP9gFp67HgK6UA0qJ45uyNG7p2sVp6Kvih+hX2onl2MmY1sNttpn+T6fvKWzXWN
 nUqXmjmbknTuK6MPdzA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133723
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug fix release:
- Fix possible stack overflow in the bundled glob(3) brace expansion
- mod_sftp: fix segfault with SFTPCompression in <Global> and passphrase
  prompts for OpenSSH-format keys (regressions)
- FTPS over TLSv1.3 works again with OpenSSL 1.x
- SITE COPY honors <Limit WRITE> for symlinks
- SFTP OPEN with CREAT|EXCL fails correctly with HiddenStores

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 4ea78f69ad5e4fcafeba12a9c0076721a70aa4df)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../proftpd/{proftpd_1.3.9e.bb => proftpd_1.3.9f.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-daemons/proftpd/{proftpd_1.3.9e.bb => proftpd_1.3.9f.bb} (99%)

diff --git a/meta-networking/recipes-daemons/proftpd/proftpd_1.3.9e.bb b/meta-networking/recipes-daemons/proftpd/proftpd_1.3.9f.bb
similarity index 99%
rename from meta-networking/recipes-daemons/proftpd/proftpd_1.3.9e.bb
rename to meta-networking/recipes-daemons/proftpd/proftpd_1.3.9f.bb
index 4df4b93bd8..933d97277d 100644
--- a/meta-networking/recipes-daemons/proftpd/proftpd_1.3.9e.bb
+++ b/meta-networking/recipes-daemons/proftpd/proftpd_1.3.9f.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "http://www.proftpd.org"
 LICENSE = "GPL-2.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=fb0d1484d11915fa88a6a7702f1dc184"
 
-SRCREV = "fc3f908a0d07fa3b17fbe1e3054b7520806bc75a"
+SRCREV = "d06d978448e2f58007873f30ac14ce74873b00ae"
 BRANCH = "1.3.9"
 
 SRC_URI = "git://github.com/proftpd/proftpd.git;branch=${BRANCH};protocol=https;tag=v${PV} \
-- 
2.55.0

