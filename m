Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.39473.1796064909898839314
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 10:55:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=KeCcSQMy;
 spf=pass (domain: gmail.com, ip: 74.125.224.54, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67da3d03263so10947180d50.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 10:55:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796064909; cv=none;
        d=google.com; s=arc-20260327;
        b=iyV8nMIFOfIAlr4/0nvabzd6VQ/x9oi3tUFYPVR4p+9ysCDxrE07DPHcOEim0uOU3/
         pcScR2spliZ+o08H6DvK2J7jQCWdnSCrgsVRPYPwa37sUw1YuJ7OKlNqm1vTI4WQSihK
         oWzFhU8X3NdLZ0wwAQRTpz1lIi/9K0hoAK90aen09zeHhDxzKNfoNd3DByHfcNZZ2SRd
         XDIyG8D0y8QcRwhLPAi091MIAZv7LFnwyE1Eginl27j6q0fyhfpeDdfMbuqd/Tk8NGGg
         G4OZtOemzRrFSQdbB1qJiMFD0+y38TNgg1Pi8Uvf2A0+LXLRI0RGNP+5ZnDl1+0HZuOk
         TXuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4Uk0RsqkBB87qTTmWKBzMAFhKqOORSI/wcgfSlwp0q4=;
        fh=iuPgE0vqCia+ULEOAROykHtInCWNdKWkXhHUfxtB2n4=;
        b=p3Pf9Er5/WQYABosVJyrVAF8Lhh937MOByATpyQGV9tQKahnIYsrak5unAEskntCMi
         ksfD4vbrGNJBiePidbBYIONg2bZc3k6esE9uosYC9YETcW6CVBDjI2ytJm8QmHgLNzmQ
         pAnatw1taiJ0m3fYukZ+hOFOaRFhkPxa24On8bdaLgeg7CANz0h6viI4fvE13I8lZFbx
         c/jPenntcct+J3gKnoZc0nbetCIJG/Gpf216IR1rkpwoH39q8xe7PJOSK7S/Ask4rEY3
         sTNr4kbw8x+2LmzkudcgVCm0jlsOCAerzd84cjK4jVa5BXaa8wNgPuI93I6SLcogOp4l
         m7DQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796064909; x=1796669709; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Uk0RsqkBB87qTTmWKBzMAFhKqOORSI/wcgfSlwp0q4=;
        b=KeCcSQMyrKPb678bPZBHb0SDwkqTZXOOg/S59hfDd9KmcW/w00qpCiXk8luRGD6GNB
         z58Tmf+26buV6de11KCjR3BVoZsB8ITdvddeEcKK2OwzQ+BJjzLKg2jIkkrZ7DMJTA+N
         o0wL0yDL9+wmfc9KlUNHfUb+ohwv9ru7QpkLlCdsJtei2jLeK4LwvWpPELzpVXfBifiV
         nnJSBVv8gkfScmeOX9wqd2HkmlRhiQ2TziMptvQrcAr2EGW2ZH82wax19iU5LPxVjUYH
         vWcfqESD4BWJRjOZQvkvF+IhNUqiIcEUWEU9g9Bxt4aMAdUoWTjO2XDVRMz+OjE/7dJ+
         Terg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064909; x=1796669709;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4Uk0RsqkBB87qTTmWKBzMAFhKqOORSI/wcgfSlwp0q4=;
        b=qr0wCd47TXgpYz/YVRyU4syUO2No+z8EGLiq5wANjMsSXINWlfTde8OH5/6DdPYsSw
         LOgnT12zHpTSOkH/mBSyY2Gn7yv3FB/VuzuIXgfauNTjvGK2jNmA+SPv1YdaHllo0M7z
         S109xVPAvA65YOZ0AEZoGu2Owvn/mG0+NqV6mSnCF50eNKBV0RBr8vGI32qoSrI3aYuU
         8uY4B7b0VmkOc9omm1eghxv5enyPBdcnqDZerqCM0MavLGAv1PztWbUQNKv6aoNCL2wr
         03SLBrFs+8BGu7rUJ0H8hRT7QLA0Q8VDH+gT8RVUJ8KjcC11XDWUeH/Lxo4ksrDpNjIb
         bDYA==
X-Gm-Message-State: APuU4Z8MfAxAwYPfNXGDPNM18vnf/PbYovdc4gjtgF2JbsrTMGjYBZPF
	bgv830afDuG9dKMxyQAsp7nMb657feAAJ1R7xYq6K5oBXFCxidivcy2g8QEYI/ftdncP2NRfAfi
	IMWFtOWiM7h5/jBDY0tz/QlQN6CGR4RoLdx8AKoA=
X-Gm-Gg: AZFdTZfGoAfviRb0HhLgudbLhAGu8lzH6ujWFwjb4NFdtL5EE72cWhqqSM1dNNdOIN/
	clA0HJpArOfaXgrSyIPtvfYzx3v32Auo6mpcQZw4CK8HnaB9Px5QjhZQdrD3cNwXiQ4WEabpX8R
	eckooXAX3eVfshqFhKZewSAueumz5hQ/1Fs/QqZT01APwiNtxtbeY0nUs5aCviPZ8fcjT+sOV4w
	twHJ2fqOLd0TdbuE8sk6dTiHPgcj1JoEnfJh9cLC+/WMxER+BGxFgCB0oeWVrKPYHETIBhdo2DF
	UD/ey2CJkZ2ZMOVpRLScFOXh48niyFT/s7mTP+iwpIweO7mwhEV396r3lh1MpC//iTawQMXAtWw
	it9g0gFQqgOZUUHGPlJVfDsqC+8j9VIHntBFG6w5MrjakZzxyB6CkEKLCqanrCoSdYoxQ/zRHs+
	e0CtVY9I9QfkbSDl22K2VkOtASor+JKhMF3qyCEt7h9tL+p2F4dd5ZDZKrv+o85RTHzjH0Gii2i
	eATTwf2wyebs2Uf3Yzp41MFoTyB/YAh+KzJmCpH6wPNCtrF1XpFjxligY9Y8dkXtLm0LNM0OJTh
	/gi35eh1fTsVgR5867hXb2KDmziocLvnZzLxOrgiL/fOQ0A5Q9CR+dtMjVJCHV9t
X-Received: by 2002:a05:690e:1697:b0:67d:a31c:4f8 with SMTP id
 956f58d0204a3-67df44162dcmr11585194d50.58.1796064908931; Mon, 30 Nov 2026
 10:55:08 -0800 (PST)
MIME-Version: 1.0
References: <20261130171625.722642-1-tim.orling@konsulko.com>
In-Reply-To: <20261130171625.722642-1-tim.orling@konsulko.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Mon, 30 Nov 2026 10:54:42 -0800
X-Gm-Features: Aa3M54omNk35Ljt7oIOWBPaRVpEq8_8SMGPlMLNdxQ_3zibhrrCTNYvmyTafZS4
Message-ID: <CAMKF1spdJoFOkyj4-jDq8McgtiB1RfW-qEmZNQEKXKmjOwfcvQ@mail.gmail.com>
Subject: Re: [oe] [meta-perl][PATCH 00/10] meta-perl: add RDEPENDS no longer
 pulled in by perl-module packages
To: tim.orling@konsulko.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000e3fa23066182f2fd"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:55:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133589

--000000000000e3fa23066182f2fd
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 9:16=E2=80=AFAM Tim Orling via openembedded-devel
<tim.orling=3Dkonsulko.com@lists.openembedded.org> wrote:

> From: Tim Orling <tim.orling@konsulko.com>
>
> Several meta-perl recipes use base.pm or DynaLoader.pm without listing
> perl-module-base or perl-module-dynaloader in RDEPENDS. They only came
> in indirectly through perl-module RDEPENDS in oe-core's
> perl-rdepends.txt, which "perl: generate perl-rdepends.txt with perl.req"
> regenerates without them. Add them where they are used, so these
> packages and their ptests keep working.
>
> The gaps were found with the perl-rdeps QA check from the same oe-core
> series, plus a scan for packages whose dependencies lose base or
> DynaLoader. These patches work with or without that series, so they can
> be merged first. The last patch only replaces tabs with spaces in
> libdbd-sqlite-perl.
>
> Tested on qemux86-64 with the oe-core series: the libcrypt-openssl-rsa,
> libdbd-sqlite, libnet-ssleay, libauthen-sasl, libnet-ldap,
> libterm-readkey, libtest-deep, liburi, libdigest-hmac and libxml-libxml
> ptests run. The only failures are libnet-ssleay-perl's network test
> t/handle/external/10_destroy and libxml-libxml-perl's t/12html
> (ISO-8859-2 conversion); neither is related to these changes.
>
> AI-Generated: Uses Claude Code (Claude Opus 5.5)
>
> Tim Orling (10):
>   libcrypt-openssl-rsa-perl: add perl-module-base to ptest RDEPENDS
>   libdbd-sqlite-perl: add perl-module-base to RDEPENDS
>   libnet-ssleay-perl: add perl-module-base to ptest RDEPENDS
>   libnet-ldap-perl: add perl-module-base to RDEPENDS
>   libdigest-sha1-perl: move perl-module-dynaloader to RDEPENDS
>   libterm-readkey-perl: add perl-module-dynaloader to RDEPENDS
>   libtest-deep-perl: add perl-module-base to RDEPENDS
>   liburi-perl: add perl-module-base to RDEPENDS
>   libxml-libxml-perl: add perl-module-base to RDEPENDS
>   libdbd-sqlite-perl: indent with spaces
>

Is this list all we need ? I can see libcrypt-openssl-bignum-perl
using  base or DynaLoader


>
>  .../libcrypt-openssl-rsa-perl_0.41.bb         |  1 +
>  .../libdb/libdbd-sqlite-perl_1.78.bb          | 26 ++++++++++---------
>  .../libdigest/libdigest-sha1-perl_2.13.bb     |  3 ++-
>  .../libnet/libnet-ldap-perl_0.68.bb           |  1 +
>  .../libnet/libnet-ssleay-perl_1.96.bb         |  1 +
>  .../libterm/libterm-readkey-perl_2.38.bb      |  2 ++
>  .../libtest/libtest-deep-perl_1.205.bb        |  1 +
>  .../recipes-perl/liburi/liburi-perl_5.40.bb   |  1 +
>  .../libxml/libxml-libxml-perl_2.0213.bb       |  1 +
>  9 files changed, 24 insertions(+), 13 deletions(-)
>
> --
> 2.47.3
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#133575):
> https://lists.openembedded.org/g/openembedded-devel/message/133575
> Mute This Topic: https://lists.openembedded.org/mt/122519379/1997914
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [
> raj.khem@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--000000000000e3fa23066182f2fd
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Nov 30,=
 2026 at 9:16=E2=80=AFAM Tim Orling via openembedded-devel &lt;tim.orling=
=3D<a href=3D"mailto:konsulko.com@lists.openembedded.org">konsulko.com@list=
s.openembedded.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote=
" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);=
padding-left:1ex">From: Tim Orling &lt;<a href=3D"mailto:tim.orling@konsulk=
o.com" target=3D"_blank">tim.orling@konsulko.com</a>&gt;<br>
<br>
Several meta-perl recipes use <a href=3D"http://base.pm" rel=3D"noreferrer"=
 target=3D"_blank">base.pm</a> or DynaLoader.pm without listing<br>
perl-module-base or perl-module-dynaloader in RDEPENDS. They only came<br>
in indirectly through perl-module RDEPENDS in oe-core&#39;s<br>
perl-rdepends.txt, which &quot;perl: generate perl-rdepends.txt with perl.r=
eq&quot;<br>
regenerates without them. Add them where they are used, so these<br>
packages and their ptests keep working.<br>
<br>
The gaps were found with the perl-rdeps QA check from the same oe-core<br>
series, plus a scan for packages whose dependencies lose base or<br>
DynaLoader. These patches work with or without that series, so they can<br>
be merged first. The last patch only replaces tabs with spaces in<br>
libdbd-sqlite-perl.<br>
<br>
Tested on qemux86-64 with the oe-core series: the libcrypt-openssl-rsa,<br>
libdbd-sqlite, libnet-ssleay, libauthen-sasl, libnet-ldap,<br>
libterm-readkey, libtest-deep, liburi, libdigest-hmac and libxml-libxml<br>
ptests run. The only failures are libnet-ssleay-perl&#39;s network test<br>
t/handle/external/10_destroy and libxml-libxml-perl&#39;s t/12html<br>
(ISO-8859-2 conversion); neither is related to these changes.<br>
<br>
AI-Generated: Uses Claude Code (Claude Opus 5.5)<br>
<br>
Tim Orling (10):<br>
=C2=A0 libcrypt-openssl-rsa-perl: add perl-module-base to ptest RDEPENDS<br=
>
=C2=A0 libdbd-sqlite-perl: add perl-module-base to RDEPENDS<br>
=C2=A0 libnet-ssleay-perl: add perl-module-base to ptest RDEPENDS<br>
=C2=A0 libnet-ldap-perl: add perl-module-base to RDEPENDS<br>
=C2=A0 libdigest-sha1-perl: move perl-module-dynaloader to RDEPENDS<br>
=C2=A0 libterm-readkey-perl: add perl-module-dynaloader to RDEPENDS<br>
=C2=A0 libtest-deep-perl: add perl-module-base to RDEPENDS<br>
=C2=A0 liburi-perl: add perl-module-base to RDEPENDS<br>
=C2=A0 libxml-libxml-perl: add perl-module-base to RDEPENDS<br>
=C2=A0 libdbd-sqlite-perl: indent with spaces<br></blockquote><div><br></di=
v><div>Is this list all we need ? I can see=C2=A0libcrypt-openssl-bignum-pe=
rl=C2=A0</div><div>using=C2=A0=C2=A0base or DynaLoader=C2=A0</div><div>=C2=
=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8e=
x;border-left:1px solid rgb(204,204,204);padding-left:1ex">
<br>
=C2=A0.../<a href=3D"http://libcrypt-openssl-rsa-perl_0.41.bb" rel=3D"noref=
errer" target=3D"_blank">libcrypt-openssl-rsa-perl_0.41.bb</a>=C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A0.../libdb/<a href=3D"http://libdbd-sqlite-perl_1.78.bb" rel=3D"norefe=
rrer" target=3D"_blank">libdbd-sqlite-perl_1.78.bb</a>=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 | 26 ++++++++++---------<br>
=C2=A0.../libdigest/<a href=3D"http://libdigest-sha1-perl_2.13.bb" rel=3D"n=
oreferrer" target=3D"_blank">libdigest-sha1-perl_2.13.bb</a>=C2=A0 =C2=A0 =
=C2=A0|=C2=A0 3 ++-<br>
=C2=A0.../libnet/<a href=3D"http://libnet-ldap-perl_0.68.bb" rel=3D"norefer=
rer" target=3D"_blank">libnet-ldap-perl_0.68.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A0.../libnet/<a href=3D"http://libnet-ssleay-perl_1.96.bb" rel=3D"noref=
errer" target=3D"_blank">libnet-ssleay-perl_1.96.bb</a>=C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A0.../libterm/<a href=3D"http://libterm-readkey-perl_2.38.bb" rel=3D"no=
referrer" target=3D"_blank">libterm-readkey-perl_2.38.bb</a>=C2=A0 =C2=A0 =
=C2=A0 |=C2=A0 2 ++<br>
=C2=A0.../libtest/<a href=3D"http://libtest-deep-perl_1.205.bb" rel=3D"nore=
ferrer" target=3D"_blank">libtest-deep-perl_1.205.bb</a>=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 |=C2=A0 1 +<br>
=C2=A0.../recipes-perl/liburi/<a href=3D"http://liburi-perl_5.40.bb" rel=3D=
"noreferrer" target=3D"_blank">liburi-perl_5.40.bb</a>=C2=A0 =C2=A0|=C2=A0 =
1 +<br>
=C2=A0.../libxml/<a href=3D"http://libxml-libxml-perl_2.0213.bb" rel=3D"nor=
eferrer" target=3D"_blank">libxml-libxml-perl_2.0213.bb</a>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A09 files changed, 24 insertions(+), 13 deletions(-)<br>
<br>
-- <br>
2.47.3<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#133575): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-devel/message/133575" rel=3D"noreferrer" target=3D"_blank">https=
://lists.openembedded.org/g/openembedded-devel/message/133575</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122519379/199=
7914" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122519379/1997914</a><br>
Group Owner: <a href=3D"mailto:openembedded-devel%2Bowner@lists.openembedde=
d.org" target=3D"_blank">openembedded-devel+owner@lists.openembedded.org</a=
><br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-devel=
/unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org=
/g/openembedded-devel/unsub</a> [<a href=3D"mailto:raj.khem@gmail.com" targ=
et=3D"_blank">raj.khem@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div></div>

--000000000000e3fa23066182f2fd--
