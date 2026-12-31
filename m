Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.27466.1798681571511537319
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 17:46:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VJr4Sx9x;
 spf=pass (domain: gmail.com, ip: 209.85.128.172, mailfrom: raj.khem@gmail.com)
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b8ef564b45so63360647b3.3
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 17:46:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798681571; cv=none;
        d=google.com; s=arc-20260327;
        b=G4H2vVFaIVW4kw1wCukX9GiWRjiPfMYixNDhGNxD1xgDMQFJDtfsZO9EVJJTxA1ROK
         vKX6aTbQBMSzMjHOc+2KeHN+RPsgXY6ZzfHdTj9RfRO+JDVarcD8AsYQN1aRGmAbjRFz
         wH5LGNI441PHveDG5fxtKOC/S3M1L8b6lJwTfArR+9d64LheylX5X96grYii1ukchglp
         WSiVB4nJHJdZWG2a5Of9S4B10wFgsWd4OmTpkRF/aKECw85cyhrpCmMzEvd6kPuvtMf4
         KLH8j8YSZQn0DTUVf+Mn5+DDXmTdxjZv+43OuW3Ybn3nilhXYapJa0CU28y9YS10UUGP
         7exQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=I0WtIqWIM9wtWqwMVeAfjy/h8ZSPjJjbpE2Gx1r3ids=;
        fh=9HNr8sgPW3GRQKeXoQzKABG56O9zFIm1/RYlSKB7tKw=;
        b=PPamehRBwo043Kk5aJvXNDD1k88R2lEw7wBfOtpTS41IT5oaoL/EE3ARqPXqgEWIY0
         Ag5/qA5mspPpTV4skLG2cXlmgKtBgMTRYgPCBhvS4oaz0HhbHx249fI7g7cXfDBg7zBz
         mlFrWwHzPpA9/81exjBVBj2McsLfEpi6Nb9PbqrBwwES0QrZk9aRUH71OCkNbKvlz9zd
         /uwBd2Uk0Je9V0RrB7afW+VwnnoHIGPv2w9k+MRgUzGV8wxUiDRwb9w5EZCwn1vl9DMc
         uVk+RCCSMYKnKrm/ZvXEiPSTuc0pLE7Gsf2QMW3jiBpjRmpGpmhHBD33jDsRJMA5l6eW
         +PfQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798681571; x=1799286371; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I0WtIqWIM9wtWqwMVeAfjy/h8ZSPjJjbpE2Gx1r3ids=;
        b=VJr4Sx9xI/dT9padUnvaoIbaotJWlu0gAswc2wsPi1P4mcsI2f0lPRbt2iKAsftzGJ
         AuB6Kjh6OSMGs0RCoB4/CvBpwwCvj3hksjugGWhETdy5KvqQYKXguWxAHkgvuiJ7DISl
         ndJTBphuzE7SEKi7Mdiuz8fsgC6T36PdfVMZ7ud3LdgyEADi3hqEh4sDNnIdjbyaEO7W
         OaKAeqK4vORNhieQIXDr8rOhV30Bpjk+lnGYYHkGZkFx5kBNHSrs8TVQ48alUMULmvnC
         Je0qic13W4QXOeSxxRUpXh90Iwq7DiGyRx1v+uDhUButRppM+NeBNK76kCMDavhx3jMj
         uMzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798681571; x=1799286371;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I0WtIqWIM9wtWqwMVeAfjy/h8ZSPjJjbpE2Gx1r3ids=;
        b=txeG9wi8FqIq1gg1/9WQ1xkQDMTMbFs8Af6gozuKHRdrvSaDQAj5cZUlveTuLjtX9I
         yp75m39cgkzsX6yb/YhT7dolZZ75vVJAllWWd3ZPW6vz8Oc27KplKorv59UUvFFxsSJR
         xmXXbCSFt8tFL2w+bSk7q0WIyid1YkFdPSPkC8CoPuE0J7rEgTP1vrZXlfutevb/cIzf
         0Tb2I1NcGavhZLzkUkQWFIoNXCtaUIlrN6gMFWlMIb5jQKjk6adAvCyzGNvDx9+ShGUA
         rLV+K7MGS/RfZLjqETjiCfZO1R1qaSOrZ2Ux2ntjFiYmN57Tg+1AcJbqh62ifrvO41WQ
         /gTA==
X-Gm-Message-State: AB4q+uGivq2TzD8ye80qST9re1g84wf/6GgAG+uoMikacxjkBcB1IWwe
	0blvzUbUSEFb16juHDVQamTcObFApI34umbhfGmFKv+29tRNwg0O+Q/PqP7kffERqe3xFACTEKD
	oNSQC61w0CG0TD5Vnu4VL3NRc2fAwS8yrJUdrqXc=
X-Gm-Gg: AZFdTZfYJiPyMzS3sTQafjp+AkzhIHkHAD9wYWHSHEc3BMQdbMqYkgThpuq4kqK1Ayu
	NSdSkmf1YT6wdJs+llgDa0pcwzpRX7TBDuQ1eFtDGXb1zbWgIp6xEyjsm+44+BqHs+sSBFPGml6
	70dm/iJKjhVwSNwLIHGaxlFiYpKk1QgSaGKZO7xMN6U5ub23SpLEzchx7aVmjJ6Q7jQVQmJP0mZ
	1x9wTLYnBswb1g309/u4Lu28m9N+ZWjAvyuPf3lhwkIc6LwNb7vAyKzaow6aR6gV8U/VDvFUFV+
	mzNSkgNWhgAblyYFVJnr6cB7j9JbeECxK/wydM6AkWhZAWu/uedTvELz0RnZ9dxGTraYApFfDU4
	1PUQpWHXk0FYlPdCeALXx1IWRpROvLV9WSpciElARLXcrPOxm08U+7LR71xIblB4LZLaguXhSo2
	7egd/5JC+w/XRH1mquICHYtQh2P1h+dGOnRxx7kI5KeOJ/xriQzre/hPcOS60N8vwSZl8kv9K0V
	esvio+EDHR4VaLTNGBBSWEEeamMY2VXMVEqNTuwWNcAZF/44pd6FiHorGp3seZge1Mnrd+EhET9
	O4x5ZOV4txa7ldI2wzd/HyO/L7ApXYsftKgty5qNx6ZLvnPwm9dJ1gE3cWbbEhDRcb6GlifiP2o
	KOxS5GJPCaAfrlXny0xBboJKkWQkyqA==
X-Received: by 2002:a05:690e:1488:b0:682:1d76:e846 with SMTP id
 956f58d0204a3-6821d76f3bemr5824492d50.107.1798681570543; Wed, 30 Dec 2026
 17:46:10 -0800 (PST)
MIME-Version: 1.0
References: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
 <20261228064448.1120267-11-khem.raj@oss.qualcomm.com> <9997e0e9-fe6a-3e60-ae0b-19563adb2c58@konsulko.com>
In-Reply-To: <9997e0e9-fe6a-3e60-ae0b-19563adb2c58@konsulko.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Wed, 30 Dec 2026 17:45:59 -0800
X-Gm-Features: Aa3M54pObi-tcBxXVU63a4OiWLgwJzw14-5n556i4gpf2J-QW2RuB9dBZBiVHkw
Message-ID: <CAMKF1spoyBkXgvUbX=-dshzWKdyh6Tb4NGTABQwYLgCLp20ZKA@mail.gmail.com>
Subject: Re: [oe] [meta-oe][PATCH 10/19] xmlsec1: fix the ptest and enable it again
To: Scott Murray <scott.murray@konsulko.com>
Cc: OpenEmbedded Devel List <openembedded-devel@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="000000000000138d240663e43025"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 01:46:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135185

--000000000000138d240663e43025
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026, 4:07=E2=80=AFPM Scott Murray <scott.murray@konsulko.c=
om>
wrote:

> On Sun, 27 Dec 2026, Khem Raj via openembedded-devel wrote:
>
> > It was disabled in 23debff58a because it did not build with pkgconf. Th=
e
> > examples ask pkg-config for an installed xmlsec1, which does not exist
> > yet at this point. Point pkg-config to the .pc files in the build tree.
> >
> > run-ptest still called the examples the way older releases expected.
> > Pass the key names as in upstream's "make check", and skip the
> > encryption tests when DES support is off, which is the default: all of
> > them use DES keys. Give the last three tests names of their own.
> >
> > Add the ptest to the fast list.
>
> Just a heads up, this plus the 1.3.14 upgrade are giving me the following
> failure when building with latest oe-core + poky:
>
> ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File
> /usr/lib/xmlsec1/ptest/sign1 in package xmlsec1-ptest doesn't have GNU_HA=
SH
> (didn't pass LDFLAGS?) [ldflags]
> ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File
> /usr/lib/xmlsec1/ptest/verify4 in package xmlsec1-ptest doesn't have
> GNU_HASH (didn't pass LDFLAGS?) [ldflags]
> ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File
> /usr/lib/xmlsec1/ptest/verify-saml in package xmlsec1-ptest doesn't have
> GNU_HASH (didn't pass LDFLAGS?) [ldflags]
> ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File
> /usr/lib/xmlsec1/ptest/decrypt2 in package xmlsec1-ptest doesn't have
> GNU_HASH (didn't pass LDFLAGS?) [ldflags]
> ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File
> /usr/lib/xmlsec1/ptest/verify2 in package xmlsec1-ptest doesn't have
> GNU_HASH (didn't pass LDFLAGS?) [ldflags]
> ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File
> /usr/lib/xmlsec1/ptest/decrypt3 in package xmlsec1-ptest doesn't have
> GNU_HASH (didn't pass LDFLAGS?) [ldflags]
> ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File
> /usr/lib/xmlsec1/ptest/sign4 in package xmlsec1-ptest doesn't have GNU_HA=
SH
> (didn't pass LDFLAGS?) [ldflags]
> ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File
> /usr/lib/xmlsec1/ptest/sign3 in package xmlsec1-ptest doesn't have GNU_HA=
SH
> (didn't pass LDFLAGS?) [ldflags]
> ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File
> /usr/lib/xmlsec1/ptest/encrypt3 in package xmlsec1-ptest doesn't have
> GNU_HASH (didn't pass LDFLAGS?) [ldflags]
> ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File
> /usr/lib/xmlsec1/ptest/verify1 in package xmlsec1-ptest doesn't have
> GNU_HASH (didn't pass LDFLAGS?) [ldflags]
> ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File
> /usr/lib/xmlsec1/ptest/verify3 in package xmlsec1-ptest doesn't have
> GNU_HASH (didn't pass LDFLAGS?) [ldflags]
> ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File
> /usr/lib/xmlsec1/ptest/encrypt1 in package xmlsec1-ptest doesn't have
> GNU_HASH (didn't pass LDFLAGS?) [ldflags]
> ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File
> /usr/lib/xmlsec1/ptest/decrypt1 in package xmlsec1-ptest doesn't have
> GNU_HASH (didn't pass LDFLAGS?) [ldflags]
> ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File
> /usr/lib/xmlsec1/ptest/encrypt2 in package xmlsec1-ptest doesn't have
> GNU_HASH (didn't pass LDFLAGS?) [ldflags]
> ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File
> /usr/lib/xmlsec1/ptest/sign2 in package xmlsec1-ptest doesn't have GNU_HA=
SH
> (didn't pass LDFLAGS?) [ldflags]
> ERROR: xmlsec1-1.3.14-r0 do_package_qa: Fatal QA errors were found,
> failing task.
>
> I'm not sure if you'd prefer to ignore this with INSANE_SKIP or to handle
> it by tweaking the examples Makefile to have it use LDFLAGS for these
> single source file binaries.  Please let me know if you want me to submit
> something for either approach.
>

Which architecture are you seeing this on ? Arm32 ?

>
> Scott
>
>
> > AI-Generated: Claude Code, Opus 5.6
> > Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
> > ---
> >  .../include/ptest-packagelists-meta-oe.inc    |  1 +
> >  .../recipes-support/xmlsec1/xmlsec1/run-ptest | 38 +++++++++++++------
> >  .../recipes-support/xmlsec1/xmlsec1_1.3.13.bb |  6 +--
> >  3 files changed, 30 insertions(+), 15 deletions(-)
> >
> > diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
> b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
> > index c05ed0f8f2..ea6bfb995a 100644
> > --- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
> > +++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
> > @@ -77,6 +77,7 @@ PTESTS_FAST_META_OE =3D "\
> >      utf8proc \
> >      uthash \
> >      xdg-dbus-proxy \
> > +    xmlsec1 \
> >      ${@bb.utils.contains('DISTRO_FEATURES', 'pam x11', 'xrdp', '', d)}=
 \
> >      zeromq \
> >  "
> > diff --git a/meta-oe/recipes-support/xmlsec1/xmlsec1/run-ptest
> b/meta-oe/recipes-support/xmlsec1/xmlsec1/run-ptest
> > index edb5f7a4b9..3c837db093 100755
> > --- a/meta-oe/recipes-support/xmlsec1/xmlsec1/run-ptest
> > +++ b/meta-oe/recipes-support/xmlsec1/xmlsec1/run-ptest
> > @@ -10,17 +10,19 @@ check_return() {
> >
> >  echo
> "------------------------------------------------------------------------=
-----------------------"
> >  echo "Signing a template file..."
> > -./sign1 sign1-tmpl.xml rsakey.pem > sign1-res.xml
> > +./sign1 sign1-tmpl.xml rsakey.pem test-key-name > sign1-res.xml
> >  check_return sign-tmpl
> >
> >  echo
> "------------------------------------------------------------------------=
-----------------------"
> >  echo "Signing a template file with xmlsec1..."
> > -xmlsec1 sign --privkey:rsakey.pem rsakey.pem --output
> sign1-res-xmlsec1.xml sign1-tmpl.xml
> > +# xmlsec1 looks up the key by the name in the template, which is empty
> > +sed 's|<KeyName></KeyName>|<KeyName>test-key-name</KeyName>|'
> sign1-tmpl.xml > sign1-tmpl-xmlsec1.xml
> > +xmlsec1 sign --privkey:test-key-name rsakey.pem --output
> sign1-res-xmlsec1.xml sign1-tmpl-xmlsec1.xml
> >  check_return sign-tmpl-xmlsec1
> >
> >  echo
> "------------------------------------------------------------------------=
-----------------------"
> >  echo "Signing a dynamicaly created template..."
> > -./sign2 sign2-doc.xml rsakey.pem > sign2-res.xml
> > +./sign2 sign2-doc.xml rsakey.pem test-key-name > sign2-res.xml
> >  check_return sign-dynamic-templ
> >
> >  echo
> "------------------------------------------------------------------------=
-----------------------"
> > @@ -35,23 +37,23 @@ check_return sign-file-node-dynamic-templ-x509
> >
> >  echo
> "------------------------------------------------------------------------=
-----------------------"
> >  echo "Verifying a signature with a single key..."
> > -./verify1 sign1-res.xml rsapub.pem
> > +./verify1 sign1-res.xml rsapub.pem test-key-name
> >  check_return verify-single-key-1
> > -./verify1 sign2-res.xml rsapub.pem
> > +./verify1 sign2-res.xml rsapub.pem test-key-name
> >  check_return verify-single-key-2
> >
> >  echo
> "------------------------------------------------------------------------=
-----------------------"
> >  echo "Verifying a signature with keys manager..."
> > -./verify2 sign1-res.xml rsakey.pem
> > +./verify2 sign1-res.xml rsapub.pem test-key-name
> >  check_return verify-keys-1-manager
> > -./verify2 sign2-res.xml rsakey.pem
> > +./verify2 sign2-res.xml rsapub.pem test-key-name
> >  check_return verify-keys-2-manager
> >
> >  echo
> "------------------------------------------------------------------------=
-----------------------"
> >  echo "Verifying a signature with xmlsec1..."
> > -xmlsec1 verify --pubkey:rsakey.pem rsapub.pem sign1-res-xmlsec1.xml
> > +xmlsec1 verify --pubkey:test-key-name rsapub.pem sign1-res-xmlsec1.xml
> >  check_return verify-keys-1-xmlsec1
> > -xmlsec1 verify --pubkey:rsakey.pem rsapub.pem sign2-res.xml
> > +xmlsec1 verify --pubkey:test-key-name rsapub.pem sign2-res.xml
> >  check_return verify-keys-2-xmlsec1
> >
> >  echo
> "------------------------------------------------------------------------=
-----------------------"
> > @@ -84,6 +86,18 @@ echo "Verifying a simple SAML response using X509
> certificate with xmlsec1..."
> >  xmlsec1 verify --trusted ca2cert.pem --trusted cacert.pem
> verify-saml-res.xml
> >  check_return verify-sampl-x509-xmlsec1
> >
> > +# All of the encryption examples use DES keys, and DES is off by defau=
lt
> > +if ! xmlsec1 list-key-data 2>/dev/null | grep -qw des; then
> > +    for t in encrypt-tmpl encrypt-tmpl-xmlsec1 encrypt-dynamic-tmpl \
> > +             encrypt-session-key decrypt-single-key-1
> decrypt-single-key-2 \
> > +             decrypt-keys-1-manager decrypt-keys-2-manager \
> > +             decrypt-key-1-xmlsec1 decrypt-key-2-xmlsec1
> decrypt-key-3-xmlsec1 \
> > +             decrypt-keys-1-custom decrypt-keys-2-custom
> decrypt-keys-3-custom; do
> > +        echo "SKIP: $t"
> > +    done
> > +    exit 0
> > +fi
> > +
> >  echo
> "------------------------------------------------------------------------=
-----------------------"
> >  echo "Encrypting data with a template file..."
> >  ./encrypt1 encrypt1-tmpl.xml deskey.bin > encrypt1-res.xml
> > @@ -130,8 +144,8 @@ check_return decrypt-key-3-xmlsec1
> >  echo
> "------------------------------------------------------------------------=
-----------------------"
> >  echo "Decrypting using custom keys manager..."
> >  ./decrypt3 encrypt1-res.xml
> > -check_return decrypt-keys-1-manager
> > +check_return decrypt-keys-1-custom
> >  ./decrypt3 encrypt2-res.xml
> > -check_return decrypt-keys-2-manager
> > +check_return decrypt-keys-2-custom
> >  ./decrypt3 encrypt3-res.xml
> > -check_return decrypt-keys-3-manager
> > +check_return decrypt-keys-3-custom
> > diff --git a/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb
> b/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb
> > index 8f2758bf48..937da24cc1 100644
> > --- a/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb
> > +++ b/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb
> > @@ -51,12 +51,11 @@ FILES:${PN}-dbg +=3D "${PTEST_PATH}/.debug/*"
> >  RDEPENDS:${PN}-ptest +=3D "${PN}-dev"
> >  INSANE_SKIP:${PN}-ptest +=3D "dev-deps"
> >
> > -# The ptests are not buildable now that pkgconf is being used, disable
> until fixed.
> > -PTEST_ENABLED =3D False
> > -
> >  PTEST_EXTRA_ARGS =3D "top_srcdir=3D${S} top_builddir=3D${B}"
> >
> >  do_compile_ptest () {
> > +    # The examples look for an installed xmlsec1, point them to the
> build tree
> > +    export PKG_CONFIG_PATH=3D"${B}"
> >      oe_runmake -C ${S}/examples ${PTEST_EXTRA_ARGS} all
> >  }
> >
> > @@ -71,6 +70,7 @@ do_install:append() {
> >  }
> >
> >  do_install_ptest () {
> > +    export PKG_CONFIG_PATH=3D"${B}"
> >      oe_runmake -C ${S}/examples DESTDIR=3D${D}${PTEST_PATH}
> ${PTEST_EXTRA_ARGS} install-ptest
> >  }
> >
> >
>

--000000000000138d240663e43025
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, Dec 30, 2026, 4:07=E2=80=
=AFPM Scott Murray &lt;<a href=3D"mailto:scott.murray@konsulko.com">scott.m=
urray@konsulko.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote=
" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);=
padding-left:1ex">On Sun, 27 Dec 2026, Khem Raj via openembedded-devel wrot=
e:<br>
<br>
&gt; It was disabled in 23debff58a because it did not build with pkgconf. T=
he<br>
&gt; examples ask pkg-config for an installed xmlsec1, which does not exist=
<br>
&gt; yet at this point. Point pkg-config to the .pc files in the build tree=
.<br>
&gt;<br>
&gt; run-ptest still called the examples the way older releases expected.<b=
r>
&gt; Pass the key names as in upstream&#39;s &quot;make check&quot;, and sk=
ip the<br>
&gt; encryption tests when DES support is off, which is the default: all of=
<br>
&gt; them use DES keys. Give the last three tests names of their own.<br>
&gt;<br>
&gt; Add the ptest to the fast list.<br>
<br>
Just a heads up, this plus the 1.3.14 upgrade are giving me the following<b=
r>
failure when building with latest oe-core + poky:<br>
<br>
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/pte=
st/sign1 in package xmlsec1-ptest doesn&#39;t have GNU_HASH (didn&#39;t pas=
s LDFLAGS?) [ldflags]<br>
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/pte=
st/verify4 in package xmlsec1-ptest doesn&#39;t have GNU_HASH (didn&#39;t p=
ass LDFLAGS?) [ldflags]<br>
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/pte=
st/verify-saml in package xmlsec1-ptest doesn&#39;t have GNU_HASH (didn&#39=
;t pass LDFLAGS?) [ldflags]<br>
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/pte=
st/decrypt2 in package xmlsec1-ptest doesn&#39;t have GNU_HASH (didn&#39;t =
pass LDFLAGS?) [ldflags]<br>
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/pte=
st/verify2 in package xmlsec1-ptest doesn&#39;t have GNU_HASH (didn&#39;t p=
ass LDFLAGS?) [ldflags]<br>
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/pte=
st/decrypt3 in package xmlsec1-ptest doesn&#39;t have GNU_HASH (didn&#39;t =
pass LDFLAGS?) [ldflags]<br>
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/pte=
st/sign4 in package xmlsec1-ptest doesn&#39;t have GNU_HASH (didn&#39;t pas=
s LDFLAGS?) [ldflags]<br>
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/pte=
st/sign3 in package xmlsec1-ptest doesn&#39;t have GNU_HASH (didn&#39;t pas=
s LDFLAGS?) [ldflags]<br>
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/pte=
st/encrypt3 in package xmlsec1-ptest doesn&#39;t have GNU_HASH (didn&#39;t =
pass LDFLAGS?) [ldflags]<br>
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/pte=
st/verify1 in package xmlsec1-ptest doesn&#39;t have GNU_HASH (didn&#39;t p=
ass LDFLAGS?) [ldflags]<br>
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/pte=
st/verify3 in package xmlsec1-ptest doesn&#39;t have GNU_HASH (didn&#39;t p=
ass LDFLAGS?) [ldflags]<br>
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/pte=
st/encrypt1 in package xmlsec1-ptest doesn&#39;t have GNU_HASH (didn&#39;t =
pass LDFLAGS?) [ldflags]<br>
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/pte=
st/decrypt1 in package xmlsec1-ptest doesn&#39;t have GNU_HASH (didn&#39;t =
pass LDFLAGS?) [ldflags]<br>
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/pte=
st/encrypt2 in package xmlsec1-ptest doesn&#39;t have GNU_HASH (didn&#39;t =
pass LDFLAGS?) [ldflags]<br>
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/pte=
st/sign2 in package xmlsec1-ptest doesn&#39;t have GNU_HASH (didn&#39;t pas=
s LDFLAGS?) [ldflags]<br>
ERROR: xmlsec1-1.3.14-r0 do_package_qa: Fatal QA errors were found, failing=
 task.<br>
<br>
I&#39;m not sure if you&#39;d prefer to ignore this with INSANE_SKIP or to =
handle<br>
it by tweaking the examples Makefile to have it use LDFLAGS for these<br>
single source file binaries.=C2=A0 Please let me know if you want me to sub=
mit<br>
something for either approach.<br></blockquote></div></div><div dir=3D"auto=
"><br></div><div dir=3D"auto">Which architecture are you seeing this on ? A=
rm32 ?</div><div dir=3D"auto"><div class=3D"gmail_quote gmail_quote_contain=
er"><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bor=
der-left:1px solid rgb(204,204,204);padding-left:1ex">
<br>
Scott<br>
<br>
<br>
&gt; AI-Generated: Claude Code, Opus 5.6<br>
&gt; Signed-off-by: Khem Raj &lt;<a href=3D"mailto:khem.raj@oss.qualcomm.co=
m" target=3D"_blank" rel=3D"noreferrer">khem.raj@oss.qualcomm.com</a>&gt;<b=
r>
&gt; ---<br>
&gt;=C2=A0 .../include/ptest-packagelists-meta-oe.inc=C2=A0 =C2=A0 |=C2=A0 =
1 +<br>
&gt;=C2=A0 .../recipes-support/xmlsec1/xmlsec1/run-ptest | 38 +++++++++++++=
------<br>
&gt;=C2=A0 .../recipes-support/xmlsec1/<a href=3D"http://xmlsec1_1.3.13.bb"=
 rel=3D"noreferrer noreferrer" target=3D"_blank">xmlsec1_1.3.13.bb</a> |=C2=
=A0 6 +--<br>
&gt;=C2=A0 3 files changed, 30 insertions(+), 15 deletions(-)<br>
&gt;<br>
&gt; diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/met=
a-oe/conf/include/ptest-packagelists-meta-oe.inc<br>
&gt; index c05ed0f8f2..ea6bfb995a 100644<br>
&gt; --- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc<br>
&gt; +++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc<br>
&gt; @@ -77,6 +77,7 @@ PTESTS_FAST_META_OE =3D &quot;\<br>
&gt;=C2=A0 =C2=A0 =C2=A0 utf8proc \<br>
&gt;=C2=A0 =C2=A0 =C2=A0 uthash \<br>
&gt;=C2=A0 =C2=A0 =C2=A0 xdg-dbus-proxy \<br>
&gt; +=C2=A0 =C2=A0 xmlsec1 \<br>
&gt;=C2=A0 =C2=A0 =C2=A0 ${@bb.utils.contains(&#39;DISTRO_FEATURES&#39;, &#=
39;pam x11&#39;, &#39;xrdp&#39;, &#39;&#39;, d)} \<br>
&gt;=C2=A0 =C2=A0 =C2=A0 zeromq \<br>
&gt;=C2=A0 &quot;<br>
&gt; diff --git a/meta-oe/recipes-support/xmlsec1/xmlsec1/run-ptest b/meta-=
oe/recipes-support/xmlsec1/xmlsec1/run-ptest<br>
&gt; index edb5f7a4b9..3c837db093 100755<br>
&gt; --- a/meta-oe/recipes-support/xmlsec1/xmlsec1/run-ptest<br>
&gt; +++ b/meta-oe/recipes-support/xmlsec1/xmlsec1/run-ptest<br>
&gt; @@ -10,17 +10,19 @@ check_return() {<br>
&gt;<br>
&gt;=C2=A0 echo &quot;-----------------------------------------------------=
------------------------------------------&quot;<br>
&gt;=C2=A0 echo &quot;Signing a template file...&quot;<br>
&gt; -./sign1 sign1-tmpl.xml rsakey.pem &gt; sign1-res.xml<br>
&gt; +./sign1 sign1-tmpl.xml rsakey.pem test-key-name &gt; sign1-res.xml<br=
>
&gt;=C2=A0 check_return sign-tmpl<br>
&gt;<br>
&gt;=C2=A0 echo &quot;-----------------------------------------------------=
------------------------------------------&quot;<br>
&gt;=C2=A0 echo &quot;Signing a template file with xmlsec1...&quot;<br>
&gt; -xmlsec1 sign --privkey:rsakey.pem rsakey.pem --output sign1-res-xmlse=
c1.xml sign1-tmpl.xml<br>
&gt; +# xmlsec1 looks up the key by the name in the template, which is empt=
y<br>
&gt; +sed &#39;s|&lt;KeyName&gt;&lt;/KeyName&gt;|&lt;KeyName&gt;test-key-na=
me&lt;/KeyName&gt;|&#39; sign1-tmpl.xml &gt; sign1-tmpl-xmlsec1.xml<br>
&gt; +xmlsec1 sign --privkey:test-key-name rsakey.pem --output sign1-res-xm=
lsec1.xml sign1-tmpl-xmlsec1.xml<br>
&gt;=C2=A0 check_return sign-tmpl-xmlsec1<br>
&gt;<br>
&gt;=C2=A0 echo &quot;-----------------------------------------------------=
------------------------------------------&quot;<br>
&gt;=C2=A0 echo &quot;Signing a dynamicaly created template...&quot;<br>
&gt; -./sign2 sign2-doc.xml rsakey.pem &gt; sign2-res.xml<br>
&gt; +./sign2 sign2-doc.xml rsakey.pem test-key-name &gt; sign2-res.xml<br>
&gt;=C2=A0 check_return sign-dynamic-templ<br>
&gt;<br>
&gt;=C2=A0 echo &quot;-----------------------------------------------------=
------------------------------------------&quot;<br>
&gt; @@ -35,23 +37,23 @@ check_return sign-file-node-dynamic-templ-x509<br>
&gt;<br>
&gt;=C2=A0 echo &quot;-----------------------------------------------------=
------------------------------------------&quot;<br>
&gt;=C2=A0 echo &quot;Verifying a signature with a single key...&quot;<br>
&gt; -./verify1 sign1-res.xml rsapub.pem<br>
&gt; +./verify1 sign1-res.xml rsapub.pem test-key-name<br>
&gt;=C2=A0 check_return verify-single-key-1<br>
&gt; -./verify1 sign2-res.xml rsapub.pem<br>
&gt; +./verify1 sign2-res.xml rsapub.pem test-key-name<br>
&gt;=C2=A0 check_return verify-single-key-2<br>
&gt;<br>
&gt;=C2=A0 echo &quot;-----------------------------------------------------=
------------------------------------------&quot;<br>
&gt;=C2=A0 echo &quot;Verifying a signature with keys manager...&quot;<br>
&gt; -./verify2 sign1-res.xml rsakey.pem<br>
&gt; +./verify2 sign1-res.xml rsapub.pem test-key-name<br>
&gt;=C2=A0 check_return verify-keys-1-manager<br>
&gt; -./verify2 sign2-res.xml rsakey.pem<br>
&gt; +./verify2 sign2-res.xml rsapub.pem test-key-name<br>
&gt;=C2=A0 check_return verify-keys-2-manager<br>
&gt;<br>
&gt;=C2=A0 echo &quot;-----------------------------------------------------=
------------------------------------------&quot;<br>
&gt;=C2=A0 echo &quot;Verifying a signature with xmlsec1...&quot;<br>
&gt; -xmlsec1 verify --pubkey:rsakey.pem rsapub.pem sign1-res-xmlsec1.xml<b=
r>
&gt; +xmlsec1 verify --pubkey:test-key-name rsapub.pem sign1-res-xmlsec1.xm=
l<br>
&gt;=C2=A0 check_return verify-keys-1-xmlsec1<br>
&gt; -xmlsec1 verify --pubkey:rsakey.pem rsapub.pem sign2-res.xml<br>
&gt; +xmlsec1 verify --pubkey:test-key-name rsapub.pem sign2-res.xml<br>
&gt;=C2=A0 check_return verify-keys-2-xmlsec1<br>
&gt;<br>
&gt;=C2=A0 echo &quot;-----------------------------------------------------=
------------------------------------------&quot;<br>
&gt; @@ -84,6 +86,18 @@ echo &quot;Verifying a simple SAML response using X=
509 certificate with xmlsec1...&quot;<br>
&gt;=C2=A0 xmlsec1 verify --trusted ca2cert.pem --trusted cacert.pem verify=
-saml-res.xml<br>
&gt;=C2=A0 check_return verify-sampl-x509-xmlsec1<br>
&gt;<br>
&gt; +# All of the encryption examples use DES keys, and DES is off by defa=
ult<br>
&gt; +if ! xmlsec1 list-key-data 2&gt;/dev/null | grep -qw des; then<br>
&gt; +=C2=A0 =C2=A0 for t in encrypt-tmpl encrypt-tmpl-xmlsec1 encrypt-dyna=
mic-tmpl \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0encrypt-session-key d=
ecrypt-single-key-1 decrypt-single-key-2 \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0decrypt-keys-1-manage=
r decrypt-keys-2-manager \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0decrypt-key-1-xmlsec1=
 decrypt-key-2-xmlsec1 decrypt-key-3-xmlsec1 \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0decrypt-keys-1-custom=
 decrypt-keys-2-custom decrypt-keys-3-custom; do<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 echo &quot;SKIP: $t&quot;<br>
&gt; +=C2=A0 =C2=A0 done<br>
&gt; +=C2=A0 =C2=A0 exit 0<br>
&gt; +fi<br>
&gt; +<br>
&gt;=C2=A0 echo &quot;-----------------------------------------------------=
------------------------------------------&quot;<br>
&gt;=C2=A0 echo &quot;Encrypting data with a template file...&quot;<br>
&gt;=C2=A0 ./encrypt1 encrypt1-tmpl.xml deskey.bin &gt; encrypt1-res.xml<br=
>
&gt; @@ -130,8 +144,8 @@ check_return decrypt-key-3-xmlsec1<br>
&gt;=C2=A0 echo &quot;-----------------------------------------------------=
------------------------------------------&quot;<br>
&gt;=C2=A0 echo &quot;Decrypting using custom keys manager...&quot;<br>
&gt;=C2=A0 ./decrypt3 encrypt1-res.xml<br>
&gt; -check_return decrypt-keys-1-manager<br>
&gt; +check_return decrypt-keys-1-custom<br>
&gt;=C2=A0 ./decrypt3 encrypt2-res.xml<br>
&gt; -check_return decrypt-keys-2-manager<br>
&gt; +check_return decrypt-keys-2-custom<br>
&gt;=C2=A0 ./decrypt3 encrypt3-res.xml<br>
&gt; -check_return decrypt-keys-3-manager<br>
&gt; +check_return decrypt-keys-3-custom<br>
&gt; diff --git a/meta-oe/recipes-support/xmlsec1/<a href=3D"http://xmlsec1=
_1.3.13.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">xmlsec1_1.3.13.=
bb</a> b/meta-oe/recipes-support/xmlsec1/<a href=3D"http://xmlsec1_1.3.13.b=
b" rel=3D"noreferrer noreferrer" target=3D"_blank">xmlsec1_1.3.13.bb</a><br=
>
&gt; index 8f2758bf48..937da24cc1 100644<br>
&gt; --- a/meta-oe/recipes-support/xmlsec1/<a href=3D"http://xmlsec1_1.3.13=
.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">xmlsec1_1.3.13.bb</a><=
br>
&gt; +++ b/meta-oe/recipes-support/xmlsec1/<a href=3D"http://xmlsec1_1.3.13=
.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">xmlsec1_1.3.13.bb</a><=
br>
&gt; @@ -51,12 +51,11 @@ FILES:${PN}-dbg +=3D &quot;${PTEST_PATH}/.debug/*&=
quot;<br>
&gt;=C2=A0 RDEPENDS:${PN}-ptest +=3D &quot;${PN}-dev&quot;<br>
&gt;=C2=A0 INSANE_SKIP:${PN}-ptest +=3D &quot;dev-deps&quot;<br>
&gt;<br>
&gt; -# The ptests are not buildable now that pkgconf is being used, disabl=
e until fixed.<br>
&gt; -PTEST_ENABLED =3D False<br>
&gt; -<br>
&gt;=C2=A0 PTEST_EXTRA_ARGS =3D &quot;top_srcdir=3D${S} top_builddir=3D${B}=
&quot;<br>
&gt;<br>
&gt;=C2=A0 do_compile_ptest () {<br>
&gt; +=C2=A0 =C2=A0 # The examples look for an installed xmlsec1, point the=
m to the build tree<br>
&gt; +=C2=A0 =C2=A0 export PKG_CONFIG_PATH=3D&quot;${B}&quot;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 oe_runmake -C ${S}/examples ${PTEST_EXTRA_ARGS} al=
l<br>
&gt;=C2=A0 }<br>
&gt;<br>
&gt; @@ -71,6 +70,7 @@ do_install:append() {<br>
&gt;=C2=A0 }<br>
&gt;<br>
&gt;=C2=A0 do_install_ptest () {<br>
&gt; +=C2=A0 =C2=A0 export PKG_CONFIG_PATH=3D&quot;${B}&quot;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 oe_runmake -C ${S}/examples DESTDIR=3D${D}${PTEST_=
PATH} ${PTEST_EXTRA_ARGS} install-ptest<br>
&gt;=C2=A0 }<br>
&gt;<br>
&gt;<br>
</blockquote></div></div></div>

--000000000000138d240663e43025--
