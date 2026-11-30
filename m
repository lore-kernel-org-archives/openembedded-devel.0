Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.41771.1796070150276258411
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 12:22:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=USouqeqq;
 spf=pass (domain: konsulko.com, ip: 209.85.128.169, mailfrom: tim.orling@konsulko.com)
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b315dd057bso67453447b3.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 12:22:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796070149; cv=none;
        d=google.com; s=arc-20260327;
        b=anh6Cxlh0cpSyuPbmhXhwM37dxj3tp2UBY13bq8+DQLCSN00qsQSgnvxgpG5cd0qdV
         WtRZLCK7ZyjL+W3N0pffI2MkXw06/nEyTYb7EAz0BaFJFzlDFYiW8Q7IVdFOB7yoAkZE
         spQHwsM6NjFiTsvxAxl41gx7LYVAFxU0Q0wDGvq2FritV09oqaXSGYvCh1AzFFJMb4DP
         lhqvhdJpbIjkOO7z46/t/q5ab43dsYjzPfRziIGs1uyR+k1LW3vBdK5KUO8NOg0uk50/
         zSJYboPM8gY/7PTbeUWC5W/j6ht00mmCpdcX+7+nKt7CQ+jfi3HpC4JHW1ikg+uQFuP1
         lHqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GOAmj9LEWrZH48ox3IdIjzP4JkH5C5niyeNPghTmcZ0=;
        fh=kqtH9RvdTS8z4R7bH+N1q4tJTvX5kZFkdgAseXKYH84=;
        b=MO4c25QGnjOcHsdRjMvjhf6LBoUgLw2+Zu9HbT35NfVvEpFU94ITU+illWtrE1TKIG
         XZ3PbFv+uXp8Z/v6JJU2bkB+inHtuvSU3JrUJuHYU41T83AimO4gKY4fHw8DpOZ0OKj9
         OxytMuS9+q1Pxih4+XazCesqoK3Bu66+EWMicWo2UIGfRlOOgMiDaANtSVyKkQ16v8O/
         i3Py/HS9W/1dK6mfyyRE6t1yrkB7pmyUsq0UZdQjzGZz7Icnj9h5W8Aoi0/dek+ur+Qc
         r1w8kj89rqwDklWWJTHfEBMZPuYQ8dVQ93Ohc+juFPpEx9MhAlBbhH2JuzHnGA9Tia5o
         hWEQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796070149; x=1796674949; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GOAmj9LEWrZH48ox3IdIjzP4JkH5C5niyeNPghTmcZ0=;
        b=USouqeqqsC1wpj71cbZzqLSxqUE0VZ5FPop7NmNMj9G40MQtY3RWqzpkC1m6CRvx2b
         G2KYoZ5FH8NcZFYNHyyGYAoGbi6eHG22SPgUZhcpwWq36we9zljwg4bOgBMqxoU3XL7H
         kroH09POWTW2puH4NzbFqOdluDyB8PBLKZqvo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796070149; x=1796674949;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GOAmj9LEWrZH48ox3IdIjzP4JkH5C5niyeNPghTmcZ0=;
        b=pCgSgb77MVOSPaBMoy/Ub8ylfOQAjloc/zr1fKzoti3dNwnUPPzOQoyYd5AFDPIfFd
         d8oISWzx3NNnWiSpAAyQS2YeO3Uc88hU//XtzCkSbStBYxTCqZiDJzKtTq1k102B0LwL
         Iviik4+IuvMLvl7P9sksmeAm2QK2Ih02MqU5z+ufh1YMzSH3066P1YGqhwTmYE+GqUEF
         v/+bV4CcRbcRfh6PCW3RKpMEdN146RkZa/gm3HInNTQ1KksGDr90hui516o57T1mx4M5
         7rW0VEcKq94kQkuSXRpe29NUNu1YYiDSWNQ+G7+aAsFhDDqrfSY+qj+OLPGGW3I4HEpx
         uABg==
X-Gm-Message-State: APuU4Z99o80RtXulfPeOZVPs4Y1wArjgJewtTbtrRnuXobRK+KnK3LRL
	Zx4XlVX6yL7HT2MaeU9pbLkPlaAaWTGBforE5oyM5WFSZOX4GlNZQyPzhQaDTqqHDVw6b3IY5vr
	DkulbG/ufEm5Xl5kgu8h+lQo1jcAJg/+pF4wDP879/Q==
X-Gm-Gg: AZFdTZe+VIU8V8kXJ9z+kmXYbAmcMvc0Nb895UDVIu9iuhrzV547vF0bWrWNzb6jZ9+
	v7H0cFQDtsaOKnac0xJTeV7PdPPkvL6wYvRYssrZ4UQpRkWGt9cB/Ef7IFnvQGheRsRGWAfLr4N
	YjqR6fVo81y7gPn6qyCWC+tnE8DIxxNeLpbJXW/7UCZu5FOBipeXEnbHQVZ5m6jrLFN7oMdFMhy
	9gaQ1kvsOuyL0JzNWoOKXmUplA7i3t5D8/yju9sqeMoGV/eLhF0uw5fJJCZsgvDFJTA5s3g0lYe
	pajh6lWFF+Ayoo8Bk060hSVNQh+MSUQ9FzAmg1niJfjbPRhi7qGtR1Je9kRV1nkb0SkTrSSdy4M
	kj68ItvBhGHkmWaVZkhYIaOm/8LrTemoDVZEFAoCRNk5FyBEiMGC1d+h15ZfAwcKdr06f3opMJP
	d6LTe9p9Mr5GFNFXhCrw==
X-Received: by 2002:a05:690c:e3d2:b0:873:5c0f:27c with SMTP id
 00721157ae682-8b5204ad248mr154527627b3.38.1796070149071; Mon, 30 Nov 2026
 12:22:29 -0800 (PST)
MIME-Version: 1.0
References: <20261130171625.722642-1-tim.orling@konsulko.com> <CAMKF1spdJoFOkyj4-jDq8McgtiB1RfW-qEmZNQEKXKmjOwfcvQ@mail.gmail.com>
In-Reply-To: <CAMKF1spdJoFOkyj4-jDq8McgtiB1RfW-qEmZNQEKXKmjOwfcvQ@mail.gmail.com>
From: Tim Orling <tim.orling@konsulko.com>
Date: Mon, 30 Nov 2026 12:22:17 -0800
X-Gm-Features: Aa3M54qrsRPjgwlQpL3bbuCjGkT3gRB4YjSLJh4BrB5PG4esdV2ZghcoyPU6mDc
Message-ID: <CAOyo-85GtwerUZG6_jP7MQLhqp6EFA-54cYMo+1uU0pBw1YrNw@mail.gmail.com>
Subject: Re: [oe] [meta-perl][PATCH 00/10] meta-perl: add RDEPENDS no longer
 pulled in by perl-module packages
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000003a35b40661842b3f"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 20:22:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133596

--0000000000003a35b40661842b3f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:55=E2=80=AFAM Khem Raj <raj.khem@gmail.com> wrot=
e:

>
>
> On Mon, Nov 30, 2026 at 9:16=E2=80=AFAM Tim Orling via openembedded-devel
> <tim.orling=3Dkonsulko.com@lists.openembedded.org> wrote:
>
>> From: Tim Orling <tim.orling@konsulko.com>
>>
>> Several meta-perl recipes use base.pm or DynaLoader.pm without listing
>> perl-module-base or perl-module-dynaloader in RDEPENDS. They only came
>> in indirectly through perl-module RDEPENDS in oe-core's
>> perl-rdepends.txt, which "perl: generate perl-rdepends.txt with perl.req=
"
>> regenerates without them. Add them where they are used, so these
>> packages and their ptests keep working.
>>
>> The gaps were found with the perl-rdeps QA check from the same oe-core
>> series, plus a scan for packages whose dependencies lose base or
>> DynaLoader. These patches work with or without that series, so they can
>> be merged first. The last patch only replaces tabs with spaces in
>> libdbd-sqlite-perl.
>>
>> Tested on qemux86-64 with the oe-core series: the libcrypt-openssl-rsa,
>> libdbd-sqlite, libnet-ssleay, libauthen-sasl, libnet-ldap,
>> libterm-readkey, libtest-deep, liburi, libdigest-hmac and libxml-libxml
>> ptests run. The only failures are libnet-ssleay-perl's network test
>> t/handle/external/10_destroy and libxml-libxml-perl's t/12html
>> (ISO-8859-2 conversion); neither is related to these changes.
>>
>> AI-Generated: Uses Claude Code (Claude Opus 5.5)
>>
>> Tim Orling (10):
>>   libcrypt-openssl-rsa-perl: add perl-module-base to ptest RDEPENDS
>>   libdbd-sqlite-perl: add perl-module-base to RDEPENDS
>>   libnet-ssleay-perl: add perl-module-base to ptest RDEPENDS
>>   libnet-ldap-perl: add perl-module-base to RDEPENDS
>>   libdigest-sha1-perl: move perl-module-dynaloader to RDEPENDS
>>   libterm-readkey-perl: add perl-module-dynaloader to RDEPENDS
>>   libtest-deep-perl: add perl-module-base to RDEPENDS
>>   liburi-perl: add perl-module-base to RDEPENDS
>>   libxml-libxml-perl: add perl-module-base to RDEPENDS
>>   libdbd-sqlite-perl: indent with spaces
>>
>
> Is this list all we need ? I can see libcrypt-openssl-bignum-perl
> using  base or DynaLoader
>

Thank you for catching that. No, we need more. I missed some
recommendations from a perl-rdeps run somehow.

I'll send a v2 of the whole series (about 12 new patches).


>
>
>>
>>  .../libcrypt-openssl-rsa-perl_0.41.bb         |  1 +
>>  .../libdb/libdbd-sqlite-perl_1.78.bb          | 26 ++++++++++---------
>>  .../libdigest/libdigest-sha1-perl_2.13.bb     |  3 ++-
>>  .../libnet/libnet-ldap-perl_0.68.bb           |  1 +
>>  .../libnet/libnet-ssleay-perl_1.96.bb         |  1 +
>>  .../libterm/libterm-readkey-perl_2.38.bb      |  2 ++
>>  .../libtest/libtest-deep-perl_1.205.bb        |  1 +
>>  .../recipes-perl/liburi/liburi-perl_5.40.bb   |  1 +
>>  .../libxml/libxml-libxml-perl_2.0213.bb       |  1 +
>>  9 files changed, 24 insertions(+), 13 deletions(-)
>>
>> --
>> 2.47.3
>>
>>
>> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>> Links: You receive all messages sent to this group.
>> View/Reply Online (#133575):
>> https://lists.openembedded.org/g/openembedded-devel/message/133575
>> Mute This Topic: https://lists.openembedded.org/mt/122519379/1997914
>> Group Owner: openembedded-devel+owner@lists.openembedded.org
>> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [
>> raj.khem@gmail.com]
>> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>>
>>

--0000000000003a35b40661842b3f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Nov 30,=
 2026 at 10:55=E2=80=AFAM Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com=
">raj.khem@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quo=
te" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204=
);padding-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div cl=
ass=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Nov 30, 2=
026 at 9:16=E2=80=AFAM Tim Orling via openembedded-devel &lt;tim.orling=3D<=
a href=3D"mailto:konsulko.com@lists.openembedded.org" target=3D"_blank">kon=
sulko.com@lists.openembedded.org</a>&gt; wrote:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rg=
b(204,204,204);padding-left:1ex">From: Tim Orling &lt;<a href=3D"mailto:tim=
.orling@konsulko.com" target=3D"_blank">tim.orling@konsulko.com</a>&gt;<br>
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
12 new patches).</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padd=
ing-left:1ex"><div dir=3D"ltr"><div class=3D"gmail_quote"><div>=C2=A0</div>=
<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left:1px solid rgb(204,204,204);padding-left:1ex">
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

--0000000000003a35b40661842b3f--
