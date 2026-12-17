Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16801.1797499390768510394
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 01:23:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=j9CA93vu;
 spf=pass (domain: gmail.com, ip: 74.125.224.47, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-68093fbb824so406977d50.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 01:23:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797499390; cv=none;
        d=google.com; s=arc-20260327;
        b=VAKZtbg1besWkSVGVbpmV70P6NJUIyQJbwixE2OpgIVlHgnu38+XzJ+2mD1AHK74R2
         alkNyLGYt8alIzgbG9RPtGiOg6HMacLGrWgvcgmcplh+BeM5+40Xc7yrkzQ9ncgYGJaR
         2kyzuO65dvskRmPRE7hMdP1mMC99Ot7icFr9qUwMFi2bVAPeSwyvfkfzDVEDvR2o9Lu1
         t3nXD1lu8x6tIV6AGgaWi3ysjzgv3QWI45Me33z9+6yN5hdNelh5QaeumezBXdwzei5H
         IWlatUnLAJAY0SRnlwwIj1d64N2kgO/2x6FqRJZRR0lnd879iyU5I8k7rP9kIN2uZOzp
         r8bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5urfjTKqRFw4qZI2t9SSSJpuvL1i1akebN95uToyipw=;
        fh=iiJSQ6kDI+Rlh2N+ANb86fEeStntTiMDbw/QmGkY6SE=;
        b=igIfxKzcbDSMpZMWJZnnM9jMnleQsIaEsugdru6FbEpo7lu6kP7NblVineG9O7mnZF
         vnAi6moMAZcflQkigqAK8tID0nfXUhKUiF5reP3pe4jYDpihaAGUi2HGs6+3HRpccx0n
         bhtangAs7yvjtUc8WHSGp/aROUWKrm8AItrgTL1rheIuOUYOYFek9obSlqVj/SIbqInQ
         ugmE9EZJDctuwqN5RIbeqQWIpcTe+rh1KJZv7ONu0snFcTVyZWZg5rDRnqSbDN82GedV
         mVVyFIJ4EokDqeMZspprbl4Fa1KpUxOFN13EuXchYl4eWdAjfjxhehruPiQdMHqLc1Ox
         j4Fw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499390; x=1798104190; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5urfjTKqRFw4qZI2t9SSSJpuvL1i1akebN95uToyipw=;
        b=j9CA93vuiq1moinJ125GxufLLxKTTjbUGopcSwWeI8wNREArGxlCS6akKh4NTeWL52
         WW4CW1j5OEoLlAXIdQ4tEpnhsIfpSWQXORdzC4/Aww+fFPzQrI5WwRqqnZKvJrOv44uo
         GX8s4bkAX0iU8LvO7lNKGKpWskW6BNDTYRtE5td1ksrj22NGX4atmATfbMuH0+/2jGKY
         nyauEuacwQ5NcLqZLztdyU2bnA73MCKimPQRJk17bvUgCLYeALg3+ocM9r+aEeSn2/Qw
         f5TSPrpVhfaQYaAy7eHNKAH53W8BnWYKcLlEsGVVpsZK3h1KgitQRRNYfRDFjfuDcIdH
         0A3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499390; x=1798104190;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5urfjTKqRFw4qZI2t9SSSJpuvL1i1akebN95uToyipw=;
        b=rJXTRTFd5jhiO/WiPS/CAppnA4LzMkhYj3EVNNIz03trmcUrreMmbL/At4EmT9VBfL
         wgOSMKqczQ/dYgLBe2ahG8t6zBOiIsqxDV8gBRbTybhMCxZxDBwg7opCRRnpqIE19PB/
         Vfrr77PPpcbhc0Zr6jM5Xvk0z22Ard1Ho56TjJrcfdqY3ZxY8iIfDVng95ZIMoQebAHh
         GALq2MNj3d7vOC8/3JiGYNmOGSWuzn3OjsdUg9cQCiioO0k6/CCOVCn+8sBesRBpOrF6
         NCLcoCh8mSo65+Xqo8ruzBvmP156fCJCXrbNck9fpvuvGzzJL8l9ocAobyUdAsBWq9P9
         Cp8w==
X-Gm-Message-State: AB4q+uEvRaqRmUwvabbJU5Alb11SNOXYsPNvFjo6bsNRvK5p+8k2yMOu
	is5uMF9NphcnnaFyYwC4y0QyEaRhCMEKUSEpIYBy5XpJkLIWR9XYp7YDfo51VCV8caDXa5uBqVA
	5Ac1j3PhOCsKqg6iE6uEg0wQoe8TDyk3FmA==
X-Gm-Gg: AZFdTZfbgSjGlLYPrZWF1XCjg0oo5hBrxouHRdLWc4+4Cu2TYXGCGe46jeoH3CK2Qqf
	vof55sggy99zKXF75hDoE4CGFPm4xxhkKy/eIRCGXeDH+ejROnjAaPlJrweZyebysezyFW3b9bg
	m6BKrBd86aHeZacwjsx7rxN/HnCq+QLUsSSk4G3DoqXrXlASmSVRV5Qa2xZVxz8xQxY4FpoO5z3
	KwjewLwMIMWR3UNzNX/978HKOc3eve/lL6Brh7gerWRyoB31EBW/2QNGY/N+9+xEMeb7+dd7H1Q
	ZUlgv801dt9eDl9UrcE2eJmzPlL2xeybLk0ejzr9FYU9FLwvaerWtbz7OKpG7u3FVwltLW9FfvZ
	8vCnWflhxUefZ6X+oq1IMRj1OJcNGAj5y3FZMspih9txj8vv7bArBy99gGTquWHY3tmWqeLDpLE
	4E0Mm//dKktontU/2aP5+9lVY/o/xvKzTIIgEyx6jqJBT7MRCMk+0TwsDzZEKCqbsFUaJ+xNhG0
	IL9Nnvucwgy4GF6gO7wyk5RkSjpXmln1ugG3OMHm8u+XWFrT6gpjLdo6wqdJ8O6TpYNADkeoCgp
	268+Gd8GDGA0T2r2tPtF/4YzB514Ri5YjDUBzNSqbLDxEfxqomnvpLLwRtSpFR5SJypPt9+OIZg
	aRUNT2TlrUM/SC83nHTbb7zzInTgi5eZdAF0gVrifpisX8VZL3KzsVqSv8OTL9hI=
X-Received: by 2002:a05:690e:4105:b0:680:93fb:b1b3 with SMTP id
 956f58d0204a3-680bd5ea7d0mr355542d50.84.1797499389767; Thu, 17 Dec 2026
 01:23:09 -0800 (PST)
MIME-Version: 1.0
References: <20261216-mfe-rsinit-v1-0-08d9b28d87ae@pengutronix.de>
 <20261216-mfe-rsinit-v1-3-08d9b28d87ae@pengutronix.de> <20261216173148.1907411-1-khem.raj@oss.qualcomm.com>
 <v3626gjkcopgb2fnauokgxnaiuzc4iq7acqna6ok7vh3fmv3z4@bpqxn25mh3cs>
 <CAMKF1soRXakpQiJFZgiVWnUV3B13QrOKAvTEX8Dcs6+N1iWBnQ@mail.gmail.com> <4jtkrx5afyxfn6fod5ddnjxgorshtepwjuleimglubcmtushhg@mtrxf3ghhwbp>
In-Reply-To: <4jtkrx5afyxfn6fod5ddnjxgorshtepwjuleimglubcmtushhg@mtrxf3ghhwbp>
From: Khem Raj <raj.khem@gmail.com>
Date: Thu, 17 Dec 2026 01:22:43 -0800
X-Gm-Features: Aa3M54rI4dUoYnVLivY46dw8clpX-IH9_H1VFe2pJXOdeeA9wh6EQQHoFpHBewY
Message-ID: <CAMKF1spD2-ub=PxgE+gZ_ka_t5Mhs5zwNkeiqaB_43KUw+9t3w@mail.gmail.com>
Subject: Re: [PATCH 3/4] cargo-build-std: add dedicate class to support Cargo
 -Z build-std builds
To: Marco Felsch <m.felsch@pengutronix.de>
Cc: openembedded-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000009c77240662d0f0b5"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 09:23:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134535

--0000000000009c77240662d0f0b5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:17=E2=80=AFAM Marco Felsch <m.felsch@pengutronix.=
de>
wrote:

> On 26-12-16 16:14, Khem Raj wrote:
> > On Wed, Dec 16, 2026 at 3:17=E2=80=AFPM Marco Felsch <m.felsch@pengutro=
nix.de>
> > wrote:
> >
> > > On 26-12-16 09:31, Khem Raj wrote:
> > > > Hi Marco,
> > > >
> > > > I have taken 1/4 and 2/4 into my staging branch, but I am holding
> this
> > > > one and 4/4 for now.
> > > >
> > > > This is a generic Rust class, and once it is in meta-initramfs othe=
r
> > > > layers will start inheriting it from there. I think it belongs in
> > > > OE-Core next to cargo_common, so please send it to
> > > > openembedded-core@lists.openembedded.org and see what the Rust folk=
s
> > > > there think.
> > >
> > > There was a longly discussion on the OE-Core ML. One of the outcome w=
as
> > > that an actual user must be added too, so no dead code is added, if I
> > > get this correctly.
> > >
> > > This means rsinit should be moved to OE-Core as well, but we (you and
> me)
> > > decided
> > > to keep rsinit in meta-oe for now.
> > >
> > > No we have a deadlock, you wanting me to push the .bbclass to OE-Core
> > > and OE-Core want to have a user for a new introduced .bbclass.
> >
> >
> > > Can you elaborate how we can solve this deadlock please? :)
> > >
> > >
> > I kind of see the problem. I do question if it should belong to meta-oe
> > and not meta-initramfs then
>
> I can move the class of course. I could also squash the .bbclass into
> the recipe and don't provide a .bbclass in the first place.
>
> The reason behind the .bbclass was that others may find this feature
> useful too, but we could keep it local for now and split it later into a
> .bbclass once it's moved to OE-Core.
>

a bbclass is warranted if there are more than 1 recipes needing the
common code generally, so I am ok to merge it into recipe as well


>
> Both ways are fine for me.
>
> Regards,
>   Marco
>

--0000000000009c77240662d0f0b5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Dec 17,=
 2026 at 1:17=E2=80=AFAM Marco Felsch &lt;<a href=3D"mailto:m.felsch@pengut=
ronix.de">m.felsch@pengutronix.de</a>&gt; wrote:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rg=
b(204,204,204);padding-left:1ex">On 26-12-16 16:14, Khem Raj wrote:<br>
&gt; On Wed, Dec 16, 2026 at 3:17=E2=80=AFPM Marco Felsch &lt;<a href=3D"ma=
ilto:m.felsch@pengutronix.de" target=3D"_blank">m.felsch@pengutronix.de</a>=
&gt;<br>
&gt; wrote:<br>
&gt; <br>
&gt; &gt; On 26-12-16 09:31, Khem Raj wrote:<br>
&gt; &gt; &gt; Hi Marco,<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; I have taken 1/4 and 2/4 into my staging branch, but I am ho=
lding this<br>
&gt; &gt; &gt; one and 4/4 for now.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; This is a generic Rust class, and once it is in meta-initram=
fs other<br>
&gt; &gt; &gt; layers will start inheriting it from there. I think it belon=
gs in<br>
&gt; &gt; &gt; OE-Core next to cargo_common, so please send it to<br>
&gt; &gt; &gt; <a href=3D"mailto:openembedded-core@lists.openembedded.org" =
target=3D"_blank">openembedded-core@lists.openembedded.org</a> and see what=
 the Rust folks<br>
&gt; &gt; &gt; there think.<br>
&gt; &gt;<br>
&gt; &gt; There was a longly discussion on the OE-Core ML. One of the outco=
me was<br>
&gt; &gt; that an actual user must be added too, so no dead code is added, =
if I<br>
&gt; &gt; get this correctly.<br>
&gt; &gt;<br>
&gt; &gt; This means rsinit should be moved to OE-Core as well, but we (you=
 and me)<br>
&gt; &gt; decided<br>
&gt; &gt; to keep rsinit in meta-oe for now.<br>
&gt; &gt;<br>
&gt; &gt; No we have a deadlock, you wanting me to push the .bbclass to OE-=
Core<br>
&gt; &gt; and OE-Core want to have a user for a new introduced .bbclass.<br=
>
&gt; <br>
&gt; <br>
&gt; &gt; Can you elaborate how we can solve this deadlock please? :)<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; I kind of see the problem. I do question if it should belong to meta-o=
e<br>
&gt; and not meta-initramfs then<br>
<br>
I can move the class of course. I could also squash the .bbclass into<br>
the recipe and don&#39;t provide a .bbclass in the first place.<br>
<br>
The reason behind the .bbclass was that others may find this feature<br>
useful too, but we could keep it local for now and split it later into a<br=
>
.bbclass once it&#39;s moved to OE-Core.<br></blockquote><div><br></div><di=
v>a bbclass is warranted if there are more than 1 recipes needing the</div>=
<div>common code generally, so I am ok to merge it into recipe as well</div=
><div><span style=3D"background-color:transparent">=C2=A0</span></div><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:=
1px solid rgb(204,204,204);padding-left:1ex">
<br>
Both ways are fine for me.<br>
<br>
Regards,<br>
=C2=A0 Marco<br>
</blockquote></div></div>

--0000000000009c77240662d0f0b5--
