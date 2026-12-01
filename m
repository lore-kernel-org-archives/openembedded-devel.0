Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1509.1796086769803297925
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 16:59:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=AfRsEx87;
 spf=pass (domain: konsulko.com, ip: 209.85.128.178, mailfrom: tim.orling@konsulko.com)
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4efdc8c20so66409817b3.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:59:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796086769; cv=none;
        d=google.com; s=arc-20260327;
        b=rWceb7fJAjJlwgF8Dz74am/eM0a43/Ybmq0x+UmUM5XgfjjVqwNEOLJA2/Psw7i6pU
         Y+iCSLOD0KSIarY7BDgzivLKmJFc5yus7DSLIrMmbuDlIBGznZjOCqL8ISAWyzWBQypW
         uOmDiicmWlv5UZnKvZdCVLJ2i6GL9v60W5GtehBwDxvbDClTc6iDzuKZgjEKnQTk0JUD
         EgU9iBTGxn5zCGruGR0gjx8LcK7Va4tPiLk97H123ZQ+XYKzjqw77fiI7g0AEayaKTC8
         k/uXCqCorbsN4Wli5P5cnA8zPaIswEuvwOngJyAd0xc/ffVLFKA75xEBqYEACyP60Pws
         psKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=B7BICuSj3X0IIap6sPcFTdLQPR3Jo5sCs+OV/UCIzPQ=;
        fh=kqtH9RvdTS8z4R7bH+N1q4tJTvX5kZFkdgAseXKYH84=;
        b=hgmfDVnrqiTHbx7ye33B4u9Dcrf74OOyGzH1044RbQ7ozPWjXhubqyV7eYNdt22OMt
         YT4p5aIiWO8M6KXfQUjdQm/Tb3V8w+fcm3Bf4shJBji5iu/GxOXymbPpu3oc0whMuN+l
         qGLpgDvlXGEJtkBzOTXiorvi1dTJ9cMeaT/XZgNbeQuclmnghOVFaBnRLl//YFYrlMh/
         n3Ue0AIyyKdfDsb0z68haTJX5WWAkuKXLBTRn4B9ymJKh1rwXfCpxYCnaAEfFuESlfkh
         dMdVhp54RCotUM72FMLD9poTWXaBrmdyPoZJQmwJU/rXqn66610OomZ4RuHIflXGJxLr
         lUsA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796086769; x=1796691569; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B7BICuSj3X0IIap6sPcFTdLQPR3Jo5sCs+OV/UCIzPQ=;
        b=AfRsEx87bQNVCM6QvCExOPUIbkYdi8kAM2bHxc2zS/MElhgbpaX5xpY6m4CmzSmPc5
         8VU3/Rq8iSrEYA+HFoahdB6Ojw63OOkP7Hf1vajjaOvZsdFWGPA+PjSlcqI/HZtkQgUc
         boZxap+zHmkuIudtgLQPjXBfdriN5fN0w6ivU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796086769; x=1796691569;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=B7BICuSj3X0IIap6sPcFTdLQPR3Jo5sCs+OV/UCIzPQ=;
        b=NPdmZMFgi2WO40Rz2FVst0iVUg6cCmEZqu/LSDRDmVlEgMoMF8P56JS7zwmKkgudzO
         X+rhhhRwgpwAqQlbh15yV6bqYAq75Go5CpqHLv2gEGhgdBSdPtspqgN5ufFTh5ibCkwL
         vaHx58zbwg8M5HkL6dkwuOIovO2paeTv/N7uZvfdC/0wJpCzH3idnZZxRKfZwUy7eE+u
         fOqy4+BXSfeRiNFNqOTIDya1fiY23MQvRzBNRKH+mEG7m93x4k/1JKWOeC1b0HDJBDZu
         gKDSXQsXYx/j6UyEXfMBB1m1weOZ8jERMj5oxp8nwKiwIwsHfphE+TQqz6T2a2Tz3j5Z
         +YsA==
X-Gm-Message-State: APuU4Z+60IjCJIbaaXvouL16R+5C22ajS5eJ0aRSKKPdZQM+/Iw9SIhP
	3307HFG8P7mIQq9CTBp1pkoY5/cJxNdJrx31DvRCzHzO0aJTOG9C8FEigixMdd1kFDxuXRljVRd
	4SiiitO7fkGMOx6VqJHEQjUBEeSPTzgPNDYhu3c0Mog==
X-Gm-Gg: AZFdTZfzFEoZCPqGVpaBCKA9uFyP3DHVNPk0YZpsFzwZe2545m5MZwoAKfaT7R/owNC
	f4fP9/LP+yIXxW2SXQPIJVHdS8cL78RoU0G83atgNYIIVPSMOURhgWpl1EYRZ5W6qSxe90lRizu
	B2vjraOIEp0Q/O7I93loYBrhIy7i9M7gIJqUgpOGUGJDjbgqUse04pimx02/XrayDOSYQxnmjDS
	gnl3VJpBOuSGsNUWCwwazDVZEM4kYYxdoDf66bkhztzP+vT+5T2nImiXx7da0HNEwvN/PBrr/LG
	TQ+DRzDPD3aY2xx+QPAUmi3tCXHQg8TT74XAr+3eqKfemElWGCuScPKMZu/Y1FTQbij9tjpOC/u
	sNFe3tMh0xync8fusbpRenvdT3a2M9t1NytUlNKOHBXrff8T3HXBL/0/QEjKdA+e3XqP3wQRagS
	YuH7EKhRdb14AAJLnc8Q==
X-Received: by 2002:a05:690c:3386:b0:8ac:6e11:3dde with SMTP id
 00721157ae682-8b520506cabmr152798517b3.60.1796086768658; Mon, 30 Nov 2026
 16:59:28 -0800 (PST)
MIME-Version: 1.0
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <CAMKF1spdJoFOkyj4-jDq8McgtiB1RfW-qEmZNQEKXKmjOwfcvQ@mail.gmail.com> <CAOyo-85GtwerUZG6_jP7MQLhqp6EFA-54cYMo+1uU0pBw1YrNw@mail.gmail.com>
In-Reply-To: <CAOyo-85GtwerUZG6_jP7MQLhqp6EFA-54cYMo+1uU0pBw1YrNw@mail.gmail.com>
From: Tim Orling <tim.orling@konsulko.com>
Date: Mon, 30 Nov 2026 16:59:17 -0800
X-Gm-Features: Aa3M54obIeQQFC8LrGS37bt8qQgavzBSN0q_b_IsKYInjUH_BcsTG5H_qaxS3cA
Message-ID: <CAOyo-86JeRed-p706TemFC+NrVgpW_pabRQciF9Duq4T8XGBmA@mail.gmail.com>
Subject: Re: [oe] [meta-perl][PATCH 00/10] meta-perl: add RDEPENDS no longer
 pulled in by perl-module packages
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000d4fd6206618809eb"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 00:59:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133616

--000000000000d4fd6206618809eb
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 12:22=E2=80=AFPM Tim Orling <tim.orling@konsulko.co=
m> wrote:

>
>
> On Mon, Nov 30, 2026 at 10:55=E2=80=AFAM Khem Raj <raj.khem@gmail.com> wr=
ote:
>
>>
>>
>> On Mon, Nov 30, 2026 at 9:16=E2=80=AFAM Tim Orling via openembedded-deve=
l
>> <tim.orling=3Dkonsulko.com@lists.openembedded.org> wrote:
>>
>>> From: Tim Orling <tim.orling@konsulko.com>
>>>
>>> Several meta-perl recipes use base.pm or DynaLoader.pm without listing
>>> perl-module-base or perl-module-dynaloader in RDEPENDS. They only came
>>> in indirectly through perl-module RDEPENDS in oe-core's
>>> perl-rdepends.txt, which "perl: generate perl-rdepends.txt with perl.re=
q"
>>> regenerates without them. Add them where they are used, so these
>>> packages and their ptests keep working.
>>>
>>> The gaps were found with the perl-rdeps QA check from the same oe-core
>>> series, plus a scan for packages whose dependencies lose base or
>>> DynaLoader. These patches work with or without that series, so they can
>>> be merged first. The last patch only replaces tabs with spaces in
>>> libdbd-sqlite-perl.
>>>
>>> Tested on qemux86-64 with the oe-core series: the libcrypt-openssl-rsa,
>>> libdbd-sqlite, libnet-ssleay, libauthen-sasl, libnet-ldap,
>>> libterm-readkey, libtest-deep, liburi, libdigest-hmac and libxml-libxml
>>> ptests run. The only failures are libnet-ssleay-perl's network test
>>> t/handle/external/10_destroy and libxml-libxml-perl's t/12html
>>> (ISO-8859-2 conversion); neither is related to these changes.
>>>
>>> AI-Generated: Uses Claude Code (Claude Opus 5.5)
>>>
>>> Tim Orling (10):
>>>   libcrypt-openssl-rsa-perl: add perl-module-base to ptest RDEPENDS
>>>   libdbd-sqlite-perl: add perl-module-base to RDEPENDS
>>>   libnet-ssleay-perl: add perl-module-base to ptest RDEPENDS
>>>   libnet-ldap-perl: add perl-module-base to RDEPENDS
>>>   libdigest-sha1-perl: move perl-module-dynaloader to RDEPENDS
>>>   libterm-readkey-perl: add perl-module-dynaloader to RDEPENDS
>>>   libtest-deep-perl: add perl-module-base to RDEPENDS
>>>   liburi-perl: add perl-module-base to RDEPENDS
>>>   libxml-libxml-perl: add perl-module-base to RDEPENDS
>>>   libdbd-sqlite-perl: indent with spaces
>>>
>>
>> Is this list all we need ? I can see libcrypt-openssl-bignum-perl
>> using  base or DynaLoader
>>
>
> Thank you for catching that. No, we need more. I missed some
> recommendations from a perl-rdeps run somehow.
>
> I'll send a v2 of the whole series (about 12 new patches).
>
>
The v2 scope has grown, so I will attempt to break up the new changes
into logical series.

There were a lot of missing dependencies in the Perl recipes, and we knew
that. That was the whole point of why YOCTO #13376 was filed in the
first place and why I am doing this current work. It just so happens that
genAI has made this possible without a huge amount of effort to track down
"all" the issues. I can virtually guarantee that I have missed something...
baby steps.


>
>>
>>>
>>>  .../libcrypt-openssl-rsa-perl_0.41.bb         |  1 +
>>>  .../libdb/libdbd-sqlite-perl_1.78.bb          | 26 ++++++++++---------
>>>  .../libdigest/libdigest-sha1-perl_2.13.bb     |  3 ++-
>>>  .../libnet/libnet-ldap-perl_0.68.bb           |  1 +
>>>  .../libnet/libnet-ssleay-perl_1.96.bb         |  1 +
>>>  .../libterm/libterm-readkey-perl_2.38.bb      |  2 ++
>>>  .../libtest/libtest-deep-perl_1.205.bb        |  1 +
>>>  .../recipes-perl/liburi/liburi-perl_5.40.bb   |  1 +
>>>  .../libxml/libxml-libxml-perl_2.0213.bb       |  1 +
>>>  9 files changed, 24 insertions(+), 13 deletions(-)
>>>
>>> --
>>> 2.47.3
>>>
>>>
>>> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>>> Links: You receive all messages sent to this group.
>>> View/Reply Online (#133575):
>>> https://lists.openembedded.org/g/openembedded-devel/message/133575
>>> Mute This Topic: https://lists.openembedded.org/mt/122519379/1997914
>>> Group Owner: openembedded-devel+owner@lists.openembedded.org
>>> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub =
[
>>> raj.khem@gmail.com]
>>> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>>>
>>>

--000000000000d4fd6206618809eb
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Nov 30,=
 2026 at 12:22=E2=80=AFPM Tim Orling &lt;<a href=3D"mailto:tim.orling@konsu=
lko.com">tim.orling@konsulko.com</a>&gt; wrote:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rg=
b(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr"><br></di=
v><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On M=
on, Nov 30, 2026 at 10:55=E2=80=AFAM Khem Raj &lt;<a href=3D"mailto:raj.khe=
m@gmail.com" target=3D"_blank">raj.khem@gmail.com</a>&gt; wrote:<br></div><=
blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-l=
eft:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div dir=
=3D"ltr"><br></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D=
"gmail_attr">On Mon, Nov 30, 2026 at 9:16=E2=80=AFAM Tim Orling via openemb=
edded-devel &lt;tim.orling=3D<a href=3D"mailto:konsulko.com@lists.openembed=
ded.org" target=3D"_blank">konsulko.com@lists.openembedded.org</a>&gt; wrot=
e:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0=
.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">From: Tim Orl=
ing &lt;<a href=3D"mailto:tim.orling@konsulko.com" target=3D"_blank">tim.or=
ling@konsulko.com</a>&gt;<br>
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
rl=C2=A0</div><div>using=C2=A0=C2=A0base or DynaLoader=C2=A0</div></div></d=
iv></blockquote><div><br></div><div>Thank you for catching that. No, we nee=
d more. I missed some</div><div>recommendations from a perl-rdeps run someh=
ow.</div><div><br></div><div>I&#39;ll send a v2 of the whole series (about =
12 new patches).</div><div>=C2=A0</div></div></div></blockquote><div>The v2=
 scope has grown, so I will attempt to break up the new=C2=A0<span style=3D=
"background-color:transparent">changes</span></div><div><span style=3D"back=
ground-color:transparent">into logical series.</span></div><div><br></div><=
div>There were a lot of missing dependencies in the Perl recipes, and we kn=
ew</div><div>that. That was the whole point of why YOCTO #13376 was filed i=
n the</div><div>first place and why I am doing this current work. It just s=
o happens that</div><div>genAI has made this possible without a huge amount=
 of effort to track down</div><div>&quot;all&quot; the issues. I can virtua=
lly guarantee that I have missed something...</div><div>baby steps.<br>=C2=
=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8e=
x;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"=
><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"marg=
in:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1e=
x"><div dir=3D"ltr"><div class=3D"gmail_quote"><div>=C2=A0</div><blockquote=
 class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px so=
lid rgb(204,204,204);padding-left:1ex">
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
</blockquote></div></div>
</blockquote></div></div>

--000000000000d4fd6206618809eb--
