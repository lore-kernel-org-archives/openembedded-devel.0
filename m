Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5871.1796107498737103730
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=a4ov5bjX;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=XP6pZ/wS;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LJpT1240132
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=M4LZsAM8B77
	Q57kECsX7LaZsZsOMkvKZsSqLonIHXyU=; b=a4ov5bjXVQ4qkbfeXJniDhOMxYi
	kO33XygGo8nGhni1dE4JkoyejghbCrewtCRWzA2t5ovumVbMPftpqkAXGufdLA3Z
	JY9WmX6Hf5rX4SDxD7nyfLMDjprUqgkwsEvx6oP0hH7rzQf0iGPveFL7QjijoCQW
	3LskJ36TvwW9gxD7vudXQbRwEJh9fTRbKgqniCspC9VQ+iZDFJZjkqaQL4+TQnvH
	y/o03TNHMikOupY4Gm/8DntxSO3s+SGaw36fW5rERnNJdbvijHEh/3EdKKA3F4I8
	843/n7prIc3I6hEIHxLSTYAdkS7k3xcOiLzcJoF6n9vl67mSCiKpnGkIInA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb60umh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:58 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-375bac6bd21so10864323eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107498; x=1796712298; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M4LZsAM8B77Q57kECsX7LaZsZsOMkvKZsSqLonIHXyU=;
        b=XP6pZ/wSQvBghhfyB+sDpZo2qrbgi1pemnighg9yvKMJPs3Lpo5ztI/Ig/Ue10mDYt
         IXpwtcjBliuUEg9Ig3ZYUvJOY1+Bec/qCwpyMrkAxdeF1LP50MnJsJNCXzzOFCK613Ax
         inV8NWqe/rwZcdU494kwMmk2TSFM+9HB0V9jEWstG/hTLdiwgpD7uJmZYW3etX10MlZa
         2tFitEE7xAl1q9b4cgVncRSR0rL2IYHVIt3PKsbz26a9eCvvI7ysRKyHUOWy24rXzT+u
         emmWZTGbPJjav2y4sYpox/hMh5eqYb/4EDiQlyp26zDDmkEkUlyeczJL7wDSl8zUmEen
         SbxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107498; x=1796712298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=M4LZsAM8B77Q57kECsX7LaZsZsOMkvKZsSqLonIHXyU=;
        b=fbJNIxoK+JF1VYnK0o2mptM5rln5VWHQfSmk/3riwbO+IH3PmkXgnOwKl1cCsZbx5O
         cbI1ft/+Mxs8pMM3gDIhanodxMHwVgILjZzjiwJEfijkalU9GdeMvg8aug+KWL9XcbK4
         VXFo2mMcqQFawvgf3ZufAOWQp4jr4rnWHXRalxjyHF3WF7+igdzS4dbVBRnDxmidQcmi
         6rTmgjJbqueh8Jp8Htvu5/jXkgFblHdnK+NZRsW8tgQx7AfqTveeG8pojdq/aMXhAdVt
         eg6X+DYlQnRNWWj3TnGynotiFBfIpfh7+yUboPShtRt35Ag8RygXoDWB042QuatmP66C
         N8qQ==
X-Gm-Message-State: APuU4Z++7c3nCSYXCW2OEeMoN7y5lakYzxvZjCFwiWRkqZa9PjZaAyJ5
	wLrc3wYgul/VSLM90FtpP9pzhGv0+29RrrT9jo0t4Ot+gH/N54kQ0/HfPtULLRrt6jaqBaWV1s+
	cT0IsEqLKnnLZxIpjI++LoLc4Fy6km6LrIEKsQoh/mTKwQoEr24Q8iXjf13yDFEO+Bx+T8WStd3
	SvY+aw6mPM1RZqaHlxDGtvDg==
X-Gm-Gg: AZFdTZfHnzlV1yrPtz+PF2OYy5nFAwsNK3NMrCvCqMTEWc0oHiq/okEqwOIWvSmSNMm
	mfZ+LCFSgBCUUC2kQe/PnC18pWSlmNgCnskcxb4l+Mqt2hpYaGZEvm2IfrbkHLTrkyjLQZq3O7k
	M/i7LyNl0dyGLRKrIOqY7bG36XNEXdizKF1w9xlyHSpDLUpNdiLo0Hcn+yHD73la/wSOU+n9PkP
	0wjtcQA747onCteu6pV3HzKBTSq7c8D0Re29Nmu/9pGHBrJwyYEQ0UUne5XmSuuSgYrkA723wto
	CIIZ//qRWAR8yb7WZzfFd0fz3b5cssBdqEtXzTludG43HLJf8+oTK5PELg/iseAfC0l4kbKcjSy
	aJM3JbwaSQbPD8JDI/eALyjmgjGssUqtgRHp0LHnkL0BQyjv0Mk+AyV7BCJ6gCGLN054FB0akh1
	POvw12
X-Received: by 2002:a05:7301:7187:b0:386:bd8:7abb with SMTP id 5a478bee46e88-3860bd889c6mr34079694eec.11.1796107497692;
        Mon, 30 Nov 2026 22:44:57 -0800 (PST)
X-Received: by 2002:a05:7301:7187:b0:386:bd8:7abb with SMTP id 5a478bee46e88-3860bd889c6mr34079674eec.11.1796107497023;
        Mon, 30 Nov 2026 22:44:57 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.55
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:56 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-gnome][PATCH 28/45] libgtop: upgrade 2.41.3 -> 2.41.4
Date: Tue,  1 Dec 2026 12:13:44 +0530
Message-ID: <20261201064402.3934788-28-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX93e9LnYXas3A
 Z/c7UeBCNunCTso1s6s5CbSJe1z6pZ+zGtjWe5S9Kd4+RmkXgDwMMTprsJGfhir7YjfgEQcNs8b
 vbT3fZ9YmfmZaOpp+24FrhHUXl36o4I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX6cej2zLRa3em
 GtvzhvgC5CLH8pTD5IWYGGqR0xdcawy5U3Vhj5inJvq14UtgiQkhmzhNAfakw/DHWCXN7xOM60l
 7rD2W8ms38BC7A1OlIHk2cRB8r6QtFMiVshXP4GknAj8g4amsQnWTvaorLYwioDKPga/R/YGefn
 w7EfLadF8cDQRPGyYDpjqH5afrT3Ec7DrurYmby6oq7AQoYQ5dG0r5/qNttNnxb+7a4yh5nYv5z
 HUqIE/INHih9LwLZBBLGn/wt4iDuUmPL0fvuTFKz/2Q6Shq/mCCKx81djcXyNCw5uBdqZaF6ROD
 fC6RgcklE01lzbXK6pAhnAcKoPFNJoPFgLI6rFbRExC19kAibB50QARUCj6wFhsT6Wzx2RrPiPZ
 aqYfneydKVG5G7pg8fVoqoflbsFeyxMLHpYkLBsuL8YrrjXvGsD6EUStJsNNMwdnPwVxIgOxTGz
 lSDHjP5bcKqYmhNuY7g==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0e6cea cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=pQ1-wWnaL9VMuUFQccsA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: cBprUxDYhg87bKFP1dtC9JX7eUm0Vb71
X-Proofpoint-GUID: cBprUxDYhg87bKFP1dtC9JX7eUm0Vb71
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133722
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug fix release: ensure null termination of a buffer and skip the
colon when parsing smaps values.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 5c5d0f8c3a26d7dc95b355e84a07e4af3abb98cf)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../libgtop/{libgtop_2.41.3.bb => libgtop_2.41.4.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-gnome/libgtop/{libgtop_2.41.3.bb => libgtop_2.41.4.bb} (85%)

diff --git a/meta-gnome/recipes-gnome/libgtop/libgtop_2.41.3.bb b/meta-gnome/recipes-gnome/libgtop/libgtop_2.41.4.bb
similarity index 85%
rename from meta-gnome/recipes-gnome/libgtop/libgtop_2.41.3.bb
rename to meta-gnome/recipes-gnome/libgtop/libgtop_2.41.4.bb
index 7131078994..31cd8ccdd1 100644
--- a/meta-gnome/recipes-gnome/libgtop/libgtop_2.41.3.bb
+++ b/meta-gnome/recipes-gnome/libgtop/libgtop_2.41.4.bb
@@ -7,7 +7,7 @@ inherit gnomebase lib_package gtk-doc gobject-introspection gettext upstream-ver
 
 ANY_OF_DISTRO_FEATURES = "${GTK3DISTROFEATURES}"
 
-SRC_URI[archive.sha256sum] = "775676df958e2ea2452f7568f28b2ea581063d312773dd5c0b7624c1b9b2da8c"
+SRC_URI[archive.sha256sum] = "d3c18158549218835a00517d9c454a2de825ac7808efe84101a8b7e2a8ab6663"
 
 UPSTREAM_CHECK_REGEX = "libgtop-(?P<pver>\d+(\.\d+)+).tar"
 
-- 
2.55.0

