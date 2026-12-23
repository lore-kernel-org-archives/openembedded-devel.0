Received: from v5233.v57ae4e16.euw1.send.eu.mailgun.net (v5233.v57ae4e16.euw1.send.eu.mailgun.net [161.38.204.233])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14598.1798045328445996997
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 09:02:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@roosesweb.de header.s=email header.b=Ma7TjCEC;
 spf=pass (domain: roosesweb.de, ip: 161.38.204.233, mailfrom: bounce+36e212.1f648a-openembedded-devel=lists.openembedded.org@roosesweb.de)
DKIM-Signature: a=rsa-sha256; v=1; c=relaxed/relaxed; d=roosesweb.de; q=dns/txt; s=email; t=1798045326; x=1798052526;
 h=Content-Transfer-Encoding: Content-Type: Cc: To: To: Subject: Subject: Message-ID: Date: From: From: In-Reply-To: References: MIME-Version: Sender: Sender;
 bh=8BvyF/MWtlkBqTPLFe/FeVMTeqsDM3u4wMiVUaZhCyY=;
 b=Ma7TjCECYkE/CnbhfvIJ9mEZkqm07xI214NAAY+JfK+xYahVmpLVpre3wZqUm5YhTTqKY7plYfNWocGPlaM+qR4vxxTnqLUF5CbC5C6Blw+Ewf41caJ3nG3sOj2Y3WC1ebhBsNgHU/UC/m7kHNjfXcuhd+JHO/2tXqoZPyoplQQ=
X-Mailgun-Sid: WyI1MTU4NiIsIm9wZW5lbWJlZGRlZC1kZXZlbEBsaXN0cy5vcGVuZW1iZWRkZWQub3JnIiwiMWY2NDhhIl0=
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53]) by
 60ba89cc714494c8d5fee50497793000b9b329087cbe9648810235044f86b92a with SMTP id
 6b2bfe8e6bf46760f47f59d6 (version=TLS1.3, cipher=TLS_AES_128_GCM_SHA256);
 Wed, 23 Dec 2026 17:02:06 GMT
X-Mailgun-Sending-Ip: 161.38.204.233
Sender: thomas@roosesweb.de
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c56c646b924so309631266b.3
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 09:02:06 -0800 (PST)
X-Gm-Message-State: AB4q+uHDDsEf7aaSjpbIWgMaE+CKek+OTQ1c53SN94+wJJptF/39b6KF
	vLiXlq1jrhOmN5TEGz45BC34qZDOx16haFvvkYPTZVuIdh+TfoC8BKkVjn81WoK/yCVhUxvEoWa
	MxDX3HkruTI/rOeuRuDPvBmL/Zh/Mhx4=
X-Received: by 2002:a05:6402:c50a:20b0:6cf:673b:a588 with SMTP id
 4fb4d7f45d1cf-6d2ffcaca44mr1830747a12.25.1798012583159; Tue, 22 Dec 2026
 23:56:23 -0800 (PST)
MIME-Version: 1.0
References: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
 <20261222-to-meta-python-v1-2-c8dba9241292@roosesweb.de> <CAMKF1soALSSSd6zqAL3X-NbGk6Y2dppBQzqe8SRxjT4pStrZiw@mail.gmail.com>
In-Reply-To: <CAMKF1soALSSSd6zqAL3X-NbGk6Y2dppBQzqe8SRxjT4pStrZiw@mail.gmail.com>
From: "Thomas Roos via B4 Relay" <thomas@roosesweb.de>
Date: Wed, 23 Dec 2026 08:56:11 +0100
X-Gmail-Original-Message-ID: <CAAVZOXvYqiahrCcu2wgs4AY=AJuLn_rME8u1U6+Lxk9mpFF3Cw@mail.gmail.com>
X-Gm-Features: Aa3M54pUFTyQEEbOR7Mfi6jD98xMQtzkA_C7A939d4doYzU74LbkNDdnTskC2tY
Message-ID: <CAAVZOXvYqiahrCcu2wgs4AY=AJuLn_rME8u1U6+Lxk9mpFF3Cw@mail.gmail.com>
Subject: Re: [oe] [meta-python][PATCH 02/12] python3-pycryptodomex: add recipe
To: Khem Raj <raj.khem@gmail.com>
Cc: OpenEmbedded Devel List <openembedded-devel@lists.openembedded.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 18:21:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134976

Yes, that works. v2 drops python3-pycryptodomex: pyzipper is patched
to use pycryptodome, and I did the same for the packages in the other
layers that needed it.

https://lore.kernel.org/all/20261223-to-meta-python-v2-0-e9ce0caf087a@roose=
sweb.de/

Thomas


Am Mi., 23. Dez. 2026 um 00:00 Uhr schrieb Khem Raj <raj.khem@gmail.com>:
>
> Can you check if these recipes can be upgraded or fixed to not need it
>
> On Wed, Dec 23, 2026, 1:12=E2=80=AFAM Thomas Roos via B4 Relay via openem=
bedded-devel <devnull+thomas.roosesweb.de=3Dkernel.org@lists.openembedded.o=
rg> wrote:
>>
>> From: Thomas Roos <thomas@roosesweb.de>
>>
>> openembedded-core dropped the recipe with the upgrade of pycryptodome to=
 4.
>> reolink-aio and other packages still import the Cryptodome namespace.
>>
>> AI-Generated: Claude Code
>> Signed-off-by: Thomas Roos <thomas@roosesweb.de>
>> ---
>>  .../python/python3-pycryptodomex_3.24.2.bb         | 32 +++++++++++++++=
+++++++
>>  1 file changed, 32 insertions(+)
>>
>> diff --git a/meta-python/recipes-devtools/python/python3-pycryptodomex_3=
.24.2.bb b/meta-python/recipes-devtools/python/python3-pycryptodomex_3.24.2=
.bb
>> new file mode 100644
>> index 0000000000..782dc47887
>> --- /dev/null
>> +++ b/meta-python/recipes-devtools/python/python3-pycryptodomex_3.24.2.b=
b
>> @@ -0,0 +1,32 @@
>> +SUMMARY =3D "Cryptographic library for Python (Cryptodome namespace)"
>> +DESCRIPTION =3D "PyCryptodomex is PyCryptodome installed under the Cryp=
todome \
>> +package name, independent of the old PyCrypto library. PyCryptodome 4.x=
 \
>> +is only released as pycryptodome (Crypto namespace); the 3.x branch of =
\
>> +pycryptodomex still gets security fixes, and packages such as reolink-a=
io \
>> +import Cryptodome."
>> +HOMEPAGE =3D "https://www.pycryptodome.org"
>> +LICENSE =3D "BSD-2-Clause AND Unlicense"
>> +LIC_FILES_CHKSUM =3D "file://LICENSE.rst;md5=3D29242a70410a4eeff488a281=
64e7ab93"
>> +
>> +SRC_URI[sha256sum] =3D "e4dbc29e2575365d15e272f769329106277649aea081e21=
19cf43d66950f8f8f"
>> +
>> +inherit pypi python_setuptools_build_meta
>> +
>> +CVE_PRODUCT =3D "pycryptodome:pycryptodome pycryptodome:pycryptodomex"
>> +
>> +RDEPENDS:${PN} +=3D "\
>> +    python3-cffi \
>> +    python3-ctypes \
>> +"
>> +
>> +PACKAGES =3D+ "${PN}-tests"
>> +
>> +FILES:${PN}-tests =3D " \
>> +    ${PYTHON_SITEPACKAGES_DIR}/Cryptodome/SelfTest/ \
>> +"
>> +
>> +RDEPENDS:${PN}-tests +=3D "\
>> +    python3-unittest \
>> +"
>> +
>> +BBCLASSEXTEND =3D "native nativesdk"
>>
>> --
>> 2.56.1
>>
>>
>>
>>=20
>>
