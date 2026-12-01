Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12658.1796137312787364131
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 07:01:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=eJWgutRl;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=U9AOzrNT;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1SIn799963
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 15:01:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zq52j79wezm/rW3Ebc9i1pjPxsJ3F3FlTYKAR/8XXUU=; b=eJWgutRlwxQcdi4W
	zTpnmlqNOm8UGuPbzC6bNDtHHkBoS4cz+8nz+/95Mb+p1BICT9w0M83iUPNp0ZBB
	iyTW7gJpZmDIoCEiNKfhb5r/yVu5Y0zdq/Y4UY0la+uBRWClB35tPg9sh9vbXrky
	kn4iYcKe8p9CztGz4IAMyqfTAOaJJWxdwBxNf0f1d3K/rdJY8EaWFVIES0CmK8Pa
	FwJD7qkVVqfIY4uv33iKXJxZOZrVyDF7Z1OQ51IVpLo75IgCQEmMVaEILaRfwQdz
	TwTzBJT6GEuTjbLf4LPMPiBVg8GiQxC+itwMaNoWU4eCTRUMaPu3iQWRWrdGLEGy
	IWrplw==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth2caa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 15:01:51 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b4ca583164so122822597b3.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 07:01:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796137311; cv=none;
        d=google.com; s=arc-20260327;
        b=eLP8qt9w6xRmhoeHjqOUdYxvuWYdRCr2YmpyHL9z42k7xFKz+CMDCqrKpaKDJ4dufK
         7VOU5h7dIdSfi8j9YkMGI/hOsNPzvNn9SDqHheAN7pVxJPdZ+zS7MqFnaTgoYaRCrjUT
         wMF3TJftzmn1S/j8rH+S7A/CIfkrjvcTnWKIroOrb1tlBfkS+CSj1tNbYlL8F2Q78qaI
         bLrETgtp0XpFdeSr3PXWtgIRjJWdc5vXCoE0suKrGmOpHeIDe63JrsV0zoia4Zocd+ya
         8Z5p5nuGcsmE9TWzCWPGxYsHhm75CnLBSGpq1G9KQU9a3t++oEOXeuElak6WjpNWsS2Q
         pXkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zq52j79wezm/rW3Ebc9i1pjPxsJ3F3FlTYKAR/8XXUU=;
        fh=N3H+ws6gupY3nESZFJT+UZTvc/8nVpLwCxPcZ/GIbDg=;
        b=nG9XA0X8hEoY00VKNTCzTwk8pPneJ17Qeaej/EVi0Wc6Ya4e9AlnuinZZ8iBgvI8Cu
         CVlH/hvWpksLsQO5vG8Di5kN/FoF8KcizgUcmHz8Wcg7wr4Tq/Nk1enxsgr29MTHkAXo
         cmbJLq/zUTKLpNURXxKjx3i8I9lDti7IrFxXbKVraegeX5UojO6Konq9ez7b2vFH7V4h
         B9T/KylBFpG/Jg2CYetnB0XwpyEXohpibxnOWxwT8fO9mQSFJKYkS01iu7O7aJXZVnnb
         lK4TrDicYtVC3S3Kqxz+g6UOAo/lLZ1+nB4XS/5PE1Mqf0YoVNVyKLu+w7PLKEU6oI8e
         lIgw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796137311; x=1796742111; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zq52j79wezm/rW3Ebc9i1pjPxsJ3F3FlTYKAR/8XXUU=;
        b=U9AOzrNTCyKnUyERz+Xfaus9DBlI9xQlW2MsIxQcek+BUJcNdkQWA6wGMaLFrVZE+j
         gLz/y+LtqX5ei1ZCQ6kr5+eyrSfSpwG9NOj73wGzd2g4SYfGPk4gPUdZfQF+/shhNGh0
         RlcelyqWvkEMcXAWgnoVtudtwFL9bwMlU7+JKdPKkku1/FwNgkaNbFQ+Nac6GypXh5cW
         unmWJ8RLLkufwqF4hC0gLxyi3oToR/Y6/32rBLTW7evTSkmJATl5r1NetyNFKjeI5oHW
         UvDU5K5ur/tDhqy7PXyX9WSed1drO+O64mxzsohdKi9a6zNevYDsA01jxaZIqeR6T453
         KqAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137311; x=1796742111;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zq52j79wezm/rW3Ebc9i1pjPxsJ3F3FlTYKAR/8XXUU=;
        b=sjyveWc7oR3f2TlKtnX9Nqd1LXReS85yvvHrkTdrAq6ZOIx49nDNIbk8D4nemyjk45
         wnNVG+QnzPd3EC+v3sQNJ7KC+/jDnd7oeUvIH0MsoOqfB4rrh3H4AMHlsd/i+Wx8r6s/
         KFXxCYyCtZKo7Dhh/p2Zk3JwcZ+oAAtwN9Og41uxuo2KFeEU0IBy/BTZS6ENZ6OQN6qD
         hmEQ+MACgUF+8pUfWlmoYx1qpkCiP3J3YjhYs3zpCWG8y2JL7fwCj0wpN2/SJLBVzdPP
         CM3pxwcokwH1nXQ5w0AzWxiXWEHov9T75yJSNkjbjYmsd24cmEQUzKAoF62UPA0ALuz+
         h8RA==
X-Gm-Message-State: APuU4Z8m3ZjXFhDr6gL0+acad0QjJoOTQQv2B73w35I6HL+WqDOMRkA2
	K5DQ5tKdcu6xnHJ2OdIjJz8h/I92DfK+UGvSojQQk05YChEQKulCulUSmyCdL8o34KLfiOEDgZ0
	vF2h+CIfV8sma8MZ7TF9jhlUa8IIJBSg2F58rnzQzWSiXkT1Zf2Gde4GUn178CVKkLOWpmZNXd6
	xmvwHOTUKndMn8BepEkCy7RSxkdwTaoZycO5wuFrrMHnu94+lqGO8YupJHwdU=
X-Gm-Gg: AZFdTZcnzYMgzf5tFEaMFwQ/jdjK+55jx4TY+S0wpI4N7w0n8a29aFpIxkx4S78qcGB
	qJ9jQb6eW76IFcLDoKjo8K8ZTswsAQyvMID7tUZMTweFjmGFS/iG19/UwC3W5+7LIOnIOhOWigM
	9Rh4WLQP9Gz/ip2rHm6cShM+J1TprcJ7zlHFBa2CbqZ4qkltZMP85dYnvzvA==
X-Received: by 2002:a05:690e:4804:b0:679:b16a:8da9 with SMTP id 956f58d0204a3-67df42c401cmr9180872d50.3.1796137309268;
        Tue, 01 Dec 2026 07:01:49 -0800 (PST)
X-Received: by 2002:a05:690e:4804:b0:679:b16a:8da9 with SMTP id
 956f58d0204a3-67df42c401cmr9180792d50.3.1796137308484; Tue, 01 Dec 2026
 07:01:48 -0800 (PST)
MIME-Version: 1.0
References: <20261111052938.3691463-1-dkelaiya@cisco.com> <CA+s=J=wgvEwwA9LFdkNsYAkJDzXsmOgRHQCF3LSLZNDwTKULeg@mail.gmail.com>
 <1457096.1796126405891301219@lists.openembedded.org>
In-Reply-To: <1457096.1796126405891301219@lists.openembedded.org>
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 23:01:35 +0800
X-Gm-Features: Aa3M54r57CzdGj7W2BCxbq0OmH4NgiyoVp9k-qI_kqXj3_Swgm6qpOidSLN8dsQ
Message-ID: <CA+s=J=ys1pt3CQpLgNL0yT5VOat_sniWQfY0kkwp+EyrxSGeAg@mail.gmail.com>
Subject: Re: [oe] [meta-python][wrynose][PATCH 0/9] python3-filelock: Security fixes
To: dkelaiya@cisco.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: yWctvjKeCJEhy2aMyWK7DyIxV3JD6QwH
X-Proofpoint-GUID: yWctvjKeCJEhy2aMyWK7DyIxV3JD6QwH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OSBTYWx0ZWRfX6caSsL6pMofF
 aEwVG4TOokBJkHp+9n0JPSHYx/RlPGswdUFJZDqUSKvQJ/L0z3vPYJnTT/Vdl6HzWJs4pfrE+7+
 02QA5amtOydvkjfCPRKIUu75SI1R2QY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OSBTYWx0ZWRfX9Gn/RDQonRpi
 p8bsgq8yR3ZyM47J6J/c2QAbpcrFKsWzOrfRPmtjyw0JxhmhRDXIZWN+G5OMnVEGzPMoRzh2VLN
 5WktvqpQVFf4+tJeOnQfrKgWjdjtoO7b2bs00ctyVk1xgZpAgVi3wOD7GCMwhfWJVHmaSbdfJcJ
 soOC+xXwEOkkFWPBVwhqfnZz6ybNzV/bEdZ08Zly0nmaqdB7Eqf2GEG4aTX9L3zdKYUHdRfMOJO
 TEkshKiMZIQrBlCkq2yuKWqQngAMJaFJZOEc9nWbYwZiV2Z6gnZmrF61V2j490LCDSNI55KZX85
 K4LcT815l2fZ7ZcTQEbHrAaWOqTl80hsV01+tY21taGeyNqHzYXJPHf102HMYcvJTU6zjNmHaTB
 Lp1/Q2A8dlsR9b3d6SEVb0rqStlLQW3Vyds7k1uY3HTSbUGGrcL2sk43VHPJBpZc8vrvUfRXyK/
 2OcvSdI04E720WCi/sQ==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ee15f cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=Q4-j1AaZAAAA:8 a=AUd_NHdVAAAA:8 a=EUspDBNiAAAA:8
 a=PRmqrqpv9FIb70sv0mQA:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010059
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 15:02:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133752

On Tue, Dec 1, 2026 at 8:00=E2=80=AFPM Darsh Kelaiya -X (dkelaiya - E
INFOCHIPS PRIVATE LIMITED at Cisco) via openembedded-devel
<dkelaiya=3Dcisco.com@lists.openembedded.org> wrote:
>
> Hi Anuj,
>
> I checked the later vulnerabilities against the code actually imported. T=
he backport avoids the arbitrary malformed-marker aging involved in CVE-202=
6-112906 and the symlink-following restoration involved in CVE-2026-1129014=
. For CVE-2026-112937, the imported SQLite link-directory cleanup checks th=
e directory inode and uses descriptor-relative os.rmdir, it does not use th=
e vulnerable recursive deletion.
>

It's really hard for me to verify this without completely relying on
Claude. My point was that by doing this, how do we ensure that we are
not introducing more issues than we are solving, especially for non
critical CVEs?

I don't see any distro picking this up. Are there any examples?

> For testing, I applied all ten current source patches to the recipe=E2=80=
=99s checksum-matched tarball in SRC_URI order without fuzz or rejects. On =
native Python 3.14 with SQLite 3.51, 314 synchronous tests passed, 20 Windo=
ws-only tests were skipped, and two async-marked tests were deselected. The=
 async modules were excluded because the available older async test harness=
 also times out on unpatched 3.25.2.
>
> Please identify any additional CVE or affected function you believe this =
series introduces. I can then check that claim against the 3.25.2 baseline =
and the submitted patches.
>
> Regards,
> Darsh
>
>
> On Mon, Nov 30, 2026 at 09:04 AM, Anuj Mittal wrote:
>
> This is a pretty complex backport, changes internal design and from
> what I can see, introduces CVEs from the version we're backporting
> from.
>
> Please share more about how all the backports here were tested.
>
> On Wed, Nov 11, 2026 at 1:29=E2=80=AFPM Darsh Kelaiya -X (dkelaiya - E
> INFOCHIPS PRIVATE LIMITED at Cisco) via openembedded-devel
> <dkelaiya=3Dcisco.com@lists.openembedded.org> wrote:
>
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
> python3-filelock: fix CVE-2026-112939
> python3-filelock: fix CVE-2026-112935
> python3-filelock: fix CVE-2026-112909
> python3-filelock: fix CVE-2026-112936
> python3-filelock: fix CVE-2026-112915
> python3-filelock: fix CVE-2026-112940
> python3-filelock: ignore CVE-2026-112907
> python3-filelock: ignore CVE-2026-112910
> python3-filelock: ignore CVE-2026-112913
>
> .../python3-filelock/CVE-2026-112909_p1.patch | 312 +++++++
> .../python3-filelock/CVE-2026-112909_p2.patch | 53 ++
> .../python/python3-filelock/CVE-2026-112915.patch | 280 ++++++
> .../python3-filelock/CVE-2026-112935_p1.patch | 945 +++++++++++++++++++++
> .../python3-filelock/CVE-2026-112935_p2.patch | 90 ++
> .../python3-filelock/CVE-2026-112935_p3.patch | 425 +++++++++
> .../python/python3-filelock/CVE-2026-112936.patch | 382 +++++++++
> .../python/python3-filelock/CVE-2026-112939.patch | 107 +++
> .../python3-filelock/CVE-2026-112940_p1.patch | 699 +++++++++++++++
> .../python3-filelock/CVE-2026-112940_p2.patch | 104 +++
> .../python/python3-filelock_3.25.2.bb | 20 +-
> 11 files changed, 3416 insertions(+), 1 deletion(-)
> create mode 100644 meta-python/recipes-devtools/python/python3-filelock/C=
VE-2026-112909_p1.patch
> create mode 100644 meta-python/recipes-devtools/python/python3-filelock/C=
VE-2026-112909_p2.patch
> create mode 100644 meta-python/recipes-devtools/python/python3-filelock/C=
VE-2026-112915.patch
> create mode 100644 meta-python/recipes-devtools/python/python3-filelock/C=
VE-2026-112935_p1.patch
> create mode 100644 meta-python/recipes-devtools/python/python3-filelock/C=
VE-2026-112935_p2.patch
> create mode 100644 meta-python/recipes-devtools/python/python3-filelock/C=
VE-2026-112935_p3.patch
> create mode 100644 meta-python/recipes-devtools/python/python3-filelock/C=
VE-2026-112936.patch
> create mode 100644 meta-python/recipes-devtools/python/python3-filelock/C=
VE-2026-112939.patch
> create mode 100644 meta-python/recipes-devtools/python/python3-filelock/C=
VE-2026-112940_p1.patch
> create mode 100644 meta-python/recipes-devtools/python/python3-filelock/C=
VE-2026-112940_p2.patch
>
> --
> 2.35.6
>
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#133749): https://lists.openembedded.org/g/openembedde=
d-devel/message/133749
> Mute This Topic: https://lists.openembedded.org/mt/122207627/3616702
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [a=
nuj.mittal@oss.qualcomm.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
