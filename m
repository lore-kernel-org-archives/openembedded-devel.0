Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71943.1797931810330240276
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:30:10 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@qualcomm.com header.s=qcppdkim1 header.b=cf3CRvZO;
 dkim=fail reason="dkim: body hash did not verify" header.i=@oss.qualcomm.com header.s=google header.b=GbvOeyCT;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BBhm3962751
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mME5co/Vzn+C9c7ITLmdURfbOkx/9d9cE8oVqI572rM=; b=cf3CRvZOOJW/4x+x
	FUes1QHtfQeonovXnsai2d9h39g3vjD6hq7k4yiH+84LwrRZS54+llqbg65reoMP
	7Qhd/y7/8smqWvaUOSKTUhzgQI/rWj0Z0bdkkCtKTnLtADwi8j/TkZ2X7p2aF1Sa
	iHuykeOFYJYtNW76Kb9buTY7kU9/UrX043RyNekXXZWcwoBAG60an2K/wfETPqKD
	BLc2U17DseSmKArFGsFkaYPMEPXAa3dRF1PgZLhj5ptGoJZAg6rlmr0wO/KYv3WB
	gp0KCzFCOzrzVNFOnvQIEi9MNc1Esfacc+iPayma5fs33/DJBDlnm0rXZ54B649b
	oBvfrg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1tgn7p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:09 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b77be1cc6dso747835c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931809; x=1798536609; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mME5co/Vzn+C9c7ITLmdURfbOkx/9d9cE8oVqI572rM=;
        b=GbvOeyCTiaFJ1R2W8YLnyWmH4+eOfOAsD5bvv1nOvTUknXA89T2c3G0zuuQlso4QMZ
         juqyVplNwbjiKDAGAnpZF084iGRbg3DyN7sBsTnwnETIn0nniBsMrCv/8Jtwey6/KWCX
         W3Hzx6E0mgjGus45Ac+5In6CPoILx4RT6ZsDhAgPb7frw5FsR1eLJofeZzcVsNtg9QZm
         o605Rdnunnu8qoCGmBojZzjiHHJz3zHAk0/rBxZDPGDtVMMdi+b9/awke6VtA+3rEQTu
         HOz3Fk707HRXpD1wb0m7/IP3hX4RDqVL6NedrnkBMbqkBf2i4yde54PBmh8KvlRj/FgK
         bYDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931809; x=1798536609;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mME5co/Vzn+C9c7ITLmdURfbOkx/9d9cE8oVqI572rM=;
        b=f9zXkF0rGwGzS/ztFjdetJt4Et/BwN2xHohPa9NQgJuHuBP6KSfr47ye0K+6N+PwQ5
         17Y7j33mzCD3a5Z8BzzXqM6gk7jrq7KxbWLY80vUypHueJU714Uu+gFM31IyGBBGoDRF
         Cj0aO4mLaeuaoHuubLTimnzqTcU7xps+ZcztDotJe7ovNEtajEiw3XHRSF4cTC06ilub
         LX0NFb+ezAY84YMOu7J/ZUe38trHfwtAVYwjJBlUZ6GHh9qg/3hca6rZ0eH/d2PATV89
         I+F6coGMDk6oizHPrZ6guVHW8lyha98MpeXdJgDMzT60o49gk04FpqWaTAgIXgowUW2y
         GdnQ==
X-Gm-Message-State: AB4q+uEJqUyBW22or5y/pk/0lN2NnELTBnOj3sNlJk2zVo7UAFE7MeIO
	dkUCwX+jYSli2hCxKDevUPtaeFqasYux964eG8EN57tnsoxDJGemaarULQ46ZEFqSlO8ANmEDnl
	bPF3XGR4kcJTd7krCQdGuIIlmaxbI+sH/xmkPeb2ePQxL/Us4+AUA3MhC/bqYHAiOtR1O7REWfv
	PxO1z+jTLj/9OwEXwX8ixhKA==
X-Gm-Gg: AZFdTZdTSbSVSw9tkkI8a4U7j1JW5of2bTkpvtbfmxXuVT1tEsNDUVLAJe54YcVqV0m
	48vue14dyPf67jsBcBIV9q4zUdhSwYM+gPX4z0INZcDQ1FQrqY/LvE28HEcER1wpPoFLF5QjB7Z
	n140BJh9rsIjOJJB5tqwj0rIzD541sRg3G8lhgmC6m+j4ajI4u50fUfTmcgfv1UCN2tGK/xxbAA
	w8152iGzoA/g0c5oRzYtLOBoYnl4XBj/CzI+pLraiFHm69H8dmrGE8A3VtwS1+ZzOMKtilZSQQn
	P+qIaRV4NGm9rDAgClqTRYyPYJ7GGN+2ob+PkDEJ3HAg6dIxpaisbSHdnDunpRsxtrvXOTKcrm+
	Nqv2++LJDeRbQG0VaYGPVSgVUVRhQg+t69JEls5/pBOnco0ubfRYgCalfSttlXx16afNiHgtxR3
	y9AwPw5BkDEwdyDMM=
X-Received: by 2002:a05:701a:6999:10b0:1c3:2894:df36 with SMTP id a92af1059eb24-1c9b98bcde5mr1287218c88.21.1797931808970;
        Tue, 22 Dec 2026 01:30:08 -0800 (PST)
X-Received: by 2002:a05:701a:6999:10b0:1c3:2894:df36 with SMTP id a92af1059eb24-1c9b98bcde5mr1287199c88.21.1797931808410;
        Tue, 22 Dec 2026 01:30:08 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.30.07
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:30:08 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 48/56] syslog-ng: use /run in the tmpfiles.d drop-in
Date: Tue, 22 Dec 2026 14:58:44 +0530
Message-ID: <20261222092853.1254691-48-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXzWntXjD3xJA4
 MYbOx093q8vFwy1CAy4LdokTq2Le1wt0DLniQ2/1o6H64CEfNXbhVfU0eZamLzfyKyCk830Nnzo
 KAvU3V/vlnzx8CSL+nohK8DJ5yBe9Ss=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXwQ42PnjjcE/V
 PAgX6p+7Y0WfvgnkZU4jN+GjO3lUzLFi9WNg8eAV/RbGHGOUKdkKm597vMsVYyHlH4yQ4Sf6v6C
 w0F1XycxRwGz6SdTMS+DOld6A2kfqzJ93GILM2RkB6HDbQnqAVRJJpl9/NIuJdA4hS8lyQSLRmi
 Jf/Q+Tb6FCVx42Hz8zZrETOV41MbtgesdywGjM13zs/hURaufiPL2hL3FuNr65PEtwe21pGgJtc
 P5GWxuGzek2dTbSmFUPlQg9bBsAaQ6KDLVfKvF+1IjuMOUGq8IWvn1+5GDCkYeAvxYhZhlYgCdT
 se7n2ogOKKPmzHiIGAqj52TORIRbSN7ObTIIIIslxkahNfHNI+SV/A3koM1IVGEqnoQftCCACHt
 qB0aYPXnJCO0qo+n89rXIC+mnGSRESXzohT5zSPSA5clAY/Lqcdd/QHeAMpmZ6S++RuJ4aDGHw5
 l7GRcCPJnRlfH0MavKA==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2a4321 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=6TMjYtTjTPUhx4d5ecAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: 6X5PRfpexvPSFOxzVm8OBXm3RviwqDNU
X-Proofpoint-ORIG-GUID: 6X5PRfpexvPSFOxzVm8OBXm3RviwqDNU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220020
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0031df01.pphosted.com id 6BM9BBhm3962751
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134843

From: Thomas Vandenabeele <thomas@bootzero.one>

With systemd, systemd-tmpfiles warns about the tmpfiles.d drop-in at
every boot:

  /etc/tmpfiles.d/syslog-ng.conf:1: Line references path below legacy dir=
ectory /var/run/, updating /var/run/syslog-ng =E2=86=92 /run/syslog-ng; p=
lease update the tmpfiles.d/ drop-in file accordingly.

The warning was already noted in commit fee1274169 ("syslog-ng: upgrade
4.7.0 -> 4.8.1"). /var/run is a symlink to /run, so the entry creates
the same directory; point it at /run/syslog-ng as systemd asks. The
volatiles file used with sysvinit keeps /var/run.

Signed-off-by: Thomas Vandenabeele <thomas@bootzero.one>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 37487bb9c1a8335bf03599ab1d974bf25a7d5348)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-support/syslog-ng/files/syslog-ng-tmp.conf | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-support/syslog-ng/files/syslog-ng-tmp.conf b=
/meta-oe/recipes-support/syslog-ng/files/syslog-ng-tmp.conf
index 32a7953211..e469fe9cde 100644
--- a/meta-oe/recipes-support/syslog-ng/files/syslog-ng-tmp.conf
+++ b/meta-oe/recipes-support/syslog-ng/files/syslog-ng-tmp.conf
@@ -1 +1 @@
-d /var/run/syslog-ng 0755 root root
+d /run/syslog-ng 0755 root root
--=20
2.55.0

