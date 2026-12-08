Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10392.1796729085785478733
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:24:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mvista.com header.s=google header.b=eMHM/kn7;
 spf=pass (domain: mvista.com, ip: 209.85.218.41, mailfrom: rsangam@mvista.com)
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5552e47aa3so285043266b.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 03:24:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796729084; cv=none;
        d=google.com; s=arc-20260327;
        b=Uv8g3EirvO/6xUsVKP8kTUDVGPJFRFawAo04HoSuGCl5dgLzQfzG7oRM8xnvze8Er7
         Vh9tgTqzKOB5wiiaJ8H5VzApKseR8hTAqyu3AviYEp5YHkgXHdoTGpwpPFJ/vec/E0p/
         MR0N2moiz0Mdcykt3jduatbcgDhe4hy6t6YN/tdghPrKJe+sIR8DMxpWHn2aeuKDcYnu
         C1/9SljprOnIkU9EJFtue+golPbjxrQK5/qW9YRSFVd2JB6PzHfxkOeUomOjnVdeAM1u
         dIyCJC846Hkr1HINIID2f5W2c4169ZpmRwHJgEINjkuyFCyD/Pq6coRD//cmHjdYUoRz
         391Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Fs0DIDC2XHW3y7EeJNZfAZuifkYXOgSI6f7f+QR3gDs=;
        fh=i0UEVGX6XKvJAmzXVKuwop3O/ShkJNeDIU5NtFbZzgQ=;
        b=W7PqoEA7ReMZVJZZ8l2rZqqaKlF/Zk3oqE9JqSNGXUelIzAbdxOoaxt0cdzytXyLs+
         DIoUjkIUUfVZDEmJ6grON8YCSJcXnOhqGvtOTvfoDZULoAYakseU0osfY02LC9eMNE5f
         tLrDRS0MzQE9s3z57rPgf684yIaFOwfqH/dV3Wnh9pJIB+7ZCFo1YC17ni0ZsIz9nnSA
         simDIJrhdM2qsfm2mBdIlZ/yixoiU68zG4XC895FAJqxhypYarciLyaZcYfrLBCmqQDE
         Nih0oJlIiSHq6m9B/MTFQp5zqyUIFXIUQxiu1ckI3tXhgVp5tKgpoTSkjo6Q4UnY/c7o
         kQXA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1796729084; x=1797333884; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fs0DIDC2XHW3y7EeJNZfAZuifkYXOgSI6f7f+QR3gDs=;
        b=eMHM/kn770ho4YDnisKSEuMZsZoolIS9aHTcDbofqWdKCg4doWHteM9ogfAnJManRn
         Luf12k4hW6RBDW6ov2022ATwqgoqoF/MlfUq2h0p/IDX99aLDRV731RYTGhuB+VrWmAG
         ntpgk2+IVU0Pb8+bHmiu55K6u6vqnjjeSZfIc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729084; x=1797333884;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Fs0DIDC2XHW3y7EeJNZfAZuifkYXOgSI6f7f+QR3gDs=;
        b=tPud1gsa9FX4AaFqq5qdxLm6a/yPVbOwBUacDyRlR8nL9VxexbmnlG2CEZ4e/0Lu95
         f4lmdcuuvtAF6Krlhq8rAYrLA21bpRblWCGvI0GfkmN13Huv8A8FF1RvVI9Xm+5/RxeM
         /YJX9bFPq2BpqUq/uKRzcLO0Gh3lJiTnEpM6bsSWox4i51bALvRFK+HEvI9JNdphwcMK
         41kNha3wggrcJy9nWbRAVluds660iYVTVETVhaQ99t83N3AKee7g88CEbgJohywOdCc4
         vSgh/ecYKXhu2xNaZlgh4hRsIQAdhl+SCxnx+FMcGg9YuoTcDOQMYLM/Q7j6xjMOyM9p
         LLdg==
X-Gm-Message-State: APuU4Z8nogzOV44uHbmfL9yTlseV7CPUAk2TW6bWX6F+6lP+yKwpsVKO
	W4xpUILGpeA+onMHVctDykOdMnainevFgq5jrSm+QdKDQO1jq5IPb6/HDfS/TefhD3oofzV38al
	lbbePRcRfFuKZyZnovJn3bRQOAFUgA1w1iS4XQJm7BzyQZFgRKSCb5BUhoA==
X-Gm-Gg: AZFdTZchrK0a/u0ViH/S0CclK9uUM1EEkarCrPMvy0nTdGFjgWyvuH6SLm84YDk6wMO
	P9q3HYi3cG+LeEUXwuqsY4ODs6XBJUjjP3hKVr8bI7gi3qJYbCjNcL2cZFWDyP5ZZVNBsMs5ICQ
	X5NBcLL6S138ZvsyQMXS4wYmn23wTUDW4n6lq5RyKpJTbszAHrIdhPfU2knfoXr9WULXRQuXKTn
	PCaScvgsO8HkiKKvgmf4KNjvehbgRzwDjA++67B0BuDcGveYsE2leXK+fy3LZncyuRngMPY64Lm
	B+ni6rJWN0x+8+RV37p90V2zLPg0tUuiQ5faJozVV6SGzqIe5YmhCvObB+e8/p0zw/dlW0Lv6cl
	8QwnW6KYKotG6au5EXQJ2m0zHHuoIaU39ktaXh9eIk9fnLCOEeJ2N4fE4dwnIyT4vhcVXPg==
X-Received: by 2002:a17:907:1810:b0:c54:9fc0:dfc9 with SMTP id
 a640c23a62f3a-c549fc0e13emr754693266b.13.1796729083952; Tue, 08 Dec 2026
 03:24:43 -0800 (PST)
MIME-Version: 1.0
References: <20261201074220.264375-1-rsangam@mvista.com> <CA+s=J=xT8XAbqpCMqZJtLt=HBSJHwqLzbChmOGwxcSnBg_0uiw@mail.gmail.com>
In-Reply-To: <CA+s=J=xT8XAbqpCMqZJtLt=HBSJHwqLzbChmOGwxcSnBg_0uiw@mail.gmail.com>
From: Rohini Sangam <rsangam@mvista.com>
Date: Tue, 8 Dec 2026 16:54:31 +0530
X-Gm-Features: Aa3M54pUBCrZCjOo0XSUZK3xdnVF_Bb127i136zLBEg-O9nHzTF6UXCo5lmprog
Message-ID: <CAL7QmvB1aYprMOOC4Rm_pNq5=gOP8SX6uf5n--FL31fGg71O8Q@mail.gmail.com>
Subject: Re: [oe] [meta-python][scarthgap][PATCH] python3-pillow: Security fix
 for CVE-2026-59197.patch
To: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
Cc: openembedded-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000ce95f006621d9600"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 11:24:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134232

--000000000000ce95f006621d9600
Content-Type: text/plain; charset="UTF-8"

>
> This is not same as upstream patch. Please share how this was tested.


> > +
> > +
> > + class RankFilter(Filter):
> > +diff --git a/src/libImaging/Filter.c b/src/libImaging/Filter.c
> > +index 4dcd368ca..f1d75fa3f 100644
> > +--- a/src/libImaging/Filter.c
> > ++++ b/src/libImaging/Filter.c
> > +@@ -57,6 +57,11 @@ ImagingExpand(Imaging imIn, int xmargin, int
> ymargin) {
> > +     if (xmargin < 0 && ymargin < 0) {
> > +         return (Imaging)ImagingError_ValueError("bad kernel size");
> > +     }
> > ++
> > ++    int margin = xmargin > ymargin ? xmargin : ymargin;
> > ++    if (margin > INT_MAX / (margin * (int)sizeof(FLOAT32))) {
> > ++        return (Imaging)ImagingError_ValueError("filter size too
> large");
> > ++    }
> > +
>

I took reference from the Redhat package. Ref link:
https://access.redhat.com/errata/RHSA-2026:48021



> This would also need:
> https://github.com/python-pillow/Pillow/commit/89ef6b1a17


Yes. I apologize for missing the above patch. I will update and send the
revised patch.

Regards,
Rohini

>
>
>

--000000000000ce95f006621d9600
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><div class=3D"gmail_quote gmail=
_quote_container"><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px=
 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><br>
This is not same as upstream patch. Please share how this was tested.=C2=A0=
</blockquote><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px =
0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
<br>
&gt; +<br>
&gt; +<br>
&gt; + class RankFilter(Filter):<br>
&gt; +diff --git a/src/libImaging/Filter.c b/src/libImaging/Filter.c<br>
&gt; +index 4dcd368ca..f1d75fa3f 100644<br>
&gt; +--- a/src/libImaging/Filter.c<br>
&gt; ++++ b/src/libImaging/Filter.c<br>
&gt; +@@ -57,6 +57,11 @@ ImagingExpand(Imaging imIn, int xmargin, int ymarg=
in) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0if (xmargin &lt; 0 &amp;&amp; ymargin &lt; 0) {<b=
r>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return (Imaging)ImagingError_ValueE=
rror(&quot;bad kernel size&quot;);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; ++<br>
&gt; ++=C2=A0 =C2=A0 int margin =3D xmargin &gt; ymargin ? xmargin : ymargi=
n;<br>
&gt; ++=C2=A0 =C2=A0 if (margin &gt; INT_MAX / (margin * (int)sizeof(FLOAT3=
2))) {<br>
&gt; ++=C2=A0 =C2=A0 =C2=A0 =C2=A0 return (Imaging)ImagingError_ValueError(=
&quot;filter size too large&quot;);<br>
&gt; ++=C2=A0 =C2=A0 }<br>
&gt; +<br></blockquote><div><br></div><div>I took reference from the Redhat=
 package. Ref link:=C2=A0<a href=3D"https://access.redhat.com/errata/RHSA-2=
026:48021">https://access.redhat.com/errata/RHSA-2026:48021</a>=C2=A0</div>=
<div><br></div><div><br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:=
1ex">
<br>
This would also need: <a href=3D"https://github.com/python-pillow/Pillow/co=
mmit/89ef6b1a17" rel=3D"noreferrer" target=3D"_blank">https://github.com/py=
thon-pillow/Pillow/commit/89ef6b1a17</a></blockquote><div><br></div><div>Ye=
s. I apologize for missing the above patch. I will update and send the revi=
sed patch.=C2=A0</div><div><br></div><div>Regards,<br></div><div>Rohini</di=
v><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;borde=
r-left:1px solid rgb(204,204,204);padding-left:1ex"><br><br>
</blockquote></div></div>

--000000000000ce95f006621d9600--
