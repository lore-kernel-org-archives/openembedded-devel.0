Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.41309.1796070026512524901
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 12:20:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=tbzud433;
 spf=pass (domain: konsulko.com, ip: 209.85.128.172, mailfrom: tim.orling@konsulko.com)
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4d26094beso91884317b3.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 12:20:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796070025; cv=none;
        d=google.com; s=arc-20260327;
        b=e5zxyBIWtoj09qcnk8ATDzEJ6glYShdcZ1J5ssrhVLkE7NA3yEGfui3IG/SKLA/5ZY
         H53G3lH5y2+0ZS+UGYHoRziks7p7tn88/CfFDsOlJfJLJpLvPXQKGeBrG8E7rnXy86aZ
         GUHSiRd/KNSrhT+o+ntIE76JujWTLsZISug+Ki0SqcPEVNWIfBy0WZdHn68cpWMuQYjQ
         R0JJ9SXo/XbE96RNXBi2pzAgs25kS6QzVc8MEpez+amVxPH2CGsjj4jl65LbW5ARvKxY
         RT2gCJ8T9Os/6ZJIj6wdWNLvuBrm9b36c7aBDVXh892R2amaINxaW03fvFn3KvTkudRB
         xG4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=BuAXycbJDWgHiCODPC6XXyf/HRuqgDgtigkxQsmLPdU=;
        fh=9Jkbrr4zX62D6dxY+IPvVPpSqZS2pIRe28rb8c+VfGA=;
        b=K7BXH7pMOGfmzMFmm0gNv2gWHLE1oBt1lAaw5ueaaay0jwfWxR/gcAwY+bx10NVqKL
         zzvVzmseE1/ZcCskQO5KA3Dnny1sT1hxYSzo0GDI2459fQZWEGB7edG0uz+QJ6Gli4/I
         HUV5YobhAGvbGJrvD7EpdvwoZ3SZQUwiiVVj909OibdoC0jR0KypOyWiPMg9uu28BAFg
         xJjt3p0wyc4Eb4QQQuNzUVYRL4ep9mhgomagNgxFbas3JHSKdrbcP3zqvPHO+2gjmB/K
         eeg0MbfNrA+5odf6PSCGLpR7azn8exLILU9/JF7J6BiJ6/YVqqe8eeugrYRYkACB3HBj
         lfwA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796070025; x=1796674825; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BuAXycbJDWgHiCODPC6XXyf/HRuqgDgtigkxQsmLPdU=;
        b=tbzud433AYKDyDv4TWwoOlypzdXU7HyxKYthNdwh9Y0tbeBpDW1mktQoego+NDTi8F
         KCOBgpOk+q1GwKMsuFVdVktHJLBKOcZJ1rv980LNNdOi5wYPbNmsfp3nKnsJdJOUSVuQ
         XcC2jezpqO+B8siq5ARTh00D/cZh62OWXeZVc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796070025; x=1796674825;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BuAXycbJDWgHiCODPC6XXyf/HRuqgDgtigkxQsmLPdU=;
        b=MHx75QKETUVnHdZo4KkyDDEWe+BgaBiNiD+S+eKKEx6D5dhboCVD3pabeHSO5xXvch
         lgL4yMP4bfgRXN3iFcotwim8sdN+4DzdAImdCntK4ed7SOGzfv2ZAc54izmiSL1GsftL
         DQxFVBEx91S6BiOOT94fGqOOrcXbqmsHcyRX9OX0XSFohgcugTqcbryshEeLtdnInrre
         fqWCJcUqG745+od8SosJZu3sGpc6shuQZ8QpSoLbqowtxS4grAzeOGv+AIyblNcBS3Vb
         auVG/tzbukvOrZGqqstFpFBX/iEBwSD0PbwCIhYphf8dZoi3yZueFpfZfaRXppN1/KHQ
         W5mQ==
X-Gm-Message-State: APuU4Z/a2VT/m9aUAePOdTEEKH7jIzJVMwDpwgUqTLXVeFIRo+KBdgBg
	xX3c3YHDoPda2Zdp0DVBjkU2uJua/jSIqRzhVhaw1agP6WT2hEuRipWEYq7KvaKXB3vgDaR3UKj
	cls0ljeB98WqK72vGltmVHaiy8CLDRGW4zuaofgbzVJuEjR9OIyh7nKw=
X-Gm-Gg: AZFdTZeQ+HjT3Q6Qa60FYZsan80OXM5T6bytehSNusG8/Hu98am1eUsFBfYn2Ytw6XP
	EO7QLn+5bJrrEMX9hF940NjAxHvZpvDacTkxORr95LiNlIWY7Aj8bzSXtnadPTAkLQvomhNNWC/
	enQpUNeSW84pzQ80PAQiEBuJ4/YoERScqGb3//ezxmduOhTZ2LzF895QZXBnswrIwDWsUrix9hY
	QkJDiu/kYuOktvFTGrB6QplXxml0607ooJPO1YTpC9Lfz6OGbBsYzeuTAsNoEAOALBMmNsMX8Z8
	XCj0PTWptwdgEYnVcPvXSeLFqy2+UgGj87cqq16DVEY5eaSg/U7xWqCqxKWHB1ctlnlJEF+X8EH
	vyVYbg5JHLbG9aCBVRh+pHlnpR59zRH6FOmoeRe/Gij+F/ezcwBCJkrnOW7BG+5ANDEyUcZu7NT
	+Q4zfxUw3BsTviiGTtHA==
X-Received: by 2002:a05:690c:6e89:b0:8b4:c615:62fa with SMTP id
 00721157ae682-8b52051c963mr136836537b3.61.1796070025420; Mon, 30 Nov 2026
 12:20:25 -0800 (PST)
MIME-Version: 1.0
References: <20261129192919.14731-1-tim.orling@konsulko.com>
 <20261129192919.14731-2-tim.orling@konsulko.com> <CAMKF1srPwa5YC+fCTKUF2KZR69kpv4Kf7NgbgOq5WzZV7MOy0A@mail.gmail.com>
In-Reply-To: <CAMKF1srPwa5YC+fCTKUF2KZR69kpv4Kf7NgbgOq5WzZV7MOy0A@mail.gmail.com>
From: Tim Orling <tim.orling@konsulko.com>
Date: Mon, 30 Nov 2026 12:20:12 -0800
X-Gm-Features: Aa3M54rGYpgz87AGP7_gUI53TNi_FRnWe8kpdq76I9448hgk8tXpveCcPDHSOAc
Message-ID: <CAOyo-87tzjCuDEph2m0NDqXQCJNJKHxaCa_GsEeCKSC3fL5Ecg@mail.gmail.com>
Subject: Re: [oe] [meta-python][PATCH 01/26] python3-marshmallow: Upgrade
 4.3.1 -> 4.4.0
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-devel@lists.openembedded.org, 
	Khem Raj <khem.raj@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="000000000000db6eeb06618423f0"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 20:20:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133595

--000000000000db6eeb06618423f0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:09=E2=80=AFAM Khem Raj <raj.khem@gmail.com> wrot=
e:

> This one has to wait until flit_core 4+ shows up in oe-core master.
>
> Agreed. I put it first because I had cherry-picked from master-next.


> On Sun, Nov 29, 2026 at 11:29=E2=80=AFAM Tim Orling via openembedded-deve=
l
> <tim.orling=3Dkonsulko.com@lists.openembedded.org> wrote:
>
>> From: Khem Raj <khem.raj@oss.qualcomm.com>
>>
>> - Simplify get_value to match actual usage.
>> - TimeDelta raises ValidationError instead of ValueError for NaN.
>> - Fix Pluck handling of an empty data_key.
>> - Drop support for Python 3.10, test against Python 3.15.
>>
>> The build now requires flit_core >=3D 4, which needs python3-flit-core
>> 4.x from oe-core.
>>
>> AI-Generated: Uses Claude Code
>> Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
>> Signed-off-by: Tim Orling <tim.orling@konsulko.com>
>> ---
>>  ...ython3-marshmallow_4.3.1.bb =3D> python3-marshmallow_4.4.0.bb} | 2 +=
-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>  rename meta-python/recipes-devtools/python/{python3-marshmallow_4.3.1.b=
b
>> =3D> python3-marshmallow_4.4.0.bb} (91%)
>>
>> diff --git a/meta-python/recipes-devtools/python/
>> python3-marshmallow_4.3.1.bb b/meta-python/recipes-devtools/python/
>> python3-marshmallow_4.4.0.bb
>> similarity index 91%
>> rename from meta-python/recipes-devtools/python/
>> python3-marshmallow_4.3.1.bb
>> rename to meta-python/recipes-devtools/python/
>> python3-marshmallow_4.4.0.bb
>> index 67263d6dd9..61fcef1b60 100644
>> --- a/meta-python/recipes-devtools/python/python3-marshmallow_4.3.1.bb
>> +++ b/meta-python/recipes-devtools/python/python3-marshmallow_4.4.0.bb
>> @@ -6,7 +6,7 @@ LIC_FILES_CHKSUM =3D "\
>>                      file://LICENSE;md5=3D27586b20700d7544c06933afe56f7d=
f4 \
>>
>>  file://docs/license.rst;md5=3D13da439ad060419fb7cf364523017cfb"
>>
>> -SRC_URI[sha256sum] =3D
>> "fb6b8048af08d4ab061610d5b7d3696a7e4c95337dbda880edb9f95812cabc20"
>> +SRC_URI[sha256sum] =3D
>> "9e6ffa8511012ca89732324c1c253efd7b4d35632dcbdf80aa793fe01804af3e"
>>
>>  CVE_PRODUCT =3D "marshmallow"
>>
>> --
>> 2.47.3
>>
>>
>> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>> Links: You receive all messages sent to this group.
>> View/Reply Online (#133401):
>> https://lists.openembedded.org/g/openembedded-devel/message/133401
>> Mute This Topic: https://lists.openembedded.org/mt/122503421/1997914
>> Group Owner: openembedded-devel+owner@lists.openembedded.org
>> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [
>> raj.khem@gmail.com]
>> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>>
>>

--000000000000db6eeb06618423f0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Nov 30,=
 2026 at 10:09=E2=80=AFAM Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com=
">raj.khem@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quo=
te" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204=
);padding-left:1ex"><div dir=3D"ltr">This one has to wait until flit_core 4=
+ shows up in oe-core master.</div><br></blockquote><div>Agreed. I put it f=
irst because I had cherry-picked from master-next.</div><div>=C2=A0</div><b=
lockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-le=
ft:1px solid rgb(204,204,204);padding-left:1ex"><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">On Sun, Nov 29, 2026 at 11:29=E2=80=
=AFAM Tim Orling via openembedded-devel &lt;tim.orling=3D<a href=3D"mailto:=
konsulko.com@lists.openembedded.org" target=3D"_blank">konsulko.com@lists.o=
penembedded.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);pad=
ding-left:1ex">From: Khem Raj &lt;<a href=3D"mailto:khem.raj@oss.qualcomm.c=
om" target=3D"_blank">khem.raj@oss.qualcomm.com</a>&gt;<br>
<br>
- Simplify get_value to match actual usage.<br>
- TimeDelta raises ValidationError instead of ValueError for NaN.<br>
- Fix Pluck handling of an empty data_key.<br>
- Drop support for Python 3.10, test against Python 3.15.<br>
<br>
The build now requires flit_core &gt;=3D 4, which needs python3-flit-core<b=
r>
4.x from oe-core.<br>
<br>
AI-Generated: Uses Claude Code<br>
Signed-off-by: Khem Raj &lt;<a href=3D"mailto:khem.raj@oss.qualcomm.com" ta=
rget=3D"_blank">khem.raj@oss.qualcomm.com</a>&gt;<br>
Signed-off-by: Tim Orling &lt;<a href=3D"mailto:tim.orling@konsulko.com" ta=
rget=3D"_blank">tim.orling@konsulko.com</a>&gt;<br>
---<br>
=C2=A0...<a href=3D"http://ython3-marshmallow_4.3.1.bb" rel=3D"noreferrer" =
target=3D"_blank">ython3-marshmallow_4.3.1.bb</a> =3D&gt; <a href=3D"http:/=
/python3-marshmallow_4.4.0.bb" rel=3D"noreferrer" target=3D"_blank">python3=
-marshmallow_4.4.0.bb</a>} | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
=C2=A0rename meta-python/recipes-devtools/python/{<a href=3D"http://python3=
-marshmallow_4.3.1.bb" rel=3D"noreferrer" target=3D"_blank">python3-marshma=
llow_4.3.1.bb</a> =3D&gt; <a href=3D"http://python3-marshmallow_4.4.0.bb" r=
el=3D"noreferrer" target=3D"_blank">python3-marshmallow_4.4.0.bb</a>} (91%)=
<br>
<br>
diff --git a/meta-python/recipes-devtools/python/<a href=3D"http://python3-=
marshmallow_4.3.1.bb" rel=3D"noreferrer" target=3D"_blank">python3-marshmal=
low_4.3.1.bb</a> b/meta-python/recipes-devtools/python/<a href=3D"http://py=
thon3-marshmallow_4.4.0.bb" rel=3D"noreferrer" target=3D"_blank">python3-ma=
rshmallow_4.4.0.bb</a><br>
similarity index 91%<br>
rename from meta-python/recipes-devtools/python/<a href=3D"http://python3-m=
arshmallow_4.3.1.bb" rel=3D"noreferrer" target=3D"_blank">python3-marshmall=
ow_4.3.1.bb</a><br>
rename to meta-python/recipes-devtools/python/<a href=3D"http://python3-mar=
shmallow_4.4.0.bb" rel=3D"noreferrer" target=3D"_blank">python3-marshmallow=
_4.4.0.bb</a><br>
index 67263d6dd9..61fcef1b60 100644<br>
--- a/meta-python/recipes-devtools/python/<a href=3D"http://python3-marshma=
llow_4.3.1.bb" rel=3D"noreferrer" target=3D"_blank">python3-marshmallow_4.3=
.1.bb</a><br>
+++ b/meta-python/recipes-devtools/python/<a href=3D"http://python3-marshma=
llow_4.4.0.bb" rel=3D"noreferrer" target=3D"_blank">python3-marshmallow_4.4=
.0.bb</a><br>
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM =3D &quot;\<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0file://LICENSE;md5=3D27586b20700d7544c06933afe56f7df4 \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0file://docs/license.rst;md5=3D13da439ad060419fb7cf364523017cfb&quot;<br>
<br>
-SRC_URI[sha256sum] =3D &quot;fb6b8048af08d4ab061610d5b7d3696a7e4c95337dbda=
880edb9f95812cabc20&quot;<br>
+SRC_URI[sha256sum] =3D &quot;9e6ffa8511012ca89732324c1c253efd7b4d35632dcbd=
f80aa793fe01804af3e&quot;<br>
<br>
=C2=A0CVE_PRODUCT =3D &quot;marshmallow&quot;<br>
<br>
-- <br>
2.47.3<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#133401): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-devel/message/133401" rel=3D"noreferrer" target=3D"_blank">https=
://lists.openembedded.org/g/openembedded-devel/message/133401</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122503421/199=
7914" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122503421/1997914</a><br>
Group Owner: <a href=3D"mailto:openembedded-devel%2Bowner@lists.openembedde=
d.org" target=3D"_blank">openembedded-devel+owner@lists.openembedded.org</a=
><br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-devel=
/unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org=
/g/openembedded-devel/unsub</a> [<a href=3D"mailto:raj.khem@gmail.com" targ=
et=3D"_blank">raj.khem@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div>
</blockquote></div></div>

--000000000000db6eeb06618423f0--
