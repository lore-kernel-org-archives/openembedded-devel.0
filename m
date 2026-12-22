Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7455.1797980413802483850
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 15:00:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=z7mqHG3H;
 spf=pass (domain: gmail.com, ip: 74.125.224.42, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-681e5bf3614so1284901d50.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 15:00:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797980413; cv=none;
        d=google.com; s=arc-20260327;
        b=KseWMQDTjw1u5cDViwAjFha11JVDoaQTE4iWSPgTE0ENvKuHE9KkI7U5Ug80+D5gDZ
         an4TGr/ta5ReaAPH4pubmakae2q3LONj7jaLxJ5GkPhVRsVRBizRxTYlc3Zn3WmVtIKU
         RrrVkGLidqFWbX/ZG68nBo/Wc9gkYRhPQ4r6uglC/bJ/QbF/o8IGEL6vc/P43fjZt1en
         kFVY/BB40h/VQrTn8AOdYsTE5qmvjj1AC1zHlIV9PzyxjBvfISoYzn0uV61zu8wIgc3M
         +EJLF1XZbg/Z63JA65CE9uxoXQ1OUucYFsyX6HJvhWC2G71l50LFeMVRoU4W0Onu5ItR
         Q8jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6KSQvwJcZLUQ2DohQSWGv/dRqnqb5ggGOJ+jWuutYds=;
        fh=2GLhWM3KoFOXCnDU/RZwLCAFFY/uxUElxuaXneOhTuA=;
        b=rxH+IqCHvH5od84rGZDFP0SEWK6Q3GbC3DWywQdCfz2A7dn494HkcR7ghokD91h0OJ
         AqcJuseG1T5Nb0D9S2/68lYCl12lrFpuJFBdrk6+IeQpK1aunuIyqTmGHwT6HnH1vXNL
         40AOtjD5kqh8jWkQfcy1BS0KnJnyZCyH6mE8bd0qxkaVJ3Mz5cPk4/kp5OVUbiwzjC5i
         K9+oxtxh82Vp69ucaSXtcKMVHppp28K6MbYhFenzdmMFfwGEs3oUOkHXXQBMJer4Q4nj
         pBL3sSSBPeDQl8EV2ifq1UHj06OxhCtxxJPaG4FQNWBazR/PdjRFanaWT3fR6LjHBfU9
         Zjpg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980413; x=1798585213; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6KSQvwJcZLUQ2DohQSWGv/dRqnqb5ggGOJ+jWuutYds=;
        b=z7mqHG3Hul5rgovbF1GLTsagKQ4nF12gsrAl1Wb01MXmhFK3elV9lPUVuE7ewzqr7V
         XJAyfGdkjIOh7leUubE9FEE5WMlOo04eNUSydmEgpL4jkNka5x+4jbHuJHfBXnXqbTtA
         v222CTNbwklR65uWcUNQsZnIsH6ow6z1iS2+oS5K7ieghKoJyvz2We1vSZKTmtc5Q0TT
         XW7Mm9TYXKncghyFJFvQUXv2ECEe8U/ufpPWaPo9CPduuzBhi7eOUXpybuVW3lf5mzin
         DCGLt/GPGMZbDAyGN9EvN1131ocDSi2kNEaDziECuUJKE9e/R+VVf1O1uoEGVj6QxS70
         Vdzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980413; x=1798585213;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6KSQvwJcZLUQ2DohQSWGv/dRqnqb5ggGOJ+jWuutYds=;
        b=FEI8+Ih1ntw4kGXh8JGnnpN69vhloywSVCmH/A2fTmL5i5XkwPw+KIz0ECOO1yOw9B
         cr/E5LoJzZ/BSttMBPd6bYPNyrbHpsCHFe+mOteaCyGmXlsI5q0H0wx38Q79WBfyoB4P
         lh2rqOvR1mb8QmWjcVFJU1vknVSa8m0I8f9chh6p0t3CJ5r6t/kERx8lQ/9FTiUNV9Ms
         pqpISvqPSJqliA1RDOJthIMdcvUelq08FNYMzMcjDHiJCT6sw1Xj/ZwtQRJ9TDpaf9bb
         yNeBcoXAzdCJEy9FU8yQPJFgr/zPt+0BAFjZqubztSuiaUcJJL4CsK0PRtIfEKhjwfno
         dEJw==
X-Gm-Message-State: AB4q+uFHPsG8oeOkqHFq0/WUgJG0mfnYASKgWE4ctJe7Fu3Hwhoh555w
	cSIs1wEbD+sHkaIUICaDLz3JT+tDnKkj2ks+Sam6VgmXxPwJ3EC58kU9pfEA4KmCz2YPnIkXTxm
	bHGBv2xNtMsp/zUr9mZ9Fs0ZYWu/31vk=
X-Gm-Gg: AZFdTZfconrYVWschxGtwIh3Y7IhSithY5Moz/pYGl7Tws0kyptZOkFjzNxB8bJpOzk
	brEUladxwqMUxcPBkeFFW+b+nsYCMbdDyYTysc35EXWVGKq3ZgXmKqa86PZAakjcSbMKfwY5juJ
	YOW6o2iYYsswpINTNBV6bUze0B30n1p+7I31mZORwKPHBPMU7sdfKACgz5xwiPfSCHNFvr5nl7Y
	T/sE8Dw5QYf9zOoj3PV0C6N7eV2RS0+gJF5Og8Uzvn9RGt+hzf9bRvxQSSBR5BUP9jtsl/TkLXW
	52c/ZiltUTJdpdilMFAZZ0FOCkRY1sn4u0Y5koyYiU/z9RhT9ZzCmCUkz5/KRTsK0/B5wwmfVkb
	vo7HfS60bHEq6w5pEm5A3zvHt30iNbhK8NyIAijGlyf4odQwKlddW3VQQpiUp+LoJ0iXm6oUhrn
	JIU32tcIMcUpsHANXT0SqMu6p0tFHGxPUwpyhMtPVhJtpttO8tFZV8+ohf6iLVtpvTrcyiGf0oR
	NJRKMJ4tD0zVUVAgtjaYK7yWiBlbrkIhRAZx/8OTKUH5MwssFRwN9hFXaZ5iTTm+QUztqQELPAX
	i5HH6Cip8NWzLv5DJjk0EkUHZiseebghNaeWTvJsRNh8qnxU6g0YxplaoKaB926yEXuoH5hf/hT
	KjPJuis7Q
X-Received: by 2002:a05:690e:80f:20b0:682:88f:1334 with SMTP id
 956f58d0204a3-6820e99ad24mr865549d50.2.1797980411670; Tue, 22 Dec 2026
 15:00:11 -0800 (PST)
MIME-Version: 1.0
References: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de> <20261222-to-meta-python-v1-2-c8dba9241292@roosesweb.de>
In-Reply-To: <20261222-to-meta-python-v1-2-c8dba9241292@roosesweb.de>
From: Khem Raj <raj.khem@gmail.com>
Date: Wed, 23 Dec 2026 07:00:00 +0800
X-Gm-Features: Aa3M54qSXdRN0QWIZXM2ZgQOYe9SXnFSF-DTF185M1xJan8BFUlCrE2zwcZyZMI
Message-ID: <CAMKF1soALSSSd6zqAL3X-NbGk6Y2dppBQzqe8SRxjT4pStrZiw@mail.gmail.com>
Subject: Re: [oe] [meta-python][PATCH 02/12] python3-pycryptodomex: add recipe
To: devnull+thomas.roosesweb.de@kernel.org
Cc: OpenEmbedded Devel List <openembedded-devel@lists.openembedded.org>, 
	Thomas Roos <thomas@roosesweb.de>
Content-Type: multipart/alternative; boundary="000000000000c0356c066340ef56"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 23:00:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134892

--000000000000c0356c066340ef56
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Can you check if these recipes can be upgraded or fixed to not need it

On Wed, Dec 23, 2026, 1:12=E2=80=AFAM Thomas Roos via B4 Relay via
openembedded-devel <devnull+thomas.roosesweb.de=3D
kernel.org@lists.openembedded.org> wrote:

> From: Thomas Roos <thomas@roosesweb.de>
>
> openembedded-core dropped the recipe with the upgrade of pycryptodome to =
4.
> reolink-aio and other packages still import the Cryptodome namespace.
>
> AI-Generated: Claude Code
> Signed-off-by: Thomas Roos <thomas@roosesweb.de>
> ---
>  .../python/python3-pycryptodomex_3.24.2.bb         | 32
> ++++++++++++++++++++++
>  1 file changed, 32 insertions(+)
>
> diff --git a/meta-python/recipes-devtools/python/
> python3-pycryptodomex_3.24.2.bb b/meta-python/recipes-devtools/python/
> python3-pycryptodomex_3.24.2.bb
> new file mode 100644
> index 0000000000..782dc47887
> --- /dev/null
> +++ b/meta-python/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb
> @@ -0,0 +1,32 @@
> +SUMMARY =3D "Cryptographic library for Python (Cryptodome namespace)"
> +DESCRIPTION =3D "PyCryptodomex is PyCryptodome installed under the
> Cryptodome \
> +package name, independent of the old PyCrypto library. PyCryptodome 4.x =
\
> +is only released as pycryptodome (Crypto namespace); the 3.x branch of \
> +pycryptodomex still gets security fixes, and packages such as reolink-ai=
o
> \
> +import Cryptodome."
> +HOMEPAGE =3D "https://www.pycryptodome.org"
> +LICENSE =3D "BSD-2-Clause AND Unlicense"
> +LIC_FILES_CHKSUM =3D
> "file://LICENSE.rst;md5=3D29242a70410a4eeff488a28164e7ab93"
> +
> +SRC_URI[sha256sum] =3D
> "e4dbc29e2575365d15e272f769329106277649aea081e2119cf43d66950f8f8f"
> +
> +inherit pypi python_setuptools_build_meta
> +
> +CVE_PRODUCT =3D "pycryptodome:pycryptodome pycryptodome:pycryptodomex"
> +
> +RDEPENDS:${PN} +=3D "\
> +    python3-cffi \
> +    python3-ctypes \
> +"
> +
> +PACKAGES =3D+ "${PN}-tests"
> +
> +FILES:${PN}-tests =3D " \
> +    ${PYTHON_SITEPACKAGES_DIR}/Cryptodome/SelfTest/ \
> +"
> +
> +RDEPENDS:${PN}-tests +=3D "\
> +    python3-unittest \
> +"
> +
> +BBCLASSEXTEND =3D "native nativesdk"
>
> --
> 2.56.1
>
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#134869):
> https://lists.openembedded.org/g/openembedded-devel/message/134869
> Mute This Topic: https://lists.openembedded.org/mt/122899548/1997914
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [
> raj.khem@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--000000000000c0356c066340ef56
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Can you check if these recipes can be upgraded or fixed t=
o not need it</div><br><div class=3D"gmail_quote gmail_quote_container"><di=
v dir=3D"ltr" class=3D"gmail_attr">On Wed, Dec 23, 2026, 1:12=E2=80=AFAM Th=
omas Roos via B4 Relay via openembedded-devel &lt;devnull+<a href=3D"http:/=
/thomas.roosesweb.de">thomas.roosesweb.de</a>=3D<a href=3D"mailto:kernel.or=
g@lists.openembedded.org">kernel.org@lists.openembedded.org</a>&gt; wrote:<=
br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8e=
x;border-left:1px solid rgb(204,204,204);padding-left:1ex">From: Thomas Roo=
s &lt;<a href=3D"mailto:thomas@roosesweb.de" target=3D"_blank" rel=3D"noref=
errer">thomas@roosesweb.de</a>&gt;<br>
<br>
openembedded-core dropped the recipe with the upgrade of pycryptodome to 4.=
<br>
reolink-aio and other packages still import the Cryptodome namespace.<br>
<br>
AI-Generated: Claude Code<br>
Signed-off-by: Thomas Roos &lt;<a href=3D"mailto:thomas@roosesweb.de" targe=
t=3D"_blank" rel=3D"noreferrer">thomas@roosesweb.de</a>&gt;<br>
---<br>
=C2=A0.../python/<a href=3D"http://python3-pycryptodomex_3.24.2.bb" rel=3D"=
noreferrer noreferrer" target=3D"_blank">python3-pycryptodomex_3.24.2.bb</a=
>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 32 ++++++++++++++++++++++<br>
=C2=A01 file changed, 32 insertions(+)<br>
<br>
diff --git a/meta-python/recipes-devtools/python/<a href=3D"http://python3-=
pycryptodomex_3.24.2.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">py=
thon3-pycryptodomex_3.24.2.bb</a> b/meta-python/recipes-devtools/python/<a =
href=3D"http://python3-pycryptodomex_3.24.2.bb" rel=3D"noreferrer noreferre=
r" target=3D"_blank">python3-pycryptodomex_3.24.2.bb</a><br>
new file mode 100644<br>
index 0000000000..782dc47887<br>
--- /dev/null<br>
+++ b/meta-python/recipes-devtools/python/<a href=3D"http://python3-pycrypt=
odomex_3.24.2.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">python3-p=
ycryptodomex_3.24.2.bb</a><br>
@@ -0,0 +1,32 @@<br>
+SUMMARY =3D &quot;Cryptographic library for Python (Cryptodome namespace)&=
quot;<br>
+DESCRIPTION =3D &quot;PyCryptodomex is PyCryptodome installed under the Cr=
yptodome \<br>
+package name, independent of the old PyCrypto library. PyCryptodome 4.x \<=
br>
+is only released as pycryptodome (Crypto namespace); the 3.x branch of \<b=
r>
+pycryptodomex still gets security fixes, and packages such as reolink-aio =
\<br>
+import Cryptodome.&quot;<br>
+HOMEPAGE =3D &quot;<a href=3D"https://www.pycryptodome.org" rel=3D"norefer=
rer noreferrer" target=3D"_blank">https://www.pycryptodome.org</a>&quot;<br=
>
+LICENSE =3D &quot;BSD-2-Clause AND Unlicense&quot;<br>
+LIC_FILES_CHKSUM =3D &quot;file://LICENSE.rst;md5=3D29242a70410a4eeff488a2=
8164e7ab93&quot;<br>
+<br>
+SRC_URI[sha256sum] =3D &quot;e4dbc29e2575365d15e272f769329106277649aea081e=
2119cf43d66950f8f8f&quot;<br>
+<br>
+inherit pypi python_setuptools_build_meta<br>
+<br>
+CVE_PRODUCT =3D &quot;pycryptodome:pycryptodome pycryptodome:pycryptodomex=
&quot;<br>
+<br>
+RDEPENDS:${PN} +=3D &quot;\<br>
+=C2=A0 =C2=A0 python3-cffi \<br>
+=C2=A0 =C2=A0 python3-ctypes \<br>
+&quot;<br>
+<br>
+PACKAGES =3D+ &quot;${PN}-tests&quot;<br>
+<br>
+FILES:${PN}-tests =3D &quot; \<br>
+=C2=A0 =C2=A0 ${PYTHON_SITEPACKAGES_DIR}/Cryptodome/SelfTest/ \<br>
+&quot;<br>
+<br>
+RDEPENDS:${PN}-tests +=3D &quot;\<br>
+=C2=A0 =C2=A0 python3-unittest \<br>
+&quot;<br>
+<br>
+BBCLASSEXTEND =3D &quot;native nativesdk&quot;<br>
<br>
-- <br>
2.56.1<br>
<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#134869): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-devel/message/134869" rel=3D"noreferrer noreferrer" target=3D"_b=
lank">https://lists.openembedded.org/g/openembedded-devel/message/134869</a=
><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122899548/199=
7914" rel=3D"noreferrer noreferrer" target=3D"_blank">https://lists.openemb=
edded.org/mt/122899548/1997914</a><br>
Group Owner: <a href=3D"mailto:openembedded-devel%2Bowner@lists.openembedde=
d.org" target=3D"_blank" rel=3D"noreferrer">openembedded-devel+owner@lists.=
openembedded.org</a><br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-devel=
/unsub" rel=3D"noreferrer noreferrer" target=3D"_blank">https://lists.opene=
mbedded.org/g/openembedded-devel/unsub</a> [<a href=3D"mailto:raj.khem@gmai=
l.com" target=3D"_blank" rel=3D"noreferrer">raj.khem@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div>

--000000000000c0356c066340ef56--
