Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26088.1798675622631779525
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 16:07:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=B5GiM+x+;
 spf=pass (domain: konsulko.com, ip: 209.85.160.181, mailfrom: scott.murray@konsulko.com)
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-56076c6532dso84565051cf.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 16:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798675622; x=1799280422; darn=lists.openembedded.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quvZHmjT/EsKg/oa7IkWhEIL1zhKanJhfknCc5VM2wM=;
        b=B5GiM+x+p8zgwr1dxXK/mjEHRF/jz/G6CPiKxMC3nj59891eRtaN00nIsfWxk6gfQm
         5Si5mwk+KFvXpqVP1y0pAcRNcBIG9W7Ty72Cq6QG8u13nB+EvIFgM6w0a+CYMZM4nWKc
         5AunLlqO8GffurQO1pDno/OUDLdlxch7SL4qU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798675622; x=1799280422;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=quvZHmjT/EsKg/oa7IkWhEIL1zhKanJhfknCc5VM2wM=;
        b=oyi7rB6XBEEJ0iXSpCC6qFITy3YsWkjbEE9GqZ/tMzQMKXuY48o6wNnjAejXSLc5pI
         rLABAn++ETjm6tEo7A6hHoFjmcDgiCMawB9P7FnKeBvyBDs6CMUmzXfk//ISP0W4zYFw
         NEjosBNf6R+A2uPmTxQtLw3PdXHQhpwTAryi+SqFVQ/vaZbKyAZ5/USBR3PwkBCyzPHe
         cEoPOSIgguSkiHMcQB91T/QIPQT+tmlzUeaQtElQr6JAwjphmlGk3w3s2LlXugUnmiYc
         nXuoVO1E3Xr7/kw1+w/9jCV5N0bwxqJX8Aoz4eicYpY/Na/c+TmPcHkOAToL/yE5s+l2
         wMMw==
X-Gm-Message-State: AB4q+uGcbmHZuyKe/m7fXFjzA61a0Mza+OM5ux06cNWpU7Y7lCHUlj2B
	bvEUIyDgrBYxgKbZ56mc6kmsGLvG5AWneCowTxcWhqk6mMPcNSvn0mi3fH0yOeNKn1c=
X-Gm-Gg: AZFdTZcpDTdYQXoCdnC/a+jYoP5Q6V2x9IfeUNu8x8D4pxS8DJEzWvFLE3QWDNVfTg7
	2ltrFxujbESWQjHG6U1FYzFD5GX1hauULDjNi9orMIYHFJ4fpuywDApsORpa9f/k3wR8ZPFi1ch
	JV0xcTS6l+EiDFEzJHJ0rMf56jffqse84CNT6DbQkOLS5Y9vHzsPLyHbMNnfAdaJDa6dzoJx6PF
	b6NkT8memWCFs7bh+LpF8564QuCpfRWujV3hU0vrCmlNJ6Ac6AfhanWvinOYFxTI4/eKVuzQ+23
	ONdVYU3e/WnvOUMPWlawW0Ti28EVEdiZw6xWmO6/k1PbG4eZN1tTsu7lFj9PEvBK5yiIoK90Kox
	VpuxEFKD5tYQ9TWborLroN7wn7qKZA5VI/5qeRObQ+AogaKKgyR/sj+nrbtsHNoOm87qnBW38w2
	Ljd1ACa40EazYXRz2rYCv6kgECdUoM2bxz/d6dk1T8l3vpdDZdRq9xUtdygJDJzGJClS5+czj16
	XTQZ+K8x1E1cQ1ljQsqrIcOpetcV+V8h4eqwSRQ7APr8diiWcUDIWsKyiP1IQX7FyalA7OcIaOn
	/2ELMiLltxgymMVwvuvgvdpwVWmWosPxOMvdbgnjv7ODxbgBUZU1ySujmpBxOSpxhgBplIMgIwO
	i4PpY4JX/YnKrcrlNsOdYtTN6R6d/xiM/gHvoAfhZDXTabN0=
X-Received: by 2002:ac8:5d08:0:b0:560:9db5:cf0 with SMTP id d75a77b69052e-5609db5138amr410207811cf.37.1798675621292;
        Wed, 30 Dec 2026 16:07:01 -0800 (PST)
Return-Path: <scott.murray@konsulko.com>
Received: from godzilla ([207.136.105.85])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56088dd424fsm224011871cf.3.2026.12.30.16.07.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:07:00 -0800 (PST)
Date: Wed, 30 Dec 2026 19:06:55 -0500 (EST)
From: Scott Murray <scott.murray@konsulko.com>
To: raj.khem@gmail.com
cc: openembedded-devel@lists.openembedded.org
Subject: Re: [oe] [meta-oe][PATCH 10/19] xmlsec1: fix the ptest and enable
 it again
In-Reply-To: <20261228064448.1120267-11-khem.raj@oss.qualcomm.com>
Message-ID: <9997e0e9-fe6a-3e60-ae0b-19563adb2c58@konsulko.com>
References: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com> <20261228064448.1120267-11-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 00:07:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135173

On Sun, 27 Dec 2026, Khem Raj via openembedded-devel wrote:

> It was disabled in 23debff58a because it did not build with pkgconf. The
> examples ask pkg-config for an installed xmlsec1, which does not exist
> yet at this point. Point pkg-config to the .pc files in the build tree.
>
> run-ptest still called the examples the way older releases expected.
> Pass the key names as in upstream's "make check", and skip the
> encryption tests when DES support is off, which is the default: all of
> them use DES keys. Give the last three tests names of their own.
>
> Add the ptest to the fast list.

Just a heads up, this plus the 1.3.14 upgrade are giving me the following
failure when building with latest oe-core + poky:

ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/ptest/sign1 in package xmlsec1-ptest doesn't have GNU_HASH (didn't pass LDFLAGS?) [ldflags]
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/ptest/verify4 in package xmlsec1-ptest doesn't have GNU_HASH (didn't pass LDFLAGS?) [ldflags]
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/ptest/verify-saml in package xmlsec1-ptest doesn't have GNU_HASH (didn't pass LDFLAGS?) [ldflags]
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/ptest/decrypt2 in package xmlsec1-ptest doesn't have GNU_HASH (didn't pass LDFLAGS?) [ldflags]
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/ptest/verify2 in package xmlsec1-ptest doesn't have GNU_HASH (didn't pass LDFLAGS?) [ldflags]
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/ptest/decrypt3 in package xmlsec1-ptest doesn't have GNU_HASH (didn't pass LDFLAGS?) [ldflags]
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/ptest/sign4 in package xmlsec1-ptest doesn't have GNU_HASH (didn't pass LDFLAGS?) [ldflags]
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/ptest/sign3 in package xmlsec1-ptest doesn't have GNU_HASH (didn't pass LDFLAGS?) [ldflags]
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/ptest/encrypt3 in package xmlsec1-ptest doesn't have GNU_HASH (didn't pass LDFLAGS?) [ldflags]
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/ptest/verify1 in package xmlsec1-ptest doesn't have GNU_HASH (didn't pass LDFLAGS?) [ldflags]
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/ptest/verify3 in package xmlsec1-ptest doesn't have GNU_HASH (didn't pass LDFLAGS?) [ldflags]
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/ptest/encrypt1 in package xmlsec1-ptest doesn't have GNU_HASH (didn't pass LDFLAGS?) [ldflags]
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/ptest/decrypt1 in package xmlsec1-ptest doesn't have GNU_HASH (didn't pass LDFLAGS?) [ldflags]
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/ptest/encrypt2 in package xmlsec1-ptest doesn't have GNU_HASH (didn't pass LDFLAGS?) [ldflags]
ERROR: xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File /usr/lib/xmlsec1/ptest/sign2 in package xmlsec1-ptest doesn't have GNU_HASH (didn't pass LDFLAGS?) [ldflags]
ERROR: xmlsec1-1.3.14-r0 do_package_qa: Fatal QA errors were found, failing task.

I'm not sure if you'd prefer to ignore this with INSANE_SKIP or to handle
it by tweaking the examples Makefile to have it use LDFLAGS for these
single source file binaries.  Please let me know if you want me to submit
something for either approach.

Scott


> AI-Generated: Claude Code, Opus 5.6
> Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
> ---
>  .../include/ptest-packagelists-meta-oe.inc    |  1 +
>  .../recipes-support/xmlsec1/xmlsec1/run-ptest | 38 +++++++++++++------
>  .../recipes-support/xmlsec1/xmlsec1_1.3.13.bb |  6 +--
>  3 files changed, 30 insertions(+), 15 deletions(-)
>
> diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
> index c05ed0f8f2..ea6bfb995a 100644
> --- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
> +++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
> @@ -77,6 +77,7 @@ PTESTS_FAST_META_OE = "\
>      utf8proc \
>      uthash \
>      xdg-dbus-proxy \
> +    xmlsec1 \
>      ${@bb.utils.contains('DISTRO_FEATURES', 'pam x11', 'xrdp', '', d)} \
>      zeromq \
>  "
> diff --git a/meta-oe/recipes-support/xmlsec1/xmlsec1/run-ptest b/meta-oe/recipes-support/xmlsec1/xmlsec1/run-ptest
> index edb5f7a4b9..3c837db093 100755
> --- a/meta-oe/recipes-support/xmlsec1/xmlsec1/run-ptest
> +++ b/meta-oe/recipes-support/xmlsec1/xmlsec1/run-ptest
> @@ -10,17 +10,19 @@ check_return() {
>
>  echo "-----------------------------------------------------------------------------------------------"
>  echo "Signing a template file..."
> -./sign1 sign1-tmpl.xml rsakey.pem > sign1-res.xml
> +./sign1 sign1-tmpl.xml rsakey.pem test-key-name > sign1-res.xml
>  check_return sign-tmpl
>
>  echo "-----------------------------------------------------------------------------------------------"
>  echo "Signing a template file with xmlsec1..."
> -xmlsec1 sign --privkey:rsakey.pem rsakey.pem --output sign1-res-xmlsec1.xml sign1-tmpl.xml
> +# xmlsec1 looks up the key by the name in the template, which is empty
> +sed 's|<KeyName></KeyName>|<KeyName>test-key-name</KeyName>|' sign1-tmpl.xml > sign1-tmpl-xmlsec1.xml
> +xmlsec1 sign --privkey:test-key-name rsakey.pem --output sign1-res-xmlsec1.xml sign1-tmpl-xmlsec1.xml
>  check_return sign-tmpl-xmlsec1
>
>  echo "-----------------------------------------------------------------------------------------------"
>  echo "Signing a dynamicaly created template..."
> -./sign2 sign2-doc.xml rsakey.pem > sign2-res.xml
> +./sign2 sign2-doc.xml rsakey.pem test-key-name > sign2-res.xml
>  check_return sign-dynamic-templ
>
>  echo "-----------------------------------------------------------------------------------------------"
> @@ -35,23 +37,23 @@ check_return sign-file-node-dynamic-templ-x509
>
>  echo "-----------------------------------------------------------------------------------------------"
>  echo "Verifying a signature with a single key..."
> -./verify1 sign1-res.xml rsapub.pem
> +./verify1 sign1-res.xml rsapub.pem test-key-name
>  check_return verify-single-key-1
> -./verify1 sign2-res.xml rsapub.pem
> +./verify1 sign2-res.xml rsapub.pem test-key-name
>  check_return verify-single-key-2
>
>  echo "-----------------------------------------------------------------------------------------------"
>  echo "Verifying a signature with keys manager..."
> -./verify2 sign1-res.xml rsakey.pem
> +./verify2 sign1-res.xml rsapub.pem test-key-name
>  check_return verify-keys-1-manager
> -./verify2 sign2-res.xml rsakey.pem
> +./verify2 sign2-res.xml rsapub.pem test-key-name
>  check_return verify-keys-2-manager
>
>  echo "-----------------------------------------------------------------------------------------------"
>  echo "Verifying a signature with xmlsec1..."
> -xmlsec1 verify --pubkey:rsakey.pem rsapub.pem sign1-res-xmlsec1.xml
> +xmlsec1 verify --pubkey:test-key-name rsapub.pem sign1-res-xmlsec1.xml
>  check_return verify-keys-1-xmlsec1
> -xmlsec1 verify --pubkey:rsakey.pem rsapub.pem sign2-res.xml
> +xmlsec1 verify --pubkey:test-key-name rsapub.pem sign2-res.xml
>  check_return verify-keys-2-xmlsec1
>
>  echo "-----------------------------------------------------------------------------------------------"
> @@ -84,6 +86,18 @@ echo "Verifying a simple SAML response using X509 certificate with xmlsec1..."
>  xmlsec1 verify --trusted ca2cert.pem --trusted cacert.pem verify-saml-res.xml
>  check_return verify-sampl-x509-xmlsec1
>
> +# All of the encryption examples use DES keys, and DES is off by default
> +if ! xmlsec1 list-key-data 2>/dev/null | grep -qw des; then
> +    for t in encrypt-tmpl encrypt-tmpl-xmlsec1 encrypt-dynamic-tmpl \
> +             encrypt-session-key decrypt-single-key-1 decrypt-single-key-2 \
> +             decrypt-keys-1-manager decrypt-keys-2-manager \
> +             decrypt-key-1-xmlsec1 decrypt-key-2-xmlsec1 decrypt-key-3-xmlsec1 \
> +             decrypt-keys-1-custom decrypt-keys-2-custom decrypt-keys-3-custom; do
> +        echo "SKIP: $t"
> +    done
> +    exit 0
> +fi
> +
>  echo "-----------------------------------------------------------------------------------------------"
>  echo "Encrypting data with a template file..."
>  ./encrypt1 encrypt1-tmpl.xml deskey.bin > encrypt1-res.xml
> @@ -130,8 +144,8 @@ check_return decrypt-key-3-xmlsec1
>  echo "-----------------------------------------------------------------------------------------------"
>  echo "Decrypting using custom keys manager..."
>  ./decrypt3 encrypt1-res.xml
> -check_return decrypt-keys-1-manager
> +check_return decrypt-keys-1-custom
>  ./decrypt3 encrypt2-res.xml
> -check_return decrypt-keys-2-manager
> +check_return decrypt-keys-2-custom
>  ./decrypt3 encrypt3-res.xml
> -check_return decrypt-keys-3-manager
> +check_return decrypt-keys-3-custom
> diff --git a/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb b/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb
> index 8f2758bf48..937da24cc1 100644
> --- a/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb
> +++ b/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb
> @@ -51,12 +51,11 @@ FILES:${PN}-dbg += "${PTEST_PATH}/.debug/*"
>  RDEPENDS:${PN}-ptest += "${PN}-dev"
>  INSANE_SKIP:${PN}-ptest += "dev-deps"
>
> -# The ptests are not buildable now that pkgconf is being used, disable until fixed.
> -PTEST_ENABLED = False
> -
>  PTEST_EXTRA_ARGS = "top_srcdir=${S} top_builddir=${B}"
>
>  do_compile_ptest () {
> +    # The examples look for an installed xmlsec1, point them to the build tree
> +    export PKG_CONFIG_PATH="${B}"
>      oe_runmake -C ${S}/examples ${PTEST_EXTRA_ARGS} all
>  }
>
> @@ -71,6 +70,7 @@ do_install:append() {
>  }
>
>  do_install_ptest () {
> +    export PKG_CONFIG_PATH="${B}"
>      oe_runmake -C ${S}/examples DESTDIR=${D}${PTEST_PATH} ${PTEST_EXTRA_ARGS} install-ptest
>  }
>
>
