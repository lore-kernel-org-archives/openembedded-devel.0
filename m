Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29116.1796185096136115108
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 20:18:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=aC7ABw2B;
 spf=pass (domain: konsulko.com, ip: 209.85.128.179, mailfrom: tim.orling@konsulko.com)
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b0d126f631so111097237b3.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:18:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796185095; cv=none;
        d=google.com; s=arc-20260327;
        b=RNcXtAirk2D+sa0X4yN603pIJaCiD1NVGLnTQaWA8wEEpZtGHuxF2t94xYdqKwGGpa
         vR2SdKwO4z8eQpNeqNf84+/Q1p68Ano1RJ71mBsxgZmDTfssydWc8MnpCCqB/IaCQt9f
         VgaaS8O3r+6dGTU0B1DcmIMGIW1lUrbR0Ne9UUd1YmmSZm6L6+8oCMpgPiq8DbUv7NsO
         RPb7sq0cstHoUO4CtQd1adMAMdfb0yy7fufaLxLo/a/iH9LKu+1Ib8g94VfcGRO8XClJ
         9HRdI6sTt7aJjy+kh5A457vKkE+atP7GBHgm+zUJBFXUyPsXhHFgX4dAVU9QNjNrHAtA
         D4Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tr4lnFpewRBUnxan5P5Vj04jWtLf8j8Tp6WIbUeSo44=;
        fh=kqtH9RvdTS8z4R7bH+N1q4tJTvX5kZFkdgAseXKYH84=;
        b=UQnuvVgxbUGjcbOkVJTMp6HSt3wJTqYHYHxPpL+vehd+wTDZlIqMhatgAMp7nmBLAl
         5CEPehRR+ew1mRmsKTYEnyWYOPa5kZpkv22o/hYXGuyd2OtN6nqGdestxUH9NNT94XKV
         PT/SSvufchPSUDpCS63LPFpSYhjUoajFGlyKjmU+LxpvDkNHI+TViWLY4NZ63uBy1lYQ
         yfPJcT/0L9+Nr3o2upHmCjUctFiLQmrZheJv6YfcTlQElrrBzDKr5o6VkwHVCWl3XPWI
         oGvuNWqF8c9p0lS7cTukJZdGNGJxVOt2L/KaQQPBEiOgbHm3kE+ebQWrbvw1eRc8i4rI
         50GQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796185095; x=1796789895; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tr4lnFpewRBUnxan5P5Vj04jWtLf8j8Tp6WIbUeSo44=;
        b=aC7ABw2BR81OICzVUMWOeZuwrjRBnh6roym5d+GPrFUHzNsXc1Tbvzdn3nqFqg1JiI
         ale8BlPbeIMJCeAgb4QPoKbxJDL7FtzHFmkze9aKMhLg51VE/vpvRdZLnVpU1x2J08JO
         2Pg/9p6CCJhVcs1mry/klz02H84NEOX8lcc6M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185095; x=1796789895;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tr4lnFpewRBUnxan5P5Vj04jWtLf8j8Tp6WIbUeSo44=;
        b=lpxBka4bGQZ7ezVy9/cyzzLbUgwajL+dse04JhV1w/YhiWCG6een1wf4vf81xJFsjC
         5L7uvGf5ZLMjlE531p9MGpkVYhocJYFX7qC9li8fr67y3dJ7KzpTEtyGWlU2ZiNCx3Hi
         HYf+69QxsbVVGxeVkl9d7lGv/hst0+erKTpNQF4XO4/VCwT/vMh/t8Ql9pTJ7kfDlXy0
         khPlPhnITuYns31s+Nn8K11ul4jyYwKkwr74hKLCHkfExvJQWltnv08w6GBB3e3fqWQq
         sgmy5CZ0OIeRXTaqlBRHoPc3UK6C7dQsYpafaoTU6LK7uHU6h0oeMydO7gMkwsQ9ufzH
         YavA==
X-Gm-Message-State: APuU4Z/Kpoo1MFsAlk4mPpSjg4Vv9RtjkFXbxU664f6xm/QK9eUH/l8p
	9UTsYg9wX/XgIrlZEfIVLeljjPs2diF5LJeSdI9u8jaIo26zkiuRBXxr/Cz939ZYKSssa2jGT97
	gW1CHUYWypY7I7i72xOSR/IQKs1VcJBnKpwjxhdVrxq5TgFGZsnMTlP4=
X-Gm-Gg: AZFdTZcYvFFkPP9DkXR8Uk/05mTJxSFisKYcqjg8yuMje3EeO55Bf81W+XsidxDLwUF
	wvmQZVtnjzDKac9vNcwUJnDlMQNYjeYKvoLTtalhQLdJZcS74Svv8VPWEI+cLDHijJBCpT1GG73
	EB5ZqAxgePUgJNQYXyxuMD9UvUUbcwLjzUQKzt3jqR0dNcib2DyWJ3WTehR6NkTal0WZ5UsVHsl
	qnVB7VwsaNkkULkBRwpesbW5ScYEkgxzL1OiA6HNl2nGH9ZYxPJy9Ab86tEXgx/+e7O5+MiuHW6
	EucL4es4z5BnnPVIJKLZ3oUTjwCjy3O7tG6gYRnzc9s0aoh/IBbpQqJ6A53H8FwueSeOotTaZlV
	wyijiNFzx5JbfRjIpmGEXPzmIKSJAESN9F1DBKC8oLBeVnAnHQCtjHOy0TEL9CbsEaxUNiYyCk4
	U1dlqTBK4qKUmvTuaqdg==
X-Received: by 2002:a05:690c:c15:b0:8b3:27b8:2bd2 with SMTP id
 00721157ae682-8b52042f569mr177750657b3.10.1796185095206; Tue, 01 Dec 2026
 20:18:15 -0800 (PST)
MIME-Version: 1.0
References: <20261201015526.1956497-1-tim.orling@konsulko.com> <20261202013748.1713433-1-khem.raj@oss.qualcomm.com>
In-Reply-To: <20261202013748.1713433-1-khem.raj@oss.qualcomm.com>
From: Tim Orling <tim.orling@konsulko.com>
Date: Tue, 1 Dec 2026 20:18:04 -0800
X-Gm-Features: Aa3M54qVzqw0PmHleVRzuOeblfwmGR0rhVy-JR2HWmChRo4ssXoUvL3ZE_Hc8t8
Message-ID: <CAOyo-86ecDroHUsgAm8rtzATEZ5+QwEu6GGqC9Kj52rhKiQgDQ@mail.gmail.com>
Subject: Re: [meta-oe][meta-perl][meta-networking][PATCH v2 00/26] perl
 recipes: add missing base, DynaLoader and other perl-module RDEPENDS
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000008d09f906619eee8b"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 04:18:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133801

--0000000000008d09f906619eee8b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 5:37=E2=80=AFPM Khem Raj <raj.khem@gmail.com> wrote:

> Hi Tim,
>
> Several patches still miss modules that are needed at load time. They
> only work today through the perl-module-dynaloader -> carp -> exporter
> RDEPENDS from the oe-core change that is in master-next, not master.
> On current oe-core, perl-module-dynaloader RDEPENDS only on config,
> strict and vars, and perl-module-carp only on perl.
>
> Missing perl-module-exporter:
>   05/26 libdigest-sha1-perl  SHA1.pm:8  require Exporter;
>         (exporter stayed in ${PN}-ptest when dynaloader moved to ${PN})
>   06/26 libterm-readkey-perl ReadKey.pm.PL:322
>   16/26 libcurses-perl       Curses.pm:57
>   17/26 libfile-fnmatch-perl FnMatch.pm:8
>   20/26 libpcsc-perl         PCSC.pm:32
>   21/26 libtext-iconv-perl   Iconv.pm:8
>
> Missing perl-module-carp:
>   16/26 libcurses-perl         Curses.pm:56  use Carp;
>   18/26 liblocale-gettext-perl gettext.pm:34
>   19/26 libnet-libidn-perl     _LibIDN.pm:7
>   08/26 liburi-perl            URI.pm:46     use Carp ();
>
> 13/26 libdbi-perl: lib/DBD/File.pm:154-155 does "require File::Spec;
> require Cwd;" at package level, so perl-module-file-spec and
> perl-module-cwd are needed too.
>
> Smaller nits:
> - 08/26 liburi-perl: libmime-base32-perl in RDEPENDS:${PN} is only for
>   the otpauth: scheme (URI/otpauth.pm), which is loaded on demand, so
>   every URI user now pulls it in. libmime-base32-perl also has no native
>   variant, while liburi-perl has BBCLASSEXTEND =3D "native", so
>   liburi-perl-native can no longer be built.
> - 11/26 libconfig-general-perl: the commit message says Config::General
>   uses bytes, but nothing in Config-General-2.69 does; perl-module-bytes
>   can be dropped.
>
> I'll work on this tomorrow. Focused on my YP Summit presentations today.

THANK  YOU, for all the extra checks. This is proving harder than it seemed=
,
although not any harder than expected. Previously this workflow involved
many hours of build/boot cycles for each recipe, manually. If you have any
ideas on how to help automate these checks, let's compare notes.

Thanks
> -Khem
>

--0000000000008d09f906619eee8b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, Dec 1, =
2026 at 5:37=E2=80=AFPM Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com">=
raj.khem@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote=
" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);=
padding-left:1ex">Hi Tim,<br>
<br>
Several patches still miss modules that are needed at load time. They<br>
only work today through the perl-module-dynaloader -&gt; carp -&gt; exporte=
r<br>
RDEPENDS from the oe-core change that is in master-next, not master.<br>
On current oe-core, perl-module-dynaloader RDEPENDS only on config,<br>
strict and vars, and perl-module-carp only on perl.<br>
<br>
Missing perl-module-exporter:<br>
=C2=A0 05/26 libdigest-sha1-perl=C2=A0 SHA1.pm:8=C2=A0 require Exporter;<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 (exporter stayed in ${PN}-ptest when dynaloader=
 moved to ${PN})<br>
=C2=A0 06/26 libterm-readkey-perl <a href=3D"http://ReadKey.pm.PL:322" rel=
=3D"noreferrer" target=3D"_blank">ReadKey.pm.PL:322</a><br>
=C2=A0 16/26 libcurses-perl=C2=A0 =C2=A0 =C2=A0 =C2=A0Curses.pm:57<br>
=C2=A0 17/26 libfile-fnmatch-perl FnMatch.pm:8<br>
=C2=A0 20/26 libpcsc-perl=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0PCSC.pm:32<br>
=C2=A0 21/26 libtext-iconv-perl=C2=A0 =C2=A0Iconv.pm:8<br>
<br>
Missing perl-module-carp:<br>
=C2=A0 16/26 libcurses-perl=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Curses.pm:56=
=C2=A0 use Carp;<br>
=C2=A0 18/26 liblocale-gettext-perl <a href=3D"http://gettext.pm:34" rel=3D=
"noreferrer" target=3D"_blank">gettext.pm:34</a><br>
=C2=A0 19/26 libnet-libidn-perl=C2=A0 =C2=A0 =C2=A0_LibIDN.pm:7<br>
=C2=A0 08/26 liburi-perl=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 URI.pm:46=
=C2=A0 =C2=A0 =C2=A0use Carp ();<br>
<br>
13/26 libdbi-perl: lib/DBD/File.pm:154-155 does &quot;require File::Spec;<b=
r>
require Cwd;&quot; at package level, so perl-module-file-spec and<br>
perl-module-cwd are needed too.<br>
<br>
Smaller nits:<br>
- 08/26 liburi-perl: libmime-base32-perl in RDEPENDS:${PN} is only for<br>
=C2=A0 the otpauth: scheme (URI/<a href=3D"http://otpauth.pm" rel=3D"norefe=
rrer" target=3D"_blank">otpauth.pm</a>), which is loaded on demand, so<br>
=C2=A0 every URI user now pulls it in. libmime-base32-perl also has no nati=
ve<br>
=C2=A0 variant, while liburi-perl has BBCLASSEXTEND =3D &quot;native&quot;,=
 so<br>
=C2=A0 liburi-perl-native can no longer be built.<br>
- 11/26 libconfig-general-perl: the commit message says Config::General<br>
=C2=A0 uses bytes, but nothing in Config-General-2.69 does; perl-module-byt=
es<br>
=C2=A0 can be dropped.<br>
<br></blockquote><div>I&#39;ll work on this tomorrow. Focused on my YP Summ=
it presentations today.</div><div><br></div><div>THANK=C2=A0 YOU, for all t=
he extra checks. This is proving harder than it seemed,</div><div>although =
not any harder than expected. Previously this workflow involved</div><div>m=
any=C2=A0<span style=3D"background-color:transparent">hours of build/boot c=
ycles for each recipe, manually. If you have any</span></div><div><span sty=
le=3D"background-color:transparent">ideas on how to=C2=A0</span><span style=
=3D"background-color:transparent">help automate these checks, let&#39;s com=
pare notes.</span></div><div><br></div><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padd=
ing-left:1ex">
Thanks<br>
-Khem<br>
</blockquote></div></div>

--0000000000008d09f906619eee8b--
