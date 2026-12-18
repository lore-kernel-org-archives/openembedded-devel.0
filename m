Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3903.1797565929247906577
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 19:52:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Vo6Yyq1S;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=j0mbmxaR;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3ba0i1483838
	for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 03:52:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3xF01S4Sd6/Rn8Qz6cniv31BlNxOOJpfdVyHizPwEPg=; b=Vo6Yyq1Si+/HHy+S
	kJ38um67JxRBOLH0ZhiD90McitU1000f60H405D6No7dISqPtER1VxtXSXcUX7Gu
	hBL4Y9DldAfuHOGgnublc/Z06lPMAfAbfg6eDa7E0l2ZPWfUeBVobue2gHba4PUZ
	O1yGrfOSw2B42anJQNzjHhDC0nRhoPibTnIkua+St0STQaOdykRnA4CwcpA4A1UF
	nsjnFBTBRmNeXiTSYIQFrX2GrjFazi4W2eZxk+i6M2+MDvccW2ihw+aCP7a7lQfi
	2wfeN6s/wftxvvJ34IUoVRWbzAi+2E2jaUJP5AzWcKan0N8AqD4qLYgEtgC6/Db9
	rqTwtw==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7a9n0r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 03:52:07 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b74e885da7so26504267b3.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 19:52:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797565927; cv=none;
        d=google.com; s=arc-20260327;
        b=VBxYI2odLgZIQ/gCxRxsqaF2/SzeYpuHlb3rF8Irw0Mfo3REgtFiTvElGuTmsY8D8o
         wazkLfGZYASbpCSggQn2eTdiLWQ52YfXFU+PRmDBLPm2lE7MSJ+lNfaZzwG0PTwgnGrK
         6681YVgSlcqBp7TrRLAo6Y5g9X3FLJ9iFJebMpEYVROFWkE/DXVGSvnucPpZXUhUS+58
         hUnLIgeBlBJAjmN7OezLlV3kGJgUKfCVoqv4+GSQVUBl69fqJJvJ8K5D8YCNuDyxUmGW
         TjgExx5swjoEuCalZzlhd4Ad1NrZ5p5MIXAxc30DZknT2yoE2E5Aq5gA/JDBm/FGF4h7
         85aQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3xF01S4Sd6/Rn8Qz6cniv31BlNxOOJpfdVyHizPwEPg=;
        fh=9eiHR+gwHVKKOADNdiXnRHqBGK98oRERJst3A2DNj5c=;
        b=SrE9W0utPLl3teLD6YevuBSa8SF3Pkxx3534gli1neTqa6WXNuvrERyeg6+yx1midb
         PpSZIPMqDdRYa7AcVaaqW7eu2dDjpW3+hiKm2BbdR/Le+VMmWKICSsddJ9YQSdwBpfIa
         xIl+pmCgWdnHPH7EpbXvhBkplTkrdeisLukBpeE+PzcjR30kHYxDFUNi4ypIEgR9MSuS
         TVKHxRQZRbH5Dauy/Qm+LDOBVmHf7KeMRBerxg3k9Qw+PR+oLqNXWee4o3LmgcXltY+7
         Jh0mGNnJJeSvy9xn0G7KSkXcjw1gg6VhtH4lLM9GmzbTGBLwZw1FmOizIgsg76d1pIQ8
         atbA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797565927; x=1798170727; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3xF01S4Sd6/Rn8Qz6cniv31BlNxOOJpfdVyHizPwEPg=;
        b=j0mbmxaRvIsAJiV6lKuRX7wMgPJUyHvENCoSSM4XaMY8em4i670tz9HhNeaKStwX9U
         xzcdoMzgKIXzwDYEN3ZYcTDS4uQzk/vs62NQXiMrIDAOn5GnHbwAZ+wM6FprCxh9/8PG
         69ymuCXxXHnsseSgASUdXMFTLkXZkk9/A7Gq1U9WQ+SiEN4wmVsg3ZXnTAcj0soSbLxP
         hxTzVclMSwbzZLrMtFwURF9+T1Cwd15+MvixNgKIFd8vRau1B38SW/qOmYvpKfHcoWWw
         cj4IRxDuNnBpufGG5TAhhFXSgyOAiNsv7s8vTxUqf4H6OR+nFtyuESXE6Z58ePMFdrYl
         ngDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565927; x=1798170727;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3xF01S4Sd6/Rn8Qz6cniv31BlNxOOJpfdVyHizPwEPg=;
        b=P9vCEUYZpJ09wWF+3UEjkCUm5+zaUXEUd1idhAnNrDYMfCkF+xsG3yh3LkK/bf4hRx
         kLEY2grvMTZ/m8Jc8iJA23oXybmWyl8txeFJnT255MMYP0SNrFC35mfznuyYxZjqc0FK
         9h4Q9maFtuijqFgHQh+sJDs0n3/2DZtlqspi1rtN7A4Wf9DZIfAGkMdOGiWRu9KHrE6E
         NZ2RVAvFyZjW/tbQtM3c+M64GyQsVwtND/+fT4Y7wG96hwQ8toAIDM+tkY5OyFfcx6NU
         NMKo42tOHmttEXdJAe+TOLM0Yq9nXU879n6MbGsS6uKK8Jhuh4vpyGbQa00KdBVgq3Ru
         jD8Q==
X-Gm-Message-State: AB4q+uGUyNLwGnbp7cyMJlOwueVP5KZ9jotFV1tiOuNxG0/kUUpzIq7O
	QHZLVLxuMAR8TRS/Gpm94/u4GdJAVkK5FOr2EBkDyZTzh+ATtuecJ/CkbLd7ckCWvFkXGLe2d3R
	eCxCrXZD3gWb0dKoZwrNSHt7CB4uG13M968JdhJrlSW1Im+cQfsrB7NaPhNzje1SiayKCeRgM/X
	Ndch3I5UKnBFyOlNNFl1692hliot4kG381Qrlp93ofgOpzrM15aRcuXAG1QaA=
X-Gm-Gg: AZFdTZfpyonmEKnJ/bk0HJcHCve/KS8jnxHc9Fvp7KlTpcMWhk4MlTyWlvpp3Ktk9JP
	wEP0e9uPzpwpyrXs2tZ6UoeoNm2gKKqhIbvA1OX8IzcpTlyJ+UFUuyMFy6WTsyHm+nA2ckG7Jvg
	81/G8i71siPJUEg+AWTpd8g8wPN0w7U8IQHoSe8VTQ+H6OQBxUj3A3cq0Nb3cjlcpgP/Qg
X-Received: by 2002:a05:690c:c6cc:10b0:8b7:f0ef:5be0 with SMTP id 00721157ae682-8b7f0ef5d4amr4718067b3.28.1797565927387;
        Thu, 17 Dec 2026 19:52:07 -0800 (PST)
X-Received: by 2002:a05:690c:c6cc:10b0:8b7:f0ef:5be0 with SMTP id
 00721157ae682-8b7f0ef5d4amr4717937b3.28.1797565926898; Thu, 17 Dec 2026
 19:52:06 -0800 (PST)
MIME-Version: 1.0
References: <20261202082946.2299734-1-Ghanshyam.BanaitSanjay@windriver.com>
In-Reply-To: <20261202082946.2299734-1-Ghanshyam.BanaitSanjay@windriver.com>
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:51:55 +0800
X-Gm-Features: Aa3M54qbACau0WF4z1PWk8JeipwxKOw_rQvNYnN2M-RstVWF1eWi3W7Kn-AyoZ0
Message-ID: <CA+s=J=yxvqz2cMyz2zaV1X2KiHqXEmjpyvkPESE8Swk9o=b13g@mail.gmail.com>
Subject: Re: [oe] [meta-oe][wrynose][PATCH] iperf3: fix CVE-2026-101276
To: Ghanshyam.BanaitSanjay@windriver.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24ade7 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=NEAV23lmAAAA:8 a=PYnjg3YJAAAA:8 a=Q4-j1AaZAAAA:8
 a=t7CeM3EgAAAA:8 a=vtXoPY2jAAAA:8 a=EUspDBNiAAAA:8 a=gPr7K18als86Dk29tyAA:9
 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22 a=9H3Qd4_ONW2Ztcrla5EB:22
 a=FdTzh2GWekK77mhwV6Dw:22 a=s4FxMMpuSwg4a78zj2vJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNSBTYWx0ZWRfX8nqRDoVAy+cI
 A+YB3Or4fJdKMtzwf/e+IQt8RkYmqMXTgKGAEg4i7J22ZntVQWjc2F4HWaTI7zsb0x5kn2uMySI
 WH5a/KAaAlxwXujoz85KuctQNgaisyA=
X-Proofpoint-GUID: cvqmw-XABdTTBIKUZmIBQGJ4ijVfH1gA
X-Proofpoint-ORIG-GUID: cvqmw-XABdTTBIKUZmIBQGJ4ijVfH1gA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNSBTYWx0ZWRfX4YVRwCWhsJRM
 2NKD3a99nGNJY7JR28Z3MJuppJHugUupFeNuNIUd8mDysHRbB83nTihlfeo2amA2KP1Hwmg0Z4o
 FVCLAelwp8YE1EfyqWnpArJHu/MBiD1FitXONnuocIlkAznWlT8fuU0c6EHpOkEoBzDWfszfAbX
 y83dZvfJwTUYH2k6MjqxpYQI9Zk2zmMw7Bt4mEvzd/ISa/+3ytAS/f9h2n8t5nx6QGRrqltgsxA
 t40Cych+P7SJFFlaI2CFztaqOYx9fl8otY4aar9+l0GTDXrVzwOmm6vJtqHsu0Qa8hTWyn1XVgR
 s8e3kaPPtl0JUwdz+BUz46OyUHaMzQxFnf0nTCZfKtegXs0HEPoRNP2esUqhYDtTCn4H5+pG+PS
 e7U7afEwX2AeYLD0pyrVUqFz8GWA5eyKj1cFg5KtPdjpm3GR3+4vdvJoiYrrhdlzIbz1iW8fBZx
 qK+kN24OvlEko9NeAUA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180015
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 03:52:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134628

Please see: https://github.com/esnet/iperf/issues/2085

and send corrected v2.

On Wed, Dec 2, 2026 at 4:31=E2=80=AFPM Ghanshyam Banait via openembedded-de=
vel
<Ghanshyam.BanaitSanjay=3Dwindriver.com@lists.openembedded.org> wrote:
>
> iperf3 3.21 (esnet/iperf) contains a remote, unauthenticated heap use-aft=
er-free:
> the server's per-test watchdog server_timer_proc() frees streams without =
cancelling/joining
> their worker threads,so a blocked worker dereferences a freed iperf_strea=
m; fixed in 3.22.
>
> Backport the patch to fix CVE-2026-101276
> https://github.com/esnet/iperf/commit/9bea2d9a49d54870e2405c209fa60bf134a=
8a1a1
>
> Reference:
> https://nvd.nist.gov/vuln/detail/CVE-2026-101276
> Signed-off-by: Ghanshyam Banait <Ghanshyam.BanaitSanjay@windriver.com>
> ---
>  .../iperf3/iperf3/CVE-2026-101276.patch       | 33 +++++++++++++++++++
>  .../recipes-benchmark/iperf3/iperf3_3.21.bb   |  1 +
>  2 files changed, 34 insertions(+)
>  create mode 100644 meta-oe/recipes-benchmark/iperf3/iperf3/CVE-2026-1012=
76.patch
>
> diff --git a/meta-oe/recipes-benchmark/iperf3/iperf3/CVE-2026-101276.patc=
h b/meta-oe/recipes-benchmark/iperf3/iperf3/CVE-2026-101276.patch
> new file mode 100644
> index 0000000000..9bb8935335
> --- /dev/null
> +++ b/meta-oe/recipes-benchmark/iperf3/iperf3/CVE-2026-101276.patch
> @@ -0,0 +1,33 @@
> +From d08588aceee48fa45832cae5e32616abb33cb0fc Mon Sep 17 00:00:00 2001
> +From: swlars <swlarsen@es.net>
> +Date: Fri, 10 Jul 2026 18:01:19 +0000
> +Subject: [PATCH] Fix for possible heap buffer overflow in iperf_auth.c.
> +
> +Thanks to Claude and Ada Logics -- found by Anthropic using agents to
> +study the security of open-source projects, with Ada Logics validating a=
nd
> +reporting -- for finding the issue and reporting it along with the fix.
> +(ANT-2026-FXH14FHV, CVE-2026-101276)
> +
> +CVE: CVE-2026-101276
> +
> +Upstream-Status: Backport [https://github.com/esnet/iperf/commit/9bea2d9=
a49d54870e2405c209fa60bf134a8a1a1]
> +
> +Signed-off-by: Ghanshyam Banait <Ghanshyam.BanaitSanjay@windriver.com>
> +---
> + src/iperf_auth.c | 3 ++-
> + 1 file changed, 2 insertions(+), 1 deletion(-)
> +
> +diff --git a/src/iperf_auth.c b/src/iperf_auth.c
> +index 84083a12e..51d1a1b6e 100644
> +--- a/src/iperf_auth.c
> ++++ b/src/iperf_auth.c
> +@@ -339,7 +339,8 @@ int decrypt_rsa_message(const unsigned char *encrypt=
edtext, const int encryptedt
> +     output_buffer_len =3D RSA_size(rsa);
> + #endif
> +     if (encryptedtext_len > output_buffer_len) {
> +-        fprintf(stderr, "Encrypted text of size %d truncated to %d; lik=
ely invalid input.\n", encryptedtext_len, output_buffer_len);
> ++        fprintf(stderr, "Encrypted text of size %d exceeds RSA modulus =
%d; rejecting.\n", encryptedtext_len, output_buffer_len);
> ++        goto errreturn;   /* or: return 0; =E2=80=94 never read more th=
an output_buffer_len bytes */
> +     }
> +     rsa_buffer  =3D OPENSSL_malloc(output_buffer_len);
> +     // Note: +1 for NULL
> diff --git a/meta-oe/recipes-benchmark/iperf3/iperf3_3.21.bb b/meta-oe/re=
cipes-benchmark/iperf3/iperf3_3.21.bb
> index de266551ae..c39ba7c26d 100644
> --- a/meta-oe/recipes-benchmark/iperf3/iperf3_3.21.bb
> +++ b/meta-oe/recipes-benchmark/iperf3/iperf3_3.21.bb
> @@ -15,6 +15,7 @@ LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Df2eb355b6d3b=
9d63b6b7a861cdc62440"
>  SRC_URI =3D "git://github.com/esnet/iperf.git;branch=3Dmaster;protocol=
=3Dhttps;tag=3D${PV} \
>             file://0002-Remove-pg-from-profile_CFLAGS.patch \
>             file://0001-configure.ac-check-for-CPP-prog.patch \
> +           file://CVE-2026-101276.patch \
>            "
>
>  SRCREV =3D "d39cf41526626b4e5a130f115d931cd6cbdffc19"
> --
> 2.40.0
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#133823): https://lists.openembedded.org/g/openembedde=
d-devel/message/133823
> Mute This Topic: https://lists.openembedded.org/mt/122551731/3616702
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [a=
nuj.mittal@oss.qualcomm.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
