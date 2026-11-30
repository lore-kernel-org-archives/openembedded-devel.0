Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.41677.1796069926075797856
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 12:18:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=KRuNo+lo;
 spf=pass (domain: konsulko.com, ip: 209.85.128.181, mailfrom: tim.orling@konsulko.com)
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4d26094beso91867167b3.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 12:18:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796069925; cv=none;
        d=google.com; s=arc-20260327;
        b=A9exXj+1UmTooIMdpsmrf6Fp2EI1gR0coFQxQT7yjN47SQb1mO8bie/eErlGsKsTBU
         0FRvtfawpgeUjXLbW4QNFpLutUMCr49/Rp8vaEJSCFx0+FbiAmzmNxSHb+JO4xV9SYpB
         Z/qX3XNnDXdwpbCQlTUAqsKQmwg8SkuLnGizEd2TeZdcG5JbqYISmw0j8HF3n70bFTea
         +4I6JIVSabH9A5L97WAijYELuKTmWpqI+RISWel1c+sMBm58XpLEOCdHcJ1bsJVSuqF4
         mJxneLWrMTr6JSu/2Tz8W0F2Ac+5cpZaSL2Pl8KjKMeTE4EJ7oAAdjW0t8N2UgizWLOV
         I7Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rTho0pqdtGV+GTKQTlR7LYCaARcy0zp6GDiJM4gRBc8=;
        fh=kqtH9RvdTS8z4R7bH+N1q4tJTvX5kZFkdgAseXKYH84=;
        b=ecibHOgvAqYqz/QX8c8Xsr9SrALwmdVQ2RrQ7Vd5riIjKsL0Ur9T8scgWOsVfJl0HT
         M5SVZiOkIxbC39Ehkl6S/YF00pu67C03SqgXQgzDd1iWPjUk4aT8EAX5M85+t95LJaPz
         F8owR/ZA/GAAqLtH9QY+P1mFwQrNgvVqMvJXIq5ivIN7pIFsMo4I5JNUjXbO4gq5vrBH
         v7LBoPyP01ZDhfESWjihLHKyt1WW0YFAz6z2G/APvxKqxVu0BUHQFFAwTgdkwUxLmblK
         5HhiJGdjAMvx1nAAvH0D2Oou9o/ckWmqpw6HWEhtjvEccO1SJFCV579+BdCrzGKETQFY
         HA1Q==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796069925; x=1796674725; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rTho0pqdtGV+GTKQTlR7LYCaARcy0zp6GDiJM4gRBc8=;
        b=KRuNo+locH5IPrycWJXBYPtUkqnGZZ645CPBKABCPmnJVHeqoly+S/ws9xjQgcUg9W
         tjA5A6LV/5H02xVWU8LF4CuxPQW98CFJVkz8yQhuICjIptNHoWOdnxqpNs40JrZ26uMa
         5IMNEw9MuCVnNLSQToKqcpxJzSnTne55YD++A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069925; x=1796674725;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rTho0pqdtGV+GTKQTlR7LYCaARcy0zp6GDiJM4gRBc8=;
        b=p6+2OqvmDSFNNUuJkTwQQSUUB8FLQr40k8MCEChlkrl3HfSSAnmf7pjCFzQgfXnmnH
         hUxSr6XnGQPMxbnpEpK501P/aYzVmuIcfgcJP/Byo1lyS/GahNFa+hbFQw/anr+AGpCc
         ghl8XQCf9tzKagTzkGIt4+oX08diG21UN9qTF1z1lx657lEVZWz5CMhyjRKOkGNjG7Yq
         uIUNywP97sVtPcOoxpGvbXBMYUG31N+CnbAE/5jqIBBHIET5T0Xvp+vEGvAzd3+V7DKa
         LITDZSGCBMbH4qOjXoGY+685voXdl3RMtvoghyL7dc6a85ApjU6IwvFjirEBKlDpRR/J
         EvGw==
X-Gm-Message-State: APuU4Z/PRmQkbo2kajWJofWRzvei1SXopC5xvmqWKo6l4q17ovdoEfKd
	LL8rjtYIz1bEFpsZWnZ7LmTVIy8Te/i7ngJNdTaHyRjyRwkajXwDM1t09wYRofqbOnk91pWor4M
	TeAs+He6vypGYYaVPYBsESuI3H0/gOS3yPk3B7Dclgw==
X-Gm-Gg: AZFdTZeg79Zaw0NxKdhwx7hisUW97xVAUNCLYzeIzqnyuqQfnroOmqEQmYkTRm8K5rW
	WeYn9vwR2gAGlDx+JuxljghVnjIg8yh0I5rN4/PayNRkte6IUE6+8+KeXGxO2C96kDKEj/STcTq
	gfl8H4PeKvbS6Fah95vxXS635PWwfUJFCF12twAYxPr7jSP8gjN+DbSciCySLGLIP9uyZnfzgOL
	GJItGNENNiklZWqaF5EeONIegfWpmPZ73GmbJVdFO+h7IyBm6aWtuC+DbMQkBs6NkMycFcGufIG
	/IhA1ATnqLtFtCYolQ+4nUeQkFeSpqD/LUm7zkYRR1Kg7jh6nHAO7sfjIZ+kjDu2/jRoy0DLTgI
	jY2GB1odCeLv8wWnppvGqbzX0EivRDU9oFcmsFyoMOJRVr24Z3PWtlhvh5PngqGF0pdWEhFL+Hr
	aZY8mfwKQPsCS6MYBjdA==
X-Received: by 2002:a05:690c:a08a:20b0:8b5:6b8d:140f with SMTP id
 00721157ae682-8b56b8d14ccmr71905287b3.20.1796069925050; Mon, 30 Nov 2026
 12:18:45 -0800 (PST)
MIME-Version: 1.0
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261130171625.722642-3-tim.orling@konsulko.com> <CAMKF1sqE9BnSsrLmS59kmBR9u_QvUokfrtX4DK5GmKRW8sP9xw@mail.gmail.com>
In-Reply-To: <CAMKF1sqE9BnSsrLmS59kmBR9u_QvUokfrtX4DK5GmKRW8sP9xw@mail.gmail.com>
From: Tim Orling <tim.orling@konsulko.com>
Date: Mon, 30 Nov 2026 12:18:34 -0800
X-Gm-Features: Aa3M54q-36dl4RuWKIrrjLMaBrlh3P1UQkb4XdRK9d4dtLZFMb9rK0Z3oe3cbsk
Message-ID: <CAOyo-87zO5G+MV2dFsJF6Kfh=5M4RkvTR3cCRi=fL8c=DbZwBw@mail.gmail.com>
Subject: Re: [oe] [meta-perl][PATCH 02/10] libdbd-sqlite-perl: add
 perl-module-base to RDEPENDS
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000dfeb240661841d89"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 20:18:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133593

--000000000000dfeb240661841d89
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:53=E2=80=AFAM Khem Raj <raj.khem@gmail.com> wrot=
e:

>
>
> On Mon, Nov 30, 2026 at 9:16=E2=80=AFAM Tim Orling via openembedded-devel
> <tim.orling=3Dkonsulko.com@lists.openembedded.org> wrote:
>
>> From: Tim Orling <tim.orling@konsulko.com>
>>
>> DBD::SQLite::Constants and the VirtualTable modules use "use base", and
>> so do the virtual_table ptests. perl-module-base only came in indirectly
>> through the perl-module RDEPENDS, which "perl: generate perl-rdepends.tx=
t
>> with perl.req" in oe-core regenerates.
>>
>> AI-Generated: Uses Claude Code (Claude Opus 5.5)
>> Signed-off-by: Tim Orling <tim.orling@konsulko.com>
>> ---
>>  meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb | 1 +
>>  1 file changed, 1 insertion(+)
>>
>> diff --git a/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb
>> b/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb
>> index 77b8352dae..cbd51a8ea8 100644
>> --- a/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb
>> +++ b/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb
>> @@ -26,6 +26,7 @@ inherit cpan ptest-perl
>>
>>  RDEPENDS:${PN} +=3D "libdbi-perl \
>>                    sqlite3 \
>> +                  perl-module-base \
>>
>
> tab vs spaces.
>

I fixed that in 10/10, but I'll fold that into a v2.


>
>
>>                    perl-module-constant \
>>                    perl-module-locale \
>>                    perl-module-tie-hash \
>> --
>> 2.47.3
>>
>>
>> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>> Links: You receive all messages sent to this group.
>> View/Reply Online (#133577):
>> https://lists.openembedded.org/g/openembedded-devel/message/133577
>> Mute This Topic: https://lists.openembedded.org/mt/122519381/1997914
>> Group Owner: openembedded-devel+owner@lists.openembedded.org
>> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [
>> raj.khem@gmail.com]
>> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>>
>>

--000000000000dfeb240661841d89
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Nov 30,=
 2026 at 10:53=E2=80=AFAM Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com=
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
DBD::SQLite::Constants and the VirtualTable modules use &quot;use base&quot=
;, and<br>
so do the virtual_table ptests. perl-module-base only came in indirectly<br=
>
through the perl-module RDEPENDS, which &quot;perl: generate perl-rdepends.=
txt<br>
with perl.req&quot; in oe-core regenerates.<br>
<br>
AI-Generated: Uses Claude Code (Claude Opus 5.5)<br>
Signed-off-by: Tim Orling &lt;<a href=3D"mailto:tim.orling@konsulko.com" ta=
rget=3D"_blank">tim.orling@konsulko.com</a>&gt;<br>
---<br>
=C2=A0meta-perl/recipes-perl/libdb/<a href=3D"http://libdbd-sqlite-perl_1.7=
8.bb" rel=3D"noreferrer" target=3D"_blank">libdbd-sqlite-perl_1.78.bb</a> |=
 1 +<br>
=C2=A01 file changed, 1 insertion(+)<br>
<br>
diff --git a/meta-perl/recipes-perl/libdb/<a href=3D"http://libdbd-sqlite-p=
erl_1.78.bb" rel=3D"noreferrer" target=3D"_blank">libdbd-sqlite-perl_1.78.b=
b</a> b/meta-perl/recipes-perl/libdb/<a href=3D"http://libdbd-sqlite-perl_1=
.78.bb" rel=3D"noreferrer" target=3D"_blank">libdbd-sqlite-perl_1.78.bb</a>=
<br>
index 77b8352dae..cbd51a8ea8 100644<br>
--- a/meta-perl/recipes-perl/libdb/<a href=3D"http://libdbd-sqlite-perl_1.7=
8.bb" rel=3D"noreferrer" target=3D"_blank">libdbd-sqlite-perl_1.78.bb</a><b=
r>
+++ b/meta-perl/recipes-perl/libdb/<a href=3D"http://libdbd-sqlite-perl_1.7=
8.bb" rel=3D"noreferrer" target=3D"_blank">libdbd-sqlite-perl_1.78.bb</a><b=
r>
@@ -26,6 +26,7 @@ inherit cpan ptest-perl<br>
<br>
=C2=A0RDEPENDS:${PN} +=3D &quot;libdbi-perl \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sqlite=
3 \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 perl-module=
-base \<br></blockquote><div><br></div><div>tab vs spaces.</div></div></div=
></blockquote><div><br></div><div>I fixed that in 10/10, but I&#39;ll fold =
that into a v2.</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);paddi=
ng-left:1ex"><div dir=3D"ltr"><div class=3D"gmail_quote"><div>=C2=A0</div><=
blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-l=
eft:1px solid rgb(204,204,204);padding-left:1ex">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0perl-m=
odule-constant \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0perl-m=
odule-locale \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0perl-m=
odule-tie-hash \<br>
-- <br>
2.47.3<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#133577): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-devel/message/133577" rel=3D"noreferrer" target=3D"_blank">https=
://lists.openembedded.org/g/openembedded-devel/message/133577</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122519381/199=
7914" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122519381/1997914</a><br>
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

--000000000000dfeb240661841d89--
