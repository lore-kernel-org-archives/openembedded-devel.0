Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1349.1796415600553174730
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 12:20:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=NcDuYj1X;
 spf=pass (domain: gmail.com, ip: 209.85.128.176, mailfrom: raj.khem@gmail.com)
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b0d126f631so12321837b3.2
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 12:20:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796415600; cv=none;
        d=google.com; s=arc-20260327;
        b=gG3K/PkManIISpODPUIaDTYxnifYiOrSCrEnUrMDUmTenOpSe69vCWE+WU0bjTvQyD
         0TQXC8pvRKg/wmux2VrkBsiVa3b7hVNEQ9BVGEXOzAnXXZUksd21pDidrRqBhEpzg8NN
         T4hpKefwRBkrmwzXfoxM905UNVs6RrvIOdiWkny7FNf7XRTKOoMjpeLT/e/lBKK9yOgz
         DrdX7kvbgkg97NjZR2PLqiURSJfDKqRtSKyiq83uofy6y6rY8uGDp5WYhc9RpQwCt4Fm
         l3r2+TBnHHp4M+HTD6Jrn5zolG9X5TH7ocqrYAOPgAzi0UIfDytRPLGMYg20PA8Rf3Bk
         9aEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=pjBmNy4SpdLuXd5HmQkpvDfEMcLpPaPiHBgi0QpUWiw=;
        fh=ikWBJdWBC/PXbuXeB70BlsqIuEIT8BapYYQHblBNljA=;
        b=G1nI37+PSWyG9F8kMfqjWI56q6e8zGNXf5RUwB9vIw9JmJWPAficw+cLrBbs1D+Mju
         FNUB1x7AvNRWpQRr8UwsWCDC+LR7I0b4PgHNTToyUiy5XStLzbn8z2tponMLlY4QABZi
         Z9yCIQbINgZiCHWOpCcOv7q5tnL/U9aEn+nkQUmvngkiJuY4NU0H9vvybJ6tZga4juoC
         NIgjt/0SaAeGDTXgOUo7l09Fo+UALXJlu9bPFBSQ9pbbpPBNp4rS7mIymIKiJfLFAyRr
         6puPaunGpbUehdBqdvqm/z7grJhYdSXNA9ikMQh/SNq5dY+tTcvVmH+W4ToajeCPX/Ta
         EpMA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796415600; x=1797020400; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pjBmNy4SpdLuXd5HmQkpvDfEMcLpPaPiHBgi0QpUWiw=;
        b=NcDuYj1X0jIL9TG8Jme2B34JgotHbVxsk07IyHFBylPknMKoJGgmT0/h01+3Su9MHK
         QMXvD/5Cjh7+yAGCVZnZ/C/od6++gq4aqPmY1IqoQHCT5HEk28ZQIPu559OqD2CoiE2Q
         WQk75dAVLoqL3GRwDBup9y+VZvmGb1WeBBS1Bo7Kp3uy2bs5Jl5R2omsIGni3md00WDF
         lWBcL7GwV50kU8JAnuGM6GShyaA5L/hCIcz+EPCHNNAoBxlI0OaNWfSeNE0cjcB2dRmd
         KGgNdRkaujDc48U3/DK+jEnSgclzQk1zKMequiNTJOnnfwG7nVAVn9G3/LPlIrPvnhuK
         BzLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796415600; x=1797020400;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pjBmNy4SpdLuXd5HmQkpvDfEMcLpPaPiHBgi0QpUWiw=;
        b=ATUoBmBrtv3nUhvauYiJVKS8hJiWu7HLdwCKKgXz9jSjc9CW8HYYDxhnD5b1ACvA62
         VvqfDERU+cJ8R4vvNi2tMwfo4Iw4ogNvSiTF9KM6eJ6mT0kOtgqIpIgMeLKBP9UBOLuj
         yVSwcq/Taj+/nFtcYDs3G6l3eDhmrxAPDksmpfl+h4pYyPzntXOVbsqDjPtFlNBtx+6P
         OrT+sIPvVrgbrzUxRoN1T9Tz7U3o6lQrXduKGJCqOeU+heTNrwDfEE5VnRiGVMFoK/Rw
         GkdQyvQlW+0bM3nSuX6r5qifJcIQ5bX8fQ9XUQPPtwdysw9L2mhoSmLjXTZ1HqHYld/p
         u+SA==
X-Gm-Message-State: AB4q+uFKowocGdf/nl6krJx2tQZNpKJJEqD/AE7E59hph3Dz9oVJX3v0
	VwSZ+b/7+2MsAoTsfEwcX5i/uFsZAQEO/VZsJwn9SKSRkXHl796sehBT/KH5PW/p4pLjwLpVfv2
	2HAv0/2Xrj4unvGhjWj50dAEx+jXT5RY=
X-Gm-Gg: AZFdTZciH29LFc1RoT2EPtrJR/aoJUf5ACqwpl3q9S8JeQ3R96euWWXN6U1vUdvS29G
	kXmdPbWT06o6ZvX5lWQTBsI/nD7zDWP43UfyZ9APm1Njdn/wvuyRJ3ZtBt2CMdID0eecCibUtBY
	JCQlvU4ccfH0iBOEdlj8qZeuDNs5K79eyBdjNZ+sG2YhQb5hSNhd2iWCo0risFhFhx3mlK/grmL
	nK8MkTABxEQdE646jWX/yEMlmtzke9ySKONMq7kIhfuTgYIC/ceH1DrFEM47uIxpogHW/C1opv0
	C48JZ4k4SUmQeN3BVPnwBanCJvQLdlKKp/JtG7mJkOjaaL8K421hqzN+uukIVP5iZoLNZ7iq9Na
	NRJ0oRE3F1wz9JnSczCnwWdh3swmZhBDkeFyHaqjEHEyXa8HUe+LLmws0KwIIfS8X8SlIPtbBb9
	OpGADfkRxD10AVVFc32F4lIyovW1ICZanE2uZL80PbGvjUNB9ZXsW5KjvDxUo1Fn0DlZF/T1yU0
	t3uMAcRar23piWUe+q0dRouTvP5bx/dzRwePbN+vzkfFMIQoKJfBbskX4kL4bbMJCQQhThoCP6V
	WlkepJjqjYGKs97X8eSXlMQfrmgpv/aF0Q23wRET09clDieKsHYW3KBssyJJRpY+sMK2TrK2FRJ
	QB2ng2z/2
X-Received: by 2002:a05:690c:688e:b0:8b4:c1ef:98a2 with SMTP id
 00721157ae682-8b660de89fdmr17074217b3.65.1796415599441; Fri, 04 Dec 2026
 12:19:59 -0800 (PST)
MIME-Version: 1.0
References: <20261204174512.906391-1-colin.mcallister@garmin.com>
In-Reply-To: <20261204174512.906391-1-colin.mcallister@garmin.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Fri, 4 Dec 2026 12:19:47 -0800
X-Gm-Features: Aa3M54px4labYp0KyK4EF4JNbgZbf_Ju4zYCCE6Vv57zwA8zr3Iucx87dNbUipM
Message-ID: <CAMKF1spKU3zC45Dr4QrywuXwUHX3cA7HTa08G4PEqxEn01M16g@mail.gmail.com>
Subject: Re: [oe] [PATCH] python3-gcovr: Add missing runtime dep
To: colin.mcallister@garmin.com
Cc: OpenEmbedded Devel List <openembedded-devel@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="000000000000ac7e110661d499b7"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 20:20:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134088

--000000000000ac7e110661d499b7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Colin

Patchwork.yoctoproject.org did not catch this patch. Perhaps it need [me
ta-oe] in subject field

On Fri, Dec 4, 2026, 12:09=E2=80=AFPM Colin McAllister via openembedded-dev=
el
<colin.mcallister=3Dgarmin.com@lists.openembedded.org> wrote:

> tomllib is imported by the gcovr module so it should be listed as a
> runtime dependency.
>
> Signed-off-by: Colin Pinnell McAllister <colin.mcallister@garmin.com>
> ---
>  meta-python/recipes-devtools/python/python3-gcovr_8.8.bb | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/meta-python/recipes-devtools/python/python3-gcovr_8.8.bb
> b/meta-python/recipes-devtools/python/python3-gcovr_8.8.bb
> index cdfc007986..3af6a951f9 100644
> --- a/meta-python/recipes-devtools/python/python3-gcovr_8.8.bb
> +++ b/meta-python/recipes-devtools/python/python3-gcovr_8.8.bb
> @@ -26,6 +26,7 @@ RDEPENDS:${PN} +=3D " \
>      python3-multiprocessing \
>      python3-pygments \
>      python3-setuptools \
> +    python3-tomllib \
>  "
>
>  BBCLASSEXTEND =3D "native nativesdk"
> --
> 2.56.1
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#134086):
> https://lists.openembedded.org/g/openembedded-devel/message/134086
> Mute This Topic: https://lists.openembedded.org/mt/122597766/1997914
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [
> raj.khem@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--000000000000ac7e110661d499b7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Colin=C2=A0<div dir=3D"auto"><br></div><div dir=3D"auto">=
<a href=3D"http://Patchwork.yoctoproject.org">Patchwork.yoctoproject.org</a=
> did not catch this patch. Perhaps it need [me ta-oe] in subject field=C2=
=A0</div></div><br><div class=3D"gmail_quote gmail_quote_container"><div di=
r=3D"ltr" class=3D"gmail_attr">On Fri, Dec 4, 2026, 12:09=E2=80=AFPM Colin =
McAllister via openembedded-devel &lt;colin.mcallister=3D<a href=3D"mailto:=
garmin.com@lists.openembedded.org">garmin.com@lists.openembedded.org</a>&gt=
; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px=
 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">tomllib=
 is imported by the gcovr module so it should be listed as a<br>
runtime dependency.<br>
<br>
Signed-off-by: Colin Pinnell McAllister &lt;<a href=3D"mailto:colin.mcallis=
ter@garmin.com" target=3D"_blank" rel=3D"noreferrer">colin.mcallister@garmi=
n.com</a>&gt;<br>
---<br>
=C2=A0meta-python/recipes-devtools/python/<a href=3D"http://python3-gcovr_8=
.8.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">python3-gcovr_8.8.bb=
</a> | 1 +<br>
=C2=A01 file changed, 1 insertion(+)<br>
<br>
diff --git a/meta-python/recipes-devtools/python/<a href=3D"http://python3-=
gcovr_8.8.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">python3-gcovr=
_8.8.bb</a> b/meta-python/recipes-devtools/python/<a href=3D"http://python3=
-gcovr_8.8.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">python3-gcov=
r_8.8.bb</a><br>
index cdfc007986..3af6a951f9 100644<br>
--- a/meta-python/recipes-devtools/python/<a href=3D"http://python3-gcovr_8=
.8.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">python3-gcovr_8.8.bb=
</a><br>
+++ b/meta-python/recipes-devtools/python/<a href=3D"http://python3-gcovr_8=
.8.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">python3-gcovr_8.8.bb=
</a><br>
@@ -26,6 +26,7 @@ RDEPENDS:${PN} +=3D &quot; \<br>
=C2=A0 =C2=A0 =C2=A0python3-multiprocessing \<br>
=C2=A0 =C2=A0 =C2=A0python3-pygments \<br>
=C2=A0 =C2=A0 =C2=A0python3-setuptools \<br>
+=C2=A0 =C2=A0 python3-tomllib \<br>
=C2=A0&quot;<br>
<br>
=C2=A0BBCLASSEXTEND =3D &quot;native nativesdk&quot;<br>
-- <br>
2.56.1<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#134086): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-devel/message/134086" rel=3D"noreferrer noreferrer" target=3D"_b=
lank">https://lists.openembedded.org/g/openembedded-devel/message/134086</a=
><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122597766/199=
7914" rel=3D"noreferrer noreferrer" target=3D"_blank">https://lists.openemb=
edded.org/mt/122597766/1997914</a><br>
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

--000000000000ac7e110661d499b7--
