Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24109.1796003827449387601
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 17:57:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Ty+P/dGX;
 spf=pass (domain: gmail.com, ip: 74.125.224.48, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67db23d8892so10382309d50.2
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 17:57:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796003826; cv=none;
        d=google.com; s=arc-20260327;
        b=OfvEJ53dOW8X2zOSCekLs+ytzBadqMJonMCeRtjkzC2HZqJqgWVOz0KMGNExdk/YPm
         ZnVCcdTwGA+YGgEddb/aQke0cxjeHR+hG4Ga9eOnSsXE5irH+ylrkV8CQKkNGewKz/uM
         gqrxURmL0jc4xoudZ4QQPaC0LSkfgxyVZ707ERdbCtBLZvCk3Qm7vibQ4jTqkAU8FbAG
         LxNmRvvYeJBvju+tPNSEFd/17i54f8SqHQm0PfZ2rHlqqMet3FwsRSewhlUCu1hBzuV2
         rRw59wZf0PCVYxf3rXqVsgobIqNbrMheHMj7g8vJsuBbRWKENiVJrnFa/pKULegJfhDs
         IijQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=M7aSPxP1bXP7RsiZn/bbsKuFYgY+BuA8JRNfEfklnO4=;
        fh=iuPgE0vqCia+ULEOAROykHtInCWNdKWkXhHUfxtB2n4=;
        b=pA3C9q18Svp4F6DyWkYwEQYGmyo8n5V8yx3t9WmbSG2pyL3cdZoIK63/Xuqq8qJu9R
         Uz90ywUWPzuRJY8g7kekMCMYLaOS7j5YQ09YVayRDBlNnHnaht8Lklc8JIt6omEOxCZm
         HtSxGX9o0xD3vIfGMvBNbf3EJnIPitwI3Nd7pKJwZk9E4KQW0XxvX7+Qks+QwsiVe0qx
         2DnQ8KDAxAXfnFk04/7B/LlvEdimf1CxdqL9Pm0tkFQfQJfMjgYRdqbRNrpN5qZu5ic4
         S4TZlFxzhV3JJ7HwmDMPxQcpD4hD6nszNVqWLuMrzZ2rqMlrVpTfXeIbrt4qWIGuB52n
         jsQg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796003826; x=1796608626; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M7aSPxP1bXP7RsiZn/bbsKuFYgY+BuA8JRNfEfklnO4=;
        b=Ty+P/dGXOa3w+b15ENCghiSQk9erRRCbzWL8+uSDb72pk7t+E49VRiXSZWSU1NImyi
         qU9VNAUz2sIikN2LEx9LkZorlWVOsmWdDOhAnfDD5iDkGmtP4IDrFtw1vUoC21eUY7Ug
         oF2+9A7WeUcQoPkysKaDcZrdSAEIsl3GGamf+Jk397EaPBJMO4qvhS4nQnBtF8JaQASJ
         M9j9XeUIbL2a33efyWm9W1g7CbFkv0tri/XG91SVeJquJuBl1VtcT6qI7b9VbxVMHu7S
         g7CnBppCdNYy7wNcFnNUbCsDUYcA1k3t2m80yyj1+cz6m0WOOexVB/yGIGIGcrLQomcC
         Elfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796003826; x=1796608626;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M7aSPxP1bXP7RsiZn/bbsKuFYgY+BuA8JRNfEfklnO4=;
        b=Yh22DIrgvhcUOBCU7yxoAVDCy7w/zhqGX/x4I+x6VLqeYsLs23ZR/PZ42qbV7m3h45
         XUAxCKTmbeprjrV1AVzCpL5DNNnErQ3mreO6OvYG2YZaoMtR5rHsHXhN9mNfmAANAxzN
         Wt09XuKEz1B/YLbTlkJmREu2nO1m+76dI9qUajOsA1ThTS4ZiQb0P7pckub06Vlhmgob
         bZUUpl4hRk1OO2mUd0jHa39YlpmMy0xLkBZdBn2rQm6D851nYOwcLigPMQ6aYTxjczSN
         dlLol2G5J4tdiWykE7LSha0xtSyEVMkDPNXTCtccIoE3f7PX2pNiujdb0AZjBmpleqTN
         eY8A==
X-Gm-Message-State: APuU4Z/cAE8snT0gOForYxeBbT4QaTBBzaoTURWH+RGMhC8B6tLppKuo
	vCqZMS4mh8Dp981om5DgwOa59wezZacaXwrbmkQdXBH8MWmY1KYUAjqoXbxPbtMB4FEkvjwXig7
	s6nNiBLjwgH2nFSOoy/8RJgTAyqc8fz4=
X-Gm-Gg: AZFdTZeoznXrPs2/t23O57ILzt/K5OL2xvYQUfEiVb1mXGAatBxerHgUw3hNuAYwW02
	FiF+txlv9CKkRvag4GfUNDLGDCKVMSYNixVHuNSoKKV7YcvTP3LesDCOkZTKY9xgHVe9lnDFgGE
	g8FVwVye2E/WexEjfr1Vh8V5xo0TKe6FUxzb5TDqPHoAFM6i/nwxXga3xmPHj7pX/L7bh3Mwbl2
	Nj3K/64OgBNUhsyvU498/cPCmt2l2etgkbwSyq3VfrXCsSChNgZTiOBokAJRGbdzpEgaFpLZ5hw
	wBt/Fvtsv7YSqSfiBYqj8iGy/Kgm2I2+4VtkKthFyMyDCr0Y2I1iONNGxg+iV55du9LGp4X2isV
	temhZLhQq3KkoJIIy3Uw4n6j1XvP5YIz54UBmR9Zmg90BqOgXwo1qDyf+3nW1oq+R8HVWfdEVQV
	Uzh2/mQF9tT5SgVoTXKivb0KXNTNMBUvyLlmQkI6vr/mTpKlkHWoX6dRyvmaw53SoclmcFUPITq
	7h/pArsnjnbVGA6kF+vlSVgpkdh/m3lDTIdD/lOR3J4Ctj9krynHR6TVpLXWa04GadCYJA1Sg+D
	MnOd9bEoVoveD1QFsYvLijRqwus7tq+xPQ8qekQdINAudjJP6aap++LAaHj1JouD74kxTfLA4Mm
	1XZoa6vukq2ic72V+eF13Sng=
X-Received: by 2002:a05:690e:c4c:b0:67d:a7fe:a90a with SMTP id
 956f58d0204a3-67df447db79mr15401047d50.79.1796003826344; Sun, 29 Nov 2026
 17:57:06 -0800 (PST)
MIME-Version: 1.0
References: <20261129192919.14731-1-tim.orling@konsulko.com>
In-Reply-To: <20261129192919.14731-1-tim.orling@konsulko.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Sun, 29 Nov 2026 17:56:39 -0800
X-Gm-Features: Aa3M54plDJhBeiqtN3mroAQt9B4SBRmlf_M8EjbzP18L3KZ-9e_32p5VcVQqrJ4
Message-ID: <CAMKF1srfV7Dn+nOP5wr2X24hJBta-xKpP0QqgUArLMie+5s=bA@mail.gmail.com>
Subject: Re: [oe] [meta-python][PATCH 00/26] allow building with flit_core 4
To: tim.orling@konsulko.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="00000000000015a7f2066174ba84"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 01:57:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133427

--00000000000015a7f2066174ba84
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tim

Would you mind rebasing them on top of master-next ?

On Sun, Nov 29, 2026 at 11:29=E2=80=AFAM Tim Orling via openembedded-devel
<tim.orling=3Dkonsulko.com@lists.openembedded.org> wrote:

> We have been talking about the python3-flit-core move to 4.x.y since
> August. I have been working on this patch series for a month.
>
> These recipes pin flit_core <4 in their build requires, so they fail
> to build once python3-flit-core is upgraded to 4.2.0. This series
> depends on the oe-core series "python3-flit-core: upgrade to 4.2.0, fix
> recipes that pin flit_core <4", which also explains the approach.
>
> Where upstream already has a fix it is backported; otherwise the patch
> only raises the upper bound to <5, or moves the metadata to the
> [project] table where the recipe still used [tool.flit.metadata], and
> the Upstream-Status says whether it was submitted or declined upstream.
> The recipe fixes also build with flit-core 3.12.0.
>
> It includes Khem's python3-marshmallow 4.4.0 upgrade from master-next,
> since 4.4.0 requires flit_core >=3D4.
>
> Testing: all 118 python_flit_core targets in oe-core and meta-python
> (target and native) build with flit-core 4.2.0. The ptests of
> python3-arrow, python3-blinker, python3-flask, python3-marshmallow,
> python3-ordered-set, python3-ptyprocess, python3-tomli-w and tomcli pass
> on qemux86-64.
>
> I do not personally intend to send the fixes upstream. There are simply
> too many of them and some of the projects are openly hostile to AI
> submissions. I have zero interest in fighting upstream. If we do find
> issues in these recipes that are proven to be caused by the flit-core >4
> change I will do my best to help. If someone else wants to track down
> patches from other distros or submit them upstream, please feel free to
> send follow up patches for these recipes to change the Upstream-Status.
> Otherwise, my hope is that upstreams will either upgrade to flit-core >4
> or will move on to other PEP-517 backends and avoid the problem
> entirely.
>
> Khem Raj (1):
>   python3-marshmallow: Upgrade 4.3.1 -> 4.4.0
>
> Tim Orling (25):
>   python3-argh: allow building with flit_core 4
>   python3-arrow: allow building with flit_core 4
>   python3-asyncinotify: allow building with flit_core 4
>   python3-backcall: allow building with flit_core 4
>   python3-blinker: allow building with flit_core 4
>   python3-flask-mail: allow building with flit_core 4
>   python3-flask-marshmallow: allow building with flit_core 4
>   python3-flask-sqlalchemy: allow building with flit_core 4
>   python3-flask: allow building with flit_core 4
>   python3-itsdangerous: allow building with flit_core 4
>   python3-mdit-py-plugins: allow building with flit_core 4
>   python3-mdurl: allow building with flit_core 4
>   python3-ordered-set: allow building with flit_core 4
>   python3-ptyprocess: allow building with flit_core 4
>   python3-pytest-freezer: allow building with flit_core 4
>   python3-python-xmp-toolkit: allow building with flit_core 4
>   python3-socksio: allow building with flit_core 4
>   python3-tinycss2: allow building with flit_core 4
>   python3-tomli-w: allow building with flit_core 4
>   python3-twitter: allow building with flit_core 4
>   python3-webargs: allow building with flit_core 4
>   tomcli: allow building with flit_core 4
>   python3-cairocffi: allow building with flit_core 4
>   python3-gspread: allow building with flit_core 4
>   python3-truststore: allow building with flit_core 4
>
>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>  .../python/python3-argh_0.31.3.bb             |  1 +
>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>  .../python/python3-arrow_1.4.0.bb             |  1 +
>  ...toml-allow-building-with-flit_core-4.patch | 22 +++++++++
>  .../python/python3-asyncinotify_4.4.4.bb      |  1 +
>  ...use-PEP-621-metadata-for-flit_core-4.patch | 43 +++++++++++++++++
>  .../python/python3-backcall_0.2.0.bb          |  1 +
>  ...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++
>  .../python/python3-blinker_1.9.0.bb           |  1 +
>  ...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++
>  .../python/python3-flask-mail_0.10.0.bb       |  1 +
>  .../0001-Update-all-dependencies.patch        | 22 +++++++++
>  .../python/python3-flask-marshmallow_1.5.0.bb |  1 +
>  ...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++
>  .../python/python3-flask-sqlalchemy_3.1.1.bb  |  1 +
>  ...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++
>  .../python/python3-flask_3.1.3.bb             |  1 +
>  ...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++
>  .../python/python3-itsdangerous_2.2.0.bb      |  1 +
>  ..._4.3.1.bb =3D> python3-marshmallow_4.4.0.bb} |  2 +-
>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>  .../python/python3-mdit-py-plugins_0.7.0.bb   |  1 +
>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>  .../python/python3-mdurl_0.1.2.bb             |  1 +
>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>  .../python/python3-ordered-set_4.1.0.bb       |  1 +
>  ...data-to-fix-flit-core-4-compatibilit.patch | 41 +++++++++++++++++
>  .../python/python3-ptyprocess_0.7.0.bb        |  5 +-
>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>  .../python/python3-pytest-freezer_0.4.9.bb    |  1 +
>  ...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++
>  .../python3-python-xmp-toolkit_2.1.0.bb       |  1 +
>  .../0001-Unpin-flit-core-dependency.patch     |  2 +-
>  ...adata-to-fix-building-with-flit-core.patch | 46 +++++++++++++++++++
>  .../python/python3-socksio_1.0.0.bb           |  5 +-
>  ...001-Permit-building-with-flit-core-4.patch | 18 ++++++++
>  .../python/python3-tinycss2_1.5.1.bb          |  1 +
>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>  .../python/python3-tomli-w_1.2.0.bb           |  2 +
>  ...001-Lock-deployment-dependencies-241.patch | 21 +++++++++
>  .../python/python3-truststore_0.10.5.bb       |  1 +
>  ...toml-allow-building-with-flit_core-4.patch | 24 ++++++++++
>  .../python/python3-twitter_4.17.0.bb          |  1 +
>  ...01-Update-dependency-flit_core-to-v4.patch | 22 +++++++++
>  .../python/python3-webargs_8.7.1.bb           |  1 +
>  ...toml-allow-building-with-flit_core-4.patch | 25 ++++++++++
>  .../recipes-devtools/python/tomcli_0.10.1.bb  |  1 +
>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>  .../python3-cairocffi_1.7.1.bb                |  1 +
>  ...toml-allow-building-with-flit_core-4.patch | 23 ++++++++++
>  .../python3-gspread/python3-gspread_6.2.1.bb  |  1 +
>  52 files changed, 675 insertions(+), 4 deletions(-)
>  create mode 100644
> meta-python/recipes-devtools/python/python3-argh/0001-pyproject.toml-allo=
w-building-with-flit_core-4.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-arrow/0001-pyproject.toml-all=
ow-building-with-flit_core-4.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-asyncinotify/0001-pyproject.t=
oml-allow-building-with-flit_core-4.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-backcall/0001-pyproject.toml-=
use-PEP-621-metadata-for-flit_core-4.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-blinker/0001-pyproject.toml-a=
llow-building-with-flit_core-4.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-flask-mail/0001-pyproject.tom=
l-allow-building-with-flit_core-4.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-flask-marshmallow/0001-Update=
-all-dependencies.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-flask-sqlalchemy/0001-pyproje=
ct.toml-allow-building-with-flit_core-4.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-flask/0001-pyproject.toml-all=
ow-building-with-flit_core-4.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-itsdangerous/0001-pyproject.t=
oml-allow-building-with-flit_core-4.patch
>  rename meta-python/recipes-devtools/python/{python3-marshmallow_4.3.1.bb
> =3D> python3-marshmallow_4.4.0.bb} (91%)
>  create mode 100644
> meta-python/recipes-devtools/python/python3-mdit-py-plugins/0001-pyprojec=
t.toml-allow-building-with-flit_core-4.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-mdurl/0001-pyproject.toml-all=
ow-building-with-flit_core-4.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-ordered-set/0001-pyproject.to=
ml-allow-building-with-flit_core-4.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-ptyprocess/0001-Use-PEP-621-m=
etadata-to-fix-flit-core-4-compatibilit.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-pytest-freezer/0001-pyproject=
.toml-allow-building-with-flit_core-4.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-python-xmp-toolkit/0001-pypro=
ject.toml-allow-building-with-flit_core-4.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-socksio/0002-Use-PEP-621-meta=
data-to-fix-building-with-flit-core.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-tinycss2/0001-Permit-building=
-with-flit-core-4.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-tomli-w/0001-pyproject.toml-a=
llow-building-with-flit_core-4.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-truststore/0001-Lock-deployme=
nt-dependencies-241.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-twitter/0001-pyproject.toml-a=
llow-building-with-flit_core-4.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-webargs/0001-Update-dependenc=
y-flit_core-to-v4.patch
>  create mode 100644
> meta-python/recipes-devtools/python/tomcli/0001-pyproject.toml-allow-buil=
ding-with-flit_core-4.patch
>  create mode 100644
> meta-python/recipes-devtools/python3-cairocffi/python3-cairocffi/0001-pyp=
roject.toml-allow-building-with-flit_core-4.patch
>  create mode 100644
> meta-python/recipes-devtools/python3-gspread/python3-gspread/0001-pyproje=
ct.toml-allow-building-with-flit_core-4.patch
>
> --
> 2.47.3
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#133400):
> https://lists.openembedded.org/g/openembedded-devel/message/133400
> Mute This Topic: https://lists.openembedded.org/mt/122503420/1997914
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [
> raj.khem@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--00000000000015a7f2066174ba84
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Tim<div><br></div><div>Would you mind rebasing them on =
top of master-next ?</div></div><br><div class=3D"gmail_quote gmail_quote_c=
ontainer"><div dir=3D"ltr" class=3D"gmail_attr">On Sun, Nov 29, 2026 at 11:=
29=E2=80=AFAM Tim Orling via openembedded-devel &lt;tim.orling=3D<a href=3D=
"mailto:konsulko.com@lists.openembedded.org">konsulko.com@lists.openembedde=
d.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:=
1ex">We have been talking about the python3-flit-core move to 4.x.y since<b=
r>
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
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#133400): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-devel/message/133400" rel=3D"noreferrer" target=3D"_blank">https=
://lists.openembedded.org/g/openembedded-devel/message/133400</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122503420/199=
7914" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122503420/1997914</a><br>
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

--00000000000015a7f2066174ba84--
