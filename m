Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6188.1796109523314602667
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 23:18:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CNrVeDl2;
 spf=pass (domain: gmail.com, ip: 74.125.224.48, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67990a45e02so11808930d50.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 23:18:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796109522; cv=none;
        d=google.com; s=arc-20260327;
        b=EcygFVFdKKOBBDKiFcbG81ewwuzr2JBgDO45f7/z4JOH9uHDa+dc/KPoCo2cTl9rOX
         iFAm7pFPrl7sKd4HlBl7K0MJgAvhBqDmi2FuJgyTJaD53pp2L8UNTnU548sh3Ujj+oPx
         WkMg3uYY6YxA1c5UEg9lE73mGwmhPlhgvHbU5tTqYEsqHdAIMwSYWZkxDhDD4oFV0mzI
         pJ1Icgi2KJFb6sioa153viM3JtBjK0OC1c2huyUNhcWFGWfYZaUtW/N91Ng+2+52RQdw
         pZRJGL2G9sUk1AQpNBdMWZ5NgL9ynLXXhW3H8VCV7fttCiqmURtaHws3QWdMoh313FRZ
         +zAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GAOMe3rsUUgNTsYAflbWYoxjrIuRR0ir6dDrV2JnPaU=;
        fh=sQq4UwMItvi2zQkbQsQ7gG/lHqOQ30Mc0djsN0hkevw=;
        b=bJAdk5TUqpvadSxTDOcLjVmo7SJBn+GPI+G2gYr7th2lsoimcMODTZJP/YCVIE5lo+
         Y0/IzPfn2N+UXt2CLQyF7RwVCYTqFGiEwcWJhFZ/ZRFVqJuSmNZLL/nrHC7SaqWFFjaE
         1//M+SbkvdW60y0kJo9ZqIqMnMAOZ+mqrZefScTxv9RkVbcK3RIcgds/5NP2JRItJBBp
         yXe0n7R4GxARdxLaWjSy5owDnJ+zerikxQ/Z87AyO7vOTQnIfpPochm9h3yQSvBSXh36
         UlST+YYc4upl92tDBLmwES5LBp6d5BkIJItgXOEpkrMIeF4txW6UjRXHHFOdX/4JF+NJ
         6Log==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109522; x=1796714322; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GAOMe3rsUUgNTsYAflbWYoxjrIuRR0ir6dDrV2JnPaU=;
        b=CNrVeDl2SgqYqVQDh2ei0Sx1o45lVctn3inPlwx2aoAHTWtYO5xT0XX0AQD75eElcG
         8SmxLAx7RCKR5Ai5qNlAtQDlPjS3jtS5dE5PKd0LPGVMXNPocPGBlGSGLxKyQJ6c4poq
         qRRqnjdFiUKDq5DcPwuDdNW+ojQIw0Orj3noPq4afzD8HI/t48Gg2NXVACsD2/b4zMxb
         CNWb0G3uOVrrWuwNZc8hxRpe/epA6R7MvZ3ksSCXUtLD1dl6wNlv0sjq7Z6ebgKo+u/f
         dMcymKnXCBuylxGcfff7H6Xm5FWGPNM3vKnSJyzsOMjeXR0c0tlYtpWn/c1/RxH1oi2f
         2tpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109522; x=1796714322;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GAOMe3rsUUgNTsYAflbWYoxjrIuRR0ir6dDrV2JnPaU=;
        b=eOcuK+nTBEKIGBHRDrM0xhbx79fWjViRnXprk6yesF6aaXVExafS21adg2QhdcH1M1
         Aw2ZcG1oKPmMkN/0/o2GIssQZlLdV4fk/z2tokc+e2y8MDTJyzCLG2aZRZqm86YwbdfV
         4wZrPe8LqHoPgVRfhgjdhkAadbFPIpmxhmo/gw/d+jASc3cmtOXVciDsg1F2PgswAwN+
         ZDE6w3soGdUexQE5I4kVlrckxA3AVNoIxtLx37cDEgFybH/xOW71ZT5Kek8mLkbqkQvc
         Dpm44PTkT20wGKI7wksfWcsoA1/npyHw1g5ODZ9HrHQR+v+hywPxYXBGoKYQHoQLgibZ
         w7QQ==
X-Gm-Message-State: APuU4Z8PoYKtyh0BL54XRPw7xQcdEFYw4e89o230KHk9XDSvKDTJODs2
	1WP80mCQRIISfprhZL5LPmvKkm1KOyD1levYwjP05niV7v5OVA6gZvAFFCzLIqPTWxpJGmb5v1G
	DsY9XYAQaqzRoPTPWeAZVwhMtAwuefEc=
X-Gm-Gg: AZFdTZdZYsnW6caN/mEJt8zp6SMWsVywjLVheWMtNB/hiWGrVjidd0U8Z35Wj4XVxhJ
	S8wFAnik+fj3q5qOCZop4pmC3GoOOSJptrrmVNi6wuOo51uCo594JdYMDzw6kooXjX12CivuWIa
	zpspx4D1Z0B5D+qD/kzbSHGMXz3i2mDbVH5k5V42xtUVCEC2Ni0wiIzkjAXx7PVU0UR/KD7IxP3
	h2yWglW4iEpmwiq/QU96bnqNJnR7RTbvB3mM5YwkFJ0D4w6NvNHejAjCIezzp7CDPa+aFQ6m6Ht
	RATeoEcEwMIvYzLKF/oCEBumES/JCKRwo97vPyeMaK7gddVcg0FHFFZvOpJV0bCjlnOmPxxfZni
	j9v43K6z0evsOuFvXXblh9SlxWn+Cqzc89NwBniLztFZcxkacPEO/2FbjPmMd3gHOHYJ1OiBKzz
	NpIfVjWQas4e55YNT0BiAk1Bavg5pDurlXiLY4IjU6w69/Q9BYD+Np4NGgqXiZS0UjkKt7Q6Sks
	APtstgR8gNWHGRjJln9eWbTskqM5ymS9iwaq7wf6Nw/5dTsqlEclb0vX51Uv7S7XSOx/CsYeysX
	Q1DbWBrUzZIJHCDjysaKJ6743X3Uqn/NFnKwP7Zfi+hoIUJFqn4vIXTyUpPw6jFQLIDCqTWRYk7
	Jyu12uE7T/qR8USoKaUA7KA==
X-Received: by 2002:a05:690e:b8d:b0:679:cc49:55cb with SMTP id
 956f58d0204a3-67df44b8ae6mr18185983d50.99.1796109522271; Mon, 30 Nov 2026
 23:18:42 -0800 (PST)
MIME-Version: 1.0
References: <20261201064921.3966046-1-anuj.mittal@oss.qualcomm.com>
In-Reply-To: <20261201064921.3966046-1-anuj.mittal@oss.qualcomm.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Mon, 30 Nov 2026 23:18:16 -0800
X-Gm-Features: Aa3M54p1HvftL4ScVqK0Zr_2KpGNNMIwylmRPU_X9v6Of-1NUn2fU5O0nLDK_3I
Message-ID: <CAMKF1soCxEhDOvfHqiw0oiB=eQROJ+MeAY4cvaUNtUZ5oCcTwQ@mail.gmail.com>
Subject: Re: [oe] [PATCH] php: fix build of the bundled xxHash with -Og
To: anuj.mittal@oss.qualcomm.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000000d828a06618d5631"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 07:18:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133742

--0000000000000d828a06618d5631
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:49=E2=80=AFPM Anuj Mittal via openembedded-devel
<anuj.mittal=3Doss.qualcomm.com@lists.openembedded.org> wrote:

> From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
>
> With DEBUG_BUILD enabled, php and php-native fail to compile
> ext/hash/hash_xxhash.c with GCC 14 and newer:
>
>   ext/hash/xxhash/xxhash.h:4786:1: error: inlining failed in call to
>   'always_inline' 'XXH3_accumulate_512_sse2': function not considered
>   for inlining
>
> The bundled xxHash marks its XXH3 vector paths always_inline but only
> reaches them through function pointers. It drops the inline hints when
> __NO_INLINE__ is defined (-O0, -fno-inline) but not for -Og, which
> can't be detected at compile time. Upstream xxHash closed this as not
> fixable in code [1] and documents XXH_NO_INLINE_HINTS as the way to
> compile with -Og [2].
>
> Define XXH_NO_INLINE_HINTS when -Og is selected.
>
> [1] https://github.com/Cyan4973/xxHash/issues/943
> [2] https://github.com/Cyan4973/xxHash#binary-size-control
>
> Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
> ---
>  meta-oe/recipes-devtools/php/php_8.6.0.bb | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>
> diff --git a/meta-oe/recipes-devtools/php/php_8.6.0.bb
> b/meta-oe/recipes-devtools/php/php_8.6.0.bb
> index b6cbf02a2f..69eb79a42c 100644
> --- a/meta-oe/recipes-devtools/php/php_8.6.0.bb
> +++ b/meta-oe/recipes-devtools/php/php_8.6.0.bb
> @@ -127,6 +127,18 @@ CFLAGS +=3D " -D_GNU_SOURCE -D_LARGEFILE64_SOURCE -g
> -DPTYS_ARE_GETPT -DPTYS_ARE_S
>  # default when cross compiling
>  # See https://bugs.php.net/bug.php?id=3D60109
>  CFLAGS +=3D " -DHAVE_LIBDL "
> +
> +# The bundled xxHash in ext/hash marks its XXH3 vector paths
> always_inline but
> +# only reaches them through function pointers. It drops the inline hints
> on its
> +# own when __NO_INLINE__ is defined (-O0, -fno-inline) but never for -Og=
,
> and
> +# GCC 14 and newer no longer resolve those indirect calls at -Og, so
> +# hash_xxhash.c fails to build with DEBUG_BUILD. Upstream xxHash closed
> this as
> +# not fixable in code and documents XXH_NO_INLINE_HINTS as the supported
> way to
> +# compile with -Og:
> +# https://github.com/Cyan4973/xxHash/issues/943
> +# https://github.com/Cyan4973/xxHash#binary-size-control


Get rid of these comments, they are already in the commit message.


>
> +CFLAGS +=3D "${@bb.utils.contains('SELECTED_OPTIMIZATION', '-Og',
> '-DXXH_NO_INLINE_HINTS', '', d)}"
>

Perhaps use CFLAGS +=3D "${@oe.utils.vartrue('DEBUG_BUILD',
'-DXXH_NO_INLINE_HINTS=3D1', '', d)}"


> +
>  LDFLAGS +=3D " -ldl "
>  LDFLAGS:append:libc-musl =3D " -lucontext "
>  LDFLAGS:append:riscv64 =3D " -latomic"
> --
> 2.55.0
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#133740):
> https://lists.openembedded.org/g/openembedded-devel/message/133740
> Mute This Topic: https://lists.openembedded.org/mt/122530635/1997914
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [
> raj.khem@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--0000000000000d828a06618d5631
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Nov 30,=
 2026 at 10:49=E2=80=AFPM Anuj Mittal via openembedded-devel &lt;anuj.mitta=
l=3D<a href=3D"mailto:oss.qualcomm.com@lists.openembedded.org">oss.qualcomm=
.com@lists.openembedded.org</a>&gt; wrote:<br></div><blockquote class=3D"gm=
ail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,=
204,204);padding-left:1ex">From: Anuj Mittal &lt;<a href=3D"mailto:anuj.mit=
tal@oss.qualcomm.com" target=3D"_blank">anuj.mittal@oss.qualcomm.com</a>&gt=
;<br>
<br>
With DEBUG_BUILD enabled, php and php-native fail to compile<br>
ext/hash/hash_xxhash.c with GCC 14 and newer:<br>
<br>
=C2=A0 ext/hash/xxhash/xxhash.h:4786:1: error: inlining failed in call to<b=
r>
=C2=A0 &#39;always_inline&#39; &#39;XXH3_accumulate_512_sse2&#39;: function=
 not considered<br>
=C2=A0 for inlining<br>
<br>
The bundled xxHash marks its XXH3 vector paths always_inline but only<br>
reaches them through function pointers. It drops the inline hints when<br>
__NO_INLINE__ is defined (-O0, -fno-inline) but not for -Og, which<br>
can&#39;t be detected at compile time. Upstream xxHash closed this as not<b=
r>
fixable in code [1] and documents XXH_NO_INLINE_HINTS as the way to<br>
compile with -Og [2].<br>
<br>
Define XXH_NO_INLINE_HINTS when -Og is selected.<br>
<br>
[1] <a href=3D"https://github.com/Cyan4973/xxHash/issues/943" rel=3D"norefe=
rrer" target=3D"_blank">https://github.com/Cyan4973/xxHash/issues/943</a><b=
r>
[2] <a href=3D"https://github.com/Cyan4973/xxHash#binary-size-control" rel=
=3D"noreferrer" target=3D"_blank">https://github.com/Cyan4973/xxHash#binary=
-size-control</a><br>
<br>
Signed-off-by: Anuj Mittal &lt;<a href=3D"mailto:anuj.mittal@oss.qualcomm.c=
om" target=3D"_blank">anuj.mittal@oss.qualcomm.com</a>&gt;<br>
---<br>
=C2=A0meta-oe/recipes-devtools/php/<a href=3D"http://php_8.6.0.bb" rel=3D"n=
oreferrer" target=3D"_blank">php_8.6.0.bb</a> | 12 ++++++++++++<br>
=C2=A01 file changed, 12 insertions(+)<br>
<br>
diff --git a/meta-oe/recipes-devtools/php/<a href=3D"http://php_8.6.0.bb" r=
el=3D"noreferrer" target=3D"_blank">php_8.6.0.bb</a> b/meta-oe/recipes-devt=
ools/php/<a href=3D"http://php_8.6.0.bb" rel=3D"noreferrer" target=3D"_blan=
k">php_8.6.0.bb</a><br>
index b6cbf02a2f..69eb79a42c 100644<br>
--- a/meta-oe/recipes-devtools/php/<a href=3D"http://php_8.6.0.bb" rel=3D"n=
oreferrer" target=3D"_blank">php_8.6.0.bb</a><br>
+++ b/meta-oe/recipes-devtools/php/<a href=3D"http://php_8.6.0.bb" rel=3D"n=
oreferrer" target=3D"_blank">php_8.6.0.bb</a><br>
@@ -127,6 +127,18 @@ CFLAGS +=3D &quot; -D_GNU_SOURCE -D_LARGEFILE64_SOURCE=
 -g -DPTYS_ARE_GETPT -DPTYS_ARE_S<br>
=C2=A0# default when cross compiling<br>
=C2=A0# See <a href=3D"https://bugs.php.net/bug.php?id=3D60109" rel=3D"nore=
ferrer" target=3D"_blank">https://bugs.php.net/bug.php?id=3D60109</a><br>
=C2=A0CFLAGS +=3D &quot; -DHAVE_LIBDL &quot;<br>
+<br>
+# The bundled xxHash in ext/hash marks its XXH3 vector paths always_inline=
 but<br>
+# only reaches them through function pointers. It drops the inline hints o=
n its<br>
+# own when __NO_INLINE__ is defined (-O0, -fno-inline) but never for -Og, =
and<br>
+# GCC 14 and newer no longer resolve those indirect calls at -Og, so<br>
+# hash_xxhash.c fails to build with DEBUG_BUILD. Upstream xxHash closed th=
is as<br>
+# not fixable in code and documents XXH_NO_INLINE_HINTS as the supported w=
ay to<br>
+# compile with -Og:<br>
+# <a href=3D"https://github.com/Cyan4973/xxHash/issues/943" rel=3D"norefer=
rer" target=3D"_blank">https://github.com/Cyan4973/xxHash/issues/943</a><br=
>
+# <a href=3D"https://github.com/Cyan4973/xxHash#binary-size-control" rel=
=3D"noreferrer" target=3D"_blank">https://github.com/Cyan4973/xxHash#binary=
-size-control</a></blockquote><div><br></div><div>Get rid of these comments=
, they are already in the commit message.</div><div>=C2=A0</div><blockquote=
 class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px so=
lid rgb(204,204,204);padding-left:1ex"><br>
+CFLAGS +=3D &quot;${@bb.utils.contains(&#39;SELECTED_OPTIMIZATION&#39;, &#=
39;-Og&#39;, &#39;-DXXH_NO_INLINE_HINTS&#39;, &#39;&#39;, d)}&quot;<br></bl=
ockquote><div><br></div><div>Perhaps use CFLAGS +=3D &quot;${@oe.utils.vart=
rue(&#39;DEBUG_BUILD&#39;, &#39;-DXXH_NO_INLINE_HINTS=3D1&#39;, &#39;&#39;,=
 d)}&quot;</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D=
"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-le=
ft:1ex">
+<br>
=C2=A0LDFLAGS +=3D &quot; -ldl &quot;<br>
=C2=A0LDFLAGS:append:libc-musl =3D &quot; -lucontext &quot;<br>
=C2=A0LDFLAGS:append:riscv64 =3D &quot; -latomic&quot;<br>
-- <br>
2.55.0<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#133740): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-devel/message/133740" rel=3D"noreferrer" target=3D"_blank">https=
://lists.openembedded.org/g/openembedded-devel/message/133740</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122530635/199=
7914" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122530635/1997914</a><br>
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

--0000000000000d828a06618d5631--
