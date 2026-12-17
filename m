Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9932.1797466481803594570
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 16:14:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=D90Td1Il;
 spf=pass (domain: gmail.com, ip: 209.85.128.179, mailfrom: raj.khem@gmail.com)
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b7bf894fecso7311347b3.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 16:14:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797466481; cv=none;
        d=google.com; s=arc-20260327;
        b=n4pwszchyvMbaLlBAIQKDe/aLJtxWKmI2NgAX4bmGCSe29U+kmn1Oxm4H5XcIj05/z
         Z/S/U7lN4pZ3U5L+cZDXfnVzqPwn8gtLTXpZ2XEvxhjp//MzngJ827mStrXhV36oPRGh
         hhAM22dxg+1IUbvomWmlRdrkugRQ2ffFS4t6YaGaazgu5Owy1mLSr2cYoeVcjoESsH9Y
         fzRPJwtp6WWZBtKgORswWoQkSZ6Gihr10TSmeTfiWdXGNQsFipsUVTAG5T5gyloVOdvJ
         BiVIKZkuKNgXY2nBZ3QG2mmwsiwB4K4V4/q8JnA1Bv1xHUpu44tXskWQkdVcVVxzrPvJ
         kghA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sld//zfkRqSpBGDmHVoTKeS/rFStl9msw3p22iKjI7M=;
        fh=iiJSQ6kDI+Rlh2N+ANb86fEeStntTiMDbw/QmGkY6SE=;
        b=KxlN0OsOxGfnXpyIvQZs1EpG3mzv4a9/hcEsH34HlhEetcgxVA2cM88/DehK26tGvx
         nMsQfJShdTcX0moOA2HBIfkiRu1yha7PJZypVm5icASF1crOEbloc9mIIRkhuTz2oTjM
         APVvjnidFc1vN7HdiENx4TC0uwTzZnOmQOV+iH9Z5c5es/Zc/UsqJzZrb8hdkXwbgh3S
         WQMQpybsJ5N4zsT0ilhQMwqXvbss1yQv2tO8lq7/O8cj50pfdO3g/oXFGeluN1DxsR67
         piAy+LKllAFvKOrGOhfuGSN7lpuo3ts7Ri/E95seGEhpTTKr7MSNuU96CnO26SfdZ60/
         LeKg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466481; x=1798071281; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sld//zfkRqSpBGDmHVoTKeS/rFStl9msw3p22iKjI7M=;
        b=D90Td1IlflfhypLLZap1xENBpIUAzq4Zvuz+SWW0C3OVqEtUe104GXz58WV31LxA49
         khO6Q7adtVfuvB4lki/NGJw4YsZZEVG3DacRldyV05hBPsU3YjtUrzWZU9BgA+CXl6Fh
         roNTZf+fZkQ3svIrXsislUXGV6WSQ2o1YUzFTO9VqormvqzDvWeL/WksQdMevPucDHjp
         xklKCmDxcoWY/RMNvrTMBa6nxJL7uYyFZxJxi00pGRNNlHcOVnbwbsk+LGUytOWc2+6R
         nlYnuTWDNzD89iTrfhUoUvBG6932GkbTA9KCLey3Abih28JUbYFGUxdOg6ZcNijuNUIB
         azHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466481; x=1798071281;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sld//zfkRqSpBGDmHVoTKeS/rFStl9msw3p22iKjI7M=;
        b=bls1kJ3LdF3uWlIFsnmZiFRJFB2MoCACUvoEGZCvrujb+dCl6H7AMa1pWo+3kez3l+
         2vHM/KsCYK7LVafZs17bO9ZaRMriGO8zNh/pIVKnYbx5sKJwA4CWaqHXsSha/lcpydFM
         Lzvlf3c1Gtvu1UiLh7zPA7x2GwgKwVMd4s/z39gGMZCwRygUhRup8nxzs+fw/1is6iUP
         gTch9L75LN6ztX8VCeDLKUveiofpNSDeWpnUSlZ7YqLjptjs6IJXGeMj+NF88z3aRMR7
         aXgjc4SpKJyuyGwLlBMhT6i7SvMdYGtfl0pOcSMzUQoKEWgVHfwEn35gCeIq/+bSygj/
         hyVw==
X-Gm-Message-State: AB4q+uHePUBVXqFm/93kHp8aP02r3BO1md3rQfWhZI/1nC1nhJIkRO0W
	ew5kOTnvD0xtFrTSp6Vi07fG4i60jsZq5hzgVxPUEzowdZvJ/F4DKu8/bZobDG/YPqf2z1UyHF/
	MaklW9q1whAnXtUSKAHInLzwltzYWggT4HUjZ4G0M2A==
X-Gm-Gg: AZFdTZeuOYn9IYlPirDgN9qhmtzD91GDVzQxPBdcw2eW4HA/irVlpqdmdjf7rY1Ucwr
	XKhA+ORJjbT/cUZrOP9iNjoHpWgJubIX6wE9hrRm8T5Ces+mFi1dDodarKl5fDhp/VQ0COIBZvj
	9zu/uyYnauzNu1wG4xKHEYVqCqxtEApGW4QPGs2/jOr/vX2TV+CxZgNb0o93OkRXKgZ+FmqSxJk
	rRV3Z5Jsj8mER/3o12x4uKWh3Wo+8W2mnaPiTe/v8a7d/p+LFzfQ5opK1kMpbxMQ558hSF0aSqI
	PV8GfzUm4l33z211atvJS0JvpKhLRfqrvpDwwhV9XQHaYPholQwN6DEfqFL7XQkN50/uLI2cUYV
	8rkipeG4TEpdvvJEEtAy+4ywP/k4SEq02X1XEkUHymYGXn21Y6ym7hx6zoW0fPJ3KJlmicGtwvL
	ajOOscCW4QIsSUvhM4DAXldaVb25MFrT994nwOO3vU1TTxwcc9ga91kUTwdwIPj9rZLl8mPgZbW
	xukvNhbXE/PNauHwKRG3IZvkF03L4scXRw9gHEbxXpvHuPNXPdbIkN7BTB2tnv2nvfkONKIc+40
	HZAS6tJIPxPuMj2jDnmLHjX6tkixhzbrOkyrjCnLgiCCcU4Q8hSvxD4tL5Sho9NP44+s8vz786o
	DAshhUVu08i4=
X-Received: by 2002:a53:e195:0:b0:66c:e21d:9ab7 with SMTP id
 956f58d0204a3-680b4efc2bfmr570966d50.12.1797466480977; Wed, 16 Dec 2026
 16:14:40 -0800 (PST)
MIME-Version: 1.0
References: <20261216-mfe-rsinit-v1-0-08d9b28d87ae@pengutronix.de>
 <20261216-mfe-rsinit-v1-3-08d9b28d87ae@pengutronix.de> <20261216173148.1907411-1-khem.raj@oss.qualcomm.com>
 <v3626gjkcopgb2fnauokgxnaiuzc4iq7acqna6ok7vh3fmv3z4@bpqxn25mh3cs>
In-Reply-To: <v3626gjkcopgb2fnauokgxnaiuzc4iq7acqna6ok7vh3fmv3z4@bpqxn25mh3cs>
From: Khem Raj <raj.khem@gmail.com>
Date: Wed, 16 Dec 2026 16:14:13 -0800
X-Gm-Features: Aa3M54r7LDbfVvt4voxsmKHkzz0x7KG-UtbdULGjlGarS-QHw8GI1WCSUG40qiE
Message-ID: <CAMKF1soRXakpQiJFZgiVWnUV3B13QrOKAvTEX8Dcs6+N1iWBnQ@mail.gmail.com>
Subject: Re: [PATCH 3/4] cargo-build-std: add dedicate class to support Cargo
 -Z build-std builds
To: Marco Felsch <m.felsch@pengutronix.de>
Cc: openembedded-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000182cb10662c947cc"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 00:14:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134529

--000000000000182cb10662c947cc
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 3:17=E2=80=AFPM Marco Felsch <m.felsch@pengutronix.=
de>
wrote:

> On 26-12-16 09:31, Khem Raj wrote:
> > Hi Marco,
> >
> > I have taken 1/4 and 2/4 into my staging branch, but I am holding this
> > one and 4/4 for now.
> >
> > This is a generic Rust class, and once it is in meta-initramfs other
> > layers will start inheriting it from there. I think it belongs in
> > OE-Core next to cargo_common, so please send it to
> > openembedded-core@lists.openembedded.org and see what the Rust folks
> > there think.
>
> There was a longly discussion on the OE-Core ML. One of the outcome was
> that an actual user must be added too, so no dead code is added, if I
> get this correctly.
>
> This means rsinit should be moved to OE-Core as well, but we (you and me)
> decided
> to keep rsinit in meta-oe for now.
>
> No we have a deadlock, you wanting me to push the .bbclass to OE-Core
> and OE-Core want to have a user for a new introduced .bbclass.


> Can you elaborate how we can solve this deadlock please? :)
>
>
I kind of see the problem. I do question if it should belong to meta-oe
and not meta-initramfs then


> My idea was to have it in meta-oe first and later on switch it to
> OE-Core together with rsinit.
>
> > It also exports RUSTC_BOOTSTRAP=3D1 for every recipe that inherits it,
> > which quietly enables nightly features on the stable toolchain. That
> > should at least be called out in the class documentation.
>
> The whole '-Z build-std' feature requires the nightly feature. Therefore
> I thought it is obvious. I can add a comment in the class to make it
> more obvious, of course.
>
> > Small nit: "dedicate" in the subject should be "dedicated".
>
> :) Thanks!
>
> Regards,
>   Marco
>
>
> >
> > Thanks,
> > -Khem
>

--000000000000182cb10662c947cc
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, Dec 16,=
 2026 at 3:17=E2=80=AFPM Marco Felsch &lt;<a href=3D"mailto:m.felsch@pengut=
ronix.de">m.felsch@pengutronix.de</a>&gt; wrote:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rg=
b(204,204,204);padding-left:1ex">On 26-12-16 09:31, Khem Raj wrote:<br>
&gt; Hi Marco,<br>
&gt; <br>
&gt; I have taken 1/4 and 2/4 into my staging branch, but I am holding this=
<br>
&gt; one and 4/4 for now.<br>
&gt; <br>
&gt; This is a generic Rust class, and once it is in meta-initramfs other<b=
r>
&gt; layers will start inheriting it from there. I think it belongs in<br>
&gt; OE-Core next to cargo_common, so please send it to<br>
&gt; <a href=3D"mailto:openembedded-core@lists.openembedded.org" target=3D"=
_blank">openembedded-core@lists.openembedded.org</a> and see what the Rust =
folks<br>
&gt; there think.<br>
<br>
There was a longly discussion on the OE-Core ML. One of the outcome was<br>
that an actual user must be added too, so no dead code is added, if I<br>
get this correctly.<br>
<br>
This means rsinit should be moved to OE-Core as well, but we (you and me) d=
ecided<br>
to keep rsinit in meta-oe for now.<br>
<br>
No we have a deadlock, you wanting me to push the .bbclass to OE-Core<br>
and OE-Core want to have a user for a new introduced .bbclass.<span style=
=3D"background-color:transparent">=C2=A0</span></blockquote><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid =
rgb(204,204,204);padding-left:1ex">
<br>
Can you elaborate how we can solve this deadlock please? :)<br>
<br></blockquote><div><br></div><div>I kind of see the problem. I do questi=
on if it should belong to meta-oe<br>and not meta-initramfs then</div><div>=
=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0=
.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
My idea was to have it in meta-oe first and later on switch it to<br>
OE-Core together with rsinit.<br>
<br>
&gt; It also exports RUSTC_BOOTSTRAP=3D1 for every recipe that inherits it,=
<br>
&gt; which quietly enables nightly features on the stable toolchain. That<b=
r>
&gt; should at least be called out in the class documentation.<br>
<br>
The whole &#39;-Z build-std&#39; feature requires the nightly feature. Ther=
efore<br>
I thought it is obvious. I can add a comment in the class to make it<br>
more obvious, of course.<br>
<br>
&gt; Small nit: &quot;dedicate&quot; in the subject should be &quot;dedicat=
ed&quot;.<br>
<br>
:) Thanks!<br>
<br>
Regards,<br>
=C2=A0 Marco<br>
<br>
<br>
&gt; <br>
&gt; Thanks,<br>
&gt; -Khem<br>
</blockquote></div></div>

--000000000000182cb10662c947cc--
