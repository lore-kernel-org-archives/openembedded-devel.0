Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5882.1796107511978536762
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:45:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=RtSkPVtT;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=M2ic3zDq;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L8gU024646
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:45:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=T4kq0pfJCE5
	xtbMkafUhG1AH/U9qByJ2jEEE/fYliD4=; b=RtSkPVtTq2MffcYAVJ0Lo/kn9L0
	zYKJ9Da4aHcO9zFRZAaeuGBP/uLnopVx9hceZaf7JBrwcea1ciYVs1AYudyV+uL/
	4d5hVTc/X7UWQakzT9hqst0+opGiq1u6ffU8R/EzSfhDSa0xhy/KOatNo5FHKWwq
	Zt5VApOxvtOl95N4nwUB3WCbQm+gQ2WlXO9IEvqHBbXU4Jnm/YUThnlE9eN3/K8T
	om90iYXOz8iPJCUsYCTkTq+axVJBZcpHBAHx290AyeyTv0ss5uCthRFUXGQsZkVa
	8IxLSUUrO9STn4rIZuFO0bjvaKsBsr2BX6Ojc37ZXmvdckGX9fAtDsq3N0Q==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgt3wj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:10 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so12746738eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:45:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107509; x=1796712309; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=T4kq0pfJCE5xtbMkafUhG1AH/U9qByJ2jEEE/fYliD4=;
        b=M2ic3zDqRANeTdmiinRlQ7BCI5EuuHb4Hfh3HEzBKU8kmnvEVZx46fgDm1qs8r85bL
         g4AyV1CJfmeG5WaWblvQ+yLScRZ40Gj3wpAv2cRwtsj+RBXad97DoSq8VFRMfmBQBzL0
         kRmA1EvV0OSi8yg4GtadBen/3S7fbphnXUkJ2PCpEoMJ0FoTQEEozgpHXYcHOGVHO1j/
         W8qj9jI4OqZUFcwfJFDz8lXE5Qz84CvhB7+zxpjUH4BpklW8OgYyDpf3Gto4LtUW3Xxt
         4RohWXb5HyuQEHD3k24N3mUR70OddAYk6r1tH/B/bVhrP00K8D0X++RtXrC/eaBE+b/u
         0OYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107509; x=1796712309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=T4kq0pfJCE5xtbMkafUhG1AH/U9qByJ2jEEE/fYliD4=;
        b=CjInssQLVO46MwZazs5jUMXIK282s/8KGyTTzGpfPQG9RsjSOuEsQSsvppvplcuVyC
         uXMNRTK7oCTKs1dS72JqBlrM39s/xIJJPo58SnKXBrCWntW2OtUI51VOMeBhiVyGpUdv
         Qr4njUSE8zGAJBP6J4YuMN8jIpd+B4JgM8s2jqYl3/AhVcxqGbL6kxlNwliRBSIhfB0t
         JOA93CiCcEsAek11svTIPQ8DfDkUEuFZ7kYU2P8FaXzNKt1RWhC4gRQ8KouHuyPBbVXM
         8jYjKMNRlMptSGQCwyRe+UPLa8/xPJybnWX3vQJjJwhKYfDD0Niwt3vkge1g8H5qF4yR
         3tcg==
X-Gm-Message-State: APuU4Z/i3ieXrBPWig4RK9yTUSTusfcwdirC8id+2cNdtQX+18bXeMvo
	YdmGJ6djMvVHG9sRQxoymfpz2291iPjZpBYKlJz2+JOzEzxLD6Bfg7itA8qcU5+b/SNmboFidQk
	JSw9wbXtaHWrFHCZjSI0RlHz/AaIJ6w8CiEHilD3c7mQPf38H4t/Fn/1fjPBhJuH272PI8+uCkc
	x3J2qswpZoxKDafX6+r0sOZQ==
X-Gm-Gg: AZFdTZd2hL3o6jvJMRl6PXKMlfY5f5PJnL54kPbbiRSWUAeW2LdNMNm+IOOiw7Tm/ZI
	F+3UrvXUN+nli9SyPyXu8Eby2+tE6O+A0Ltqgw9AmwbkO+xmOeHABZOaAlsoynPyZcoBsZ5EppJ
	JM0uJlQ341HkjOGqxgr+pvql0g6caEWjjxNS8/ZI0qTGwWkFethPDNGgTRmyclZEHlKrPUJIxAe
	OvHjlvg40qK2hpONvpCBSbkYfFfz5wGaOoknw4hywDmDKJX+Nkym3PrS+G6AqD3pZlYtSi8k7pb
	3bRYoOWiMie6JxGfHmRgIO+pAb8LE6phz6tid39W7AuQiFvJEhg5VQlcfG464jJlJ7REjqimUUW
	E/XJ0Jn1z5Z57yqh2gQfGRS+FLWmGDLAK1hXQzJ7pofPQTifzox9BGu/buI6qPvVkrh3532eXtX
	J8Quba
X-Received: by 2002:a05:7300:bf27:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-3856c9a7dd1mr39059972eec.3.1796107509212;
        Mon, 30 Nov 2026 22:45:09 -0800 (PST)
X-Received: by 2002:a05:7300:bf27:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-3856c9a7dd1mr39059939eec.3.1796107508486;
        Mon, 30 Nov 2026 22:45:08 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.45.07
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:45:08 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-python][PATCH 35/45] python3-reedsolo: Upgrade 2.1.0b1 -> 2.1.1b1
Date: Tue,  1 Dec 2026 12:13:51 +0530
Message-ID: <20261201064402.3934788-35-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX7ovg6h1xw6pk
 oIWE6PFxjqFl3pcb5GlNItNuRu0DGVB2a+QF+rjv/ymESclqVC6qfrubY61YkmM6EmfmGa045CB
 ELK+aKF/A/fIeABxugN3Iv4LmMCshOlNu3czwqi5oUjLLfWLHSo6xhWpbqqGA5XktKT/itNaL8J
 vKELgiRaGvAN4EgeeoOIugyjp4l1KZ5ulho4J9ftMAmD7/YMkELrMt+27O2LX/Cu99W+ebclthx
 j7X1TqeE8tHce7CZn6eeTZijYjy5UEWNjVTlp08KuNt9vBExGcd1HyQ68Kh2pW+fqae/PGk++3g
 ixyHyWV0Y4mLoAaEy8y0ec3Utk0205y4s1YLKTiR8j/jmt8rGUHUloj91kiKW8ucIeqpjg8v+9f
 ypuUSkg+1z2YkCCkcRFKSbLBfEnMtK/SVzzf/wTZ17+WSTepM8Ie9F27hWrcCWXmlRr5HRYSKrg
 OqF6YnICsWJDfdpUZSg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX4yinUPG2nbP6
 54kRLK2wfk7DUuSit9tUB0S9HT4fu2EMgys3F7CHFoCSkUVsf6TbTZ62DKhJkEHe5fJWc545o0R
 JlWl0z2yWQJ6ptdEhj19WUnoDnsZknU=
X-Proofpoint-GUID: lafkCbJUK8OpNdtJBgqgLIrsPc6A65J5
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e6cf6 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=NEAV23lmAAAA:8
 a=k-42gJp3AAAA:8 a=EUspDBNiAAAA:8 a=b7a6VSgjF8NRIgumQlYA:9
 a=PxkB5W3o20Ba91AHUih5:22 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-ORIG-GUID: lafkCbJUK8OpNdtJBgqgLIrsPc6A65J5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133729
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 2.1.1b1:

- Adjusted test_multiple_RSCodec to catch regression
- Fixed: using multiple instances of RSCodec fails

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 9d7fb4470ceb30c13bf560940c7253866384c6ba)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 ...{python3-reedsolo_2.1.0b1.bb => python3-reedsolo_2.1.1b1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python3-reedsolo/{python3-reedsolo_2.1.0b1.bb => python3-reedsolo_2.1.1b1.bb} (77%)

diff --git a/meta-python/recipes-devtools/python3-reedsolo/python3-reedsolo_2.1.0b1.bb b/meta-python/recipes-devtools/python3-reedsolo/python3-reedsolo_2.1.1b1.bb
similarity index 77%
rename from meta-python/recipes-devtools/python3-reedsolo/python3-reedsolo_2.1.0b1.bb
rename to meta-python/recipes-devtools/python3-reedsolo/python3-reedsolo_2.1.1b1.bb
index d161431e6d..099c48adae 100644
--- a/meta-python/recipes-devtools/python3-reedsolo/python3-reedsolo_2.1.0b1.bb
+++ b/meta-python/recipes-devtools/python3-reedsolo/python3-reedsolo_2.1.1b1.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/tomerfiliba/reedsolomon"
 LICENSE = "MIT-0 | Unlicense"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=ffde61aeb8917e70e0257e0a4b6d103c"
 
-SRC_URI[sha256sum] = "e11528d63e75461d45b86c23f9db8260303d6ab6cae075fa9eddb44527ad8ece"
+SRC_URI[sha256sum] = "5659d59208af96fe5abf07e72b49c17a1788d4d2962292268a3080ddb39085c4"
 
 inherit pypi python_setuptools_build_meta cython
 
-- 
2.55.0

