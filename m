Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25501.1796009687577770147
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 19:34:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=jf7UB7JM;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=ZWF0XeQS;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU0kXdo865878
	for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 03:34:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KxD0m8ZbibiyrL38t13a1LPyV9DWAKUd6ujugKzJmE4=; b=jf7UB7JMGUB03CvZ
	nq1Q1/yMmWgeo+2iQ+1sddVc3iYNe1Z/Hkg0suEWNtH0CcQqI67zOUUZ+rMSOoUg
	2DEFEIhPlJTXrC3ECkDPNjBH3u8w6HnTExJN9Hy2WlJvpljmCqUky9Kr1RojyC+q
	tEMx4N5+8mQSvfWjOM5hO/diG7IhRBImD2JkpHlxq2pHNKS0kUwwBJ8j8dGUVyOr
	jygmdgnhRLH9y0nEeSTdyLopC3XHCgKfzbLVHZOCFCVjabqBgjBRfCzYt8ZzEJ6H
	vKg2zR8WuEJJHHTGIcVdyZFTsY8gfmK97L3StO8So1ekn7Gnag378vdo0EIv815f
	VUYJ7Q==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7p9gmjk6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 03:34:46 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4ed72293aso139029507b3.2
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 19:34:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796009686; cv=none;
        d=google.com; s=arc-20260327;
        b=jXi9jlO4hQYc3LT5dKbhiFI015DfpBKc4znzeylCmYPACQ40LYqT5d1WnQqPF5nIXd
         TlS8Hi6D0cFR2QGO8iyj3lTG32Thr2qNyvhe72L+ZsukjjgiEjpQtQXpQ71bjGvGJv4x
         MyKqf9A1aJGSUX5Q7txfXWLsrCjNgkfqZR+8KmUbCd0T458Bhbrg2VSBTyz25NgRE7P+
         9g8Y/6oWUIcFL9Vuk45q7gyDKRBEmxtQVL3P26tIxfTdnpCCTTsF60ePkUllJFdfE7xd
         veF83ERHR/Q0TuEA9g46Nz52+oDS7NMK/aMNuAg8XhYzq3sJReq8fSnxD4s92SRbnQ2H
         lrgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KxD0m8ZbibiyrL38t13a1LPyV9DWAKUd6ujugKzJmE4=;
        fh=N3H+ws6gupY3nESZFJT+UZTvc/8nVpLwCxPcZ/GIbDg=;
        b=GxHHTGjZck2BAcQA9BP8AmtjTGtV34ILzBk6CPIToVvHLkIQx8NE5ZYzCdn0ToxYw6
         WnqGSBeRu4ASnlS/35JC5MCzfd+r+2vi1wrYsgaeLqrcJgxKzFzyY7ikLnDBmVA2vwz4
         lzIbkSSxxe+HJnzpI9wqIEK6WhH6g98ADaHRyHuHl4SVmw4oxXJjtH3ahd4f7cC9BzS0
         BZonsQ+79Y+roBERcb4och7smop30FF2YFmGvcx6LAPi/+yuGRKZZDnZTspFa0hTewWb
         Lu+65beq4xZSWGutXFq/Pqzk9i1lT/O5Qo6kDVyFA8l9oepnr2enAbfSwGLRT9OOH3If
         p/0g==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796009686; x=1796614486; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KxD0m8ZbibiyrL38t13a1LPyV9DWAKUd6ujugKzJmE4=;
        b=ZWF0XeQSGiOSqjMBuhSUElz5TpIrdc122XCcu49oU8rgqyJ97IKQiC5+DVeXncgopM
         yx8pnf+MlUEYwfg/zPsauRM6BVunbawGHF2NH/WH5vnwBuCvqYAhGpgmRttqEHHtD4YV
         hprPfhP7crOwyWckSDS/pHttE/Hw+qAdSl0rmF0VKnXv9ceZGunvUhYwwkOS8hvOIMUo
         +VMlw4HmaA/emZciLNU2+ldfS5iuQsdDcYT/cmAVZhZDSJzMlnhXGYNArE1CukPP7lEw
         KsWKUWdm0uk6C1FmX4VXyV/giQ1PTMhEKbuznSztZAoBDBhad4CE6R1d1uWfJ2btUOrx
         mYNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009686; x=1796614486;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KxD0m8ZbibiyrL38t13a1LPyV9DWAKUd6ujugKzJmE4=;
        b=h6FGbKtGMiaF2m7rOMhv87vX4uW+jL5gpU6VLBjgt0guRa2SrlGnnPaLB2HTc+ak+T
         lu3ehJFus/PesF876sseh6W3nIoO7yGWBR6OEuW53NSURrIZtW5sbzspsoUrHeHs+G8e
         qp/JQBn1gyVg/DUa530sSx0AFh9Utjz1tYbtih7VeNvTptWmcYuIUXnCUI2FlezXvgQ1
         LmoxJfg0BYb9FigeRTyVWI9kEY/BQ3XF/8OprBnfRwfLh08v6pvJD48Q93JNKmeltbm0
         vy7bPx7eIDD42xtBjBSEpRLtTBr2YGEWAj8/1KX5FaRKhKkbZweYLzo0UygA6PFIdOm/
         ndUQ==
X-Gm-Message-State: APuU4Z+bmN7WeB3JwgRxme8KAdjX+ZjI4M130hz3jFo+NBezKlf41K9V
	hemsh1b+Dd1cG8/WlM7X0zKtQVuiCo8fUPI2UU0d2Bjlnnu8qyNHnwG6/hjoag0gOkWzLj6Gm+Y
	WEZ0d9+cx3uGRkbv+i6SitO57E+DvM/f5b9WCGUXS0nprqolPrFAb2k1VGfgpAKIn9hKl29EWvs
	cruxHNtwY/N5QimTV/TuK5WTgGA6QQC7UjRTSex8yLrq5Ygft5VU4d0rR5ngE=
X-Gm-Gg: AZFdTZcFS9miz+RqHL5p+5AsGQr7qekcZDxnpE0P7I5iUNIkPd+PfH/uFy7db3mNi0o
	OzAxwI80wvK6yHLzEg8KDSuW3mIQA+hrhLkKNmWAM4AtZX/Xhbj8J2Zq7sQFzzhwk8sNQGOFPgq
	+vkt7XPbqqvHgKQDgKYLsXwEzDMZCq8aiNfdmiBbElhJlqfuvLx8xvwG+kyQ==
X-Received: by 2002:a05:690c:6502:b0:8b4:cd96:e2cf with SMTP id 00721157ae682-8b520471defmr125999887b3.42.1796009685718;
        Sun, 29 Nov 2026 19:34:45 -0800 (PST)
X-Received: by 2002:a05:690c:6502:b0:8b4:cd96:e2cf with SMTP id
 00721157ae682-8b520471defmr125999837b3.42.1796009685325; Sun, 29 Nov 2026
 19:34:45 -0800 (PST)
MIME-Version: 1.0
References: <20261111052938.3691463-1-dkelaiya@cisco.com>
In-Reply-To: <20261111052938.3691463-1-dkelaiya@cisco.com>
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:34:34 +0800
X-Gm-Features: Aa3M54qsbdUqPho8lHUo-2Y1-iJYFwih3R7sjWKbpFhRH9lU6owBqq_eNAdgRco
Message-ID: <CA+s=J=wgvEwwA9LFdkNsYAkJDzXsmOgRHQCF3LSLZNDwTKULeg@mail.gmail.com>
Subject: Re: [oe][meta-python][wrynose][PATCH 0/9] python3-filelock: Security fixes
To: dkelaiya@cisco.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=BuYIUoX5 c=1 sm=1 tr=0 ts=6b0ceed6 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=Q4-j1AaZAAAA:8 a=AUd_NHdVAAAA:8 a=EUspDBNiAAAA:8
 a=vQ9ENapb0IJSUBMk_sEA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAxMyBTYWx0ZWRfX2UGyvFU5Hz/T
 g87ZYaU4eClKkLSfWNfAeMleisGA/RMm4JY7EGNiSMZyuA/Gb6Unw2GsckUwB/Lvo4O0qlai7DP
 mQkUQT3sokGYVigIGZ+hKHCDJu40jz0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAxMyBTYWx0ZWRfX2pv/VSSzvOPY
 ZqV0QNQuRwaSii1mY40vXdIsEbnQoxGvvjSlzF087/4X7fwc9jy96a4DPBMSHi1f0WQegztUrel
 NqFLZ+uamZfJIi9913Dbdlse4Lhmh1+aXZzRJAOtWLZiARcH/EA3qKtdOKLi0s0fP/AS3C0Mxu6
 eJ8L+L/NvSjBeHcKFAz6fr2to14qVR8xsNPl0uHeGdZCi65M7CSnpErPcBzGi0pIjIdxDys5kU2
 7yZ1jCcR+0DIcC5P8UJEVP2yxejK0iJWTZYY2q3GnSc0CG6ce60txvoacfKE9KoWp21XBPVKsnd
 ccRC0NHbMTuPt0Y8EQdRwdeoHwrfX2K9fhIdSb/4Do6VuOWnLxUVh8SHv5ZnJyTz/n36vWHZu0o
 jxNXWn9+tbwOhpMtXFtsjQTTMmi4hkBlgtSz4K4gIDE8+MtV5vyhxB7cfwQ7gGzxM6lZ3Mmp0Vv
 xj5QsCrNsHuBG/5Y+Dg==
X-Proofpoint-ORIG-GUID: VFE2IhyC6Ymd3MNE1QL0w1Rpco8zkWJy
X-Proofpoint-GUID: VFE2IhyC6Ymd3MNE1QL0w1Rpco8zkWJy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300013
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 03:34:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133432

This is a pretty complex backport, changes internal design and from
what I can see, introduces CVEs from the version we're backporting
from.

Please share more about how all the backports here were tested.

On Wed, Nov 11, 2026 at 1:29=E2=80=AFPM Darsh Kelaiya -X (dkelaiya - E
INFOCHIPS PRIVATE LIMITED at Cisco) via openembedded-devel
<dkelaiya=3Dcisco.com@lists.openembedded.org> wrote:
>
> From: Darsh Kelaiya <dkelaiya@cisco.com>
>
> Backport six filelock security fixes to the 3.25.2 recipe on Wrynose.
> Record three Windows-only CVEs as not applicable to the Linux target.
>
> The fixes cover soft-lock marker permissions, atomic stale-marker
> takeover, UnixFileLock integrity, ReadWriteLock symlink handling,
> bounded SQLite schema work, and private SQLite database and side-file
> names in shared directories.
>
> Include the upstream recovery-PID, raced-restoration, ENOSYS ownership,
> descriptor-test, WAL-header and inherited-ACL corrections with their
> corresponding fixes. Retain the 3.25.2 public API and persistent
> ReadWriteLock connections.
>
> The final three patches set CVE_STATUS for CVE-2026-112907,
> CVE-2026-112910 and CVE-2026-112913, which affect Windows oplock,
> permission and SQLite side-file handling.
>
> Darsh Kelaiya (9):
>   python3-filelock: fix CVE-2026-112939
>   python3-filelock: fix CVE-2026-112935
>   python3-filelock: fix CVE-2026-112909
>   python3-filelock: fix CVE-2026-112936
>   python3-filelock: fix CVE-2026-112915
>   python3-filelock: fix CVE-2026-112940
>   python3-filelock: ignore CVE-2026-112907
>   python3-filelock: ignore CVE-2026-112910
>   python3-filelock: ignore CVE-2026-112913
>
>  .../python3-filelock/CVE-2026-112909_p1.patch      | 312 +++++++
>  .../python3-filelock/CVE-2026-112909_p2.patch      |  53 ++
>  .../python/python3-filelock/CVE-2026-112915.patch  | 280 ++++++
>  .../python3-filelock/CVE-2026-112935_p1.patch      | 945 +++++++++++++++=
++++++
>  .../python3-filelock/CVE-2026-112935_p2.patch      |  90 ++
>  .../python3-filelock/CVE-2026-112935_p3.patch      | 425 +++++++++
>  .../python/python3-filelock/CVE-2026-112936.patch  | 382 +++++++++
>  .../python/python3-filelock/CVE-2026-112939.patch  | 107 +++
>  .../python3-filelock/CVE-2026-112940_p1.patch      | 699 +++++++++++++++
>  .../python3-filelock/CVE-2026-112940_p2.patch      | 104 +++
>  .../python/python3-filelock_3.25.2.bb              |  20 +-
>  11 files changed, 3416 insertions(+), 1 deletion(-)
>  create mode 100644 meta-python/recipes-devtools/python/python3-filelock/=
CVE-2026-112909_p1.patch
>  create mode 100644 meta-python/recipes-devtools/python/python3-filelock/=
CVE-2026-112909_p2.patch
>  create mode 100644 meta-python/recipes-devtools/python/python3-filelock/=
CVE-2026-112915.patch
>  create mode 100644 meta-python/recipes-devtools/python/python3-filelock/=
CVE-2026-112935_p1.patch
>  create mode 100644 meta-python/recipes-devtools/python/python3-filelock/=
CVE-2026-112935_p2.patch
>  create mode 100644 meta-python/recipes-devtools/python/python3-filelock/=
CVE-2026-112935_p3.patch
>  create mode 100644 meta-python/recipes-devtools/python/python3-filelock/=
CVE-2026-112936.patch
>  create mode 100644 meta-python/recipes-devtools/python/python3-filelock/=
CVE-2026-112939.patch
>  create mode 100644 meta-python/recipes-devtools/python/python3-filelock/=
CVE-2026-112940_p1.patch
>  create mode 100644 meta-python/recipes-devtools/python/python3-filelock/=
CVE-2026-112940_p2.patch
>
> --
> 2.35.6
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#132112): https://lists.openembedded.org/g/openembedde=
d-devel/message/132112
> Mute This Topic: https://lists.openembedded.org/mt/122207627/3616702
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [a=
nuj.mittal@oss.qualcomm.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
