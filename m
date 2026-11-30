Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.38475.1796062185479843411
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 10:09:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0kLcuMwv;
 spf=pass (domain: gmail.com, ip: 74.125.224.51, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db3a48dc6so13007114d50.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 10:09:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796062184; cv=none;
        d=google.com; s=arc-20260327;
        b=FEP8Eo1/fS/UG19sYWPnWj9FHIckFPHQSyzW81aAAWbl4q06OnLXaaFI0k+xlbMahi
         zZN5Ur6O0ixpsDosJNo45CpojH2qqXKo3zzMBU1dLUr+SSttHe7kYJ3/kZHS18W56Cg3
         3sDZDTjKc6c+x8yFMzLol+wOYlG5H7WnebPV0+43jcN/DIvozJ6ZYWrhkD/ZZPSYMASe
         lDdNCN7yflX3fXfKDSh8zJT/YEuxP67jqWSIC7azVNBXVTTmGZV469A/0/uVh4xyuyaT
         w3bkiZKvkZxhdf6OgIDGiKcvKzFAKWjql9RlbeLdxP98FmIaANG9gFuONIphJxOfEon8
         mDMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=aGJBsjdrxiBRpZqcuU2sEKqmrA4a+tyblFySKcvKJLo=;
        fh=NYCmJ5pVsjXubm2NVrJlQPpISRpbIF1m1BRsLoj+MK0=;
        b=Ke5IF2SBcBT4Ky5JF28KAkJfEbeMpS370Q5QkOKDgB5mjSbf1BG02HuqaVasYWnuQP
         fXoY8Y2RpLunwBqBLfmLf67AQPFVADzs/jHSc2XdoL4X0MeWXJ80MGtpa40aFlxkbuuf
         fJes7kJ3TKgCq7NmjL5kE998PROwp2V4Ig+jCqx2xG4E6N+yraseBvXf5N2pfEtUSjWs
         ycY/z8EVGm71wN2/z7/lWQxqgjCCN6we9f+c4ISsJ2OhQx7eEcXfGJ37Z8h22SVXaoF2
         JRxhvnR2+laENjDfNUixP2+yB4ATGtGPm9wLWNqKY1SeslODI04Cb1pvrKpF9qfgad4B
         1umA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062184; x=1796666984; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aGJBsjdrxiBRpZqcuU2sEKqmrA4a+tyblFySKcvKJLo=;
        b=0kLcuMwvCkZ21OKsAW6ouBtFIySDgR7329TBIOzzrlbDXjipgyqIVUh8IoIsSsaNk1
         J5masWzSYTLv0DbHqGXoFwzf9tZh86VLaI7KIh+3JaPCHwGo2lLudWRrz12Fjp6Ymul1
         mVt9J3roJZMO205T+BWpNTLWSn1bokc+UB4u1n5+ta4wfUdxwVjby/MUdMJAvaWpSORu
         rFOANuG9IS2ykLiVUDi4kBIz8JNevHyfdpBPlXgpvHK2OfUeoNl+hVKnJK2siAsHm/jM
         mtQW5DVAHR363gF602MoXX9dv/cIr1Jz+SzFZzgWGEeCfyZVq8uNrzen0e4XMIuwMitf
         vaNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062184; x=1796666984;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aGJBsjdrxiBRpZqcuU2sEKqmrA4a+tyblFySKcvKJLo=;
        b=rcAdDlYhP0bortbs0nb9fCnv5tsxigXtoDZAbBrRc9AZook0IRd2ngbZAC8Bw6Cs72
         3qpX5aP3tVpUvW6cw7XndwtnQb82hclgQvmEBKDsJs9oC7uzeZrHx31m2qn6B7ly/clO
         UTTW4YD1zKnFvzGfOoMIdEUGiP8yD7LlWgeQdUXfgL3oBHm8K+vr3N83zXiFGrHbdOed
         6dFd4o+Lf1HteY00V/eb/rYflBpIgWWxxiq2GyDx1QvbeXwRVPR/UonVbXu05UfDhbMT
         04ScJ/MVxt2AE8QxUYdhy4jQTp74t3G5+hmRgOD7DeGZt4F5FD5y1qQyOzdje0Lmak6M
         8Dxg==
X-Gm-Message-State: APuU4Z/+oHmrVLwaprfN18PbA6MHGoYCbr634o3IVJuVGv+Zeec9H/CU
	mEj5KF93Q/NkmPO5UJzhmJ8cvVNEUuJHchORQzrz5ws5wN2WYSYF38tTowzP50fD1MIJF4NbGZF
	eAZMI6GEFUSBs3gr8dRxe6CfgXBjm1FY=
X-Gm-Gg: AZFdTZegFROn7/kpZ7lgMA7SLHmgSGxWCZ4RqnDeKxEJtY4ANN82rX4nnk0X4S0w3sf
	R9U/bv5N/ssrFd4hAQuIuTOrOrkaq+0WEe/lmGYOjtVWmQTKTUqQc2t0VErpAOrmfk2LZ6+sB8g
	RzCSoYWV5iXksT/6lNNIQ8Fyf0NYO4uuummFERzV2jEtYwRpO3YATDToeFV+3VPja6SPn17mzrV
	9cFfBTO6170L90WDpqcxCdoFHjnUkgT2+zWH2isi7njrzVXsnrhkhtmysrzsFnrM3cfGi41+sya
	lPS1wswunXfIoj1lLLhSSSBJTCStsKGz8fUFuhkMp5xA6Lh+VHKEP4iXV2d/HOMWcNVBk00amMv
	hZAWDVep7RxEopdLLROLIwQmnvPR/lPeOz1nxOJVvBReMApDoPqUcrH18GBnV1VPjLCkHHhh2FR
	p3IwHkDWL8/HL1bl81ZjPmFr9BqmohmR8fs40HPSXhz+0xx3BBbu52P+Uug8dtOvN2qwvkFJgkk
	Q0CDzvjthjsOK5qgtEVMNDoptaF/jir2CE+NTIb5hhFvNoX/Y0vZDR8SYtlq+rY5op4YCWhzS2J
	cCzFLRswGzoWmhtbtTcIm5OEivj/wXosDqr0kfkbl7JL1wamirWhKop8D/KqooTK
X-Received: by 2002:a05:690e:151a:b0:67d:ea44:eed0 with SMTP id
 956f58d0204a3-67df43f342amr9237576d50.31.1796062184222; Mon, 30 Nov 2026
 10:09:44 -0800 (PST)
MIME-Version: 1.0
References: <20261129192919.14731-1-tim.orling@konsulko.com> <20261129192919.14731-2-tim.orling@konsulko.com>
In-Reply-To: <20261129192919.14731-2-tim.orling@konsulko.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Mon, 30 Nov 2026 10:09:17 -0800
X-Gm-Features: Aa3M54rrRd522kLZjT1JRT95z3b3uuqV07Evb0ATclehNeApViHbr_YPZc2UGDg
Message-ID: <CAMKF1srPwa5YC+fCTKUF2KZR69kpv4Kf7NgbgOq5WzZV7MOy0A@mail.gmail.com>
Subject: Re: [oe] [meta-python][PATCH 01/26] python3-marshmallow: Upgrade
 4.3.1 -> 4.4.0
To: tim.orling@konsulko.com
Cc: openembedded-devel@lists.openembedded.org, 
	Khem Raj <khem.raj@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="0000000000007c33500661825069"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:09:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133586

--0000000000007c33500661825069
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

This one has to wait until flit_core 4+ shows up in oe-core master.

On Sun, Nov 29, 2026 at 11:29=E2=80=AFAM Tim Orling via openembedded-devel
<tim.orling=3Dkonsulko.com@lists.openembedded.org> wrote:

> From: Khem Raj <khem.raj@oss.qualcomm.com>
>
> - Simplify get_value to match actual usage.
> - TimeDelta raises ValidationError instead of ValueError for NaN.
> - Fix Pluck handling of an empty data_key.
> - Drop support for Python 3.10, test against Python 3.15.
>
> The build now requires flit_core >=3D 4, which needs python3-flit-core
> 4.x from oe-core.
>
> AI-Generated: Uses Claude Code
> Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
> Signed-off-by: Tim Orling <tim.orling@konsulko.com>
> ---
>  ...ython3-marshmallow_4.3.1.bb =3D> python3-marshmallow_4.4.0.bb} | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>  rename meta-python/recipes-devtools/python/{python3-marshmallow_4.3.1.bb
> =3D> python3-marshmallow_4.4.0.bb} (91%)
>
> diff --git a/meta-python/recipes-devtools/python/
> python3-marshmallow_4.3.1.bb b/meta-python/recipes-devtools/python/
> python3-marshmallow_4.4.0.bb
> similarity index 91%
> rename from meta-python/recipes-devtools/python/
> python3-marshmallow_4.3.1.bb
> rename to meta-python/recipes-devtools/python/python3-marshmallow_4.4.0.b=
b
> index 67263d6dd9..61fcef1b60 100644
> --- a/meta-python/recipes-devtools/python/python3-marshmallow_4.3.1.bb
> +++ b/meta-python/recipes-devtools/python/python3-marshmallow_4.4.0.bb
> @@ -6,7 +6,7 @@ LIC_FILES_CHKSUM =3D "\
>                      file://LICENSE;md5=3D27586b20700d7544c06933afe56f7df=
4 \
>
>  file://docs/license.rst;md5=3D13da439ad060419fb7cf364523017cfb"
>
> -SRC_URI[sha256sum] =3D
> "fb6b8048af08d4ab061610d5b7d3696a7e4c95337dbda880edb9f95812cabc20"
> +SRC_URI[sha256sum] =3D
> "9e6ffa8511012ca89732324c1c253efd7b4d35632dcbdf80aa793fe01804af3e"
>
>  CVE_PRODUCT =3D "marshmallow"
>
> --
> 2.47.3
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#133401):
> https://lists.openembedded.org/g/openembedded-devel/message/133401
> Mute This Topic: https://lists.openembedded.org/mt/122503421/1997914
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [
> raj.khem@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--0000000000007c33500661825069
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">This one has to wait until flit_core 4+ shows up in oe-cor=
e master.</div><br><div class=3D"gmail_quote gmail_quote_container"><div di=
r=3D"ltr" class=3D"gmail_attr">On Sun, Nov 29, 2026 at 11:29=E2=80=AFAM Tim=
 Orling via openembedded-devel &lt;tim.orling=3D<a href=3D"mailto:konsulko.=
com@lists.openembedded.org">konsulko.com@lists.openembedded.org</a>&gt; wro=
te:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px =
0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">From: Khem R=
aj &lt;<a href=3D"mailto:khem.raj@oss.qualcomm.com" target=3D"_blank">khem.=
raj@oss.qualcomm.com</a>&gt;<br>
<br>
- Simplify get_value to match actual usage.<br>
- TimeDelta raises ValidationError instead of ValueError for NaN.<br>
- Fix Pluck handling of an empty data_key.<br>
- Drop support for Python 3.10, test against Python 3.15.<br>
<br>
The build now requires flit_core &gt;=3D 4, which needs python3-flit-core<b=
r>
4.x from oe-core.<br>
<br>
AI-Generated: Uses Claude Code<br>
Signed-off-by: Khem Raj &lt;<a href=3D"mailto:khem.raj@oss.qualcomm.com" ta=
rget=3D"_blank">khem.raj@oss.qualcomm.com</a>&gt;<br>
Signed-off-by: Tim Orling &lt;<a href=3D"mailto:tim.orling@konsulko.com" ta=
rget=3D"_blank">tim.orling@konsulko.com</a>&gt;<br>
---<br>
=C2=A0...<a href=3D"http://ython3-marshmallow_4.3.1.bb" rel=3D"noreferrer" =
target=3D"_blank">ython3-marshmallow_4.3.1.bb</a> =3D&gt; <a href=3D"http:/=
/python3-marshmallow_4.4.0.bb" rel=3D"noreferrer" target=3D"_blank">python3=
-marshmallow_4.4.0.bb</a>} | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
=C2=A0rename meta-python/recipes-devtools/python/{<a href=3D"http://python3=
-marshmallow_4.3.1.bb" rel=3D"noreferrer" target=3D"_blank">python3-marshma=
llow_4.3.1.bb</a> =3D&gt; <a href=3D"http://python3-marshmallow_4.4.0.bb" r=
el=3D"noreferrer" target=3D"_blank">python3-marshmallow_4.4.0.bb</a>} (91%)=
<br>
<br>
diff --git a/meta-python/recipes-devtools/python/<a href=3D"http://python3-=
marshmallow_4.3.1.bb" rel=3D"noreferrer" target=3D"_blank">python3-marshmal=
low_4.3.1.bb</a> b/meta-python/recipes-devtools/python/<a href=3D"http://py=
thon3-marshmallow_4.4.0.bb" rel=3D"noreferrer" target=3D"_blank">python3-ma=
rshmallow_4.4.0.bb</a><br>
similarity index 91%<br>
rename from meta-python/recipes-devtools/python/<a href=3D"http://python3-m=
arshmallow_4.3.1.bb" rel=3D"noreferrer" target=3D"_blank">python3-marshmall=
ow_4.3.1.bb</a><br>
rename to meta-python/recipes-devtools/python/<a href=3D"http://python3-mar=
shmallow_4.4.0.bb" rel=3D"noreferrer" target=3D"_blank">python3-marshmallow=
_4.4.0.bb</a><br>
index 67263d6dd9..61fcef1b60 100644<br>
--- a/meta-python/recipes-devtools/python/<a href=3D"http://python3-marshma=
llow_4.3.1.bb" rel=3D"noreferrer" target=3D"_blank">python3-marshmallow_4.3=
.1.bb</a><br>
+++ b/meta-python/recipes-devtools/python/<a href=3D"http://python3-marshma=
llow_4.4.0.bb" rel=3D"noreferrer" target=3D"_blank">python3-marshmallow_4.4=
.0.bb</a><br>
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM =3D &quot;\<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0file://LICENSE;md5=3D27586b20700d7544c06933afe56f7df4 \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0file://docs/license.rst;md5=3D13da439ad060419fb7cf364523017cfb&quot;<br>
<br>
-SRC_URI[sha256sum] =3D &quot;fb6b8048af08d4ab061610d5b7d3696a7e4c95337dbda=
880edb9f95812cabc20&quot;<br>
+SRC_URI[sha256sum] =3D &quot;9e6ffa8511012ca89732324c1c253efd7b4d35632dcbd=
f80aa793fe01804af3e&quot;<br>
<br>
=C2=A0CVE_PRODUCT =3D &quot;marshmallow&quot;<br>
<br>
-- <br>
2.47.3<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#133401): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-devel/message/133401" rel=3D"noreferrer" target=3D"_blank">https=
://lists.openembedded.org/g/openembedded-devel/message/133401</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122503421/199=
7914" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122503421/1997914</a><br>
Group Owner: <a href=3D"mailto:openembedded-devel%2Bowner@lists.openembedde=
d.org" target=3D"_blank">openembedded-devel+owner@lists.openembedded.org</a=
><br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-devel=
/unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org=
/g/openembedded-devel/unsub</a> [<a href=3D"mailto:raj.khem@gmail.com" targ=
et=3D"_blank">raj.khem@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div>

--0000000000007c33500661825069--
