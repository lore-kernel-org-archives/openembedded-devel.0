Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71281.1797931778264275964
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=KN8GsFSK;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=iElYoleS;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BHjg3322524
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jfx03amNFv5
	40iFrtfAvICycNmFKeCrwFNaNQxcY9aE=; b=KN8GsFSKvxeiEZP6n2+MU8FAkju
	iwosvZH2gU7gqMpUd+NWVFW4XCqtHqSYPjWuO3qiHxQ/Avd+7JW7OhH/9OOyaKXz
	O6rZputCnwL92UAV4SBcjc5nCVEO4SGhiigaV2FaFVMk8CbPnuSlZXU1Yfae6hu8
	FH47nzCDMgE31fUUPWF2iV12g74ljAAuzjCx5Fvt7qeoM7H1+FhVflD46sXMysig
	JkQpgwKnB8/pLUSpzKhFm33PwUiFH3St9F+8PH9HzvWB/ILtx3ESReksbYKINa4h
	hBkDqI6aq6eKVlfKec/MgqojmxMoZpixmQC50BzYmP15LAhleuTI4E1OwAw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3gec8ye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:37 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5fdc87860so777748c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931776; x=1798536576; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jfx03amNFv540iFrtfAvICycNmFKeCrwFNaNQxcY9aE=;
        b=iElYoleSoVZ5XvqEGpaZ+/Rsl/rM/bVmWi6NEwv/Vg8+QgXfkboC9lx+w4hgLUBK8z
         kliL8HR/mKqdqEWbnP6i6KQJcb1/03M0LoUDpSKzxsglOX3vcYG6m64GyquIFfj7TtyR
         fk7uvA+3eQA7vF/t/Wr4tNdPYJ7eiOf+QKQ4O/ybzHipfLfvbn/VLbcz0ZoM/5GaX1DV
         yUnaFZL281BFCwPuUiHKNOGsvU5glWncrMi48xNR3txnsylZrqmvs/Rp/I9azrTD7DJQ
         oam4/uHbqTM17M3KatHCvWbdL44Uu5yAAm6P3Vc/x82AhQi/XEdR37/imU72pI3d3tCB
         sMKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931776; x=1798536576;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jfx03amNFv540iFrtfAvICycNmFKeCrwFNaNQxcY9aE=;
        b=V/xvqvPzIEtPV2en7fC0+Gq3lvo58fRNOOyUWBfTgO4OrNv3kaguXeby9PtiYPr+v0
         qy3bUoVMHMwXh4ikcYHQJEpq+D0YS4RwwTomqlrD/nn1PZ9wajvSozR4M/Z5KBEhxeMN
         agC4SR6l9zKO83qvyw1zENHEodAJ0KXi1Nvf7pcp5zA6ypSSms4h46j2Ly1giaVjYh8o
         hUdekjSycJOtahiHcdw+gg0YFSdvDIfFzB5LTYJil3/X1LcIYLRBBRwsUxPkI07x2uL+
         RN9CbmXbZoAVVVqhs7+PYBb0CTPcpya2Wnd9QeIFWuaNi/ZD+K8JPWFyiveyoK2FAPDa
         79tQ==
X-Gm-Message-State: AB4q+uGgLEnwYvy7K4Kmbuj5mwR2TG5vUpuVR7880RhnWy2/JULTloyI
	IAvAm1cZiScfyHoAZlvUbHxUJzYJfGRtfNCibDHpKekWVMOA96zBW1FNVdOaJms+u0PWUjHQOPN
	WDgUsen+DrEZEmDvYA25uy5S+861otKdnh5Ec7RB0Knd4mv/ZO3bRxzXELBwZZfgcKwaGQXr5Jv
	5VYc/BinQ/tmColBXDfgUlIg==
X-Gm-Gg: AZFdTZcsa11iKCwMkbpje40CiDNALs+nkrw75wehP0yms+JMx/AnlHcbE2T03xSDdnq
	7A1ibuSZaK7AuqTJRX/NLOEqV4hH8we7iVmOCcfARhJNWmM+etINJ42GymeQ/Cd38ZRhVqV0EE5
	fLFnLBpJPQ0oJAL5l1ZcXs9MIJaqqpRKLBa/d/Vp3a1NCR7B+kNLy24kng/xKvWY8YK8GZ46kF0
	O/8SH3DKod/brITE4gKVt9RKl1BrYD5Y7aBvFB3LLpturs+qTjlib55P98AU6drgOgx/OmPrBtw
	vPdwDny7Y9xK9YpAqdNIWwxAEQHsd/SZag8EmLt0WI9v/EsnaavHUGnBVKCxGUUAKHSNrbCHk/N
	mB7mCVfw2sMahncz744Yn5w/esZ4h2YQkHJFxhZbB+OtHp+XHxe2//4MK6xNlQTCrZtFV7k4Jor
	EfBnQNIfovEeWqLVc=
X-Received: by 2002:a05:7022:b197:20b0:1b7:7a81:7a22 with SMTP id a92af1059eb24-1c9b2109fc9mr1311366c88.2.1797931776160;
        Tue, 22 Dec 2026 01:29:36 -0800 (PST)
X-Received: by 2002:a05:7022:b197:20b0:1b7:7a81:7a22 with SMTP id a92af1059eb24-1c9b2109fc9mr1311344c88.2.1797931775568;
        Tue, 22 Dec 2026 01:29:35 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.34
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:35 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-gnome][PATCH 26/56] file-roller: upgrade 44.7 -> 44.8
Date: Tue, 22 Dec 2026 14:58:22 +0530
Message-ID: <20261222092853.1254691-26-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: z2FZe8Ha6c5OzMfCfgJb6pcgDKQxvH1-
X-Proofpoint-GUID: z2FZe8Ha6c5OzMfCfgJb6pcgDKQxvH1-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX1VxzCc4yEoEC
 IUbIblO9XZNmAK32LtWf2BUbddV51j/FrSMhu/JYkwdPdYQHNNsDaVZX8wBY50Q6ZTVEQUnWRyr
 7qVqTpMZRUssyrnUpq36JccMpsQkGKzqfbnVFmg8LhAwd5ag0fhA4cc2n+g5DYewPQ4utEnLv7h
 oXESSy+tjiF61359cILkOzZL8ja/5jNCW7UZ195OD4ZRlKJ4bgiOfK5VPKZzpR2RvDKZXP1yHmA
 Q0DS7E+FvvrLUxwjw3PuL66Qnxvpr1t+jAqjKB3lZb1DfLeoZdQDJvz3rlXycf1em7K+FQZBMVn
 SoC+hVTiAbeHWVa+pjlRVo2ztZGkens0NjWmy5AoT/y3anU01iE/rcWO0UkweU2fJnT0AvKVhqK
 xAnDgfhteGYxZzo64xIee5e7Ozg2g8huehh3438KjhcybqM4SayWkLsgygHAHpM33ySGB/NDlMi
 tQxJITR6xRqB9merYRg==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b2a4301 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=GHR8O2WEAAAA:20
 a=EUspDBNiAAAA:8 a=rxxBSUj4BV-piMTDq5wA:9 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX5CIKshVsPfaf
 8+JAQpQw9JiM0BshTbGMFfrVoEeil8JfWWfxzXwKWQUv33WucZAKBfnmKl1EdZqUEtk69pEPTEM
 2NLaQceogQpWrJjXKnaFWC1J0Svi6PA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134822
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug fixes: set a minimum size for windows, and fix an error when
extracting TAR archives with 7zip. Plus translation updates.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 43f53c815c5f763e8187bc997d0a343c7c52abdb)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../file-roller/{file-roller_44.7.bb => file-roller_44.8.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-gnome/file-roller/{file-roller_44.7.bb => file-roller_44.8.bb} (92%)

diff --git a/meta-gnome/recipes-gnome/file-roller/file-roller_44.7.bb b/meta-gnome/recipes-gnome/file-roller/file-roller_44.8.bb
similarity index 92%
rename from meta-gnome/recipes-gnome/file-roller/file-roller_44.7.bb
rename to meta-gnome/recipes-gnome/file-roller/file-roller_44.8.bb
index 3e1a654284..1929030978 100644
--- a/meta-gnome/recipes-gnome/file-roller/file-roller_44.7.bb
+++ b/meta-gnome/recipes-gnome/file-roller/file-roller_44.8.bb
@@ -17,7 +17,7 @@ DEPENDS = " \
 
 inherit gnomebase gsettings itstool gobject-introspection gnome-help gettext upstream-version-is-even mime-xdg gtk-icon-cache features_check
 
-SRC_URI[archive.sha256sum] = "67cada96a2409c859f378e82fbe868b0e9c00a69e6b7b885d542c64ea2a1297d"
+SRC_URI[archive.sha256sum] = "40a560efe9fff957376fd92358580839acc79e2065addbf8491f7a14438c5755"
 
 UPSTREAM_CHECK_URI = "https://gitlab.gnome.org/GNOME/file-roller/-/tags"
 UPSTREAM_CHECK_REGEX = "(?P<pver>\d+(\.\d+)+)"
-- 
2.55.0

