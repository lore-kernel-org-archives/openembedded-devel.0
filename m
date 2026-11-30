Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.41706.1796069977332416395
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 12:19:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=SWW1PoNd;
 spf=pass (domain: konsulko.com, ip: 209.85.128.173, mailfrom: tim.orling@konsulko.com)
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4d6981c67so73455807b3.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 12:19:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796069976; cv=none;
        d=google.com; s=arc-20260327;
        b=GafGXb5VoYEwpawsu8UtvP0jolpkcSA2F4qT2Bh4nEhrp6ppJwvfTtucBmqM+9bRzT
         My86K4MW/7ZOAiMDf88w6VE6Jt1E/dgn96idn2yCLnVUUki4JWtQMs+3tMtjE7LSD+Yn
         qGfsHjtBuW+ZQdVHVDqlnPj4LBi+RmRmPVU+u6fL0kzPsm5n5UfV1XUelThrOa1bHer4
         oA/uoOlMeCou+RA+ZJ9Kq6hZ9V/GpSQpQvQdsvcQ6zfwmakoRW8mDLNMj+L7Hi3TPW//
         3rAW6Bf8JNSCy9Zo5tkT6eaJf9gXLxDZ/IcXEZP8CvesxCXF221gjApzHwaNfRk017oK
         zbDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=afLKs7yHefx9+79dFuXPrD9rXpMxEAyoUtq4ekmw000=;
        fh=44Y4jkZEE1cDs3JwafwPa5l4JDiiDQTnlzsBjVnfwac=;
        b=iVPR8h2Ki/ogGRgS1N62jEdhDOu25OTCKOt80kXaOmXL9A53t4pEIcMFphoWigQwx+
         mX5wO1df2b6xJUKKSjDrwT0dpZrlCuPsYUCF5n4967nKW8ZI4UGWQ84wz2BO7pqhPakg
         m5xG5fi+QUb+sUMAeBITdx3zwxGSV47wuzWu0tT1QyK7DXTLCZBv4E165l1XR34X/yp7
         VUVVJEuFDOQz2AjY+2Bwh6UBYh6kb9UJuQuWLfGUCfMrAI0dgl+y3YXEFSzSOQJUY0oe
         FzGMNrfFzhBEto1DZK+W70I3IL0sSxGvo9uZWEpxNUNVur6uvVxBVpgnxNbZ5T8I95SL
         W62w==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796069976; x=1796674776; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=afLKs7yHefx9+79dFuXPrD9rXpMxEAyoUtq4ekmw000=;
        b=SWW1PoNdVwjzjt/D2AM85VkdScYvEQxrtnPgtzh6UJjadS90gZvC1BiGNhb4ZOac9s
         Gxn9T2HOz0rQRfAFujxXSJsAEQ80RdmgYCdWGPFf15az1/OqygqZCVj1zrSkXrWS1yMa
         yVr9zc2QW8lUnm6dNYoBLUxbGDQSQQYkfMtYI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069976; x=1796674776;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=afLKs7yHefx9+79dFuXPrD9rXpMxEAyoUtq4ekmw000=;
        b=dPThihjBX0Z22GoThWEID3yd9A+6OZbTRFVJ5AotLfgfX9qB2i/zWB6uHWpy3g64oZ
         rqkFyCVUH1Bf1FCYtWtMdlXekygqbTtmyk8wpKCi3ufHZ5OkJlCoEWSqDtAlPpby21UK
         J0jni5ucaeciUaN+WsYlqeJKopY30xbI2oFp+EFD+Xo+A5tx+v1WW3o9b5e5YL8weDrN
         PHxqoQuPf5i4Eqnz6p2IWXc2eX/IMNocEMtKdfAJ8q8i7wzLIanldBcOb2ecMI+z/3PA
         UnFcAAlPnfI1JfHqhwVosUEz3d55D8rY8pRoIeiBSsVR4QOItgLs81Beg98mSi30bk4X
         Bi4A==
X-Forwarded-Encrypted: i=1; AL+hErERmZ/N4LmXAj5u/v99DiPozH2t9Gk1OW898g71qC9RfnufxvywLe0Hj+AG4hVUTLcymzhayHnpGDahCfVRA4g9nGE=@lists.openembedded.org
X-Gm-Message-State: APuU4Z9qAUYVW+Uab6ZTNlMfO2nUdCZY4wDBltCstvx3TtZrayaIyB7Q
	vXziAUus2WBeLsU7+n15a9DhqCGFwUEPLg7NqhTuG5MavOSRhF2fgGs4RBKKaVGGKmJPFozo6RT
	E1hS6z5jpf0m8WDifwMBQjWBBNrioAgG2mf0Hqen8MQ==
X-Gm-Gg: AZFdTZfhAmsVKV+KGYbVj56z91P6+XeGJU+sHqUvikW6W/Xm4FcXJ6ZuAHNaxxTnM9d
	6d/OIa33/BjqgYucUHsRWNTazytest77fCzCYgdbO9UWWCu1Zq9BD1NDNsUPldTcQNQpYGRU7af
	yQRibvTgsz7KEBxfTd6ysMApKknviq0EpI0Q7FydxtoRkfeNmAkqKpLN7ZxzjtDzQPM0MOqy9Wg
	dxGv135l6yE3Rgoqrj8oeoLfhZXguudXap/SFAuFt42i3iQ4SmBw8BOyyaxiDBSZya9ZQ+KOCRZ
	ZExdc1KJHUw9WOgxIFZZ7kj9iF63VIZAMxgtfcwroxPsfg3WFNybkdgS+X6PWvBT5Qt2q/N+jlX
	dt1lW66zD9eq0xWjkiEok7f8+P3/Nj1oxHniw3D2PIphLZiyeRCNSNCypWrooQywh/5sp9TkOQr
	snCX1kzYIZJvbfZJZpLHM=
X-Received: by 2002:a05:690c:a003:b0:8b5:5dd9:40ca with SMTP id
 00721157ae682-8b55dd9415emr86893607b3.1.1796069976196; Mon, 30 Nov 2026
 12:19:36 -0800 (PST)
MIME-Version: 1.0
References: <20261129192919.14731-1-tim.orling@konsulko.com>
 <CAMKF1srfV7Dn+nOP5wr2X24hJBta-xKpP0QqgUArLMie+5s=bA@mail.gmail.com>
 <CANx9H-CWg7G0zzKQajiUJBeoKFWykP6Qo3sNfdGF5QdoRE50bw@mail.gmail.com> <CAMKF1so74T0XxsTh_xDRkehb09=XCbNshP2XvUhU+Aw15eAZLQ@mail.gmail.com>
In-Reply-To: <CAMKF1so74T0XxsTh_xDRkehb09=XCbNshP2XvUhU+Aw15eAZLQ@mail.gmail.com>
From: Tim Orling <tim.orling@konsulko.com>
Date: Mon, 30 Nov 2026 12:19:24 -0800
X-Gm-Features: Aa3M54ovzwPnCOlBtffv6H2kusL9JbcE119H40fYx_sPS5Fj6ngWX33KYmStGss
Message-ID: <CAOyo-87ERJcLO0z8GBX+gkM5R0VuUQ+ExwaKo4co39=NoGDM5w@mail.gmail.com>
Subject: Re: [oe] [meta-python][PATCH 00/26] allow building with flit_core 4
To: Khem Raj <raj.khem@gmail.com>
Cc: Tim Orling <ticotimo@gmail.com>, openembedded-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000ec63690661842078"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 20:19:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133594

--000000000000ec63690661842078
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:11=E2=80=AFAM Khem Raj <raj.khem@gmail.com> wrot=
e:

>
>
> On Sun, Nov 29, 2026 at 6:27=E2=80=AFPM Tim Orling <ticotimo@gmail.com> w=
rote:
>
>>
>>
>> On Sun, Nov 29, 2026 at 5:57=E2=80=AFPM Khem Raj via openembedded-devel =
<raj.khem=3D
>> gmail.com@lists.openembedded.org> wrote:
>>
>>> Hi Tim
>>>
>>> Would you mind rebasing them on top of master-next ?
>>>
>>
>> There is nothing to rebase? Your master-next has the same content
>> as the series I sent, with a few changes in Upstream-Status details
>> and of course your S-o-B.
>>
>
> I have rebased to use this series in master-next, Some of the patches nee=
d
> Upstream-Status update
> but I have lined up a separate patch on top of this series for that.
>
>
Thank you!
Let me know if there is anything else related I can help with.


>
>>
>>> On Sun, Nov 29, 2026 at 11:29=E2=80=AFAM Tim Orling via openembedded-de=
vel
>>> <tim.orling=3Dkonsulko.com@lists.openembedded.org> wrote:
>>>
>>>> We have been talking about the python3-flit-core move to 4.x.y since
>>>> August. I have been working on this patch series for a month.
>>>>
>>>> These recipes pin flit_core <4 in their build requires, so they fail
>>>> to build once python3-flit-core is upgraded to 4.2.0. This series
>>>> depends on the oe-core series "python3-flit-core: upgrade to 4.2.0, fi=
x
>>>> recipes that pin flit_core <4", which also explains the approach.
>>>>
>>>> Where upstream already has a fix it is backported; otherwise the patch
>>>> only raises the upper bound to <5, or moves the metadata to the
>>>> [project] table where the recipe still used [tool.flit.metadata], and
>>>> the Upstream-Status says whether it was submitted or declined upstream=
.
>>>> The recipe fixes also build with flit-core 3.12.0.
>>>>
>>>> It includes Khem's python3-marshmallow 4.4.0 upgrade from master-next,
>>>> since 4.4.0 requires flit_core >=3D4.
>>>>
>>>> Testing: all 118 python_flit_core targets in oe-core and meta-python
>>>> (target and native) build with flit-core 4.2.0. The ptests of
>>>> python3-arrow, python3-blinker, python3-flask, python3-marshmallow,
>>>> python3-ordered-set, python3-ptyprocess, python3-tomli-w and tomcli pa=
ss
>>>> on qemux86-64.
>>>>
>>>> I do not personally intend to send the fixes upstream. There are simpl=
y
>>>> too many of them and some of the projects are openly hostile to AI
>>>> submissions. I have zero interest in fighting upstream. If we do find
>>>> issues in these recipes that are proven to be caused by the flit-core =
>4
>>>> change I will do my best to help. If someone else wants to track down
>>>> patches from other distros or submit them upstream, please feel free t=
o
>>>> send follow up patches for these recipes to change the Upstream-Status=
.
>>>> Otherwise, my hope is that upstreams will either upgrade to flit-core =
>4
>>>> or will move on to other PEP-517 backends and avoid the problem
>>>> entirely.
>>>>
>>>> Khem Raj (1):
>>>>   python3-marshmallow: Upgrade 4.3.1 -> 4.4.0
>>>>
>>>> Tim Orling (25):
>>>>   python3-argh: allow building with flit_core 4
>>>>   python3-arrow: allow building with flit_core 4
>>>>   python3-asyncinotify: allow building with flit_core 4
>>>>   python3-backcall: allow building with flit_core 4
>>>>   python3-blinker: allow building with flit_core 4
>>>>   python3-flask-mail: allow building with flit_core 4
>>>>   python3-flask-marshmallow: allow building with flit_core 4
>>>>   python3-flask-sqlalchemy: allow building with flit_core 4
>>>>   python3-flask: allow building with flit_core 4
>>>>   python3-itsdangerous: allow building with flit_core 4
>>>>   python3-mdit-py-plugins: allow building with flit_core 4
>>>>   python3-mdurl: allow building with flit_core 4
>>>>   python3-ordered-set: allow building with flit_core 4
>>>>   python3-ptyprocess: allow building with flit_core 4
>>>>   python3-pytest-freezer: allow building with flit_core 4
>>>>   python3-python-xmp-toolkit: allow building with flit_core 4
>>>>   python3-socksio: allow building with flit_core 4
>>>>   python3-tinycss2: allow building with flit_core 4
>>>>   python3-tomli-w: allow building with flit_core 4
>>>>   python3-twitter: allow building with flit_core 4
>>>>   python3-webargs: allow building with flit_core 4
>>>>   tomcli: allow building with flit_core 4
>>>>   python3-cairocffi: allow building with flit_core 4
>>>>   python3-gspread: allow building with flit_core 4
>>>>   python3-truststore: allow building with flit_core 4
>>>>
>>>>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>>>>  .../python/python3-argh_0.31.3.bb             |  1 +
>>>>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>>>>  .../python/python3-arrow_1.4.0.bb             |  1 +
>>>>  ...toml-allow-building-with-flit_core-4.patch | 22 +++++++++
>>>>  .../python/python3-asyncinotify_4.4.4.bb      |  1 +
>>>>  ...use-PEP-621-metadata-for-flit_core-4.patch | 43 +++++++++++++++++
>>>>  .../python/python3-backcall_0.2.0.bb          |  1 +
>>>>  ...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++
>>>>  .../python/python3-blinker_1.9.0.bb           |  1 +
>>>>  ...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++
>>>>  .../python/python3-flask-mail_0.10.0.bb       |  1 +
>>>>  .../0001-Update-all-dependencies.patch        | 22 +++++++++
>>>>  .../python/python3-flask-marshmallow_1.5.0.bb |  1 +
>>>>  ...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++
>>>>  .../python/python3-flask-sqlalchemy_3.1.1.bb  |  1 +
>>>>  ...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++
>>>>  .../python/python3-flask_3.1.3.bb             |  1 +
>>>>  ...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++
>>>>  .../python/python3-itsdangerous_2.2.0.bb      |  1 +
>>>>  ..._4.3.1.bb =3D> python3-marshmallow_4.4.0.bb} |  2 +-
>>>>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>>>>  .../python/python3-mdit-py-plugins_0.7.0.bb   |  1 +
>>>>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>>>>  .../python/python3-mdurl_0.1.2.bb             |  1 +
>>>>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>>>>  .../python/python3-ordered-set_4.1.0.bb       |  1 +
>>>>  ...data-to-fix-flit-core-4-compatibilit.patch | 41 +++++++++++++++++
>>>>  .../python/python3-ptyprocess_0.7.0.bb        |  5 +-
>>>>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>>>>  .../python/python3-pytest-freezer_0.4.9.bb    |  1 +
>>>>  ...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++
>>>>  .../python3-python-xmp-toolkit_2.1.0.bb       |  1 +
>>>>  .../0001-Unpin-flit-core-dependency.patch     |  2 +-
>>>>  ...adata-to-fix-building-with-flit-core.patch | 46 ++++++++++++++++++=
+
>>>>  .../python/python3-socksio_1.0.0.bb           |  5 +-
>>>>  ...001-Permit-building-with-flit-core-4.patch | 18 ++++++++
>>>>  .../python/python3-tinycss2_1.5.1.bb          |  1 +
>>>>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>>>>  .../python/python3-tomli-w_1.2.0.bb           |  2 +
>>>>  ...001-Lock-deployment-dependencies-241.patch | 21 +++++++++
>>>>  .../python/python3-truststore_0.10.5.bb       |  1 +
>>>>  ...toml-allow-building-with-flit_core-4.patch | 24 ++++++++++
>>>>  .../python/python3-twitter_4.17.0.bb          |  1 +
>>>>  ...01-Update-dependency-flit_core-to-v4.patch | 22 +++++++++
>>>>  .../python/python3-webargs_8.7.1.bb           |  1 +
>>>>  ...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++
>>>>  .../recipes-devtools/python/tomcli_0.10.1.bb  |  1 +
>>>>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>>>>  .../python3-cairocffi_1.7.1.bb                |  1 +
>>>>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>>>>  .../python3-gspread/python3-gspread_6.2.1.bb  |  1 +
>>>>  52 files changed, 675 insertions(+), 4 deletions(-)
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/python3-argh/0001-pyproject.toml-a=
llow-building-with-flit_core-4.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/python3-arrow/0001-pyproject.toml-=
allow-building-with-flit_core-4.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/python3-asyncinotify/0001-pyprojec=
t.toml-allow-building-with-flit_core-4.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/python3-backcall/0001-pyproject.to=
ml-use-PEP-621-metadata-for-flit_core-4.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/python3-blinker/0001-pyproject.tom=
l-allow-building-with-flit_core-4.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/python3-flask-mail/0001-pyproject.=
toml-allow-building-with-flit_core-4.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/python3-flask-marshmallow/0001-Upd=
ate-all-dependencies.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/python3-flask-sqlalchemy/0001-pypr=
oject.toml-allow-building-with-flit_core-4.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/python3-flask/0001-pyproject.toml-=
allow-building-with-flit_core-4.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/python3-itsdangerous/0001-pyprojec=
t.toml-allow-building-with-flit_core-4.patch
>>>>  rename meta-python/recipes-devtools/python/{
>>>> python3-marshmallow_4.3.1.bb =3D> python3-marshmallow_4.4.0.bb} (91%)
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/python3-mdit-py-plugins/0001-pypro=
ject.toml-allow-building-with-flit_core-4.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/python3-mdurl/0001-pyproject.toml-=
allow-building-with-flit_core-4.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/python3-ordered-set/0001-pyproject=
.toml-allow-building-with-flit_core-4.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/python3-ptyprocess/0001-Use-PEP-62=
1-metadata-to-fix-flit-core-4-compatibilit.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/python3-pytest-freezer/0001-pyproj=
ect.toml-allow-building-with-flit_core-4.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/python3-python-xmp-toolkit/0001-py=
project.toml-allow-building-with-flit_core-4.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/python3-socksio/0002-Use-PEP-621-m=
etadata-to-fix-building-with-flit-core.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/python3-tinycss2/0001-Permit-build=
ing-with-flit-core-4.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/python3-tomli-w/0001-pyproject.tom=
l-allow-building-with-flit_core-4.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/python3-truststore/0001-Lock-deplo=
yment-dependencies-241.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/python3-twitter/0001-pyproject.tom=
l-allow-building-with-flit_core-4.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/python3-webargs/0001-Update-depend=
ency-flit_core-to-v4.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python/tomcli/0001-pyproject.toml-allow-b=
uilding-with-flit_core-4.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python3-cairocffi/python3-cairocffi/0001-=
pyproject.toml-allow-building-with-flit_core-4.patch
>>>>  create mode 100644
>>>> meta-python/recipes-devtools/python3-gspread/python3-gspread/0001-pypr=
oject.toml-allow-building-with-flit_core-4.patch
>>>>
>>>> --
>>>> 2.47.3
>>>>
>>>>
>>>>
>>>>
>>>>
>>> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>>> Links: You receive all messages sent to this group.
>>> View/Reply Online (#133427):
>>> https://lists.openembedded.org/g/openembedded-devel/message/133427
>>> Mute This Topic: https://lists.openembedded.org/mt/122503420/924729
>>> Group Owner: openembedded-devel+owner@lists.openembedded.org
>>> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub =
[
>>> ticotimo@gmail.com]
>>> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>>>
>>>

--000000000000ec63690661842078
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Nov 30,=
 2026 at 10:11=E2=80=AFAM Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com=
">raj.khem@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quo=
te" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204=
);padding-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div cl=
ass=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Sun, Nov 29, 2=
026 at 6:27=E2=80=AFPM Tim Orling &lt;<a href=3D"mailto:ticotimo@gmail.com"=
 target=3D"_blank">ticotimo@gmail.com</a>&gt; wrote:<br></div><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px soli=
d rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr"><br>=
</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">=
On Sun, Nov 29, 2026 at 5:57=E2=80=AFPM Khem Raj via openembedded-devel &lt=
;raj.khem=3D<a href=3D"mailto:gmail.com@lists.openembedded.org" target=3D"_=
blank">gmail.com@lists.openembedded.org</a>&gt; wrote:<br></div><blockquote=
 class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px so=
lid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr">Hi Tim<div><br></di=
v><div>Would you mind rebasing them on top of master-next ?</div></div></bl=
ockquote><div><br></div><div>There is nothing to rebase? Your master-next h=
as the same content</div><div>as the series I sent, with a few changes in U=
pstream-Status details</div><div>and of course your S-o-B.</div></div></div=
></blockquote><div><br></div><div>I have rebased to use this series in mast=
er-next, Some of the patches need Upstream-Status update</div><div>but I ha=
ve lined up a separate patch on top of this series for that.</div><div>=C2=
=A0</div></div></div></blockquote><div>Thank you!</div><div>Let me know if =
there is anything else related I can help with.</div><div>=C2=A0</div><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:=
1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div class=3D=
"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px=
 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D=
"ltr"><div class=3D"gmail_quote"><div><br></div><blockquote class=3D"gmail_=
quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,=
204);padding-left:1ex"><br><div class=3D"gmail_quote"><div dir=3D"ltr" clas=
s=3D"gmail_attr">On Sun, Nov 29, 2026 at 11:29=E2=80=AFAM Tim Orling via op=
enembedded-devel &lt;tim.orling=3D<a href=3D"mailto:konsulko.com@lists.open=
embedded.org" target=3D"_blank">konsulko.com@lists.openembedded.org</a>&gt;=
 wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px =
0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">We have =
been talking about the python3-flit-core move to 4.x.y since<br>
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
</blockquote></div></div>

--000000000000ec63690661842078--
