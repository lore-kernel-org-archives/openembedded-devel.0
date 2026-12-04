Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4209.1796376236220057608
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 01:23:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kJ9xsmGK;
 spf=pass (domain: gmail.com, ip: 209.85.160.42, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-4b5138f0991so1002688fac.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 01:23:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796376235; cv=none;
        d=google.com; s=arc-20260327;
        b=EA7oxo1bmG2yyAgnN2P+8M5ZKM/uBotW8Y/73jcxzPpGh+XI3qAs5+Qft9crlf4IlQ
         ul6Eh48jyrsOqcgYWP9+nlPYobjKOd20PfpdOahHf4rX3eMuG/JR1ufNe+uHPO8vWB3E
         tB4SycSk67XXrsxyA4lfjF16jJNf1LiTSiYwDsIYhZRxxydU9gDoHyS+7UtUI3pwEHvC
         5uxLjVFRGxXviHfxaNDDm/vSHjRgkBwfFqm2oD8Wf+UGe0WNsANRVjYusBsHU1UaqfEg
         YlTICYN6oSvDWBwl0+sorImXEHlYOkS4w88V55poHCUqL7WK7qaZVZob3COwAL9SarMs
         tNKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PfQXaoY6I2134OybUZaqVtDAgp4bfTIGM4Aqndnu2PE=;
        fh=BPnqCG5Kwrbf/BXtzh0HAKZXKMq3QsUneyQQ2hTyvK8=;
        b=WxwDdSwdhq4owXKsF5yTYI702iEArUWxehfMcUOx+QAeHwHJ5lt1hbAHWL/pUxVUz9
         LSdyyhoxcXacbh48gjpYBlkEA2u1AAIC5qtMD9nI1UXi+dC5vMCP/KNGmpP0EfMNs58O
         lCoBfSrzGmYf5h15vgoYZrG+ka2xe5X/yZtn8QQBaKnA5Fh8RnMuAUad3hKzx2rh4Pve
         GY/3CSC7MNLqMvt6fuzhqjkKYy5pUOIUJTiDVVCP5NwUQC2+s6VXtTjewZW9ptCduzgq
         8/Rm2zJTSYr6TD1gFMkhERXEeYKsAoY8mCymdlv63mfUhCWmgF7nN20jIYL8znyPzgrZ
         Z9bg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376235; x=1796981035; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PfQXaoY6I2134OybUZaqVtDAgp4bfTIGM4Aqndnu2PE=;
        b=kJ9xsmGK2cij3iI4szOXrWeS5DGoasOC8RWDb/k5rrE4kb6+pKSXMFynmZ7p7DnMzA
         foju9rYIBRA/j4sWvyKQhPD1IU3KkM6fE41Dd+5c4lAhw/z2GzTkUKOxp5QIV9fa/Jbv
         7TdEIHsKpor8gXAx6ijOatSptlumHoS54rfoAfNuprTD0iyWRiIVUh3naP2WixAdjFM9
         xDYbicm/yqn7Zp2Lgpuq1ujM3Ss9c21USFHfhmVL1GgXZCZJ1LxuzWUoX/OEy80wcGHX
         ocZJbTOPACjuP6F0/VJlxrRXOEwr8YLpWzGFQOjXn/jN4vmehbq9ZV4LcbArHQzlbVWF
         sQHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376235; x=1796981035;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PfQXaoY6I2134OybUZaqVtDAgp4bfTIGM4Aqndnu2PE=;
        b=ozmmio/EQhtc7mY4rVyy1X8671jVRRqltcoysn01tkG7A1bynLxMJ9BHkXfAhX7FsB
         s99dm/xk8IoEMipjnz98AAXsQ3ENjjk4fc1AVp4wabnAgmeY2hCZnmhJ/wMBBtW/q3Vb
         SnW49FMkDLpHMKj1RUWrLdx1xagA7qguuwRuCZi2LAag78Fqtz1H9QfmUjYh6x3i6w5l
         a8s93I0EF/XJi05+cVYhE1gNOLkA7iKKg6ZH2KP5/Gr8tYUPdX+DvAD8TVz4qaHAPkUh
         C/UcDhWBjKap5aXVCuJpRcv1RtUVqvCtp7NmwrtPajLXUfDmGIS7XjqfHSzGdbnc1EGN
         1cVw==
X-Gm-Message-State: APuU4Z/TR5zbZ+utqutwRAoN7+1DRcXRCrnzRvLfwFRWVOmIhHstfkwc
	+L1GtA6g/xXGiKbOixhYJS9qgSpbbUa+qBluiXFHcVUfGVfPAnI+DNLHLKwoSd/PfaL+70nRBd3
	jxxfKDCX7xNw6zJTVQ6JFQfGhLtMDifFUPndE2H0=
X-Gm-Gg: AZFdTZf5S0cNlrjFuFgYG9oE34oYfBZgSXGFIvzDlU6mMcjqJqoZtPlxnoxRSyMJ2GJ
	t+K4a20G39lWurfQGiZotWIDo53wUiOjLRwLSWVV8pHGPptrGhQskVXFFCv/vALOoGPw4MTnp1j
	KaCe+pbGKVuoYPOen5eNGjyZ076YWPym6TXKEuOn0s71tpTEqIgzWf7eJe9EHOESgFD1A30JSD8
	wk20W+SIbc/KQPLIWcrrrOhQt0eJ2zhrowVlr6CKMFqM/Pu6YnESv60n6xQ6STXEKByvrFcs4hN
	NRnnIrv4Q2DusioQ8DMXJ7QG2RyY05B/ezXMH2DDKsPJQyLQ6tp1JtQlJOBo/H2BnpdRDx6nw7M
	zmhXBTL6/i0QsVHnHfxWkgw2rJ21Yu1tLzX/dlgCRSWYhji9MVV5HAgeRaZtJX3TsTT1dR1u33b
	XmnVD5LwIrjlvi3SlBESg=
X-Received: by 2002:a05:6870:aa03:b0:48f:e0f6:bfef with SMTP id
 586e51a60fabf-4e3d7bc06a3mr825425fac.27.1796376235017; Fri, 04 Dec 2026
 01:23:55 -0800 (PST)
MIME-Version: 1.0
References: <20261130104643.3184358-1-parth.kansara@einfochips.com>
In-Reply-To: <20261130104643.3184358-1-parth.kansara@einfochips.com>
From: Ankur Tyagi <ankur.tyagi85@gmail.com>
Date: Fri, 4 Dec 2026 22:23:44 +1300
X-Gm-Features: Aa3M54rLiXcsdX3y7RSa6mKx9LUn9DjwLjc94FKsHE_p-w_1OApZn6KL9Uu7NkU
Message-ID: <CADySD0HxX_97o-OkSbd8Zc3A2fUwNEK7SFge1qxvS6bijJoiBg@mail.gmail.com>
Subject: Re: [oe][meta-multimedia][blacksail][PATCH] vlc: Fix for CVE-2017-8312
To: parth.kansara@einfochips.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000005f08ec0661cb6f77"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 09:24:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134016

--0000000000005f08ec0661cb6f77
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Parth,

This CVE is resolved since v2.2.6 and your change is reverting following fi=
x
https://code.videolan.org/videolan/vlc/-/commit/e96860acd9993f7409d33501898=
7af73ecc3d947

Hence, I won't accept this patch.

cheers
Ankur

On Mon, Nov 30, 2026 at 11:46=E2=80=AFPM parth.kansara via openembedded-dev=
el
<parth.kansara=3Deinfochips.com@lists.openembedded.org> wrote:

> From: Parth Kansara <parth.kansara@einfochips.com>
>
> Pick the patch from [2], referenced in the [3].
>
> [1] https://nvd.nist.gov/vuln/detail/cve-2017-8312
> [2]
> https://code.videolan.org/videolan/vlc/-/commit/611398fc8d32f3fe4331f60b2=
20c52ba3557beaa
> [3] https://security-tracker.debian.org/tracker/CVE-2017-8312
>
> Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
> ---
>  .../vlc/vlc/CVE-2017-8312.patch               | 43 +++++++++++++++++++
>  .../recipes-multimedia/vlc/vlc_3.0.24.bb      |  1 +
>  2 files changed, 44 insertions(+)
>  create mode 100644
> meta-multimedia/recipes-multimedia/vlc/vlc/CVE-2017-8312.patch
>
> diff --git
> a/meta-multimedia/recipes-multimedia/vlc/vlc/CVE-2017-8312.patch
> b/meta-multimedia/recipes-multimedia/vlc/vlc/CVE-2017-8312.patch
> new file mode 100644
> index 0000000000..9c760bebf6
> --- /dev/null
> +++ b/meta-multimedia/recipes-multimedia/vlc/vlc/CVE-2017-8312.patch
> @@ -0,0 +1,43 @@
> +From 4cf58b781f5b3cf2e02bbc32e8fa455224d4de7f Mon Sep 17 00:00:00 2001
> +From: =3D?UTF-8?q?Hugo=3D20Beauz=3DC3=3DA9e-Luyssen?=3D <hugo@beauzee.fr=
>
> +Date: Fri, 28 Apr 2017 10:00:11 +0200
> +Subject: [PATCH] subtitle: Fix potential heap buffer overflow
> +
> +Reported-by: Yannay Livneh <yannayl@checkpoint.com>
> +             Omri Herscovici <omrih@checkpoint.com>
> +             Omer Gull <omergu@checkpoint.com>
> +
> +CVE: CVE-2017-8312
> +Upstream-Status: Backport [
> https://code.videolan.org/videolan/vlc/-/commit/611398fc8d32f3fe4331f60b2=
20c52ba3557beaa
> ]
> +
> +(cherry picked from commit 611398fc8d32f3fe4331f60b220c52ba3557beaa)
> +Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
> +---
> + modules/demux/subtitle.c | 4 ++--
> + 1 file changed, 2 insertions(+), 2 deletions(-)
> +
> +diff --git a/modules/demux/subtitle.c b/modules/demux/subtitle.c
> +index 5d8b6b0763..b201fd8c52 100644
> +--- a/modules/demux/subtitle.c
> ++++ b/modules/demux/subtitle.c
> +@@ -1884,7 +1884,7 @@ static int ParseJSS( vlc_object_t *p_obj,
> subs_properties_t *p_props,
> +             case 'S':
> +                  shift =3D isalpha( (unsigned char)psz_text[2] ) ? 6 : =
2 ;
> +                  if ( shift > line_length )
> +-                     break;
> ++                     continue;
> +
> +                  if( sscanf( &psz_text[shift], "%d", &h ) )
> +                  {
> +@@ -1923,7 +1923,7 @@ static int ParseJSS( vlc_object_t *p_obj,
> subs_properties_t *p_props,
> +             case 'T':
> +                 shift =3D isalpha( (unsigned char)psz_text[2] ) ? 8 : 2=
 ;
> +                 if ( shift > line_length )
> +-                    break;
> ++                    continue;
> +
> +                 sscanf( &psz_text[shift], "%d",
> &p_props->jss.i_time_resolution );
> +                 if( !p_props->jss.i_time_resolution ||
> p_props->jss.i_time_resolution < 0 )
> +--
> +2.43.0
> +
> diff --git a/meta-multimedia/recipes-multimedia/vlc/vlc_3.0.24.bb
> b/meta-multimedia/recipes-multimedia/vlc/vlc_3.0.24.bb
> index 447ab42baa..0fd534f554 100644
> --- a/meta-multimedia/recipes-multimedia/vlc/vlc_3.0.24.bb
> +++ b/meta-multimedia/recipes-multimedia/vlc/vlc_3.0.24.bb
> @@ -23,6 +23,7 @@ SRC_URI =3D "
> https://get.videolan.org/${BPN}/${PV}/${BP}.tar.xz \
>             file://0004-Use-packageconfig-to-detect-mmal-support.patch \
>
> file://0005-ioctl-does-not-have-same-signature-between-glibc-and.patch \
>
> file://0006-configure-Disable-incompatible-function-pointer-type.patch \
> +           file://CVE-2017-8312.patch \
>  "
>  SRC_URI[sha256sum] =3D
> "e7cab503d1d7d5849b89d2cf0e1ee60d0ef6d012407791b644b9cfc0cc225fdf"
>  inherit autotools-brokensep features_check gettext pkgconfig mime-xdg
> --
> 2.44.4
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#133533):
> https://lists.openembedded.org/g/openembedded-devel/message/133533
> Mute This Topic: https://lists.openembedded.org/mt/122513094/3619737
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [
> ankur.tyagi85@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--0000000000005f08ec0661cb6f77
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-family:verdana,sans-serif">Hello Parth,</div><div class=3D"gmail_default"=
 style=3D"font-family:verdana,sans-serif"><br></div><div class=3D"gmail_def=
ault" style=3D"font-family:verdana,sans-serif">This CVE is resolved since v=
2.2.6 and your change is reverting following fix</div><div class=3D"gmail_d=
efault" style=3D"font-family:verdana,sans-serif"><a href=3D"https://code.vi=
deolan.org/videolan/vlc/-/commit/e96860acd9993f7409d335018987af73ecc3d947">=
https://code.videolan.org/videolan/vlc/-/commit/e96860acd9993f7409d33501898=
7af73ecc3d947</a></div></div><div><br></div><div><div style=3D"font-family:=
verdana,sans-serif" class=3D"gmail_default">Hence, I won&#39;t accept this =
patch.</div><div style=3D"font-family:verdana,sans-serif" class=3D"gmail_de=
fault"><br></div><div style=3D"font-family:verdana,sans-serif" class=3D"gma=
il_default">cheers</div><div style=3D"font-family:verdana,sans-serif" class=
=3D"gmail_default">Ankur</div><br></div><div class=3D"gmail_quote gmail_quo=
te_container"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Nov 30, 2026 at=
 11:46=E2=80=AFPM parth.kansara via openembedded-devel &lt;parth.kansara=3D=
<a href=3D"mailto:einfochips.com@lists.openembedded.org">einfochips.com@lis=
ts.openembedded.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quot=
e" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204)=
;padding-left:1ex">From: Parth Kansara &lt;<a href=3D"mailto:parth.kansara@=
einfochips.com" target=3D"_blank">parth.kansara@einfochips.com</a>&gt;<br>
<br>
Pick the patch from [2], referenced in the [3].<br>
<br>
[1] <a href=3D"https://nvd.nist.gov/vuln/detail/cve-2017-8312" rel=3D"noref=
errer" target=3D"_blank">https://nvd.nist.gov/vuln/detail/cve-2017-8312</a>=
<br>
[2] <a href=3D"https://code.videolan.org/videolan/vlc/-/commit/611398fc8d32=
f3fe4331f60b220c52ba3557beaa" rel=3D"noreferrer" target=3D"_blank">https://=
code.videolan.org/videolan/vlc/-/commit/611398fc8d32f3fe4331f60b220c52ba355=
7beaa</a><br>
[3] <a href=3D"https://security-tracker.debian.org/tracker/CVE-2017-8312" r=
el=3D"noreferrer" target=3D"_blank">https://security-tracker.debian.org/tra=
cker/CVE-2017-8312</a><br>
<br>
Signed-off-by: Parth Kansara &lt;<a href=3D"mailto:parth.kansara@einfochips=
.com" target=3D"_blank">parth.kansara@einfochips.com</a>&gt;<br>
---<br>
=C2=A0.../vlc/vlc/CVE-2017-8312.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0| 43 +++++++++++++++++++<br>
=C2=A0.../recipes-multimedia/vlc/<a href=3D"http://vlc_3.0.24.bb" rel=3D"no=
referrer" target=3D"_blank">vlc_3.0.24.bb</a>=C2=A0 =C2=A0 =C2=A0 |=C2=A0 1=
 +<br>
=C2=A02 files changed, 44 insertions(+)<br>
=C2=A0create mode 100644 meta-multimedia/recipes-multimedia/vlc/vlc/CVE-201=
7-8312.patch<br>
<br>
diff --git a/meta-multimedia/recipes-multimedia/vlc/vlc/CVE-2017-8312.patch=
 b/meta-multimedia/recipes-multimedia/vlc/vlc/CVE-2017-8312.patch<br>
new file mode 100644<br>
index 0000000000..9c760bebf6<br>
--- /dev/null<br>
+++ b/meta-multimedia/recipes-multimedia/vlc/vlc/CVE-2017-8312.patch<br>
@@ -0,0 +1,43 @@<br>
+From 4cf58b781f5b3cf2e02bbc32e8fa455224d4de7f Mon Sep 17 00:00:00 2001<br>
+From: =3D?UTF-8?q?Hugo=3D20Beauz=3DC3=3DA9e-Luyssen?=3D &lt;<a href=3D"mai=
lto:hugo@beauzee.fr" target=3D"_blank">hugo@beauzee.fr</a>&gt;<br>
+Date: Fri, 28 Apr 2017 10:00:11 +0200<br>
+Subject: [PATCH] subtitle: Fix potential heap buffer overflow<br>
+<br>
+Reported-by: Yannay Livneh &lt;<a href=3D"mailto:yannayl@checkpoint.com" t=
arget=3D"_blank">yannayl@checkpoint.com</a>&gt;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Omri Herscovici &lt;<a hre=
f=3D"mailto:omrih@checkpoint.com" target=3D"_blank">omrih@checkpoint.com</a=
>&gt;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Omer Gull &lt;<a href=3D"m=
ailto:omergu@checkpoint.com" target=3D"_blank">omergu@checkpoint.com</a>&gt=
;<br>
+<br>
+CVE: CVE-2017-8312<br>
+Upstream-Status: Backport [<a href=3D"https://code.videolan.org/videolan/v=
lc/-/commit/611398fc8d32f3fe4331f60b220c52ba3557beaa" rel=3D"noreferrer" ta=
rget=3D"_blank">https://code.videolan.org/videolan/vlc/-/commit/611398fc8d3=
2f3fe4331f60b220c52ba3557beaa</a>]<br>
+<br>
+(cherry picked from commit 611398fc8d32f3fe4331f60b220c52ba3557beaa)<br>
+Signed-off-by: Parth Kansara &lt;<a href=3D"mailto:parth.kansara@einfochip=
s.com" target=3D"_blank">parth.kansara@einfochips.com</a>&gt;<br>
+---<br>
+ modules/demux/subtitle.c | 4 ++--<br>
+ 1 file changed, 2 insertions(+), 2 deletions(-)<br>
+<br>
+diff --git a/modules/demux/subtitle.c b/modules/demux/subtitle.c<br>
+index 5d8b6b0763..b201fd8c52 100644<br>
+--- a/modules/demux/subtitle.c<br>
++++ b/modules/demux/subtitle.c<br>
+@@ -1884,7 +1884,7 @@ static int ParseJSS( vlc_object_t *p_obj, subs_prope=
rties_t *p_props,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case &#39;S&#39;:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 shift =3D i=
salpha( (unsigned char)psz_text[2] ) ? 6 : 2 ;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if ( shift =
&gt; line_length )<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0break;<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0continue;<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if( sscanf(=
 &amp;psz_text[shift], &quot;%d&quot;, &amp;h ) )<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+@@ -1923,7 +1923,7 @@ static int ParseJSS( vlc_object_t *p_obj, subs_prope=
rties_t *p_props,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case &#39;T&#39;:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0shift =3D is=
alpha( (unsigned char)psz_text[2] ) ? 8 : 2 ;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if ( shift &=
gt; line_length )<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 bre=
ak;<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 con=
tinue;<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sscanf( &amp=
;psz_text[shift], &quot;%d&quot;, &amp;p_props-&gt;jss.i_time_resolution );=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if( !p_props=
-&gt;jss.i_time_resolution || p_props-&gt;jss.i_time_resolution &lt; 0 )<br=
>
+-- <br>
+2.43.0<br>
+<br>
diff --git a/meta-multimedia/recipes-multimedia/vlc/<a href=3D"http://vlc_3=
.0.24.bb" rel=3D"noreferrer" target=3D"_blank">vlc_3.0.24.bb</a> b/meta-mul=
timedia/recipes-multimedia/vlc/<a href=3D"http://vlc_3.0.24.bb" rel=3D"nore=
ferrer" target=3D"_blank">vlc_3.0.24.bb</a><br>
index 447ab42baa..0fd534f554 100644<br>
--- a/meta-multimedia/recipes-multimedia/vlc/<a href=3D"http://vlc_3.0.24.b=
b" rel=3D"noreferrer" target=3D"_blank">vlc_3.0.24.bb</a><br>
+++ b/meta-multimedia/recipes-multimedia/vlc/<a href=3D"http://vlc_3.0.24.b=
b" rel=3D"noreferrer" target=3D"_blank">vlc_3.0.24.bb</a><br>
@@ -23,6 +23,7 @@ SRC_URI =3D &quot;<a href=3D"https://get.videolan.org/$%7=
BBPN%7D/$%7BPV%7D/$%7BBP%7D.tar.xz" rel=3D"noreferrer" target=3D"_blank">ht=
tps://get.videolan.org/${BPN}/${PV}/${BP}.tar.xz</a> \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 file://0004-Use-packageconfig-to-=
detect-mmal-support.patch \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 file://0005-ioctl-does-not-have-s=
ame-signature-between-glibc-and.patch \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 file://0006-configure-Disable-inc=
ompatible-function-pointer-type.patch \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file://CVE-2017-8312.patch \<br>
=C2=A0&quot;<br>
=C2=A0SRC_URI[sha256sum] =3D &quot;e7cab503d1d7d5849b89d2cf0e1ee60d0ef6d012=
407791b644b9cfc0cc225fdf&quot;<br>
=C2=A0inherit autotools-brokensep features_check gettext pkgconfig mime-xdg=
<br>
-- <br>
2.44.4<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#133533): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-devel/message/133533" rel=3D"noreferrer" target=3D"_blank">https=
://lists.openembedded.org/g/openembedded-devel/message/133533</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122513094/361=
9737" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122513094/3619737</a><br>
Group Owner: <a href=3D"mailto:openembedded-devel%2Bowner@lists.openembedde=
d.org" target=3D"_blank">openembedded-devel+owner@lists.openembedded.org</a=
><br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-devel=
/unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org=
/g/openembedded-devel/unsub</a> [<a href=3D"mailto:ankur.tyagi85@gmail.com"=
 target=3D"_blank">ankur.tyagi85@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div></div>

--0000000000005f08ec0661cb6f77--
