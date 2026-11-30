Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.38723.1796062265893040212
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 10:11:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=omd1VhjZ;
 spf=pass (domain: gmail.com, ip: 74.125.224.42, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67da3d03263so10871236d50.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 10:11:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796062265; cv=none;
        d=google.com; s=arc-20260327;
        b=PVKsuL81+DOxBavUpXSCmS42OpLMsAEDj12UhNzft6C/m0LFDjVo1VIBdbS6S66ooA
         DUhrVCLKiidI3tGu4Q3KuAVSGSiaqkffweDE4XszfRWINqXOu8hiVVzGeN2Os/Hpr9M0
         /he+HUqkI6PfiweE8lapBiX8dA6tVcjrgH+qT3LT0xC8dZUKxMBJxxLSpYcj/9NZ3sB8
         dAWACnscnUhusCet80D6bTLdjOLbKX8sKRag55ni08VSsRbf5WAI/3pNs0sM21GpfjdR
         elkzvmmkKimCy7gkgVy+dZ3ZaQHj6ANvvH9sZFErtHVjDvE7A6PlZYTHMCnZ8OcEGH6q
         0YSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7PxPrztN2rX6eSEOAhLy6JKQ9hkshWdvNsII8kq35Ts=;
        fh=4vNkDjJtghy9TT8zB9ejbwT1ZuAAR8xcI9r95GRbG/M=;
        b=HIGvCCGEoZOavtIk0Ll3Q1p31cOOuK9elHcHwLdY2uSqpM2DlBBK/vIiOcYVEI5C+y
         67bqn7auHznvIj8cHwtnYqD60bBcHypjM5nGIjyXWCm0bl1WJRhP6MVqNK/NYpCjipjI
         MvNAhDBh9WnxAtQh8ZJ4MDHuAb2vGTHIH3ET0iwiz8bTxefpZWaiVDCc1M12xy/U4OtR
         FWdlCRJWrQ/nQH3+YISGvWTWrNgEzrZJFU98LY6Gh3DKoU9Ov3YkbjnPVZl/TcpoxGvu
         ubx22XSFOwcWObdy2qE0bXi46UL/5HgxpyReWyOJBjqpDsScUtxPaPlGUi8uieLML8Ix
         ME2Q==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062265; x=1796667065; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7PxPrztN2rX6eSEOAhLy6JKQ9hkshWdvNsII8kq35Ts=;
        b=omd1VhjZaIiGqPF9/1TK0gFY42R6dYHuqV75M3y0y91dblcYa4qdpSLNPCY0llY89l
         fodJgtdR3kMARHm0w16aiSd7EuwDYl2IGk9ZfYLWQEGD3mFy+crM99s840mCYkNAzIG9
         lHpNt044v/Eelb4x1Zc4KKTZ9exvS2yULvLqLNZqUAN7842e5UqtjAQlgOEJ8c7XsVmp
         hyMLOlW99ddzICbpyfT6vg7oI2Wc4yWg5ZJ9UnSdNeT/KGrZe6M+QdnosmNSCtS4A+LS
         ulJw06kPC33ie2daMYJCit65aEQa0Myy6Y8jl4MS0vbD015fZlJ2zYeyCMFb6GFHUeWO
         ZxUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062265; x=1796667065;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7PxPrztN2rX6eSEOAhLy6JKQ9hkshWdvNsII8kq35Ts=;
        b=vnfDml1rU4wwZk1w0ul8+lnKHHhDr2VufeXjp0KJXKghxPDJKjcjyXWQuogU9wubDT
         KoSI3mTNIDlFajG3bbKs9VpZ0/TizytURpoAS+Zxuo7rXP9CXIQ/VAQZR1XDczGGRUU7
         62gvTMcSyekMYl74q1ZkptXyChhvu4B58G7ozbRws73rWU1Be9CXFU7B89JvvSuvpZ3j
         vf2Wa1TWmvUJL8S8isYYU8H/FT1sTLG4tHf/fSiCaCjj8hDzb2xZddKBfQpGDjcFHz2G
         UYadwj3TUdHWwDeKuXiUH1GS+lLy/Y36/kPeUQZe9X1YO5teEIudW1q/oqtgXHqLdDcd
         qZ8Q==
X-Forwarded-Encrypted: i=1; AL+hErF59q9rHMPvIafNrNXZEWSDeB9+oP2MLf8uLB444Gktzx+Jf5zDtIHZxo8MzflvAk88noFcRH0BIXKO2oCF2531fg4=@lists.openembedded.org
X-Gm-Message-State: APuU4Z86DTaiHXMcW8+uBkcLxz6xhbjO8lMTJd8pk6J0ZQpdEHeaHAMt
	KdXwG5BUz8oC0IFoGSEogrQg0c/9e6gsTpD/9tj/wTjOEK3WLiG6CpmwQ1p1F+A3MYMb3x/rRJk
	huCDQY7vaIj7g7TAPiDePCnJt6rlPoz8=
X-Gm-Gg: AZFdTZcrjNgAMcZulDxyTNwzt2SSilKLLPfueKbhAAb850HXBO+dF0qo5ZbHvVMj1et
	zcr8Hv1+9ivGR9/pXvvT87WuQHdZjez7dYHA2jKHhuDCCsJ+lw4m8uoRCHFwE+0Rc9pMIX57fqi
	laDSNVGHy973Jh3N8qkbnlKsziXHrjvd8tcn9k6cn0u1wZR05NSuEbjELlMWwRecIRrkNnq8xeZ
	m8We007cy9JmgX2DVJogLhqqt+LItPyk8R1KYJwS6r9Vcx6zHYgmmjZoFfTUnUY2YiWheVUquL4
	Z9J1NpqieqjfwVMMq+W4h0+iD71cWHlr/GE7IHD0x0bBqSgv9fC9s02492dt2oJMFLTZOGyz8DP
	1ilUAB5Zx7GOw7/7il4qhi4G8mblfyhNmltp0JphprMdvVfnjepVlLV7Gnb8kNYY5kCstn6kzVO
	Rlvmch8T5QoibY0al1jJEDeB8AwHTwU4qmng/CrbWHiuD/RXeeJfL+e13Qc6l19HHgDVnGPWZQF
	EATTxeaCbSCZbOZ2FZI0cbSXzNLe/WWXzIfu5vUbDj+WWqy0tyFbq/0uRDetglZZ1fhqU0IDOX4
	ALuWPJYV2CpLLQWVkK3ixUdYCGlOmjtiKDxWmINVINNxbwHWBk/NF3tToHZB3FdZ
X-Received: by 2002:a05:690e:14c4:b0:67c:608:b372 with SMTP id
 956f58d0204a3-67df441e4f7mr13368695d50.66.1796062264485; Mon, 30 Nov 2026
 10:11:04 -0800 (PST)
MIME-Version: 1.0
References: <20261129192919.14731-1-tim.orling@konsulko.com>
 <CAMKF1srfV7Dn+nOP5wr2X24hJBta-xKpP0QqgUArLMie+5s=bA@mail.gmail.com> <CANx9H-CWg7G0zzKQajiUJBeoKFWykP6Qo3sNfdGF5QdoRE50bw@mail.gmail.com>
In-Reply-To: <CANx9H-CWg7G0zzKQajiUJBeoKFWykP6Qo3sNfdGF5QdoRE50bw@mail.gmail.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Mon, 30 Nov 2026 10:10:37 -0800
X-Gm-Features: Aa3M54rTbvDvMsPLHpCnd86ha6P3VpO8b1EM6SGl-H56u0oVs8YIsYdYkhHTy5I
Message-ID: <CAMKF1so74T0XxsTh_xDRkehb09=XCbNshP2XvUhU+Aw15eAZLQ@mail.gmail.com>
Subject: Re: [oe] [meta-python][PATCH 00/26] allow building with flit_core 4
To: Tim Orling <ticotimo@gmail.com>
Cc: tim.orling@konsulko.com, openembedded-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="00000000000044ee770661825518"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:11:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133587

--00000000000044ee770661825518
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 6:27=E2=80=AFPM Tim Orling <ticotimo@gmail.com> wro=
te:

>
>
> On Sun, Nov 29, 2026 at 5:57=E2=80=AFPM Khem Raj via openembedded-devel <=
raj.khem=3D
> gmail.com@lists.openembedded.org> wrote:
>
>> Hi Tim
>>
>> Would you mind rebasing them on top of master-next ?
>>
>
> There is nothing to rebase? Your master-next has the same content
> as the series I sent, with a few changes in Upstream-Status details
> and of course your S-o-B.
>

I have rebased to use this series in master-next, Some of the patches need
Upstream-Status update
but I have lined up a separate patch on top of this series for that.


>
>
>> On Sun, Nov 29, 2026 at 11:29=E2=80=AFAM Tim Orling via openembedded-dev=
el
>> <tim.orling=3Dkonsulko.com@lists.openembedded.org> wrote:
>>
>>> We have been talking about the python3-flit-core move to 4.x.y since
>>> August. I have been working on this patch series for a month.
>>>
>>> These recipes pin flit_core <4 in their build requires, so they fail
>>> to build once python3-flit-core is upgraded to 4.2.0. This series
>>> depends on the oe-core series "python3-flit-core: upgrade to 4.2.0, fix
>>> recipes that pin flit_core <4", which also explains the approach.
>>>
>>> Where upstream already has a fix it is backported; otherwise the patch
>>> only raises the upper bound to <5, or moves the metadata to the
>>> [project] table where the recipe still used [tool.flit.metadata], and
>>> the Upstream-Status says whether it was submitted or declined upstream.
>>> The recipe fixes also build with flit-core 3.12.0.
>>>
>>> It includes Khem's python3-marshmallow 4.4.0 upgrade from master-next,
>>> since 4.4.0 requires flit_core >=3D4.
>>>
>>> Testing: all 118 python_flit_core targets in oe-core and meta-python
>>> (target and native) build with flit-core 4.2.0. The ptests of
>>> python3-arrow, python3-blinker, python3-flask, python3-marshmallow,
>>> python3-ordered-set, python3-ptyprocess, python3-tomli-w and tomcli pas=
s
>>> on qemux86-64.
>>>
>>> I do not personally intend to send the fixes upstream. There are simply
>>> too many of them and some of the projects are openly hostile to AI
>>> submissions. I have zero interest in fighting upstream. If we do find
>>> issues in these recipes that are proven to be caused by the flit-core >=
4
>>> change I will do my best to help. If someone else wants to track down
>>> patches from other distros or submit them upstream, please feel free to
>>> send follow up patches for these recipes to change the Upstream-Status.
>>> Otherwise, my hope is that upstreams will either upgrade to flit-core >=
4
>>> or will move on to other PEP-517 backends and avoid the problem
>>> entirely.
>>>
>>> Khem Raj (1):
>>>   python3-marshmallow: Upgrade 4.3.1 -> 4.4.0
>>>
>>> Tim Orling (25):
>>>   python3-argh: allow building with flit_core 4
>>>   python3-arrow: allow building with flit_core 4
>>>   python3-asyncinotify: allow building with flit_core 4
>>>   python3-backcall: allow building with flit_core 4
>>>   python3-blinker: allow building with flit_core 4
>>>   python3-flask-mail: allow building with flit_core 4
>>>   python3-flask-marshmallow: allow building with flit_core 4
>>>   python3-flask-sqlalchemy: allow building with flit_core 4
>>>   python3-flask: allow building with flit_core 4
>>>   python3-itsdangerous: allow building with flit_core 4
>>>   python3-mdit-py-plugins: allow building with flit_core 4
>>>   python3-mdurl: allow building with flit_core 4
>>>   python3-ordered-set: allow building with flit_core 4
>>>   python3-ptyprocess: allow building with flit_core 4
>>>   python3-pytest-freezer: allow building with flit_core 4
>>>   python3-python-xmp-toolkit: allow building with flit_core 4
>>>   python3-socksio: allow building with flit_core 4
>>>   python3-tinycss2: allow building with flit_core 4
>>>   python3-tomli-w: allow building with flit_core 4
>>>   python3-twitter: allow building with flit_core 4
>>>   python3-webargs: allow building with flit_core 4
>>>   tomcli: allow building with flit_core 4
>>>   python3-cairocffi: allow building with flit_core 4
>>>   python3-gspread: allow building with flit_core 4
>>>   python3-truststore: allow building with flit_core 4
>>>
>>>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>>>  .../python/python3-argh_0.31.3.bb             |  1 +
>>>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>>>  .../python/python3-arrow_1.4.0.bb             |  1 +
>>>  ...toml-allow-building-with-flit_core-4.patch | 22 +++++++++
>>>  .../python/python3-asyncinotify_4.4.4.bb      |  1 +
>>>  ...use-PEP-621-metadata-for-flit_core-4.patch | 43 +++++++++++++++++
>>>  .../python/python3-backcall_0.2.0.bb          |  1 +
>>>  ...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++
>>>  .../python/python3-blinker_1.9.0.bb           |  1 +
>>>  ...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++
>>>  .../python/python3-flask-mail_0.10.0.bb       |  1 +
>>>  .../0001-Update-all-dependencies.patch        | 22 +++++++++
>>>  .../python/python3-flask-marshmallow_1.5.0.bb |  1 +
>>>  ...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++
>>>  .../python/python3-flask-sqlalchemy_3.1.1.bb  |  1 +
>>>  ...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++
>>>  .../python/python3-flask_3.1.3.bb             |  1 +
>>>  ...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++
>>>  .../python/python3-itsdangerous_2.2.0.bb      |  1 +
>>>  ..._4.3.1.bb =3D> python3-marshmallow_4.4.0.bb} |  2 +-
>>>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>>>  .../python/python3-mdit-py-plugins_0.7.0.bb   |  1 +
>>>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>>>  .../python/python3-mdurl_0.1.2.bb             |  1 +
>>>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>>>  .../python/python3-ordered-set_4.1.0.bb       |  1 +
>>>  ...data-to-fix-flit-core-4-compatibilit.patch | 41 +++++++++++++++++
>>>  .../python/python3-ptyprocess_0.7.0.bb        |  5 +-
>>>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>>>  .../python/python3-pytest-freezer_0.4.9.bb    |  1 +
>>>  ...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++
>>>  .../python3-python-xmp-toolkit_2.1.0.bb       |  1 +
>>>  .../0001-Unpin-flit-core-dependency.patch     |  2 +-
>>>  ...adata-to-fix-building-with-flit-core.patch | 46 +++++++++++++++++++
>>>  .../python/python3-socksio_1.0.0.bb           |  5 +-
>>>  ...001-Permit-building-with-flit-core-4.patch | 18 ++++++++
>>>  .../python/python3-tinycss2_1.5.1.bb          |  1 +
>>>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>>>  .../python/python3-tomli-w_1.2.0.bb           |  2 +
>>>  ...001-Lock-deployment-dependencies-241.patch | 21 +++++++++
>>>  .../python/python3-truststore_0.10.5.bb       |  1 +
>>>  ...toml-allow-building-with-flit_core-4.patch | 24 ++++++++++
>>>  .../python/python3-twitter_4.17.0.bb          |  1 +
>>>  ...01-Update-dependency-flit_core-to-v4.patch | 22 +++++++++
>>>  .../python/python3-webargs_8.7.1.bb           |  1 +
>>>  ...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++
>>>  .../recipes-devtools/python/tomcli_0.10.1.bb  |  1 +
>>>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>>>  .../python3-cairocffi_1.7.1.bb                |  1 +
>>>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>>>  .../python3-gspread/python3-gspread_6.2.1.bb  |  1 +
>>>  52 files changed, 675 insertions(+), 4 deletions(-)
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/python3-argh/0001-pyproject.toml-al=
low-building-with-flit_core-4.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/python3-arrow/0001-pyproject.toml-a=
llow-building-with-flit_core-4.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/python3-asyncinotify/0001-pyproject=
.toml-allow-building-with-flit_core-4.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/python3-backcall/0001-pyproject.tom=
l-use-PEP-621-metadata-for-flit_core-4.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/python3-blinker/0001-pyproject.toml=
-allow-building-with-flit_core-4.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/python3-flask-mail/0001-pyproject.t=
oml-allow-building-with-flit_core-4.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/python3-flask-marshmallow/0001-Upda=
te-all-dependencies.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/python3-flask-sqlalchemy/0001-pypro=
ject.toml-allow-building-with-flit_core-4.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/python3-flask/0001-pyproject.toml-a=
llow-building-with-flit_core-4.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/python3-itsdangerous/0001-pyproject=
.toml-allow-building-with-flit_core-4.patch
>>>  rename meta-python/recipes-devtools/python/{
>>> python3-marshmallow_4.3.1.bb =3D> python3-marshmallow_4.4.0.bb} (91%)
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/python3-mdit-py-plugins/0001-pyproj=
ect.toml-allow-building-with-flit_core-4.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/python3-mdurl/0001-pyproject.toml-a=
llow-building-with-flit_core-4.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/python3-ordered-set/0001-pyproject.=
toml-allow-building-with-flit_core-4.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/python3-ptyprocess/0001-Use-PEP-621=
-metadata-to-fix-flit-core-4-compatibilit.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/python3-pytest-freezer/0001-pyproje=
ct.toml-allow-building-with-flit_core-4.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/python3-python-xmp-toolkit/0001-pyp=
roject.toml-allow-building-with-flit_core-4.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/python3-socksio/0002-Use-PEP-621-me=
tadata-to-fix-building-with-flit-core.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/python3-tinycss2/0001-Permit-buildi=
ng-with-flit-core-4.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/python3-tomli-w/0001-pyproject.toml=
-allow-building-with-flit_core-4.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/python3-truststore/0001-Lock-deploy=
ment-dependencies-241.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/python3-twitter/0001-pyproject.toml=
-allow-building-with-flit_core-4.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/python3-webargs/0001-Update-depende=
ncy-flit_core-to-v4.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python/tomcli/0001-pyproject.toml-allow-bu=
ilding-with-flit_core-4.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python3-cairocffi/python3-cairocffi/0001-p=
yproject.toml-allow-building-with-flit_core-4.patch
>>>  create mode 100644
>>> meta-python/recipes-devtools/python3-gspread/python3-gspread/0001-pypro=
ject.toml-allow-building-with-flit_core-4.patch
>>>
>>> --
>>> 2.47.3
>>>
>>>
>>>
>>>
>>>
>> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>> Links: You receive all messages sent to this group.
>> View/Reply Online (#133427):
>> https://lists.openembedded.org/g/openembedded-devel/message/133427
>> Mute This Topic: https://lists.openembedded.org/mt/122503420/924729
>> Group Owner: openembedded-devel+owner@lists.openembedded.org
>> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [
>> ticotimo@gmail.com]
>> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>>
>>

--00000000000044ee770661825518
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sun, Nov 29,=
 2026 at 6:27=E2=80=AFPM Tim Orling &lt;<a href=3D"mailto:ticotimo@gmail.co=
m">ticotimo@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,20=
4);padding-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div c=
lass=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Sun, Nov 29, =
2026 at 5:57=E2=80=AFPM Khem Raj via openembedded-devel &lt;raj.khem=3D<a h=
ref=3D"mailto:gmail.com@lists.openembedded.org" target=3D"_blank">gmail.com=
@lists.openembedded.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_=
quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,=
204);padding-left:1ex"><div dir=3D"ltr">Hi Tim<div><br></div><div>Would you=
 mind rebasing them on top of master-next ?</div></div></blockquote><div><b=
r></div><div>There is nothing to rebase? Your master-next has the same cont=
ent</div><div>as the series I sent, with a few changes in Upstream-Status d=
etails</div><div>and of course your S-o-B.</div></div></div></blockquote><d=
iv><br></div><div>I have rebased to use this series in master-next, Some of=
 the patches need Upstream-Status update</div><div>but I have lined up a se=
parate patch on top of this series for that.</div><div>=C2=A0</div><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px=
 solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div class=3D"gm=
ail_quote"><div><br></div><blockquote class=3D"gmail_quote" style=3D"margin=
:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"=
><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Su=
n, Nov 29, 2026 at 11:29=E2=80=AFAM Tim Orling via openembedded-devel &lt;t=
im.orling=3D<a href=3D"mailto:konsulko.com@lists.openembedded.org" target=
=3D"_blank">konsulko.com@lists.openembedded.org</a>&gt; wrote:<br></div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-lef=
t:1px solid rgb(204,204,204);padding-left:1ex">We have been talking about t=
he python3-flit-core move to 4.x.y since<br>
August. I have been working on this patch series for a month.<br>
<br>
These recipes pin flit_core &lt;4 in their build requires, so they fail<br>
to build once python3-flit-core is upgraded to 4.2.0. This series<br>
depends on the oe-core series &quot;python3-flit-core: upgrade to 4.2.0, fi=
x<br>
recipes that pin flit_core &lt;4&quot;, which also explains the approach.<b=
r>
<br>
Where upstream already has a fix it is backported; otherwise the patch<br>
only raises the upper bound to &lt;5, or moves the metadata to the<br>
[project] table where the recipe still used [tool.flit.metadata], and<br>
the Upstream-Status says whether it was submitted or declined upstream.<br>
The recipe fixes also build with flit-core 3.12.0.<br>
<br>
It includes Khem&#39;s python3-marshmallow 4.4.0 upgrade from master-next,<=
br>
since 4.4.0 requires flit_core &gt;=3D4.<br>
<br>
Testing: all 118 python_flit_core targets in oe-core and meta-python<br>
(target and native) build with flit-core 4.2.0. The ptests of<br>
python3-arrow, python3-blinker, python3-flask, python3-marshmallow,<br>
python3-ordered-set, python3-ptyprocess, python3-tomli-w and tomcli pass<br=
>
on qemux86-64.<br>
<br>
I do not personally intend to send the fixes upstream. There are simply<br>
too many of them and some of the projects are openly hostile to AI<br>
submissions. I have zero interest in fighting upstream. If we do find<br>
issues in these recipes that are proven to be caused by the flit-core &gt;4=
<br>
change I will do my best to help. If someone else wants to track down<br>
patches from other distros or submit them upstream, please feel free to<br>
send follow up patches for these recipes to change the Upstream-Status.<br>
Otherwise, my hope is that upstreams will either upgrade to flit-core &gt;4=
<br>
or will move on to other PEP-517 backends and avoid the problem<br>
entirely.<br>
<br>
Khem Raj (1):<br>
=C2=A0 python3-marshmallow: Upgrade 4.3.1 -&gt; 4.4.0<br>
<br>
Tim Orling (25):<br>
=C2=A0 python3-argh: allow building with flit_core 4<br>
=C2=A0 python3-arrow: allow building with flit_core 4<br>
=C2=A0 python3-asyncinotify: allow building with flit_core 4<br>
=C2=A0 python3-backcall: allow building with flit_core 4<br>
=C2=A0 python3-blinker: allow building with flit_core 4<br>
=C2=A0 python3-flask-mail: allow building with flit_core 4<br>
=C2=A0 python3-flask-marshmallow: allow building with flit_core 4<br>
=C2=A0 python3-flask-sqlalchemy: allow building with flit_core 4<br>
=C2=A0 python3-flask: allow building with flit_core 4<br>
=C2=A0 python3-itsdangerous: allow building with flit_core 4<br>
=C2=A0 python3-mdit-py-plugins: allow building with flit_core 4<br>
=C2=A0 python3-mdurl: allow building with flit_core 4<br>
=C2=A0 python3-ordered-set: allow building with flit_core 4<br>
=C2=A0 python3-ptyprocess: allow building with flit_core 4<br>
=C2=A0 python3-pytest-freezer: allow building with flit_core 4<br>
=C2=A0 python3-python-xmp-toolkit: allow building with flit_core 4<br>
=C2=A0 python3-socksio: allow building with flit_core 4<br>
=C2=A0 python3-tinycss2: allow building with flit_core 4<br>
=C2=A0 python3-tomli-w: allow building with flit_core 4<br>
=C2=A0 python3-twitter: allow building with flit_core 4<br>
=C2=A0 python3-webargs: allow building with flit_core 4<br>
=C2=A0 tomcli: allow building with flit_core 4<br>
=C2=A0 python3-cairocffi: allow building with flit_core 4<br>
=C2=A0 python3-gspread: allow building with flit_core 4<br>
=C2=A0 python3-truststore: allow building with flit_core 4<br>
<br>
=C2=A0...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++<br>
=C2=A0.../python/<a href=3D"http://python3-argh_0.31.3.bb" rel=3D"noreferre=
r" target=3D"_blank">python3-argh_0.31.3.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A0...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++<br>
=C2=A0.../python/<a href=3D"http://python3-arrow_1.4.0.bb" rel=3D"noreferre=
r" target=3D"_blank">python3-arrow_1.4.0.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A0...toml-allow-building-with-flit_core-4.patch | 22 +++++++++<br>
=C2=A0.../python/<a href=3D"http://python3-asyncinotify_4.4.4.bb" rel=3D"no=
referrer" target=3D"_blank">python3-asyncinotify_4.4.4.bb</a>=C2=A0 =C2=A0 =
=C2=A0 |=C2=A0 1 +<br>
=C2=A0...use-PEP-621-metadata-for-flit_core-4.patch | 43 +++++++++++++++++<=
br>
=C2=A0.../python/<a href=3D"http://python3-backcall_0.2.0.bb" rel=3D"norefe=
rrer" target=3D"_blank">python3-backcall_0.2.0.bb</a>=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 |=C2=A0 1 +<br>
=C2=A0...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++<br>
=C2=A0.../python/<a href=3D"http://python3-blinker_1.9.0.bb" rel=3D"norefer=
rer" target=3D"_blank">python3-blinker_1.9.0.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A0...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++<br>
=C2=A0.../python/<a href=3D"http://python3-flask-mail_0.10.0.bb" rel=3D"nor=
eferrer" target=3D"_blank">python3-flask-mail_0.10.0.bb</a>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A0.../0001-Update-all-dependencies.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 | 2=
2 +++++++++<br>
=C2=A0.../python/<a href=3D"http://python3-flask-marshmallow_1.5.0.bb" rel=
=3D"noreferrer" target=3D"_blank">python3-flask-marshmallow_1.5.0.bb</a> |=
=C2=A0 1 +<br>
=C2=A0...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++<br>
=C2=A0.../python/<a href=3D"http://python3-flask-sqlalchemy_3.1.1.bb" rel=
=3D"noreferrer" target=3D"_blank">python3-flask-sqlalchemy_3.1.1.bb</a>=C2=
=A0 |=C2=A0 1 +<br>
=C2=A0...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++<br>
=C2=A0.../python/<a href=3D"http://python3-flask_3.1.3.bb" rel=3D"noreferre=
r" target=3D"_blank">python3-flask_3.1.3.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A0...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++<br>
=C2=A0.../python/<a href=3D"http://python3-itsdangerous_2.2.0.bb" rel=3D"no=
referrer" target=3D"_blank">python3-itsdangerous_2.2.0.bb</a>=C2=A0 =C2=A0 =
=C2=A0 |=C2=A0 1 +<br>
=C2=A0..._<a href=3D"http://4.3.1.bb" rel=3D"noreferrer" target=3D"_blank">=
4.3.1.bb</a> =3D&gt; <a href=3D"http://python3-marshmallow_4.4.0.bb" rel=3D=
"noreferrer" target=3D"_blank">python3-marshmallow_4.4.0.bb</a>} |=C2=A0 2 =
+-<br>
=C2=A0...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++<br>
=C2=A0.../python/<a href=3D"http://python3-mdit-py-plugins_0.7.0.bb" rel=3D=
"noreferrer" target=3D"_blank">python3-mdit-py-plugins_0.7.0.bb</a>=C2=A0 =
=C2=A0|=C2=A0 1 +<br>
=C2=A0...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++<br>
=C2=A0.../python/<a href=3D"http://python3-mdurl_0.1.2.bb" rel=3D"noreferre=
r" target=3D"_blank">python3-mdurl_0.1.2.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A0...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++<br>
=C2=A0.../python/<a href=3D"http://python3-ordered-set_4.1.0.bb" rel=3D"nor=
eferrer" target=3D"_blank">python3-ordered-set_4.1.0.bb</a>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A0...data-to-fix-flit-core-4-compatibilit.patch | 41 +++++++++++++++++<=
br>
=C2=A0.../python/<a href=3D"http://python3-ptyprocess_0.7.0.bb" rel=3D"nore=
ferrer" target=3D"_blank">python3-ptyprocess_0.7.0.bb</a>=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 |=C2=A0 5 +-<br>
=C2=A0...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++<br>
=C2=A0.../python/<a href=3D"http://python3-pytest-freezer_0.4.9.bb" rel=3D"=
noreferrer" target=3D"_blank">python3-pytest-freezer_0.4.9.bb</a>=C2=A0 =C2=
=A0 |=C2=A0 1 +<br>
=C2=A0...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++<br>
=C2=A0.../<a href=3D"http://python3-python-xmp-toolkit_2.1.0.bb" rel=3D"nor=
eferrer" target=3D"_blank">python3-python-xmp-toolkit_2.1.0.bb</a>=C2=A0 =
=C2=A0 =C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A0.../0001-Unpin-flit-core-dependency.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
2 +-<br>
=C2=A0...adata-to-fix-building-with-flit-core.patch | 46 ++++++++++++++++++=
+<br>
=C2=A0.../python/<a href=3D"http://python3-socksio_1.0.0.bb" rel=3D"norefer=
rer" target=3D"_blank">python3-socksio_1.0.0.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0|=C2=A0 5 +-<br>
=C2=A0...001-Permit-building-with-flit-core-4.patch | 18 ++++++++<br>
=C2=A0.../python/<a href=3D"http://python3-tinycss2_1.5.1.bb" rel=3D"norefe=
rrer" target=3D"_blank">python3-tinycss2_1.5.1.bb</a>=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 |=C2=A0 1 +<br>
=C2=A0...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++<br>
=C2=A0.../python/<a href=3D"http://python3-tomli-w_1.2.0.bb" rel=3D"norefer=
rer" target=3D"_blank">python3-tomli-w_1.2.0.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0|=C2=A0 2 +<br>
=C2=A0...001-Lock-deployment-dependencies-241.patch | 21 +++++++++<br>
=C2=A0.../python/<a href=3D"http://python3-truststore_0.10.5.bb" rel=3D"nor=
eferrer" target=3D"_blank">python3-truststore_0.10.5.bb</a>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A0...toml-allow-building-with-flit_core-4.patch | 24 ++++++++++<br>
=C2=A0.../python/<a href=3D"http://python3-twitter_4.17.0.bb" rel=3D"norefe=
rrer" target=3D"_blank">python3-twitter_4.17.0.bb</a>=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 |=C2=A0 1 +<br>
=C2=A0...01-Update-dependency-flit_core-to-v4.patch | 22 +++++++++<br>
=C2=A0.../python/<a href=3D"http://python3-webargs_8.7.1.bb" rel=3D"norefer=
rer" target=3D"_blank">python3-webargs_8.7.1.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A0...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++<br>
=C2=A0.../recipes-devtools/python/<a href=3D"http://tomcli_0.10.1.bb" rel=
=3D"noreferrer" target=3D"_blank">tomcli_0.10.1.bb</a>=C2=A0 |=C2=A0 1 +<br=
>
=C2=A0...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++<br>
=C2=A0.../<a href=3D"http://python3-cairocffi_1.7.1.bb" rel=3D"noreferrer" =
target=3D"_blank">python3-cairocffi_1.7.1.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 1 +<br>
=C2=A0...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++<br>
=C2=A0.../python3-gspread/<a href=3D"http://python3-gspread_6.2.1.bb" rel=
=3D"noreferrer" target=3D"_blank">python3-gspread_6.2.1.bb</a>=C2=A0 |=C2=
=A0 1 +<br>
=C2=A052 files changed, 675 insertions(+), 4 deletions(-)<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-argh/0=
001-pyproject.toml-allow-building-with-flit_core-4.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-arrow/=
0001-pyproject.toml-allow-building-with-flit_core-4.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-asynci=
notify/0001-pyproject.toml-allow-building-with-flit_core-4.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-backca=
ll/0001-pyproject.toml-use-PEP-621-metadata-for-flit_core-4.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-blinke=
r/0001-pyproject.toml-allow-building-with-flit_core-4.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-flask-=
mail/0001-pyproject.toml-allow-building-with-flit_core-4.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-flask-=
marshmallow/0001-Update-all-dependencies.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-flask-=
sqlalchemy/0001-pyproject.toml-allow-building-with-flit_core-4.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-flask/=
0001-pyproject.toml-allow-building-with-flit_core-4.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-itsdan=
gerous/0001-pyproject.toml-allow-building-with-flit_core-4.patch<br>
=C2=A0rename meta-python/recipes-devtools/python/{<a href=3D"http://python3=
-marshmallow_4.3.1.bb" rel=3D"noreferrer" target=3D"_blank">python3-marshma=
llow_4.3.1.bb</a> =3D&gt; <a href=3D"http://python3-marshmallow_4.4.0.bb" r=
el=3D"noreferrer" target=3D"_blank">python3-marshmallow_4.4.0.bb</a>} (91%)=
<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-mdit-p=
y-plugins/0001-pyproject.toml-allow-building-with-flit_core-4.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-mdurl/=
0001-pyproject.toml-allow-building-with-flit_core-4.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-ordere=
d-set/0001-pyproject.toml-allow-building-with-flit_core-4.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-ptypro=
cess/0001-Use-PEP-621-metadata-to-fix-flit-core-4-compatibilit.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-pytest=
-freezer/0001-pyproject.toml-allow-building-with-flit_core-4.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-python=
-xmp-toolkit/0001-pyproject.toml-allow-building-with-flit_core-4.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-socksi=
o/0002-Use-PEP-621-metadata-to-fix-building-with-flit-core.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-tinycs=
s2/0001-Permit-building-with-flit-core-4.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-tomli-=
w/0001-pyproject.toml-allow-building-with-flit_core-4.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-trusts=
tore/0001-Lock-deployment-dependencies-241.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-twitte=
r/0001-pyproject.toml-allow-building-with-flit_core-4.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-webarg=
s/0001-Update-dependency-flit_core-to-v4.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/tomcli/0001-py=
project.toml-allow-building-with-flit_core-4.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python3-cairocffi/pyt=
hon3-cairocffi/0001-pyproject.toml-allow-building-with-flit_core-4.patch<br=
>
=C2=A0create mode 100644 meta-python/recipes-devtools/python3-gspread/pytho=
n3-gspread/0001-pyproject.toml-allow-building-with-flit_core-4.patch<br>
<br>
-- <br>
2.47.3<br>
<br>
<br>
<br>
<br>
</blockquote></div>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#133427): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-devel/message/133427" rel=3D"noreferrer" target=3D"_blank">https=
://lists.openembedded.org/g/openembedded-devel/message/133427</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122503420/924=
729" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/mt=
/122503420/924729</a><br>
Group Owner: <a href=3D"mailto:openembedded-devel%2Bowner@lists.openembedde=
d.org" target=3D"_blank">openembedded-devel+owner@lists.openembedded.org</a=
><br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-devel=
/unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org=
/g/openembedded-devel/unsub</a> [<a href=3D"mailto:ticotimo@gmail.com" targ=
et=3D"_blank">ticotimo@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div></div>
</blockquote></div></div>

--00000000000044ee770661825518--
