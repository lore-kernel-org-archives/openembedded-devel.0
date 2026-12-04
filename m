Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3945.1796423418345757734
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 14:30:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=RFmRDqaP;
 spf=pass (domain: gmail.com, ip: 209.85.161.46, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71aea92f666so841377eaf.2
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 14:30:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423417; cv=none;
        d=google.com; s=arc-20260327;
        b=R4cXE3oZaXvezIAeNGgsiE6GP3uhyj0DEerDZogxA8kfwQ5d3x7KjJMTsLEYLX3fNB
         0Kpc+I0crsiQmAwDFntXyR1KsA4zRIzUOC486x28xYbUfSv9Rdta6cYskSUQcDsYTlvP
         bwhLNB4Yj0WQQPenHrpBdLpQHcSjv6xIAaGXb85u39rSRQWQkQbqVoDMiDyrFIc3I0Jr
         lTNHPCbbUwmB+SpFJWXKOfRshGfhYlZqZncW30e2Xi5ypZ3qcoGOW9/ACnQOKHowKyUw
         M3fqS1cQa35ZG83txqsiJve730KEfSDLJgGnJl0l3MtmO7P9b52ANvBX855rHV1hdeDG
         faTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4Csc2pqJZR90UBCAyFIQ5TkVQTmULCafYqPBZBNUGkQ=;
        fh=AWHoIbe33eE4vzLVuZV/wrPg8O6ULXyUtcZ0bWzuLxY=;
        b=JFMRVixJym60uoGQPjWdsIpPb+SfF5nw7uYKCFIbW4+oMC8G1DorZjFjEWb8RXTDXk
         RQnUuDK6l79lT46ih/GrBXgbQhCZbp670d7IjdU7rxcOLdB+ZShKjviS2vLRx9sBp5ZW
         WD8Tc+z+AFbOmxvJuMVs77QH6sUKoN7o6ubbwT8vfHex4fnNgRG1Y/5Lw1TXS8xbZIdj
         SHAeHrxDZqSHs5nGE30Ns1VLVHKISOVEDSvdy7WweVChGZMjRfLWtR6BOgCL5YuUeYfV
         Udn8+VCJ9Gfm3RFcXA6aymOc41cKg3EFnifzdsABRxVkzSSsP7jQqxHnBl5kv3GwYd3/
         nuPQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423417; x=1797028217; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Csc2pqJZR90UBCAyFIQ5TkVQTmULCafYqPBZBNUGkQ=;
        b=RFmRDqaPbxROULhdRIGyr9Jg0F4QzSGa62V+/xiOagAcpQ39AaGA6Wp+feskYSsV5a
         UbnIXpr4xdYSAejdmNdQTLUvDI4Dxvv08ODQ2jhdvjzkqEQuF+ohHZlHPjKECs1abX4X
         SSKEzGAl/wn8XseV++2Yj/eGyydrjM71vS6onT79Z8W95GBjL/+SwlRkVuAauZd2MTES
         OH64wMNpU5H4J3Tt1aIozA6nr3npu/z2Wpa2JKNAGb49ql5Tp8PB1xin1zCM91DDkYeu
         0e65j06OYOwe1xnhoEarrVjKyXaN/Z3qZ3136o1my6j181IGV+X5JClUYvy+MwyaU9q4
         jlFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423417; x=1797028217;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4Csc2pqJZR90UBCAyFIQ5TkVQTmULCafYqPBZBNUGkQ=;
        b=wLVoG2htWL4VNtRf6KkcqFMbynraaOXEmrp/2qM2lhX90B8ZwKOm/dbSmSotdFFpXa
         0zuefyC7gNatbgEYa+XgerF0UHo7SjUmal0VweUVllxccrx6vp7C7Ty0TJZ4r2sh3a8z
         hhGl9Hhe5jR0Fm9cD6JistJrpIimZKOhVeSPM+umKdszcbC4rKIAPTPFX9jec3JRUQSF
         8JfANM7BzXrVd9/pcHJACA3VEIykRteMs54DLbIe33bEd9XbEtSaFWOrJKOOopQI7m0c
         ihBagY9Dsv9IGrJns4ua1IiKBEZOXQ9fCPAMbgPeSn+j6fz9Kfr7/am//dAsGCCgzpcX
         rBcw==
X-Gm-Message-State: APuU4Z9RXHLBxwVjvSvMgylBXCKQiKx7mktZNsy5mVnSXM9OvMiPQ6Q5
	DN1HRXZNCz+p95Mf7yHt6vq2gQlbtx2M9MRbozOOPay919kFDYelwu3Y4pIm2dLIjGtKQjc53lh
	4kX4qxC+qZtNJIss6egADhFiI1mvnxLbq2MV0Y3Y=
X-Gm-Gg: AZFdTZfL7zgQpAf+4PjOZNdJJQXAOjUHeTmCbi6tGEo+QT/Bf08BWELxhPy3s/IQP9I
	f1JELVjUL/HWlbXhtl9YM2bUs9UwHa95TJvGVYt/fs2px9UK7hxNSaV9k8QrOX9VK8ei8Sf86Js
	Y5VrzzWCxEwWcBO7gR8+x0RDyy67gNs/gU+1wCQY+uFbc2yGK0irGxqzn5ZRbt0etDLRRSoSD8i
	TOvjxq9nJOa0JswQbacYb6hTKRCT9HurCgvlTSqTJDcFH/Vlvzv76+/zPob39l17ZwwLKrlQiY5
	hGZDvkcDHtEOmsq+rDRc7e8KEoVaFg37nZAmdFaM+vseVbdGdzqtTmNOeADky0bxsO8OI5IHhZF
	i4AKJ8dA77tfrZJVUt2t3ogKYbWFk/7g2raXspBzziqOt6UBNAmK0062raVxRpavTv9ytSnJ/Xi
	6pyaO4WXAWptwQDgXmCkE=
X-Received: by 2002:a05:6820:822:b0:71b:e27c:8b6f with SMTP id
 006d021491bc7-71bf203dfb0mr2916938eaf.21.1796423416345; Fri, 04 Dec 2026
 14:30:16 -0800 (PST)
MIME-Version: 1.0
References: <20261202115229.2761079-1-Poornima.Lokesh@windriver.com>
In-Reply-To: <20261202115229.2761079-1-Poornima.Lokesh@windriver.com>
From: Ankur Tyagi <ankur.tyagi85@gmail.com>
Date: Sat, 5 Dec 2026 11:30:04 +1300
X-Gm-Features: Aa3M54qFfKSYBeZZQcmHIbu1gHvI955g1GYcZ-MlvXBfBl7p_hwZIZdhDDpIMI4
Message-ID: <CADySD0HCiHi6qUm5T1_HT48=2xpu4u3NZUi3rquo+zeDj+Jr1g@mail.gmail.com>
Subject: Re: [oe] [meta-oe][blacksail][PATCH] cyrus-sasl: fix CVE-2026-129483
To: Poornima.Lokesh@windriver.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="00000000000098f9b30661d66bd0"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 22:30:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134089

--00000000000098f9b30661d66bd0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

same as https://lists.openembedded.org/g/openembedded-devel/message/133430

On Thu, Dec 3, 2026 at 12:52=E2=80=AFAM Lokesh, Poornima via openembedded-d=
evel
<Poornima.Lokesh=3Dwindriver.com@lists.openembedded.org> wrote:

> Cyrus SASL through 2.1.28 contains an authentication bypass
> vulnerability in the SRP server mechanism because
> srp_server_mech_step2 does not reject client public values
> A that are multiples of N. Unauthenticated network clients
> can send A equal to N to force a zero shared secret, authenticating
> as any existing user without the password and learning session keys.
>
> Reference:
> [https://nvd.nist.gov/vuln/detail/cve-2026-129483]
> [https://security-tracker.debian.org/tracker/CVE-2026-129483]
>
> Backport the patch to fix CVE-2026-129483
> [
> https://github.com/cyrusimap/cyrus-sasl/commit/fb3724f43dc50247ff2bf02135=
457d6d77031654
> ]
>
> Signed-off-by: Poornima Lokesh <Poornima.Lokesh@windriver.com>
> ---
> Note: CVE-2026-129483.patch modifies CRLF files under docsrc/;
> please apply with "git am --keep-cr".
>
>  .../cyrus-sasl/CVE-2026-129483.patch          | 3703 +++++++++++++++++
>  .../cyrus-sasl/cyrus-sasl_2.1.28.bb           |    1 +
>  2 files changed, 3704 insertions(+)
>  create mode 100644
> meta-oe/recipes-networking/cyrus-sasl/cyrus-sasl/CVE-2026-129483.patch
>
> diff --git
> a/meta-oe/recipes-networking/cyrus-sasl/cyrus-sasl/CVE-2026-129483.patch
> b/meta-oe/recipes-networking/cyrus-sasl/cyrus-sasl/CVE-2026-129483.patch
> new file mode 100644
> index 0000000000..6ec49f6fd5
> --- /dev/null
> +++
> b/meta-oe/recipes-networking/cyrus-sasl/cyrus-sasl/CVE-2026-129483.patch
> @@ -0,0 +1,3703 @@
> +From b6b21d75d4eb7ab4b4cb7487905132dfb4f5bce8 Mon Sep 17 00:00:00 2001
> +From: Ken Murchison <murch@fastmail.com>
> +Date: Thu, 12 Nov 2026 12:37:33 -0500
> +Subject: [PATCH] Remove the SRP plugin
> +
> +The SRP SASL mechanism was never standardized: it exists only as the
> +expired Internet-Draft draft-burdis-cat-srp-sasl and was never published
> +as an RFC.  (The underlying SRP protocol is documented in RFC 2945 and
> +RFC 5054, but those do not define a SASL mechanism.)
> +
> +Remove plugins/srp.c along with its autoconf options (--enable-srp,
> +--enable-srp-setpass), Automake/NTMakefile build rules, static plugin
> +hooks, init-file generation, and current documentation.
> +
> +Historical references (ChangeLog, release notes, doc/legacy) are left
> intact.
> +
> +Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> +Signed-off-by: Ken Murchison <murch@fastmail.com>
> +
> +CVE: CVE-2026-129483
> +
> +Upstream-Status: Backport [
> https://github.com/cyrusimap/cyrus-sasl/commit/fb3724f43dc50247ff2bf02135=
457d6d77031654
> ]
> +
> +Signed-off-by: Poornima Lokesh <Poornima.Lokesh@windriver.com>
> +---
> + configure.ac                              |   40 -
> + docsrc/index.rst                          |    2 +-
> + docsrc/sasl/authentication_mechanisms.rst |   11 -
> + docsrc/sasl/components.rst                |    6 +-
> + docsrc/sasl/developer/plugprog.rst        |    2 +-
> + docsrc/sasl/faqs/rfcs.rst                 |    1 -
> + docsrc/sasl/options.rst                   |   11 +-
> + docsrc/sasl/quickstart.rst                |    1 -
> + docsrc/sasl/resources.rst                 |    1 -
> + docsrc/sasl/sysadmin.rst                  |    6 +-
> + docsrc/sasl/upgrading.rst                 |    2 +-
> + docsrc/sasl/windows.rst                   |    7 +-
> + lib/staticopen.h                          |    8 -
> + plugins/Makefile.am                       |    7 +-
> + plugins/NTMakefile                        |   22 +-
> + plugins/makeinit.sh                       |    2 +-
> + plugins/srp.c                             | 3197 ---------------------
> + utils/Makefile.am                         |    2 +-
> + utils/saslpasswd2.8                       |    2 +-
> + win32/include/config.h                    |    1 -
> + win32/makeinit.ps1                        |    2 +-
> + 21 files changed, 22 insertions(+), 3311 deletions(-)
> + delete mode 100644 plugins/srp.c
> +
> +diff --git a/configure.ac b/configure.ac
> +index a6c994f5..bd268739 100644
> +--- a/configure.ac
> ++++ b/configure.ac
> +@@ -453,46 +453,6 @@ else
> +   AC_MSG_RESULT(disabled)
> + fi
> +
> +-dnl SRP
> +-AC_ARG_ENABLE(srp, [  --enable-srp            enable SRP authentication
> [[no]] ],
> +-  srp=3D$enableval,
> +-  srp=3Dno)
> +-
> +-if test "$with_openssl" =3D no; then
> +-  AC_MSG_WARN(OpenSSL not found -- SRP will be disabled)
> +-  srp=3Dno
> +-fi
> +-
> +-AC_MSG_CHECKING(SRP)
> +-if test "$srp" !=3D no; then
> +-  AC_MSG_RESULT(enabled)
> +-  SRP_LIBS=3D"-lcrypto $LIB_RSAREF"
> +-
> +-  SASL_MECHS=3D"$SASL_MECHS libsrp.la"
> +-  if test "$enable_static" =3D yes; then
> +-    SASL_STATIC_SRCS=3D"$SASL_STATIC_SRCS \$(top_srcdir)/plugins/srp.c"
> +-    SASL_STATIC_OBJS=3D"$SASL_STATIC_OBJS srp.o"
> +-    AC_DEFINE(STATIC_SRP, [], [Link SRP Statically])
> +-  fi
> +-
> +-dnl srp_setpass support
> +-  AC_ARG_ENABLE(srp_setpass, [  --enable-srp-setpass    enable setting
> SRP secrets with saslpasswd [[no]]],
> +-      srp_setpass=3D$enableval,
> +-      srp_setpass=3Dno)
> +-
> +-  AC_MSG_CHECKING(if we should enable setting SRP secrets with
> saslpasswd)
> +-  if test "$srp_setpass" !=3D no; then
> +-    AC_MSG_RESULT(enabled)
> +-    AC_DEFINE(DO_SRP_SETPASS, [], [should we support setpass() for SRP?=
])
> +-  else
> +-    AC_MSG_RESULT(disabled)
> +-  fi
> +-
> +-  AC_SUBST(SRP_LIBS)
> +-else
> +-  AC_MSG_RESULT(disabled)
> +-fi
> +-
> + dnl Kerberos based Mechanisms
> + SASL_KERBEROS_V4_CHK
> + SASL_GSSAPI_CHK
> +diff --git a/docsrc/index.rst b/docsrc/index.rst
> +index 87d5f26e..03b0470e 100644
> +--- a/docsrc/index.rst
> ++++ b/docsrc/index.rst
> +@@ -18,7 +18,7 @@ Features
> + --------
> + Cyrus SASL provides a number of authentication plugins out of the box.
> +
> +-    Berkeley DB, GDBM, or NDBM (sasldb), PAM, MySQL, PostgreSQL, SQLite=
,
> LDAP, Active Directory (LDAP), DCE, Kerberos 4 and 5, proxied IMAP auth,
> getpwent, shadow, SIA, Courier Authdaemon, httpform, APOP and SASL
> mechanisms: ANONYMOUS, CRAM-MD5, DIGEST-MD5, EXTERNAL, GSSAPI, LOGIN, NTL=
M,
> OTP, PASSDSS, PLAIN, SCRAM, SRP
> ++    Berkeley DB, GDBM, or NDBM (sasldb), PAM, MySQL, PostgreSQL, SQLite=
,
> LDAP, Active Directory (LDAP), DCE, Kerberos 4 and 5, proxied IMAP auth,
> getpwent, shadow, SIA, Courier Authdaemon, httpform, APOP and SASL
> mechanisms: ANONYMOUS, CRAM-MD5, DIGEST-MD5, EXTERNAL, GSSAPI, LOGIN, NTL=
M,
> OTP, PASSDSS, PLAIN, SCRAM
> +
> + .. _SASL:
> https://en.wikipedia.org/wiki/Simple_Authentication_and_Security_Layer
> +
> +diff --git a/docsrc/sasl/authentication_mechanisms.rst
> b/docsrc/sasl/authentication_mechanisms.rst
> +index 2544ffd9..e3f31068 100644
> +--- a/docsrc/sasl/authentication_mechanisms.rst
> ++++ b/docsrc/sasl/authentication_mechanisms.rst
> +@@ -109,15 +109,6 @@ SCRAM
> + .. todo::
> +    Content needed here
> +
> +-SRP
> +----
> +-
> +-  * mda=3Dsha1,rmd160,md5
> +-  *
> confidentiality=3Ddes-ofb,des-ede-ofb,aes-128-ofb,bf-ofb,cast5-ofb,idea-o=
fb
> +-
> +-.. todo::
> +-   Content needed here
> +-
> + Non-SASL Authentication
> + -----------------------
> +
> +@@ -165,8 +156,6 @@ of the mechanisms provided by the Cyrus SASL Library=
.
> +
> +-------------+---------+---------+----------+--------+---------+--------=
+------+--------+-----------+--------------+----------+-------+------+-----=
-+
> + | SCRAM       | 0       | X       | X        |        |         | X
> |      | X      | X         |              | X        | X     | X    | X
> |
> +
> +-------------+---------+---------+----------+--------+---------+--------=
+------+--------+-----------+--------------+----------+-------+------+-----=
-+
> +-| SRP         | 128     | X       | X        | X      | X       | X
> |      | X      | X         |              | X        | X     |      |
> |
>
> +-+-------------+---------+---------+----------+--------+---------+------=
--+------+--------+-----------+--------------+----------+-------+------+---=
---+
> +
> + ..  Helpfully generated  from
> http://www.tablesgenerator.com/text_tables#
> +
> +diff --git a/docsrc/sasl/components.rst b/docsrc/sasl/components.rst
> +index 72d563fe..09db9fa8 100644
> +--- a/docsrc/sasl/components.rst
> ++++ b/docsrc/sasl/components.rst
> +@@ -99,7 +99,7 @@ Plugins: SASL Mechanisms
> + ------------------------
> +
> + The simplest types of plugins to understand are those which provide
> +-SASL mechanisms, such as CRAM-MD5, DIGEST-MD5, GSSAPI, PLAIN, SCRAM,
> SRP, and so on.
> ++SASL mechanisms, such as CRAM-MD5, DIGEST-MD5, GSSAPI, PLAIN, SCRAM, an=
d
> so on.
> + These mechanisms take care of both server-side and client-side parts
> + of the SASL negotiation.  If the given mechanism supports a security
> layer
> + (that is, makes guarantees about privacy or integrity of data after the
> +@@ -125,13 +125,13 @@ Password Verification Mechanisms
> +     of the password.
> + Shared Secret Mechanisms
> +     For these mechanisms,
> +-    such as CRAM-MD5, DIGEST-MD5, OTP, SCRAM, and SRP,
> ++    such as CRAM-MD5, DIGEST-MD5, OTP and SCRAM,
> +     there is a shared secret between the server and client (e.g. a
> password).
> +     However, in this case the password itself does not travel on the
> wire.
> +     Instead, the client passes a server a token that proves that it kno=
ws
> +     the secret (without actually sending the secret across the wire).
> +     For these mechanisms, the server generally needs a plaintext
> equivalent of
> +-    the secret to be in local storage (not true for SRP).
> ++    the secret to be in local storage.
> + Kerberos Mechanisms
> +     Kerberos mechanisms use a trusted
> +     third party to authenticate the client.  These mechanisms don't
> require
> +diff --git a/docsrc/sasl/developer/plugprog.rst
> b/docsrc/sasl/developer/plugprog.rst
> +index 81b9952b..e9e0fad7 100644
> +--- a/docsrc/sasl/developer/plugprog.rst
> ++++ b/docsrc/sasl/developer/plugprog.rst
> +@@ -157,7 +157,7 @@ setting \*serverout when the step function returns
> SASL_OK.
> +   mechanisms which always send last (e.g. DIGEST-MD5), \*serverout must
> +   point to the success data.
> + * For mechanisms in which the server may or
> +-  may not send last (e.g. SRP), \*serverout must be set accordingly.
> ++  may not send last (e.g. SCRAM), \*serverout must be set accordingly.
> +
> + .. _plugprog-client:
> +
> +diff --git a/docsrc/sasl/faqs/rfcs.rst b/docsrc/sasl/faqs/rfcs.rst
> +index 65a820c4..b27398b6 100644
> +--- a/docsrc/sasl/faqs/rfcs.rst
> ++++ b/docsrc/sasl/faqs/rfcs.rst
> +@@ -21,7 +21,6 @@ RFCs and drafts
> + * :rfc:`7613` - Preparation, Enforcement, and Comparison of
> Internationalized Strings Representing Usernames and Passwords
> + * :rfc:`7677` - SCRAM-SHA-256 and SCRAM-SHA-256-PLUS: Simple
> Authentication and Security Layer (SASL) Mechanisms
> + * :rfc:`7804` - Salted Challenge Response HTTP Authentication Mechanism
> +-* `draft-burdis-cat-srp-sasl <
> https://tools.ietf.org/html/draft-burdis-cat-srp-sasl-08>`_ - Secure
> Remote Password SASL Mechanism (SRP)
> + * `draft-ietf-sasl-crammd5 <
> https://tools.ietf.org/html/draft-ietf-sasl-crammd5>`_ - The CRAM-MD5
> SASL Mechanism (CRAM-MD5)
> + * `draft-murchison-sasl-login <
> https://tools.ietf.org/html/draft-murchison-sasl-login>`_ - The LOGIN
> SASL Mechanism
> + * `draft-newman-sasl-c-api <
> https://tools.ietf.org/html/draft-newman-sasl-c-api>`_ - The SASL C API
> +diff --git a/docsrc/sasl/options.rst b/docsrc/sasl/options.rst
> +index ecea908f..a86ab1df 100644
> +--- a/docsrc/sasl/options.rst
> ++++ b/docsrc/sasl/options.rst
> +@@ -33,7 +33,7 @@ SASL Library
> +    authentication.  When set to 'noplain', only non-plaintext secrets
> +    will be written.  *Note that the only mechanisms (as currently
> +    implemented) which don't use plaintext secrets are
> +-   OTP, SCRAM and SRP.*
> ++   OTP and SCRAM.*
> +
> +    Default: no
> +
> +@@ -403,15 +403,6 @@ is a valid value for sql_select.
> +
> +
> +
> +-SRP
> +-=3D=3D=3D
> +-
> +-.. option:: srp_mda [md5 | sha1 | rmd160]
> +-
> +-   Message digest algorithm for SRP calculations
> +-
> +-   Default: sha1
> +-
> + Kerberos V4
> + =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +diff --git a/docsrc/sasl/quickstart.rst b/docsrc/sasl/quickstart.rst
> +index fab36b87..eb8337be 100644
> +--- a/docsrc/sasl/quickstart.rst
> ++++ b/docsrc/sasl/quickstart.rst
> +@@ -28,7 +28,6 @@ this distribution:
> + *  PASSDSS (requires OpenSSL libcrypto)
> + *  PLAIN
> + *  SCRAM (requires OpenSSL libcrypto)
> +-*  SRP (requires OpenSSL libcrypto)
> +
> +
> + The library also supports storing user secrets in either a hash
> +diff --git a/docsrc/sasl/resources.rst b/docsrc/sasl/resources.rst
> +index 663dc473..eed7a37e 100644
> +--- a/docsrc/sasl/resources.rst
> ++++ b/docsrc/sasl/resources.rst
> +@@ -9,7 +9,6 @@ Other Documentation & Resources
> + * `Using SASL: CMU's Cyrus SASL Library <
> http://www.oreillynet.com/pub/a/network/2002/04/30/sasl2.html>`_
> + * `Information on SASL mechanisms, profiles, servers and clients
> implementing SASL <http://www.melnikov.ca/mel/devel/SASL_info.html>`_
> + * `FAQ from Sendmail <http://www.sendmail.org/~ca/email/auth.html>`_
> +-* `The Secure Remote Password Protocol <
> http://www-cs-students.stanford.edu/~tjw/srp/ndss.html>`_ paper by Thomas
> Wu
> + * `TCL extensions for SASL <
> http://beepcore-tcl.sourceforge.net/tclsasl.html>`_
> + *  `The NTLM Authentication Protocol <
> http://davenport.sourceforge.net/ntlm.html>`_ (NTLM)
> + * `Common Internet File System (CIFS) Technical Reference <
> http://www.snia.org/tech_activities/CIFS/CIFS-TR-1p00_FINAL.pdf>`_
> (SMB/NTLM)
> +diff --git a/docsrc/sasl/sysadmin.rst b/docsrc/sasl/sysadmin.rst
> +index 3fc80c72..8110ee7e 100644
> +--- a/docsrc/sasl/sysadmin.rst
> ++++ b/docsrc/sasl/sysadmin.rst
> +@@ -302,7 +302,7 @@ The OTP mechanism
> +
> + The Cyrus SASL library also supports the One-Time-Password (OTP)
> + mechanism.  This mechanism is similar to CRAM-MD5, DIGEST-MD5, SCRAM
> +-and SRP in that is uses a shared secret and a challenge/response
> exchange.
> ++in that it uses a shared secret and a challenge/response exchange.
> + However, OTP is more secure than the other shared secret mechanisms in
> + that the secret is used to generate a sequence of one-time (single
> + use) passwords which prevents reply attacks, and that secret need
> +@@ -403,8 +403,8 @@ I'm having performance problems on each
> authentication, there is a noticeable sl
> +     ``config.h`` to be ``/dev/urandom`` and recompile
> +     libsasl. ``/dev/urandom`` offers less secure random numbers but
> +     should return immediately. The included mechanisms, besides OTP and
> +-    SRP, use random numbers only to generate nonces, so using
> +-    ``/dev/urandom`` is safe if you aren't using OTP or SRP.
> ++    use random numbers only to generate nonces, so using
> ++    ``/dev/urandom`` is safe if you aren't using OTP.
> +
> +
> + I've converted the sasldb database to the new format. Why can't anybody
> authenticate?
> +diff --git a/docsrc/sasl/upgrading.rst b/docsrc/sasl/upgrading.rst
> +index 77025bd8..cb3b2b8a 100644
> +--- a/docsrc/sasl/upgrading.rst
> ++++ b/docsrc/sasl/upgrading.rst
> +@@ -62,7 +62,7 @@ sasldb will compromise all services with the same
> passwords.  (This
> + situation isn't significantly worse, cryptographically speaking, than
> + the old method and allows the database to be easy to transition to
> + another format, when the need arises.)  Mechanisms requiring a more
> +-secure password database backend (e.g. SRP) should implement their own
> ++secure password database backend should implement their own
> + or use alternate property names within sasldb.
> +
> + .. _coexist:
> +diff --git a/docsrc/sasl/windows.rst b/docsrc/sasl/windows.rst
> +index c498a501..300e3f5f 100644
> +--- a/docsrc/sasl/windows.rst
> ++++ b/docsrc/sasl/windows.rst
> +@@ -124,18 +124,15 @@ You can either specify them on the command line or
> edit the defaults in win32\co
> + Specify "NTLM=3D1" parameter if you want to enable NTLM plugin.
> + I.e. ``nmake /f NTMakefile NTLM=3D1``
> +
> +-Specify "SRP=3D1" parameter if you want to enable SRP plugin.
> +-You can also specify "DO_SRP_SETPASS=3D1" if you want to enable SRP
> setpass functionality.
> +-
> + Specify "OTP=3D1" parameter if you want to enable OTP plugin.
> +
> +-NTLM, SRP and OTP plugins depend on OpenSSL. You can either specify
> ++NTLM and OTP plugins depend on OpenSSL. You can either specify
> + ``OPENSSL_INCLUDE`` and ``OPENSSL_LIBPATH`` parameters on the command
> + line or edit the defaults in win32\common.mak
> + Note, that unless you are building one of those plugins, OpenSSL is not
> required!
> +
> + If you want to build multiple additional plugins at once, you can speci=
fy
> +-multiple parameters described above, for example ``nmake /f NTMakefile
> NTLM=3D1 SRP=3D1 OPT=3D1``
> ++multiple parameters described above, for example ``nmake /f NTMakefile
> NTLM=3D1 OTP=3D1``
> +
> + Limitations
> + -----------
> +diff --git a/lib/staticopen.h b/lib/staticopen.h
> +index d1983163..6c27a557 100644
> +--- a/lib/staticopen.h
> ++++ b/lib/staticopen.h
> +@@ -116,10 +116,6 @@ extern SPECIFIC_CLIENT_PLUG_INIT_PROTO( otp );
> + extern SPECIFIC_SERVER_PLUG_INIT_PROTO( plain );
> + extern SPECIFIC_CLIENT_PLUG_INIT_PROTO( plain );
> + #endif
> +-#ifdef STATIC_SRP
> +-extern SPECIFIC_SERVER_PLUG_INIT_PROTO( srp );
> +-extern SPECIFIC_CLIENT_PLUG_INIT_PROTO( srp );
> +-#endif
> + #ifdef STATIC_SASLDB
> + extern SPECIFIC_AUXPROP_PLUG_INIT_PROTO( sasldb );
> + #endif
> +@@ -171,10 +167,6 @@ _sasl_plug_rec _sasl_static_plugins[] =3D {
> +         SPECIFIC_SERVER_PLUG_INIT( scram, "SCRAM" ),
> +         SPECIFIC_CLIENT_PLUG_INIT( scram, "SCRAM" ),
> + #endif
> +-#ifdef STATIC_SRP
> +-      SPECIFIC_SERVER_PLUG_INIT( srp, "SRP" ),
> +-      SPECIFIC_CLIENT_PLUG_INIT( srp, "SRP" ),
> +-#endif
> + #ifdef STATIC_SASLDB
> +       SPECIFIC_AUXPROP_PLUG_INIT( sasldb, "SASLDB" ),
> + #endif
> +diff --git a/plugins/Makefile.am b/plugins/Makefile.am
> +index 11d0e70e..6cc21eaa 100644
> +--- a/plugins/Makefile.am
> ++++ b/plugins/Makefile.am
> +@@ -67,7 +67,7 @@ plugindir =3D @plugindir@
> + plugin_LTLIBRARIES =3D @SASL_MECHS@
> +
> + EXTRA_LTLIBRARIES =3D libplain.la libanonymous.la libkerberos4.la
> libcrammd5.la \
> +-      libgs2.la libgssapiv2.la libdigestmd5.la liblogin.la libsrp.la
> libotp.la \
> ++      libgs2.la libgssapiv2.la libdigestmd5.la liblogin.la libotp.la \
> +       libscram.la libntlm.la libpassdss.la libsasldb.la libsql.la
> libldapdb.la
> +
> + libplain_la_SOURCES =3D plain.c plain_init.c
> +@@ -106,9 +106,6 @@ liblogin_la_SOURCES =3D login.c login_init.c
> + liblogin_la_DEPENDENCIES =3D $(COMPAT_OBJS) $(PLUGIN_COMMON_OBJS)
> + liblogin_la_LIBADD =3D $(PLAIN_LIBS) $(LIB_SOCKET) $(COMPAT_OBJS)
> $(PLUGIN_COMMON_OBJS)
> +
> +-libsrp_la_SOURCES =3D srp.c srp_init.c
> +-libsrp_la_DEPENDENCIES =3D $(COMPAT_OBJS) $(PLUGIN_COMMON_OBJS)
> $(CRYPTO_COMPAT_OBJS)
> +-libsrp_la_LIBADD =3D $(SRP_LIBS) $(LIB_SOCKET) $(COMPAT_OBJS)
> $(PLUGIN_COMMON_OBJS) $(CRYPTO_COMPAT_OBJS)
> +
> + libotp_la_SOURCES =3D otp.c otp_init.c otp.h
> + libotp_la_DEPENDENCIES =3D $(COMPAT_OBJS) $(PLUGIN_COMMON_OBJS)
> +@@ -141,7 +138,7 @@ libsql_la_LIBADD =3D $(COMPAT_OBJS)
> $(PLUGIN_COMMON_OBJS)
> + # Instructions for making the _init files
> +
> + init_src=3Danonymous_init.c crammd5_init.c digestmd5_init.c scram_init.=
c
> gs2_init.c gssapiv2_init.c \
> +-kerberos4_init.c login_init.c plain_init.c srp_init.c otp_init.c
> ntlm_init.c \
> ++kerberos4_init.c login_init.c plain_init.c otp_init.c ntlm_init.c \
> + passdss_init.c sasldb_init.c sql_init.c ldapdb_init.c
> +
> +
> +diff --git a/plugins/NTMakefile b/plugins/NTMakefile
> +index 554e9363..d4f8167a 100755
> +--- a/plugins/NTMakefile
> ++++ b/plugins/NTMakefile
> +@@ -12,13 +12,6 @@ PLUGINS_EXT=3D
> + PLUGINS_EXT=3D$(PLUGINS_EXT) saslGSSAPI.dll
> + !ENDIF
> +
> +-!IF "$(SRP)" =3D=3D "1"
> +-PLUGINS_EXT=3D$(PLUGINS_EXT) saslSRP.dll
> +-!IF "$(DO_SRP_SETPASS)" =3D=3D "1"
> +-SRP_FLAGS=3D/DDO_SRP_SETPASS=3D1
> +-!ENDIF
> +-!ENDIF
> +-
> + !IF "$(OTP)" =3D=3D "1"
> + PLUGINS_EXT=3D$(PLUGINS_EXT) saslOTP.dll
> + !ENDIF
> +@@ -51,7 +44,7 @@ PLUGINS=3DsaslANONYMOUS.dll \
> +       $(PLUGINS_EXT) \
> +       saslSASLDB.dll
> +
> +-generated_rc=3DsaslANONYMOUS.rc saslPLAIN.rc saslCRAMMD5.rc
> saslDIGESTMD5.rc saslLOGIN.rc saslNTLM.rc saslSCRAM.rc saslGSSAPI.rc
> saslSRP.rc saslOTP.rc saslSASLDB.rc saslSQLITE.rc saslLDAPDB.rc
> ++generated_rc=3DsaslANONYMOUS.rc saslPLAIN.rc saslCRAMMD5.rc
> saslDIGESTMD5.rc saslLOGIN.rc saslNTLM.rc saslSCRAM.rc saslGSSAPI.rc
> saslOTP.rc saslSASLDB.rc saslSQLITE.rc saslLDAPDB.rc
> +
> + # WS2tcpip.h included in Visual Studio 7 provides getaddrinfo, ...
> + # emulation on Windows, so there is no need to build getaddrinfo.c
> +@@ -86,8 +79,6 @@ saslNTLM_out =3D saslNTLM.dll saslNTLM.exp saslNTLM.li=
b
> + saslGSSAPI_objs =3D gssapi.obj gssapiv2_init.obj $(common_objs)
> + saslGSSAPI_out =3D saslGSSAPI.dll saslGSSAPI.exp saslGSSAPI.lib
> +
> +-saslSRP_objs =3D srp.obj srp_init.obj $(common_objs)
> +-saslSRP_out =3D saslSRP.dll saslSRP.exp saslSRP.lib
> +
> + saslOTP_objs =3D otp.obj otp_init.obj $(common_objs)
> + saslOTP_out =3D saslOTP.dll saslOTP.exp saslOTP.lib
> +@@ -145,8 +136,8 @@ SCRAM_FLAGS=3D/DHAVE_SHA512=3D1
> + saslSASLDB_objs =3D sasldb.obj sasldb_init.obj $(libsasldb_objs)
> $(common_objs)
> + saslSASLDB_out =3D saslSASLDB.dll saslSASLDB.exp saslSASLDB.lib
> +
> +-all_objs =3D $(saslANONYMOUS_objs) $(saslPLAIN_objs) $(saslCRAMMD5_objs=
)
> $(saslDIGESTMD5_objs) $(saslLOGIN_objs) $(saslSCRAM_objs) $(saslNTLM_objs=
)
> $(saslGSSAPI_objs) $(saslSRP_objs) $(saslOTP_objs) $(saslSASLDB_objs)
> $(saslSQL_objs) $(saslLDAPDB_objs)
> +-all_out =3D $(saslANONYMOUS_out) $(saslPLAIN_out) $(saslCRAMMD5_out)
> $(saslDIGESTMD5_out) $(saslLOGIN_out) $(saslSCRAM_out) $(saslNTLM_out)
> $(saslGSSAPI_out) $(saslSRP_out) $(saslOTP_out) $(saslSASLDB_out)
> $(saslSQL_out) $(saslLDAPDB_out)
> ++all_objs =3D $(saslANONYMOUS_objs) $(saslPLAIN_objs) $(saslCRAMMD5_objs=
)
> $(saslDIGESTMD5_objs) $(saslLOGIN_objs) $(saslSCRAM_objs) $(saslNTLM_objs=
)
> $(saslGSSAPI_objs) $(saslOTP_objs) $(saslSASLDB_objs) $(saslSQL_objs)
> $(saslLDAPDB_objs)
> ++all_out =3D $(saslANONYMOUS_out) $(saslPLAIN_out) $(saslCRAMMD5_out)
> $(saslDIGESTMD5_out) $(saslLOGIN_out) $(saslSCRAM_out) $(saslNTLM_out)
> $(saslGSSAPI_out) $(saslOTP_out) $(saslSASLDB_out) $(saslSQL_out)
> $(saslLDAPDB_out)
> +
> + # LIBSASL_EXPORTS is required to export additional DB routines from
> sasldb
> + DB_FLAGS =3D /I "$(DB_INCLUDE)" /I "..\sasldb" /D "LIBSASL_EXPORTS" /D
> "KEEP_DB_OPEN"
> +@@ -155,7 +146,7 @@ DB_FLAGS =3D /I "$(DB_INCLUDE)" /I "..\sasldb" /D
> "LIBSASL_EXPORTS" /D "KEEP_DB_OP
> + EXTRA_FLAGS =3D /D TARGET_WIN_SYSTEM=3D$(TARGET_WIN_SYSTEM) $(EXTRA_FLA=
GS)
> + !ENDIF
> +
> +-EXTRA_FLAGS=3D$(EXTRA_FLAGS) $(DB_FLAGS) $(OPENSSL_FLAGS) $(GSS_FLAGS)
> $(SRP_FLAGS) $(SQL_FLAGS) $(DIGEST_FLAGS) $(CRAM_FLAGS) $(SCRAM_FLAGS)
> $(LDAP_FLAGS)
> ++EXTRA_FLAGS=3D$(EXTRA_FLAGS) $(DB_FLAGS) $(OPENSSL_FLAGS) $(GSS_FLAGS)
> $(SQL_FLAGS) $(DIGEST_FLAGS) $(CRAM_FLAGS) $(SCRAM_FLAGS) $(LDAP_FLAGS)
> + CPPFLAGS =3D /I "..\win32\include" /I "." /I "..\include" /I "..\common=
"
> $(EXTRA_FLAGS) /D "_WIN32" $(COMMON_CPPFLAGS)
> +
> + OPENSSL_LIBS=3D"/libpath:$(OPENSSL_LIBPATH)"
> +@@ -234,11 +225,6 @@ saslGSSAPI.dll: $(saslGSSAPI_objs) saslGSSAPI.res
> + <<
> +       IF EXIST $@.manifest mt -manifest $@.manifest -outputresource:$@;=
2
> +
> +-saslSRP.dll: $(saslSRP_objs) saslSRP.res
> +-      $(LINK32DLL) @<< $(OPENSSL_LIBS) $(LINK32DLL_FLAGS)
> /out:"saslSRP.dll" /implib:"saslSRP.lib" $(saslSRP_objs) saslSRP.res
> +-<<
> +-      IF EXIST $@.manifest mt -manifest $@.manifest -outputresource:$@;=
2
> +-
> + saslOTP.dll: $(saslOTP_objs) saslOTP.res
> +       $(LINK32DLL) @<< $(OPENSSL_LIBS) $(LINK32DLL_FLAGS)
> /out:"saslOTP.dll" /implib:"saslOTP.lib" $(saslOTP_objs) saslOTP.res
> + <<
> +diff --git a/plugins/makeinit.sh b/plugins/makeinit.sh
> +index 3131877a..79659848 100644
> +--- a/plugins/makeinit.sh
> ++++ b/plugins/makeinit.sh
> +@@ -1,6 +1,6 @@
> + plugin_init=3D"$1"
> + # mechanism plugins
> +-for mech in anonymous crammd5 digestmd5 scram gssapiv2 kerberos4 login
> ntlm otp passdss plain srp gs2; do
> ++for mech in anonymous crammd5 digestmd5 scram gssapiv2 kerberos4 login
> ntlm otp passdss plain gs2; do
> +     if [ ${plugin_init} =3D "${mech}_init.c" ];then
> +
> +         echo "
> +diff --git a/plugins/srp.c b/plugins/srp.c
> +deleted file mode 100644
> +index 7cf36c27..00000000
> +--- a/plugins/srp.c
> ++++ /dev/null
> +@@ -1,3197 +0,0 @@
> +-/* SRP SASL plugin
> +- * Ken Murchison
> +- * Tim Martin  3/17/00
> +- */
> +-/*
> +- * Copyright (c) 1998-2016 Carnegie Mellon University.  All rights
> reserved.
> +- *
> +- * Redistribution and use in source and binary forms, with or without
> +- * modification, are permitted provided that the following conditions
> +- * are met:
> +- *
> +- * 1. Redistributions of source code must retain the above copyright
> +- *    notice, this list of conditions and the following disclaimer.
> +- *
> +- * 2. Redistributions in binary form must reproduce the above copyright
> +- *    notice, this list of conditions and the following disclaimer in
> +- *    the documentation and/or other materials provided with the
> +- *    distribution.
> +- *
> +- * 3. The name "Carnegie Mellon University" must not be used to
> +- *    endorse or promote products derived from this software without
> +- *    prior written permission. For permission or any other legal
> +- *    details, please contact
> +- *      Carnegie Mellon University
> +- *      Center for Technology Transfer and Enterprise Creation
> +- *      4615 Forbes Avenue
> +- *      Suite 302
> +- *      Pittsburgh, PA  15213
> +- *      (412) 268-7393, fax: (412) 268-7395
> +- *      innovation@andrew.cmu.edu
> +- *
> +- * 4. Redistributions of any form whatsoever must retain the following
> +- *    acknowledgment:
> +- *    "This product includes software developed by Computing Services
> +- *     at Carnegie Mellon University (http://www.cmu.edu/computing/)."
> +- *
> +- * CARNEGIE MELLON UNIVERSITY DISCLAIMS ALL WARRANTIES WITH REGARD TO
> +- * THIS SOFTWARE, INCLUDING ALL IMPLIED WARRANTIES OF MERCHANTABILITY
> +- * AND FITNESS, IN NO EVENT SHALL CARNEGIE MELLON UNIVERSITY BE LIABLE
> +- * FOR ANY SPECIAL, INDIRECT OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
> +- * WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN
> +- * AN ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING
> +- * OUT OF OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE=
.
> +- */
> +-
> +-/*
> +- * Notes:
> +- *
> +- * - The authentication exchanges *should* be correct (per draft -08)
> +- *   but we won't know until we do some interop testing.
> +- *
> +- * - The security layers don't conform to draft -08:
> +- *    o  We don't use eos() and os() elements in an SRP buffer, we send
> +- *      just the bare octets.
> +- *    o  We don't yet use the PRNG() and KDF() primatives described in
> +- *       section 5.1.
> +- *
> +- * - Are we using cIV and sIV correctly for encrypt/decrypt?
> +- *
> +- * - We don't implement fast reauth.
> +- */
> +-
> +-#include <config.h>
> +-#include <assert.h>
> +-#include <ctype.h>
> +-#include <stdio.h>
> +-#include <limits.h>
> +-#include <stdarg.h>
> +-
> +-#ifndef UINT32_MAX
> +-#define UINT32_MAX 4294967295U
> +-#endif
> +-
> +-#if UINT_MAX =3D=3D UINT32_MAX
> +-typedef unsigned int uint32;
> +-#elif ULONG_MAX =3D=3D UINT32_MAX
> +-typedef unsigned long uint32;
> +-#elif USHRT_MAX =3D=3D UINT32_MAX
> +-typedef unsigned short uint32;
> +-#else
> +-#error dont know what to use for uint32
> +-#endif
> +-
> +-/* for big number support */
> +-#include <openssl/bn.h>
> +-
> +-/* for digest and cipher support */
> +-#include <openssl/evp.h>
> +-#include <openssl/hmac.h>
> +-#include <openssl/md5.h>
> +-
> +-/* for legacy libcrypto support */
> +-#include "crypto-compat.h"
> +-
> +-#include <sasl.h>
> +-#define MD5_H  /* suppress internal MD5 */
> +-#include <saslplug.h>
> +-
> +-#include "plugin_common.h"
> +-
> +-#ifdef macintosh
> +-#include <sasl_srp_plugin_decl.h>
> +-#endif
> +-
> +-/*****************************  Common Section
> *****************************/
> +-
> +-/* Size limit of cipher block size */
> +-#define SRP_MAXBLOCKSIZE 16
> +-/* Size limit of SRP buffer */
> +-#define SRP_MAXBUFFERSIZE 2147483643UL
> +-
> +-#define DEFAULT_MDA           "SHA-1"
> +-
> +-#define OPTION_MDA            "mda=3D"
> +-#define OPTION_REPLAY_DETECTION       "replay_detection"
> +-#define OPTION_INTEGRITY      "integrity=3D"
> +-#define OPTION_CONFIDENTIALITY        "confidentiality=3D"
> +-#define OPTION_MANDATORY      "mandatory=3D"
> +-#define OPTION_MAXBUFFERSIZE  "maxbuffersize=3D"
> +-
> +-/* Table of recommended Modulus (base 16) and Generator pairs */
> +-struct Ng {
> +-    char *N;
> +-    unsigned long g;
> +-} Ng_tab[] =3D {
> +-    /* [264 bits] */
> +-    {
> "115B8B692E0E045692CF280B436735C77A5A9E8A9E7ED56C965F87DB5B2A2ECE3",
> +-      2
> +-    },
> +-    /* [384 bits] */
> +-    {
> "8025363296FB943FCE54BE717E0E2958A02A9672EF561953B2BAA3BAACC3ED5754EB764C=
7AB7184578C57D5949CCB41B",
> +-      2
> +-    },
> +-    /* [512 bits] */
> +-    {
> "D4C7F8A2B32C11B8FBA9581EC4BA4F1B04215642EF7355E37C0FC0443EF756EA2C6B8EEB=
755A1C723027663CAA265EF785B8FF6A9B35227A52D86633DBDFCA43",
> +-      2
> +-    },
> +-    /* [640 bits] */
> +-    {
> "C94D67EB5B1A2346E8AB422FC6A0EDAEDA8C7F894C9EEEC42F9ED250FD7F0046E5AF2CF7=
3D6B2FA26BB08033DA4DE322E144E7A8E9B12A0E4637F6371F34A2071C4B3836CBEEAB15034=
460FAA7ADF483",
> +-      2
> +-    },
> +-    /* [768 bits] */
> +-    {
> "B344C7C4F8C495031BB4E04FF8F84EE95008163940B9558276744D91F7CC9F402653BE71=
47F00F576B93754BCDDF71B636F2099E6FFF90E79575F3D0DE694AFF737D9BE9713CEF8D837=
ADA6380B1093E94B6A529A8C6C2BE33E0867C60C3262B",
> +-      2
> +-    },
> +-    /* [1024 bits] */
> +-    {
> "EEAF0AB9ADB38DD69C33F80AFA8FC5E86072618775FF3C0B9EA2314C9C256576D674DF74=
96EA81D3383B4813D692C6E0E0D5D8E250B98BE48E495C1D6089DAD15DC7D7B46154D6B6CE8=
EF4AD69B15D4982559B297BCF1885C529F566660E57EC68EDBC3C05726CC02FD4CBF4976EAA=
9AFD5138FE8376435B9FC61D2FC0EB06E3",
> +-      2
> +-    },
> +-    /* [1280 bits] */
> +-    {
> "D77946826E811914B39401D56A0A7843A8E7575D738C672A090AB1187D690DC43872FC06=
A7B6A43F3B95BEAEC7DF04B9D242EBDC481111283216CE816E004B786C5FCE856780D41837D=
95AD787A50BBE90BD3A9C98AC0F5FC0DE744B1CDE1891690894BC1F65E00DE15B4B2AA6D871=
00C9ECC2527E45EB849DEB14BB2049B163EA04187FD27C1BD9C7958CD40CE7067A9C024F9B7=
C5A0B4F5003686161F0605B",
> +-      2
> +-    },
> +-    /* [1536 bits] */
> +-    {
> "9DEF3CAFB939277AB1F12A8617A47BBBDBA51DF499AC4C80BEEEA9614B19CC4D5F4F5F55=
6E27CBDE51C6A94BE4607A291558903BA0D0F84380B655BB9A22E8DCDF028A7CEC67F0D0813=
4B1C8B97989149B609E0BE3BAB63D47548381DBC5B1FC764E3F4B53DD9DA1158BFD3E2B9C8C=
F56EDF019539349627DB2FD53D24B7C48665772E437D6C7F8CE442734AF7CCB7AE837C264AE=
3A9BEB87F8A2FE9B8B5292E5A021FFF5E91479E8CE7A28C2442C6F315180F93499A234DCF76=
E3FED135F9BB",
> +-      2
> +-    },
> +-    /* [2048 bits] */
> +-    {
> "AC6BDB41324A9A9BF166DE5E1389582FAF72B6651987EE07FC3192943DB56050A37329CB=
B4A099ED8193E0757767A13DD52312AB4B03310DCD7F48A9DA04FD50E8083969EDB767B0CF6=
095179A163AB3661A05FBD5FAAAE82918A9962F0B93B855F97993EC975EEAA80D740ADBF4FF=
747359D041D5C33EA71D281E446B14773BCA97B43A23FB801676BD207A436C6481F1D2B9078=
717461A5B9D32E688F87748544523B524B0D57D5EA77A2775D2ECFA032CFBDBF52FB3786160=
279004E57AE6AF874E7303CE53299CCC041C7BC308D82A5698F3A8D0C38271AE35F8E9DBFBB=
694B5C803D89F7AE435DE236D525F54759B65E372FCD68EF20FA7111F9E4AFF73",
> +-      2
> +-    }
> +-};
> +-
> +-#define NUM_Ng (sizeof(Ng_tab) / sizeof(struct Ng))
> +-
> +-
> +-typedef struct layer_option_s {
> +-    const char *name;         /* name used in option strings */
> +-    unsigned enabled;         /* enabled?  determined at run-time */
> +-    unsigned bit;             /* unique bit in bitmask */
> +-    sasl_ssf_t ssf;           /* ssf of layer */
> +-    const char *evp_name;     /* name used for lookup in EVP table */
> +-} layer_option_t;
> +-
> +-static layer_option_t digest_options[] =3D {
> +-    { "SHA-1",                0, (1<<0), 1,   "sha1" },
> +-    { "RIPEMD-160",   0, (1<<1), 1,   "rmd160" },
> +-    { "MD5",          0, (1<<2), 1,   "md5" },
> +-    { NULL,           0,      0, 0,   NULL }
> +-};
> +-static layer_option_t *default_digest =3D &digest_options[0];
> +-static layer_option_t *server_mda =3D NULL;
> +-
> +-static layer_option_t cipher_options[] =3D {
> +-    { "DES",          0, (1<<0), 56,  "des-ofb" },
> +-    { "3DES",         0, (1<<1), 112, "des-ede-ofb" },
> +-    { "AES",          0, (1<<2), 128, "aes-128-ofb" },
> +-    { "Blowfish",     0, (1<<3), 128, "bf-ofb" },
> +-    { "CAST-128",     0, (1<<4), 128, "cast5-ofb" },
> +-    { "IDEA",         0, (1<<5), 128, "idea-ofb" },
> +-    { NULL,           0,      0, 0,   NULL}
> +-};
> +-/* XXX Hack until OpenSSL 0.9.7 */
> +-#if OPENSSL_VERSION_NUMBER < 0x00907000L
> +-static layer_option_t *default_cipher =3D &cipher_options[0];
> +-#else
> +-static layer_option_t *default_cipher =3D &cipher_options[2];
> +-#endif
> +-
> +-
> +-enum {
> +-    BIT_REPLAY_DETECTION=3D     (1<<0),
> +-    BIT_INTEGRITY=3D            (1<<1),
> +-    BIT_CONFIDENTIALITY=3D      (1<<2)
> +-};
> +-
> +-typedef struct srp_options_s {
> +-    unsigned mda;             /* bitmask of MDAs */
> +-    unsigned replay_detection;        /* replay detection on/off flag *=
/
> +-    unsigned integrity;               /* bitmask of integrity layers */
> +-    unsigned confidentiality; /* bitmask of confidentiality layers */
> +-    unsigned mandatory;               /* bitmask of mandatory layers */
> +-    unsigned long maxbufsize; /* max # bytes processed by security laye=
r
> */
> +-} srp_options_t;
> +-
> +-/* The main SRP context */
> +-typedef struct context {
> +-    int state;
> +-
> +-    BIGNUM *N;                        /* safe prime modulus */
> +-    BIGNUM *g;                        /* generator */
> +-
> +-    BIGNUM *v;                        /* password verifier */
> +-
> +-    BIGNUM *b;                        /* server private key */
> +-    BIGNUM *B;                        /* server public key */
> +-
> +-    BIGNUM *a;                        /* client private key */
> +-    BIGNUM *A;                        /* client public key */
> +-
> +-    unsigned char K[EVP_MAX_MD_SIZE]; /* shared context key */
> +-    unsigned int Klen;
> +-
> +-    unsigned char M1[EVP_MAX_MD_SIZE];        /* client evidence */
> +-    unsigned int M1len;
> +-
> +-    char *authid;             /* authentication id (server) */
> +-    char *userid;             /* authorization id (server) */
> +-    sasl_secret_t *password;  /* user secret (client) */
> +-    unsigned int free_password; /* set if we need to free password */
> +-
> +-    char *client_options;
> +-    char *server_options;
> +-
> +-    srp_options_t client_opts;        /* cache between client steps */
> +-    unsigned char cIV[SRP_MAXBLOCKSIZE];      /* cache between client
> steps */
> +-
> +-    char *salt;                       /* password salt */
> +-    int saltlen;
> +-
> +-    const EVP_MD *md;         /* underlying MDA */
> +-
> +-    /* copy of utils from the params structures */
> +-    const sasl_utils_t *utils;
> +-
> +-    /* per-step mem management */
> +-    char *out_buf;
> +-    unsigned out_buf_len;
> +-
> +-    /* Layer foo */
> +-    unsigned layer;           /* bitmask of enabled layers */
> +-    const EVP_MD *hmac_md;    /* HMAC for integrity */
> +-    HMAC_CTX *hmac_send_ctx;
> +-    HMAC_CTX *hmac_recv_ctx;
> +-
> +-    const EVP_CIPHER *cipher; /* cipher for confidentiality */
> +-    EVP_CIPHER_CTX *cipher_enc_ctx;
> +-    EVP_CIPHER_CTX *cipher_dec_ctx;
> +-
> +-    /* replay detection sequence numbers */
> +-    int seqnum_out;
> +-    int seqnum_in;
> +-
> +-    /* for encoding/decoding mem management */
> +-    char           *encode_buf, *decode_buf, *decode_pkt_buf;
> +-    unsigned       encode_buf_len, decode_buf_len, decode_pkt_buf_len;
> +-
> +-    /* layers buffering */
> +-    decode_context_t decode_context;
> +-
> +-} context_t;
> +-
> +-static int srp_encode(void *context,
> +-                    const struct iovec *invec,
> +-                    unsigned numiov,
> +-                    const char **output,
> +-                    unsigned *outputlen)
> +-{
> +-    context_t *text =3D (context_t *) context;
> +-    unsigned i;
> +-    char *input;
> +-    unsigned long inputlen, tmpnum;
> +-    int ret;
> +-
> +-    if (!context || !invec || !numiov || !output || !outputlen) {
> +-      PARAMERROR( text->utils );
> +-      return SASL_BADPARAM;
> +-    }
> +-
> +-    /* calculate total size of input */
> +-    for (i =3D 0, inputlen =3D 0; i < numiov; i++)
> +-      inputlen +=3D invec[i].iov_len;
> +-
> +-    /* allocate a buffer for the output */
> +-    ret =3D _plug_buf_alloc(text->utils, &text->encode_buf,
> +-                        &text->encode_buf_len,
> +-                        4 +                   /* for length */
> +-                        inputlen +            /* for content */
> +-                        SRP_MAXBLOCKSIZE +    /* for PKCS padding */
> +-                        EVP_MAX_MD_SIZE);     /* for HMAC */
> +-    if (ret !=3D SASL_OK) return ret;
> +-
> +-    *outputlen =3D 4; /* length */
> +-
> +-    /* operate on each iovec */
> +-    for (i =3D 0; i < numiov; i++) {
> +-      input =3D invec[i].iov_base;
> +-      inputlen =3D invec[i].iov_len;
> +-
> +-      if (text->layer & BIT_CONFIDENTIALITY) {
> +-          int enclen;
> +-
> +-          /* encrypt the data into the output buffer */
> +-          EVP_EncryptUpdate(text->cipher_enc_ctx,
> +-                            (unsigned char *) text->encode_buf +
> *outputlen,
> +-                              &enclen, (unsigned char *) input,
> inputlen);
> +-          *outputlen +=3D enclen;
> +-
> +-          /* switch the input to the encrypted data */
> +-          input =3D text->encode_buf + 4;
> +-          inputlen =3D *outputlen - 4;
> +-      }
> +-      else {
> +-          /* copy the raw input to the output */
> +-          memcpy(text->encode_buf + *outputlen, input, inputlen);
> +-          *outputlen +=3D inputlen;
> +-      }
> +-    }
> +-
> +-    if (text->layer & BIT_CONFIDENTIALITY) {
> +-      int enclen;
> +-
> +-      /* encrypt the last block of data into the output buffer */
> +-      EVP_EncryptFinal(text->cipher_enc_ctx,
> +-                       (unsigned char *) text->encode_buf + *outputlen,
> +-                         &enclen);
> +-      *outputlen +=3D enclen;
> +-    }
> +-
> +-    if (text->layer & BIT_INTEGRITY) {
> +-      unsigned hashlen;
> +-
> +-      /* hash the content */
> +-      HMAC_Update(text->hmac_send_ctx,
> +-                    (unsigned char *) text->encode_buf+4, *outputlen-4)=
;
> +-
> +-      if (text->layer & BIT_REPLAY_DETECTION) {
> +-          /* hash the sequence number */
> +-          tmpnum =3D htonl(text->seqnum_out);
> +-          HMAC_Update(text->hmac_send_ctx, (unsigned char *) &tmpnum, 4=
);
> +-
> +-          text->seqnum_out++;
> +-      }
> +-
> +-      /* append the HMAC into the output buffer */
> +-      HMAC_Final(text->hmac_send_ctx,
> +-                   (unsigned char *) text->encode_buf + *outputlen,
> +-                 &hashlen);
> +-      *outputlen +=3D hashlen;
> +-    }
> +-
> +-    /* prepend the length of the output */
> +-    tmpnum =3D *outputlen - 4;
> +-    tmpnum =3D htonl(tmpnum);
> +-    memcpy(text->encode_buf, &tmpnum, 4);
> +-
> +-    *output =3D text->encode_buf;
> +-
> +-    return SASL_OK;
> +-}
> +-
> +-/* decode a single SRP packet */
> +-static int srp_decode_packet(void *context,
> +-                           const char *input,
> +-                           unsigned inputlen,
> +-                           char **output,
> +-                           unsigned *outputlen)
> +-{
> +-    context_t *text =3D (context_t *) context;
> +-    int ret;
> +-
> +-    if (text->layer & BIT_INTEGRITY) {
> +-      const char *hash;
> +-      unsigned char myhash[EVP_MAX_MD_SIZE];
> +-      unsigned hashlen;
> +-      unsigned long tmpnum;
> +-
> +-      hashlen =3D EVP_MD_size(text->hmac_md);
> +-
> +-      if (inputlen < hashlen) {
> +-          text->utils->seterror(text->utils->conn, 0,
> +-                                "SRP input is smaller "
> +-                                "than hash length: %d vs %d\n",
> +-                                inputlen, hashlen);
> +-          return SASL_BADPROT;
> +-      }
> +-
> +-      inputlen -=3D hashlen;
> +-      hash =3D input + inputlen;
> +-
> +-      /* create our own hash from the input */
> +-      HMAC_Update(text->hmac_recv_ctx, (unsigned char *) input,
> inputlen);
> +-
> +-      if (text->layer & BIT_REPLAY_DETECTION) {
> +-          /* hash the sequence number */
> +-          tmpnum =3D htonl(text->seqnum_in);
> +-          HMAC_Update(text->hmac_recv_ctx, (unsigned char *) &tmpnum, 4=
);
> +-
> +-          text->seqnum_in++;
> +-      }
> +-
> +-      HMAC_Final(text->hmac_recv_ctx, myhash, &hashlen);
> +-
> +-      /* compare hashes */
> +-        if (memcmp(hash, myhash, hashlen)) {
> +-            SETERROR(text->utils, "Hash is incorrect\n");
> +-            return SASL_BADMAC;
> +-        }
> +-    }
> +-
> +-    ret =3D _plug_buf_alloc(text->utils, &(text->decode_pkt_buf),
> +-                        &(text->decode_pkt_buf_len),
> +-                        inputlen);
> +-    if (ret !=3D SASL_OK) return ret;
> +-
> +-    if (text->layer & BIT_CONFIDENTIALITY) {
> +-      int declen;
> +-
> +-      /* decrypt the data into the output buffer */
> +-      EVP_DecryptUpdate(text->cipher_dec_ctx,
> +-                        (unsigned char *) text->decode_pkt_buf, &declen=
,
> +-                        (unsigned char *) input, inputlen);
> +-      *outputlen =3D declen;
> +-
> +-      EVP_DecryptFinal(text->cipher_dec_ctx,
> +-                       (unsigned char *) text->decode_pkt_buf + declen,
> +-                         &declen);
> +-      *outputlen +=3D declen;
> +-    } else {
> +-      /* copy the raw input to the output */
> +-      memcpy(text->decode_pkt_buf, input, inputlen);
> +-      *outputlen =3D inputlen;
> +-    }
> +-
> +-    *output =3D text->decode_pkt_buf;
> +-
> +-    return SASL_OK;
> +-}
> +-
> +-/* decode and concatenate multiple SRP packets */
> +-static int srp_decode(void *context,
> +-                    const char *input, unsigned inputlen,
> +-                    const char **output, unsigned *outputlen)
> +-{
> +-    context_t *text =3D (context_t *) context;
> +-    int ret;
> +-
> +-    ret =3D _plug_decode(&text->decode_context, input, inputlen,
> +-                     &text->decode_buf, &text->decode_buf_len, outputle=
n,
> +-                     srp_decode_packet, text);
> +-
> +-    *output =3D text->decode_buf;
> +-
> +-    return ret;
> +-}
> +-
> +-/*
> +- * Convert a big integer to it's byte representation
> +- */
> +-static int BigIntToBytes(BIGNUM *num, unsigned char *out, int maxoutlen=
,
> +-                         unsigned int *outlen)
> +-{
> +-    int len;
> +-
> +-    len =3D BN_num_bytes(num);
> +-
> +-    if (len > maxoutlen) return SASL_FAIL;
> +-
> +-    *outlen =3D BN_bn2bin(num, out);
> +-
> +-    return SASL_OK;
> +-}
> +-
> +-/*
> +- * Compare a big integer against a word.
> +- */
> +-static int BigIntCmpWord(BIGNUM *a, BN_ULONG w)
> +-{
> +-    BIGNUM *b =3D BN_new();
> +-    int r;
> +-
> +-    BN_set_word(b, w);
> +-    r =3D BN_cmp(a, b);
> +-    BN_free(b);
> +-    return r;
> +-}
> +-
> +-/*
> +- * Generate a random big integer.
> +- */
> +-static void GetRandBigInt(BIGNUM **out)
> +-{
> +-    *out =3D BN_new();
> +-
> +-    /* xxx likely should use sasl random funcs */
> +-    BN_rand(*out, SRP_MAXBLOCKSIZE*8, 0, 0);
> +-}
> +-
> +-#define MAX_BUFFER_LEN 2147483643 <(214)%20748-3643>
> +-#define MAX_MPI_LEN 65535
> +-#define MAX_UTF8_LEN 65535
> +-#define MAX_OS_LEN 255
> +-
> +-/*
> +- * Make an SRP buffer from the data specified by the fmt string.
> +- */
> +-static int MakeBuffer(const sasl_utils_t *utils, char **buf, unsigned
> *buflen,
> +-                    unsigned *outlen, const char *fmt, ...)
> +-{
> +-    va_list ap;
> +-    char *p, *out =3D NULL;
> +-    int r, alloclen, len;
> +-    BIGNUM *mpi;
> +-    char *os, *str, c;
> +-    uint32 u;
> +-    short ns;
> +-    long totlen;
> +-
> +-    /* first pass to calculate size of buffer */
> +-    va_start(ap, fmt);
> +-    for (p =3D (char *) fmt, alloclen =3D 0; *p; p++) {
> +-      if (*p !=3D '%') {
> +-          alloclen++;
> +-          continue;
> +-      }
> +-
> +-      switch (*++p) {
> +-      case 'm':
> +-          /* MPI */
> +-          mpi =3D va_arg(ap, BIGNUM *);
> +-          len =3D BN_num_bytes(mpi);
> +-          if (len > MAX_MPI_LEN) {
> +-              utils->log(NULL, SASL_LOG_ERR,
> +-                         "String too long to create mpi string\n");
> +-              r =3D SASL_FAIL;
> +-              goto done;
> +-          }
> +-          alloclen +=3D len + 2;
> +-          break;
> +-
> +-      case 'o':
> +-          /* octet sequence (len followed by data) */
> +-          len =3D va_arg(ap, int);
> +-          if (len > MAX_OS_LEN) {
> +-              utils->log(NULL, SASL_LOG_ERR,
> +-                         "String too long to create os string\n");
> +-              r =3D SASL_FAIL;
> +-              goto done;
> +-          }
> +-          alloclen +=3D len + 1;
> +-          os =3D va_arg(ap, char *);
> +-          break;
> +-
> +-      case 's':
> +-          /* string */
> +-          str =3D va_arg(ap, char *);
> +-          len =3D strlen(str);
> +-          if (len > MAX_UTF8_LEN) {
> +-              utils->log(NULL, SASL_LOG_ERR,
> +-                         "String too long to create utf8 string\n");
> +-              r =3D SASL_FAIL;
> +-              goto done;
> +-          }
> +-          alloclen +=3D len + 2;
> +-          break;
> +-
> +-      case 'u':
> +-          /* unsigned int */
> +-          u =3D va_arg(ap, uint32);
> +-          alloclen +=3D sizeof(uint32);
> +-          break;
> +-
> +-      case 'c':
> +-          /* char */
> +-          c =3D va_arg(ap, int) & 0xFF;
> +-          alloclen +=3D 1;
> +-          break;
> +-
> +-      default:
> +-          alloclen +=3D 1;
> +-          break;
> +-      }
> +-    }
> +-    va_end(ap);
> +-
> +-    if (alloclen > MAX_BUFFER_LEN) {
> +-      utils->log(NULL, SASL_LOG_ERR,
> +-                 "String too long to create SRP buffer string\n");
> +-      return SASL_FAIL;
> +-    }
> +-
> +-    alloclen +=3D 4;
> +-    r =3D _plug_buf_alloc(utils, buf, buflen, alloclen);
> +-    if (r !=3D SASL_OK) return r;
> +-
> +-    out =3D *buf + 4; /* skip size for now */
> +-
> +-    /* second pass to fill buffer */
> +-    va_start(ap, fmt);
> +-    for (p =3D (char *) fmt; *p; p++) {
> +-      if (*p !=3D '%') {
> +-          *out =3D *p;
> +-          out++;
> +-          continue;
> +-      }
> +-
> +-      switch (*++p) {
> +-      case 'm':
> +-          /* MPI */
> +-          mpi =3D va_arg(ap, BIGNUM *);
> +-          r =3D BigIntToBytes(mpi, (unsigned char *) out+2,
> +-                              BN_num_bytes(mpi), (unsigned *) &len);
> +-          if (r) goto done;
> +-          ns =3D htons(len);
> +-          memcpy(out, &ns, 2);        /* add 2 byte len (network order)
> */
> +-          out +=3D len + 2;
> +-          break;
> +-
> +-      case 'o':
> +-          /* octet sequence (len followed by data) */
> +-          len =3D va_arg(ap, int);
> +-          os =3D va_arg(ap, char *);
> +-          *out =3D len & 0xFF;          /* add 1 byte len */
> +-          memcpy(out+1, os, len);     /* add data */
> +-          out +=3D len+1;
> +-          break;
> +-
> +-      case 's':
> +-          /* string */
> +-          str =3D va_arg(ap, char *);
> +-          /* xxx do actual utf8 conversion */
> +-          len =3D strlen(str);
> +-          ns =3D htons(len);
> +-          memcpy(out, &ns, 2);        /* add 2 byte len (network order)
> */
> +-          memcpy(out+2, str, len);    /* add string */
> +-          out +=3D len + 2;
> +-          break;
> +-
> +-      case 'u':
> +-          /* unsigned int */
> +-          u =3D va_arg(ap, uint32);
> +-          u =3D htonl(u);
> +-          memcpy(out, &u, sizeof(uint32));
> +-          out +=3D sizeof(uint32);
> +-          break;
> +-
> +-      case 'c':
> +-          /* char */
> +-          c =3D va_arg(ap, int) & 0xFF;
> +-          *out =3D c;
> +-          out++;
> +-          break;
> +-
> +-      default:
> +-          *out =3D *p;
> +-          out++;
> +-          break;
> +-      }
> +-    }
> +-  done:
> +-    va_end(ap);
> +-
> +-    *outlen =3D out - *buf;
> +-
> +-    /* add 4 byte len (network order) */
> +-    totlen =3D htonl(*outlen - 4);
> +-    memcpy(*buf, &totlen, 4);
> +-
> +-    return r;
> +-}
> +-
> +-/*
> +- * Extract an SRP buffer into the data specified by the fmt string.
> +- *
> +- * A '-' flag means don't allocate memory for the data ('o' only).
> +- */
> +-static int UnBuffer(const sasl_utils_t *utils, const char *buf,
> +-                  unsigned buflen, const char *fmt, ...)
> +-{
> +-    va_list ap;
> +-    char *p;
> +-    int r =3D SASL_OK, noalloc;
> +-    BIGNUM **mpi;
> +-    char **os, **str;
> +-    uint32 *u;
> +-    unsigned short ns;
> +-    unsigned len;
> +-
> +-    if (!buf || buflen < 4) {
> +-      utils->seterror(utils->conn, 0,
> +-                      "Buffer is not big enough to be SRP buffer: %d\n"=
,
> +-                      buflen);
> +-      return SASL_BADPROT;
> +-    }
> +-
> +-    /* get the length */
> +-    memcpy(&len, buf, 4);
> +-    len =3D ntohl(len);
> +-    buf +=3D 4;
> +-    buflen -=3D 4;
> +-
> +-    /* make sure it's right */
> +-    if (len !=3D buflen) {
> +-      SETERROR(utils, "SRP Buffer isn't of the right length\n");
> +-      return SASL_BADPROT;
> +-    }
> +-
> +-    va_start(ap, fmt);
> +-    for (p =3D (char *) fmt; *p; p++) {
> +-      if (*p !=3D '%') {
> +-          if (*buf !=3D *p) {
> +-              r =3D SASL_BADPROT;
> +-              goto done;
> +-          }
> +-          buf++;
> +-          buflen--;
> +-          continue;
> +-      }
> +-
> +-      /* check for noalloc flag */
> +-      if ((noalloc =3D (*++p =3D=3D '-'))) ++p;
> +-
> +-      switch (*p) {
> +-      case 'm':
> +-          /* MPI */
> +-          if (buflen < 2) {
> +-              SETERROR(utils, "Buffer is not big enough to be SRP
> MPI\n");
> +-              r =3D SASL_BADPROT;
> +-              goto done;
> +-          }
> +-
> +-          /* get the length */
> +-          memcpy(&ns, buf, 2);
> +-          len =3D ntohs(ns);
> +-          buf +=3D 2;
> +-          buflen -=3D 2;
> +-
> +-          /* make sure it's right */
> +-          if (len > buflen) {
> +-              SETERROR(utils, "Not enough data for this SRP MPI\n");
> +-              r =3D SASL_BADPROT;
> +-              goto done;
> +-          }
> +-
> +-          mpi =3D va_arg(ap, BIGNUM **);
> +-            if (mpi) {
> +-                if (!*mpi) *mpi =3D BN_new();
> +-                else BN_clear(*mpi);
> +-                BN_bin2bn((unsigned char *) buf, len, *mpi);
> +-            }
> +-          break;
> +-
> +-      case 'o':
> +-          /* octet sequence (len followed by data) */
> +-          if (buflen < 1) {
> +-              SETERROR(utils, "Buffer is not big enough to be SRP os\n"=
);
> +-              r =3D SASL_BADPROT;
> +-              goto done;
> +-          }
> +-
> +-          /* get the length */
> +-          len =3D (unsigned char) *buf;
> +-          buf++;
> +-          buflen--;
> +-
> +-          /* make sure it's right */
> +-          if (len > buflen) {
> +-              SETERROR(utils, "Not enough data for this SRP os\n");
> +-              r =3D SASL_BADPROT;
> +-              goto done;
> +-          }
> +-
> +-          *(va_arg(ap, int *)) =3D len;
> +-          os =3D va_arg(ap, char **);
> +-
> +-          if (noalloc)
> +-              *os =3D (char *) buf;
> +-          else {
> +-              *os =3D (char *) utils->malloc(len);
> +-              if (!*os) {
> +-                  r =3D SASL_NOMEM;
> +-                  goto done;
> +-              }
> +-
> +-              memcpy(*os, buf, len);
> +-          }
> +-          break;
> +-
> +-      case 's':
> +-          /* string */
> +-          if (buflen < 2) {
> +-              SETERROR(utils, "Buffer is not big enough to be SRP
> UTF8\n");
> +-              r =3D SASL_BADPROT;
> +-              goto done;
> +-          }
> +-
> +-          /* get the length */
> +-          memcpy(&ns, buf, 2);
> +-          len =3D ntohs(ns);
> +-          buf +=3D 2;
> +-          buflen -=3D 2;
> +-
> +-          /* make sure it's right */
> +-          if (len > buflen) {
> +-              SETERROR(utils, "Not enough data for this SRP UTF8\n");
> +-              r =3D SASL_BADPROT;
> +-              goto done;
> +-          }
> +-
> +-          str =3D va_arg(ap, char **);
> +-          *str =3D (char *) utils->malloc(len+1); /* +1 for NUL */
> +-          if (!*str) {
> +-              r =3D SASL_NOMEM;
> +-              goto done;
> +-          }
> +-
> +-          memcpy(*str, buf, len);
> +-          (*str)[len] =3D '\0';
> +-          break;
> +-
> +-      case 'u':
> +-          /* unsigned int */
> +-          if (buflen < sizeof(uint32)) {
> +-              SETERROR(utils, "Buffer is not big enough to be SRP
> uint\n");
> +-              r =3D SASL_BADPROT;
> +-              goto done;
> +-          }
> +-
> +-          len =3D sizeof(uint32);
> +-          u =3D va_arg(ap, uint32*);
> +-          memcpy(u, buf, len);
> +-          *u =3D ntohs(*u);
> +-          break;
> +-
> +-      case 'c':
> +-          /* char */
> +-          if (buflen < 1) {
> +-              SETERROR(utils, "Buffer is not big enough to be SRP
> char\n");
> +-              r =3D SASL_BADPROT;
> +-              goto done;
> +-          }
> +-
> +-          len =3D 1;
> +-          *(va_arg(ap, char *)) =3D *buf;
> +-          break;
> +-
> +-      default:
> +-          len =3D 1;
> +-          if (*buf !=3D *p) {
> +-              r =3D SASL_BADPROT;
> +-              goto done;
> +-          }
> +-          break;
> +-      }
> +-
> +-      buf +=3D len;
> +-      buflen -=3D len;
> +-    }
> +-
> +-  done:
> +-    va_end(ap);
> +-
> +-    if (buflen !=3D 0) {
> +-      SETERROR(utils, "Extra data in SRP buffer\n");
> +-      r =3D SASL_BADPROT;
> +-    }
> +-
> +-    return r;
> +-}
> +-
> +-/*
> +- * Apply the hash function to the data specifed by the fmt string.
> +- */
> +-static int MakeHash(const EVP_MD *md,
> +-                    unsigned char hash[], unsigned int *hashlen,
> +-                  const char *fmt, ...)
> +-{
> +-    va_list ap;
> +-    char *p, buf[4096], *in;
> +-    unsigned int inlen;
> +-    EVP_MD_CTX *mdctx =3D EVP_MD_CTX_new();
> +-    int r =3D 0, hflag;
> +-
> +-    EVP_DigestInit(mdctx, md);
> +-
> +-    va_start(ap, fmt);
> +-    for (p =3D (char *) fmt; *p; p++) {
> +-      if (*p !=3D '%') {
> +-          in =3D p;
> +-          inlen =3D 1;
> +-          hflag =3D 0;
> +-      }
> +-      else {
> +-          if ((hflag =3D (*++p =3D=3D 'h'))) ++p;
> +-
> +-          switch (*p) {
> +-          case 'm': {
> +-              /* MPI */
> +-              BIGNUM *mval =3D va_arg(ap, BIGNUM *);
> +-
> +-              in =3D buf;
> +-              r =3D BigIntToBytes(mval, (unsigned char *) buf,
> sizeof(buf)-1, &inlen);
> +-              if (r) goto done;
> +-              break;
> +-          }
> +-
> +-          case 'o': {
> +-              /* octet sequence (len followed by data) */
> +-              inlen =3D va_arg(ap, int);
> +-              in =3D va_arg(ap, char *);
> +-              break;
> +-          }
> +-
> +-          case 's':
> +-              /* string */
> +-              in =3D va_arg(ap, char *);
> +-              inlen =3D strlen(in);
> +-              break;
> +-
> +-          case 'u': {
> +-              /* unsigned int */
> +-              uint32 uval =3D va_arg(ap, uint32);
> +-
> +-              in =3D buf;
> +-              inlen =3D sizeof(uint32);
> +-              *((uint32 *) buf) =3D htonl(uval);
> +-              break;
> +-          }
> +-
> +-          default:
> +-              in =3D p;
> +-              inlen =3D 1;
> +-              break;
> +-          }
> +-      }
> +-
> +-      if (hflag) {
> +-          /* hash data separately before adding to current hash */
> +-          EVP_MD_CTX *tmpctx =3D EVP_MD_CTX_new();
> +-
> +-          EVP_DigestInit(tmpctx, md);
> +-          EVP_DigestUpdate(tmpctx, in, inlen);
> +-          EVP_DigestFinal(tmpctx, (unsigned char *) buf, &inlen);
> +-            EVP_MD_CTX_free(tmpctx);
> +-          in =3D buf;
> +-      }
> +-
> +-      EVP_DigestUpdate(mdctx, in, inlen);
> +-    }
> +-  done:
> +-    va_end(ap);
> +-
> +-    EVP_DigestFinal(mdctx, hash, hashlen);
> +-    EVP_MD_CTX_free(mdctx);
> +-
> +-    return r;
> +-}
> +-
> +-static int CalculateX(context_t *text, const char *salt, int saltlen,
> +-                    const char *user, const unsigned char *pass, int
> passlen,
> +-                    BIGNUM **x)
> +-{
> +-    unsigned char hash[EVP_MAX_MD_SIZE];
> +-    unsigned int hashlen;
> +-
> +-    /* x =3D H(salt | H(user | ':' | pass)) */
> +-    MakeHash(text->md, hash, &hashlen, "%s:%o", user, passlen, pass);
> +-    MakeHash(text->md, hash, &hashlen, "%o%o", saltlen, salt, hashlen,
> hash);
> +-
> +-    *x =3D BN_new();
> +-    BN_bin2bn(hash, hashlen, *x);
> +-
> +-    return SASL_OK;
> +-}
> +-
> +-static int CalculateM1(context_t *text, BIGNUM *N, BIGNUM *g,
> +-                     char *U, char *salt, int saltlen,
> +-                     BIGNUM *A, BIGNUM *B,
> +-                       unsigned char *K, unsigned int Klen,
> +-                     char *I, char *L,
> +-                       unsigned char *M1, unsigned int *M1len)
> +-{
> +-    int r;
> +-    unsigned int i, len;
> +-    unsigned char Nhash[EVP_MAX_MD_SIZE];
> +-    unsigned char ghash[EVP_MAX_MD_SIZE];
> +-    unsigned char Ng[EVP_MAX_MD_SIZE];
> +-
> +-    /* bytes(H( bytes(N) )) ^ bytes( H( bytes(g) ))
> +-       ^ is the bitwise XOR operator. */
> +-    r =3D MakeHash(text->md, Nhash, &len, "%m", N);
> +-    if (r) return r;
> +-    r =3D MakeHash(text->md, ghash, &len, "%m", g);
> +-    if (r) return r;
> +-
> +-    for (i =3D 0; i < len; i++) {
> +-      Ng[i] =3D (Nhash[i] ^ ghash[i]);
> +-    }
> +-
> +-    r =3D MakeHash(text->md, M1, M1len, "%o%hs%o%m%m%o%hs%hs",
> +-               len, Ng, U, saltlen, salt, A, B, Klen, K, I, L);
> +-
> +-    return r;
> +-}
> +-
> +-static int CalculateM2(context_t *text, BIGNUM *A,
> +-                     unsigned char *M1, unsigned int M1len,
> +-                       unsigned char *K, unsigned int Klen,
> +-                     char *I, char *o, char *sid, uint32 ttl,
> +-                     unsigned char *M2, unsigned int *M2len)
> +-{
> +-    int r;
> +-
> +-    r =3D MakeHash(text->md, M2, M2len, "%m%o%o%hs%hs%s%u",
> +-               A, M1len, M1, Klen, K, I, o, sid, ttl);
> +-
> +-    return r;
> +-}
> +-
> +-/* Parse an option out of an option string
> +- * Place found option in 'option'
> +- * 'nextptr' points to rest of string or NULL if at end
> +- */
> +-static int ParseOption(const sasl_utils_t *utils,
> +-                     char *in, char **option, char **nextptr)
> +-{
> +-    char *comma;
> +-    int len;
> +-    int i;
> +-
> +-    if (strlen(in) =3D=3D 0) {
> +-      *option =3D NULL;
> +-      return SASL_OK;
> +-    }
> +-
> +-    comma =3D strchr(in,',');
> +-    if (comma =3D=3D NULL) comma =3D in + strlen(in);
> +-
> +-    len =3D comma - in;
> +-
> +-    *option =3D utils->malloc(len + 1);
> +-    if (!*option) return SASL_NOMEM;
> +-
> +-    /* lowercase string */
> +-    for (i =3D 0; i < len; i++) {
> +-      (*option)[i] =3D tolower((int)in[i]);
> +-    }
> +-    (*option)[len] =3D '\0';
> +-
> +-    if (*comma) {
> +-      *nextptr =3D comma+1;
> +-    } else {
> +-      *nextptr =3D NULL;
> +-    }
> +-
> +-    return SASL_OK;
> +-}
> +-
> +-static int FindBit(char *name, layer_option_t *opts)
> +-{
> +-    while (opts->name) {
> +-      if (!strcasecmp(name, opts->name)) {
> +-          return opts->bit;
> +-      }
> +-
> +-      opts++;
> +-    }
> +-
> +-    return 0;
> +-}
> +-
> +-static layer_option_t *FindOptionFromBit(unsigned bit, layer_option_t
> *opts)
> +-{
> +-    while (opts->name) {
> +-      if (opts->bit =3D=3D bit) {
> +-          return opts;
> +-      }
> +-
> +-      opts++;
> +-    }
> +-
> +-    return NULL;
> +-}
> +-
> +-static int ParseOptionString(const sasl_utils_t *utils,
> +-                           char *str, srp_options_t *opts, int isserver=
)
> +-{
> +-    if (!strncasecmp(str, OPTION_MDA, strlen(OPTION_MDA))) {
> +-
> +-      int bit =3D FindBit(str+strlen(OPTION_MDA), digest_options);
> +-
> +-      if (isserver && (!bit || opts->mda)) {
> +-          opts->mda =3D -1;
> +-          if (!bit)
> +-              utils->seterror(utils->conn, 0,
> +-                              "SRP MDA %s not supported\n",
> +-                              str+strlen(OPTION_MDA));
> +-          else
> +-              SETERROR(utils, "Multiple SRP MDAs given\n");
> +-          return SASL_BADPROT;
> +-      }
> +-
> +-      opts->mda |=3D bit;
> +-
> +-    } else if (!strcasecmp(str, OPTION_REPLAY_DETECTION)) {
> +-      if (opts->replay_detection) {
> +-          SETERROR(utils, "SRP Replay Detection option appears twice\n"=
);
> +-          return SASL_BADPROT;
> +-      }
> +-      opts->replay_detection =3D 1;
> +-
> +-    } else if (!strncasecmp(str, OPTION_INTEGRITY,
> strlen(OPTION_INTEGRITY)) &&
> +-             !strncasecmp(str+strlen(OPTION_INTEGRITY), "HMAC-", 5)) {
> +-
> +-      int bit =3D FindBit(str+strlen(OPTION_INTEGRITY)+5, digest_option=
s);
> +-
> +-      if (isserver && (!bit || opts->integrity)) {
> +-          opts->integrity =3D -1;
> +-          if (!bit)
> +-              utils->seterror(utils->conn, 0,
> +-                              "SRP Integrity option %s not supported\n"=
,
> +-                              str+strlen(OPTION_INTEGRITY));
> +-          else
> +-              SETERROR(utils, "Multiple SRP Integrity options given\n")=
;
> +-          return SASL_BADPROT;
> +-      }
> +-
> +-      opts->integrity |=3D bit;
> +-
> +-    } else if (!strncasecmp(str, OPTION_CONFIDENTIALITY,
> +-                          strlen(OPTION_CONFIDENTIALITY))) {
> +-
> +-      int bit =3D FindBit(str+strlen(OPTION_CONFIDENTIALITY),
> +-                        cipher_options);
> +-
> +-      if (isserver && (!bit || opts->confidentiality)) {
> +-          opts->confidentiality =3D -1;
> +-          if (!bit)
> +-              utils->seterror(utils->conn, 0,
> +-                              "SRP Confidentiality option %s not
> supported\n",
> +-                              str+strlen(OPTION_CONFIDENTIALITY));
> +-          else
> +-              SETERROR(utils,
> +-                       "Multiple SRP Confidentiality options given\n");
> +-          return SASL_FAIL;
> +-      }
> +-
> +-      opts->confidentiality |=3D bit;
> +-
> +-    } else if (!isserver && !strncasecmp(str, OPTION_MANDATORY,
> +-                                       strlen(OPTION_MANDATORY))) {
> +-
> +-      char *layer =3D str+strlen(OPTION_MANDATORY);
> +-
> +-      if (!strcasecmp(layer, OPTION_REPLAY_DETECTION))
> +-          opts->mandatory |=3D BIT_REPLAY_DETECTION;
> +-      else if (!strncasecmp(layer, OPTION_INTEGRITY,
> +-                            strlen(OPTION_INTEGRITY)-1))
> +-          opts->mandatory |=3D BIT_INTEGRITY;
> +-      else if (!strncasecmp(layer, OPTION_CONFIDENTIALITY,
> +-                            strlen(OPTION_CONFIDENTIALITY)-1))
> +-          opts->mandatory |=3D BIT_CONFIDENTIALITY;
> +-      else {
> +-          utils->seterror(utils->conn, 0,
> +-                          "Mandatory SRP option %s not supported\n",
> layer);
> +-          return SASL_BADPROT;
> +-      }
> +-
> +-    } else if (!strncasecmp(str, OPTION_MAXBUFFERSIZE,
> +-                          strlen(OPTION_MAXBUFFERSIZE))) {
> +-
> +-      opts->maxbufsize =3D strtoul(str+strlen(OPTION_MAXBUFFERSIZE), NU=
LL,
> 10);
> +-
> +-      if (opts->maxbufsize > SRP_MAXBUFFERSIZE) {
> +-          utils->seterror(utils->conn, 0,
> +-                          "SRP Maxbuffersize %lu too big (> %lu)\n",
> +-                          opts->maxbufsize, SRP_MAXBUFFERSIZE);
> +-          return SASL_BADPROT;
> +-      }
> +-
> +-    } else {
> +-      /* Ignore unknown options */
> +-    }
> +-
> +-    return SASL_OK;
> +-}
> +-
> +-static int ParseOptions(const sasl_utils_t *utils,
> +-                      char *in, srp_options_t *out, int isserver)
> +-{
> +-    int r;
> +-
> +-    memset(out, 0, sizeof(srp_options_t));
> +-    out->maxbufsize =3D SRP_MAXBUFFERSIZE;
> +-
> +-    while (in) {
> +-      char *opt;
> +-
> +-      r =3D ParseOption(utils, in, &opt, &in);
> +-      if (r) return r;
> +-
> +-      if (opt =3D=3D NULL) return SASL_OK;
> +-
> +-      utils->log(NULL, SASL_LOG_DEBUG, "Got option: [%s]\n",opt);
> +-
> +-      r =3D ParseOptionString(utils, opt, out, isserver);
> +-      utils->free(opt);
> +-
> +-      if (r) return r;
> +-    }
> +-
> +-    return SASL_OK;
> +-}
> +-
> +-static layer_option_t *FindBest(int available, sasl_ssf_t min_ssf,
> +-                              sasl_ssf_t max_ssf, layer_option_t *opts)
> +-{
> +-    layer_option_t *best =3D NULL;
> +-
> +-    if (!available) return NULL;
> +-
> +-    while (opts->name) {
> +-      if (opts->enabled && (available & opts->bit) &&
> +-          (opts->ssf >=3D min_ssf) && (opts->ssf <=3D max_ssf) &&
> +-          (!best || (opts->ssf > best->ssf))) {
> +-          best =3D opts;
> +-      }
> +-
> +-      opts++;
> +-    }
> +-
> +-    return best;
> +-}
> +-
> +-static int OptionsToString(const sasl_utils_t *utils,
> +-                         srp_options_t *opts, char **out)
> +-{
> +-    char *ret =3D NULL;
> +-    int alloced =3D 0;
> +-    int first =3D 1;
> +-    layer_option_t *optlist;
> +-
> +-    ret =3D utils->malloc(1);
> +-    if (!ret) return SASL_NOMEM;
> +-    alloced =3D 1;
> +-    ret[0] =3D '\0';
> +-
> +-    optlist =3D digest_options;
> +-    while(optlist->name) {
> +-      if (opts->mda & optlist->bit) {
> +-          alloced +=3D strlen(OPTION_MDA)+strlen(optlist->name)+1;
> +-          ret =3D utils->realloc(ret, alloced);
> +-          if (!ret) return SASL_NOMEM;
> +-
> +-          if (!first) strcat(ret, ",");
> +-          strcat(ret, OPTION_MDA);
> +-          strcat(ret, optlist->name);
> +-          first =3D 0;
> +-      }
> +-
> +-      optlist++;
> +-    }
> +-
> +-    if (opts->replay_detection) {
> +-      alloced +=3D strlen(OPTION_REPLAY_DETECTION)+1;
> +-      ret =3D utils->realloc(ret, alloced);
> +-      if (!ret) return SASL_NOMEM;
> +-
> +-      if (!first) strcat(ret, ",");
> +-      strcat(ret, OPTION_REPLAY_DETECTION);
> +-      first =3D 0;
> +-    }
> +-
> +-    optlist =3D digest_options;
> +-    while(optlist->name) {
> +-      if (opts->integrity & optlist->bit) {
> +-          alloced +=3D strlen(OPTION_INTEGRITY)+5+strlen(optlist->name)=
+1;
> +-          ret =3D utils->realloc(ret, alloced);
> +-          if (!ret) return SASL_NOMEM;
> +-
> +-          if (!first) strcat(ret, ",");
> +-          strcat(ret, OPTION_INTEGRITY);
> +-          strcat(ret, "HMAC-");
> +-          strcat(ret, optlist->name);
> +-          first =3D 0;
> +-      }
> +-
> +-      optlist++;
> +-    }
> +-
> +-    optlist =3D cipher_options;
> +-    while(optlist->name) {
> +-      if (opts->confidentiality & optlist->bit) {
> +-          alloced +=3D
> strlen(OPTION_CONFIDENTIALITY)+strlen(optlist->name)+1;
> +-          ret =3D utils->realloc(ret, alloced);
> +-          if (!ret) return SASL_NOMEM;
> +-
> +-          if (!first) strcat(ret, ",");
> +-          strcat(ret, OPTION_CONFIDENTIALITY);
> +-          strcat(ret, optlist->name);
> +-          first =3D 0;
> +-      }
> +-
> +-      optlist++;
> +-    }
> +-
> +-    if ((opts->integrity || opts->confidentiality) &&
> +-      opts->maxbufsize < SRP_MAXBUFFERSIZE) {
> +-      alloced +=3D strlen(OPTION_MAXBUFFERSIZE)+10+1;
> +-      ret =3D utils->realloc(ret, alloced);
> +-      if (!ret) return SASL_NOMEM;
> +-
> +-      if (!first) strcat(ret, ",");
> +-      strcat(ret, OPTION_MAXBUFFERSIZE);
> +-      sprintf(ret+strlen(ret), "%lu", opts->maxbufsize);
> +-      first =3D 0;
> +-    }
> +-
> +-    if (opts->mandatory & BIT_REPLAY_DETECTION) {
> +-      alloced +=3D
> strlen(OPTION_MANDATORY)+strlen(OPTION_REPLAY_DETECTION)+1;
> +-      ret =3D utils->realloc(ret, alloced);
> +-      if (!ret) return SASL_NOMEM;
> +-
> +-      if (!first) strcat(ret, ",");
> +-      strcat(ret, OPTION_MANDATORY);
> +-      strcat(ret, OPTION_REPLAY_DETECTION);
> +-      first =3D 0;
> +-    }
> +-
> +-    if (opts->mandatory & BIT_INTEGRITY) {
> +-      alloced +=3D strlen(OPTION_MANDATORY)+strlen(OPTION_INTEGRITY)-1+=
1;
> +-      ret =3D utils->realloc(ret, alloced);
> +-      if (!ret) return SASL_NOMEM;
> +-
> +-      if (!first) strcat(ret, ",");
> +-      strcat(ret, OPTION_MANDATORY);
> +-      strncat(ret, OPTION_INTEGRITY, strlen(OPTION_INTEGRITY)-1);
> +-      /* terminate string */
> +-      ret[alloced-1] =3D '\0';
> +-      first =3D 0;
> +-    }
> +-
> +-    if (opts->mandatory & BIT_CONFIDENTIALITY) {
> +-      alloced +=3D
> strlen(OPTION_MANDATORY)+strlen(OPTION_CONFIDENTIALITY)-1+1;
> +-      ret =3D utils->realloc(ret, alloced);
> +-      if (!ret) return SASL_NOMEM;
> +-
> +-      if (!first) strcat(ret, ",");
> +-      strcat(ret, OPTION_MANDATORY);
> +-      strncat(ret, OPTION_CONFIDENTIALITY,
> strlen(OPTION_CONFIDENTIALITY)-1);
> +-      /* terminate string */
> +-      ret[alloced-1] =3D '\0';
> +-      first =3D 0;
> +-    }
> +-
> +-    *out =3D ret;
> +-    return SASL_OK;
> +-}
> +-
> +-
> +-/*
> +- * Set the selected MDA.
> +- */
> +-static int SetMDA(srp_options_t *opts, context_t *text)
> +-{
> +-    layer_option_t *opt;
> +-
> +-    opt =3D FindOptionFromBit(opts->mda, digest_options);
> +-    if (!opt) {
> +-      text->utils->log(NULL, SASL_LOG_ERR,
> +-                       "Unable to find SRP MDA option now\n");
> +-      return SASL_FAIL;
> +-    }
> +-
> +-    text->md =3D EVP_get_digestbyname(opt->evp_name);
> +-
> +-    return SASL_OK;
> +-}
> +-
> +-/*
> +- * Setup the selected security layer.
> +- */
> +-static int LayerInit(srp_options_t *opts, context_t *text,
> +-                   sasl_out_params_t *oparams,
> +-                     unsigned char *enc_IV, unsigned char *dec_IV,
> +-                   unsigned maxbufsize)
> +-{
> +-    layer_option_t *opt;
> +-
> +-    if ((opts->integrity =3D=3D 0) && (opts->confidentiality =3D=3D 0))=
 {
> +-      oparams->encode =3D NULL;
> +-      oparams->decode =3D NULL;
> +-      oparams->mech_ssf =3D 0;
> +-      text->utils->log(NULL, SASL_LOG_DEBUG, "Using no protection\n");
> +-      return SASL_OK;
> +-    }
> +-
> +-    oparams->encode =3D &srp_encode;
> +-    oparams->decode =3D &srp_decode;
> +-    oparams->maxoutbuf =3D opts->maxbufsize - 4; /* account for 4-byte
> length */
> +-
> +-    _plug_decode_init(&text->decode_context, text->utils, maxbufsize);
> +-
> +-    if (opts->replay_detection) {
> +-      text->utils->log(NULL, SASL_LOG_DEBUG, "Using replay detection\n"=
);
> +-
> +-      text->layer |=3D BIT_REPLAY_DETECTION;
> +-
> +-      /* If no integrity layer specified, use default */
> +-      if (!opts->integrity)
> +-          opts->integrity =3D default_digest->bit;
> +-    }
> +-
> +-    if (opts->integrity) {
> +-      text->utils->log(NULL, SASL_LOG_DEBUG, "Using integrity
> protection\n");
> +-
> +-      text->layer |=3D BIT_INTEGRITY;
> +-
> +-      opt =3D FindOptionFromBit(opts->integrity, digest_options);
> +-      if (!opt) {
> +-          text->utils->log(NULL, SASL_LOG_ERR,
> +-                           "Unable to find SRP integrity layer
> option\n");
> +-          return SASL_FAIL;
> +-      }
> +-
> +-      oparams->mech_ssf =3D opt->ssf;
> +-
> +-      /* Initialize the HMACs */
> +-      text->hmac_md =3D EVP_get_digestbyname(opt->evp_name);
> +-        text->hmac_send_ctx =3D HMAC_CTX_new();
> +-      HMAC_Init_ex(text->hmac_send_ctx, text->K, text->Klen,
> text->hmac_md, NULL);
> +-        text->hmac_recv_ctx =3D HMAC_CTX_new();
> +-      HMAC_Init_ex(text->hmac_recv_ctx, text->K, text->Klen,
> text->hmac_md, NULL);
> +-
> +-      /* account for HMAC */
> +-      oparams->maxoutbuf -=3D EVP_MD_size(text->hmac_md);
> +-    }
> +-
> +-    if (opts->confidentiality) {
> +-      text->utils->log(NULL, SASL_LOG_DEBUG,
> +-                       "Using confidentiality protection\n");
> +-
> +-      text->layer |=3D BIT_CONFIDENTIALITY;
> +-
> +-      opt =3D FindOptionFromBit(opts->confidentiality, cipher_options);
> +-      if (!opt) {
> +-          text->utils->log(NULL, SASL_LOG_ERR,
> +-                           "Unable to find SRP confidentiality layer
> option\n");
> +-          return SASL_FAIL;
> +-      }
> +-
> +-      oparams->mech_ssf =3D opt->ssf;
> +-
> +-      /* Initialize the ciphers */
> +-      text->cipher =3D EVP_get_cipherbyname(opt->evp_name);
> +-
> +-        text->cipher_enc_ctx =3D EVP_CIPHER_CTX_new();
> +-      EVP_CIPHER_CTX_init(text->cipher_enc_ctx);
> +-      EVP_EncryptInit(text->cipher_enc_ctx, text->cipher, text->K,
> enc_IV);
> +-
> +-        text->cipher_dec_ctx =3D EVP_CIPHER_CTX_new();
> +-      EVP_CIPHER_CTX_init(text->cipher_dec_ctx);
> +-      EVP_DecryptInit(text->cipher_dec_ctx, text->cipher, text->K,
> dec_IV);
> +-    }
> +-
> +-    return SASL_OK;
> +-}
> +-
> +-static void LayerCleanup(context_t *text)
> +-{
> +-    if (text->layer & BIT_INTEGRITY) {
> +-      HMAC_CTX_free(text->hmac_send_ctx);
> +-      HMAC_CTX_free(text->hmac_recv_ctx);
> +-    }
> +-
> +-    if (text->layer & BIT_CONFIDENTIALITY) {
> +-      EVP_CIPHER_CTX_free(text->cipher_enc_ctx);
> +-      EVP_CIPHER_CTX_free(text->cipher_dec_ctx);
> +-    }
> +-}
> +-
> +-
> +-/*
> +- * Dispose of a SRP context (could be server or client)
> +- */
> +-static void srp_common_mech_dispose(void *conn_context,
> +-                                  const sasl_utils_t *utils)
> +-{
> +-    context_t *text =3D (context_t *) conn_context;
> +-
> +-    if (!text) return;
> +-
> +-    BN_clear_free(text->N);
> +-    BN_clear_free(text->g);
> +-    BN_clear_free(text->v);
> +-    BN_clear_free(text->b);
> +-    BN_clear_free(text->B);
> +-    BN_clear_free(text->a);
> +-    BN_clear_free(text->A);
> +-
> +-    if (text->authid)         utils->free(text->authid);
> +-    if (text->userid)         utils->free(text->userid);
> +-    if (text->free_password)  _plug_free_secret(utils,
> &(text->password));
> +-    if (text->salt)           utils->free(text->salt);
> +-
> +-    if (text->client_options) utils->free(text->client_options);
> +-    if (text->server_options) utils->free(text->server_options);
> +-
> +-    LayerCleanup(text);
> +-    _plug_decode_free(&text->decode_context);
> +-
> +-    if (text->encode_buf)     utils->free(text->encode_buf);
> +-    if (text->decode_buf)     utils->free(text->decode_buf);
> +-    if (text->decode_pkt_buf) utils->free(text->decode_pkt_buf);
> +-    if (text->out_buf)                utils->free(text->out_buf);
> +-
> +-    utils->free(text);
> +-}
> +-
> +-static void
> +-srp_common_mech_free(void *global_context __attribute__((unused)),
> +-                   const sasl_utils_t *utils __attribute__((unused)))
> +-{
> +-    /* Don't call EVP_cleanup(); here, as this might confuse the callin=
g
> +-       application if it also uses OpenSSL */
> +-}
> +-
> +-
> +-/*****************************  Server Section
> *****************************/
> +-
> +-/* A large safe prime (N =3D 2q+1, where q is prime)
> +- *
> +- * Use N with the most bits from our table.
> +- *
> +- * All arithmetic is done modulo N
> +- */
> +-static int generate_N_and_g(BIGNUM **N, BIGNUM **g)
> +-{
> +-    int result;
> +-
> +-    *N =3D BN_new();
> +-    result =3D BN_hex2bn(N, Ng_tab[NUM_Ng-1].N);
> +-    if (!result) return SASL_FAIL;
> +-
> +-    *g =3D BN_new();
> +-    BN_set_word(*g, Ng_tab[NUM_Ng-1].g);
> +-
> +-    return SASL_OK;
> +-}
> +-
> +-static int CalculateV(context_t *text,
> +-                    BIGNUM *N, BIGNUM *g,
> +-                    const char *user,
> +-                    const unsigned char *pass, unsigned passlen,
> +-                    BIGNUM **v, char **salt, int *saltlen)
> +-{
> +-    BIGNUM *x =3D NULL;
> +-    BN_CTX *ctx =3D BN_CTX_new();
> +-    int r;
> +-
> +-    /* generate <salt> */
> +-    *saltlen =3D SRP_MAXBLOCKSIZE;
> +-    *salt =3D (char *)text->utils->malloc(*saltlen);
> +-    if (!*salt) return SASL_NOMEM;
> +-    text->utils->rand(text->utils->rpool, *salt, *saltlen);
> +-
> +-    r =3D CalculateX(text, *salt, *saltlen, user, pass, passlen, &x);
> +-    if (r) {
> +-      text->utils->seterror(text->utils->conn, 0,
> +-                            "Error calculating 'x'");
> +-      return r;
> +-    }
> +-
> +-    /* v =3D g^x % N */
> +-    *v =3D BN_new();
> +-    BN_mod_exp(*v, g, x, N, ctx);
> +-
> +-    BN_CTX_free(ctx);
> +-    BN_clear_free(x);
> +-
> +-    return r;
> +-}
> +-
> +-static int CalculateB(context_t *text  __attribute__((unused)),
> +-                    BIGNUM *v, BIGNUM *N, BIGNUM *g, BIGNUM **b, BIGNUM
> **B)
> +-{
> +-    BIGNUM *v3 =3D BN_new();
> +-    BN_CTX *ctx =3D BN_CTX_new();
> +-
> +-    /* Generate b */
> +-    GetRandBigInt(b);
> +-
> +-    /* Per [SRP]: make sure b > log[g](N) -- g is always 2 */
> +-    BN_add_word(*b, BN_num_bits(N));
> +-
> +-    /* B =3D (3v + g^b) % N */
> +-    BN_set_word(v3, 3);
> +-    BN_mod_mul(v3, v3, v, N, ctx);
> +-
> +-    *B =3D BN_new();
> +-    BN_mod_exp(*B, g, *b, N, ctx);
> +-#if OPENSSL_VERSION_NUMBER >=3D 0x00907000L
> +-    BN_mod_add(*B, *B, v3, N, ctx);
> +-#else
> +-    BN_add(*B, *B, v3);
> +-    BN_mod(*B, *B, N, ctx);
> +-#endif
> +-
> +-    BN_clear_free(v3);
> +-    BN_CTX_free(ctx);
> +-
> +-    return SASL_OK;
> +-}
> +-
> +-static int ServerCalculateK(context_t *text, BIGNUM *v,
> +-                          BIGNUM *N, BIGNUM *A, BIGNUM *b, BIGNUM *B,
> +-                          unsigned char *K, unsigned int *Klen)
> +-{
> +-    unsigned char hash[EVP_MAX_MD_SIZE];
> +-    unsigned int hashlen;
> +-    BIGNUM *u =3D BN_new();
> +-    BIGNUM *base =3D BN_new();
> +-    BIGNUM *S =3D BN_new();
> +-    BN_CTX *ctx =3D BN_CTX_new();
> +-    int r;
> +-
> +-    /* u =3D H(A | B) */
> +-    r =3D MakeHash(text->md, hash, &hashlen, "%m%m", A, B);
> +-    if (r) return r;
> +-
> +-    BN_bin2bn(hash, hashlen, u);
> +-
> +-    /* S =3D (Av^u) ^ b % N */
> +-    BN_mod_exp(base, v, u, N, ctx);
> +-    BN_mod_mul(base, base, A, N, ctx);
> +-
> +-    BN_mod_exp(S, base, b, N, ctx);
> +-
> +-    /* per Tom Wu: make sure Av^u !=3D 1 (mod N) */
> +-    if (BN_is_one(base)) {
> +-      SETERROR(text->utils, "Unsafe SRP value for 'Av^u'\n");
> +-      r =3D SASL_BADPROT;
> +-      goto err;
> +-    }
> +-
> +-    /* per Tom Wu: make sure Av^u !=3D -1 (mod N) */
> +-    BN_add_word(base, 1);
> +-    if (BN_cmp(S, N) =3D=3D 0) {
> +-      SETERROR(text->utils, "Unsafe SRP value for 'Av^u'\n");
> +-      r =3D SASL_BADPROT;
> +-      goto err;
> +-    }
> +-
> +-    /* K =3D H(S) */
> +-    r =3D MakeHash(text->md, K, Klen, "%m", S);
> +-    if (r) goto err;
> +-
> +-    r =3D SASL_OK;
> +-
> +-  err:
> +-    BN_CTX_free(ctx);
> +-    BN_clear_free(u);
> +-    BN_clear_free(base);
> +-    BN_clear_free(S);
> +-
> +-    return r;
> +-}
> +-
> +-static int ParseUserSecret(const sasl_utils_t *utils,
> +-                         char *secret, size_t seclen,
> +-                         char **mda, BIGNUM **v, char **salt, int
> *saltlen)
> +-{
> +-    int r;
> +-
> +-    /* The secret data is stored as suggested in RFC 2945:
> +-     *
> +-     *  { utf8(mda) mpi(v) os(salt) }  (base64 encoded)
> +-     */
> +-    r =3D utils->decode64(secret, seclen, secret, seclen, (unsigned *)
> &seclen);
> +-
> +-    if (!r)
> +-      r =3D UnBuffer(utils, secret, seclen, "%s%m%o", mda, v, saltlen,
> salt);
> +-    if (r) {
> +-      utils->seterror(utils->conn, 0,
> +-                      "Error UnBuffering user secret");
> +-    }
> +-
> +-    return r;
> +-}
> +-
> +-static int CreateServerOptions(sasl_server_params_t *sparams, char **ou=
t)
> +-{
> +-    srp_options_t opts;
> +-    sasl_ssf_t limitssf, requiressf;
> +-    layer_option_t *optlist;
> +-
> +-    /* zero out options */
> +-    memset(&opts,0,sizeof(srp_options_t));
> +-
> +-    /* Add mda */
> +-    opts.mda =3D server_mda->bit;
> +-
> +-    if(sparams->props.maxbufsize =3D=3D 0) {
> +-      limitssf =3D 0;
> +-      requiressf =3D 0;
> +-    } else {
> +-      if (sparams->props.max_ssf < sparams->external_ssf) {
> +-          limitssf =3D 0;
> +-      } else {
> +-          limitssf =3D sparams->props.max_ssf - sparams->external_ssf;
> +-      }
> +-      if (sparams->props.min_ssf < sparams->external_ssf) {
> +-          requiressf =3D 0;
> +-      } else {
> +-          requiressf =3D sparams->props.min_ssf - sparams->external_ssf=
;
> +-      }
> +-    }
> +-
> +-    /*
> +-     * Add integrity options
> +-     * Can't advertise integrity w/o support for default HMAC
> +-     */
> +-    if (default_digest->enabled) {
> +-      optlist =3D digest_options;
> +-      while(optlist->name) {
> +-          if (optlist->enabled &&
> +-              /*(requiressf <=3D 1) &&*/ (limitssf >=3D 1)) {
> +-              opts.integrity |=3D optlist->bit;
> +-          }
> +-          optlist++;
> +-      }
> +-    }
> +-
> +-    /* if we set any integrity options we can advertise replay detectio=
n
> */
> +-    if (opts.integrity) {
> +-      opts.replay_detection =3D 1;
> +-    }
> +-
> +-    /*
> +-     * Add confidentiality options
> +-     * Can't advertise confidentiality w/o support for default cipher
> +-     */
> +-    if (default_cipher->enabled) {
> +-      optlist =3D cipher_options;
> +-      while(optlist->name) {
> +-          if (optlist->enabled &&
> +-              (requiressf <=3D optlist->ssf) &&
> +-              (limitssf >=3D optlist->ssf)) {
> +-              opts.confidentiality |=3D optlist->bit;
> +-          }
> +-          optlist++;
> +-      }
> +-    }
> +-
> +-    /* Add mandatory options */
> +-    if (requiressf >=3D 1)
> +-      opts.mandatory =3D BIT_REPLAY_DETECTION | BIT_INTEGRITY;
> +-    if (requiressf > 1)
> +-      opts.mandatory |=3D BIT_CONFIDENTIALITY;
> +-
> +-    /* Add maxbuffersize */
> +-    opts.maxbufsize =3D SRP_MAXBUFFERSIZE;
> +-    if (sparams->props.maxbufsize &&
> +-      sparams->props.maxbufsize < opts.maxbufsize)
> +-      opts.maxbufsize =3D sparams->props.maxbufsize;
> +-
> +-    return OptionsToString(sparams->utils, &opts, out);
> +-}
> +-
> +-static int
> +-srp_server_mech_new(void *glob_context __attribute__((unused)),
> +-                  sasl_server_params_t *params,
> +-                  const char *challenge __attribute__((unused)),
> +-                  unsigned challen __attribute__((unused)),
> +-                  void **conn_context)
> +-{
> +-    context_t *text;
> +-
> +-    /* holds state are in */
> +-    text =3D params->utils->malloc(sizeof(context_t));
> +-    if (text =3D=3D NULL) {
> +-      MEMERROR(params->utils);
> +-      return SASL_NOMEM;
> +-    }
> +-
> +-    memset(text, 0, sizeof(context_t));
> +-
> +-    text->state =3D 1;
> +-    text->utils =3D params->utils;
> +-    text->md =3D EVP_get_digestbyname(server_mda->evp_name);
> +-
> +-    *conn_context =3D text;
> +-
> +-    return SASL_OK;
> +-}
> +-
> +-static int srp_server_mech_step1(context_t *text,
> +-                               sasl_server_params_t *params,
> +-                               const char *clientin,
> +-                               unsigned clientinlen,
> +-                               const char **serverout,
> +-                               unsigned *serveroutlen,
> +-                               sasl_out_params_t *oparams)
> +-{
> +-    int result;
> +-    char *sid =3D NULL;
> +-    char *cn =3D NULL;
> +-    int cnlen;
> +-    char *realm =3D NULL;
> +-    char *user =3D NULL;
> +-    const char *password_request[] =3D { "*cmusaslsecretSRP",
> +-                                     SASL_AUX_PASSWORD,
> +-                                     NULL };
> +-    struct propval auxprop_values[3];
> +-
> +-    /* Expect:
> +-     *
> +-     * U - authentication identity
> +-     * I - authorization identity
> +-     * sid - session id
> +-     * cn - client nonce
> +-     *
> +-     * { utf8(U) utf8(I) utf8(sid) os(cn) }
> +-     *
> +-     */
> +-    result =3D UnBuffer(params->utils, clientin, clientinlen,
> +-                    "%s%s%s%o", &text->authid, &text->userid, &sid,
> +-                    &cnlen, &cn);
> +-    if (result) {
> +-      params->utils->seterror(params->utils->conn, 0,
> +-                              "Error UnBuffering input in step 1");
> +-      return result;
> +-    }
> +-    /* Get the realm */
> +-    result =3D _plug_parseuser(params->utils, &user, &realm,
> params->user_realm,
> +-                           params->serverFQDN, text->authid);
> +-    if (result) {
> +-      params->utils->seterror(params->utils->conn, 0,
> +-                              "Error getting realm");
> +-      goto cleanup;
> +-    }
> +-
> +-    /* Generate N and g */
> +-    result =3D generate_N_and_g(&text->N, &text->g);
> +-    if (result) {
> +-      params->utils->seterror(text->utils->conn, 0,
> +-                              "Error calculating N and g");
> +-      return result;
> +-    }
> +-
> +-    /* Get user secret */
> +-    result =3D params->utils->prop_request(params->propctx,
> password_request);
> +-    if (result !=3D SASL_OK) goto cleanup;
> +-
> +-    /* this will trigger the getting of the aux properties */
> +-    result =3D params->canon_user(params->utils->conn,
> +-                              text->authid, 0, SASL_CU_AUTHID, oparams)=
;
> +-    if (result !=3D SASL_OK) goto cleanup;
> +-
> +-    result =3D params->canon_user(params->utils->conn,
> +-                              text->userid, 0, SASL_CU_AUTHZID, oparams=
);
> +-    if (result !=3D SASL_OK) goto cleanup;
> +-
> +-    result =3D params->utils->prop_getnames(params->propctx,
> password_request,
> +-                                        auxprop_values);
> +-    if (result < 0 ||
> +-      ((!auxprop_values[0].name || !auxprop_values[0].values) &&
> +-       (!auxprop_values[1].name || !auxprop_values[1].values))) {
> +-      /* We didn't find this username */
> +-      params->utils->seterror(params->utils->conn,0,
> +-                              "no secret in database");
> +-      result =3D params->transition ? SASL_TRANS : SASL_NOUSER;
> +-      goto cleanup;
> +-    }
> +-
> +-    if (auxprop_values[0].name && auxprop_values[0].values) {
> +-      char *mda =3D NULL;
> +-
> +-      /* We have a precomputed verifier */
> +-      result =3D ParseUserSecret(params->utils,
> +-                               (char*) auxprop_values[0].values[0],
> +-                               auxprop_values[0].valsize,
> +-                               &mda, &text->v, &text->salt,
> &text->saltlen);
> +-
> +-      if (result) {
> +-          /* ParseUserSecret sets error, if any */
> +-          if (mda) params->utils->free(mda);
> +-          goto cleanup;
> +-      }
> +-
> +-      /* find mda */
> +-      server_mda =3D digest_options;
> +-      while (server_mda->name) {
> +-          if (!strcasecmp(server_mda->name, mda))
> +-              break;
> +-
> +-          server_mda++;
> +-      }
> +-
> +-      if (!server_mda->name) {
> +-          params->utils->seterror(params->utils->conn, 0,
> +-                                  "unknown SRP mda '%s'", mda);
> +-          params->utils->free(mda);
> +-          result =3D SASL_FAIL;
> +-          goto cleanup;
> +-      }
> +-      params->utils->free(mda);
> +-
> +-    } else if (auxprop_values[1].name && auxprop_values[1].values) {
> +-      /* We only have the password -- calculate the verifier */
> +-      int len =3D strlen(auxprop_values[1].values[0]);
> +-
> +-      if (len =3D=3D 0) {
> +-          params->utils->seterror(params->utils->conn,0,
> +-                                  "empty secret");
> +-          result =3D SASL_FAIL;
> +-          goto cleanup;
> +-      }
> +-
> +-      result =3D CalculateV(text, text->N, text->g, text->authid,
> +-                          (unsigned char *) auxprop_values[1].values[0]=
,
> len,
> +-                          &text->v, &text->salt, &text->saltlen);
> +-      if (result) {
> +-          params->utils->seterror(params->utils->conn, 0,
> +-                                  "Error calculating v");
> +-          goto cleanup;
> +-      }
> +-    } else {
> +-      params->utils->seterror(params->utils->conn, 0,
> +-                              "Have neither type of secret");
> +-      result =3D SASL_FAIL;
> +-      goto cleanup;
> +-    }
> +-
> +-    /* erase the plaintext password */
> +-    params->utils->prop_erase(params->propctx, password_request[1]);
> +-
> +-    /* Calculate B */
> +-    result =3D CalculateB(text, text->v, text->N, text->g, &text->b,
> &text->B);
> +-    if (result) {
> +-      params->utils->seterror(params->utils->conn, 0,
> +-                              "Error calculating B");
> +-      return result;
> +-    }
> +-
> +-    /* Create L */
> +-    result =3D CreateServerOptions(params, &text->server_options);
> +-    if (result) {
> +-      params->utils->seterror(params->utils->conn, 0,
> +-                              "Error creating server options");
> +-      goto cleanup;
> +-    }
> +-
> +-    /* Send out:
> +-     *
> +-     * N - safe prime modulus
> +-     * g - generator
> +-     * s - salt
> +-     * B - server's public key
> +-     * L - server options (available layers etc)
> +-     *
> +-     * { 0x00 mpi(N) mpi(g) os(s) mpi(B) utf8(L) }
> +-     *
> +-     */
> +-    result =3D MakeBuffer(text->utils, &text->out_buf, &text->out_buf_l=
en,
> +-                      serveroutlen, "%c%m%m%o%m%s",
> +-                      0x00, text->N, text->g, text->saltlen, text->salt=
,
> +-                      text->B, text->server_options);
> +-    if (result) {
> +-      params->utils->seterror(params->utils->conn, 0,
> +-                              "Error creating SRP buffer from data in
> step 1");
> +-      goto cleanup;
> +-    }
> +-    *serverout =3D text->out_buf;
> +-
> +-    text->state =3D 2;
> +-    result =3D SASL_CONTINUE;
> +-
> +-  cleanup:
> +-    if (sid) params->utils->free(sid);
> +-    if (cn) params->utils->free(cn);
> +-    if (user) params->utils->free(user);
> +-    if (realm) params->utils->free(realm);
> +-
> +-    return result;
> +-}
> +-
> +-static int srp_server_mech_step2(context_t *text,
> +-                      sasl_server_params_t *params,
> +-                      const char *clientin,
> +-                      unsigned clientinlen,
> +-                      const char **serverout,
> +-                      unsigned *serveroutlen,
> +-                      sasl_out_params_t *oparams)
> +-{
> +-    int result;
> +-    unsigned char *M1 =3D NULL, *cIV =3D NULL; /* don't free */
> +-    unsigned int M1len, cIVlen;
> +-    srp_options_t client_opts;
> +-    unsigned char myM1[EVP_MAX_MD_SIZE];
> +-    unsigned int myM1len;
> +-    unsigned int i;
> +-    unsigned char M2[EVP_MAX_MD_SIZE];
> +-    unsigned int M2len;
> +-    unsigned char sIV[SRP_MAXBLOCKSIZE];
> +-
> +-    /* Expect:
> +-     *
> +-     * A - client's public key
> +-     * M1 - client evidence
> +-     * o - client option list
> +-     * cIV - client's initial vector
> +-     *
> +-     * { mpi(A) os(M1) utf8(o) os(cIV) }
> +-     *
> +-     */
> +-    result =3D UnBuffer(params->utils, clientin, clientinlen,
> +-                    "%m%-o%s%-o", &text->A, &M1len, &M1,
> +-                    &text->client_options, &cIVlen, &cIV);
> +-    if (result) {
> +-      params->utils->seterror(params->utils->conn, 0,
> +-                              "Error UnBuffering input in step 2");
> +-      goto cleanup;
> +-    }
> +-
> +-    /* Per [SRP]: reject A <=3D 0 */
> +-    if (BigIntCmpWord(text->A, 0) <=3D 0) {
> +-      SETERROR(params->utils, "Illegal value for 'A'\n");
> +-      result =3D SASL_BADPROT;
> +-      goto cleanup;
> +-    }
> +-
> +-    /* parse client options */
> +-    result =3D ParseOptions(params->utils, text->client_options,
> &client_opts, 1);
> +-    if (result) {
> +-      params->utils->seterror(params->utils->conn, 0,
> +-                              "Error parsing user's options");
> +-
> +-      if (client_opts.confidentiality) {
> +-          /* Mark that we attempted confidentiality layer negotiation *=
/
> +-          oparams->mech_ssf =3D 2;
> +-      }
> +-      else if (client_opts.integrity || client_opts.replay_detection) {
> +-          /* Mark that we attempted integrity layer negotiation */
> +-          oparams->mech_ssf =3D 1;
> +-      }
> +-      return result;
> +-    }
> +-
> +-    result =3D SetMDA(&client_opts, text);
> +-    if (result) {
> +-      params->utils->seterror(params->utils->conn, 0,
> +-                              "Error setting options");
> +-      return result;
> +-    }
> +-
> +-    /* Calculate K */
> +-    result =3D ServerCalculateK(text, text->v, text->N, text->A,
> +-                            text->b, text->B, text->K, &text->Klen);
> +-    if (result) {
> +-      params->utils->seterror(params->utils->conn, 0,
> +-                              "Error calculating K");
> +-      return result;
> +-    }
> +-
> +-    /* See if M1 is correct */
> +-    result =3D CalculateM1(text, text->N, text->g, text->authid,
> +-                       text->salt, text->saltlen, text->A, text->B,
> +-                       text->K, text->Klen, text->userid,
> +-                       text->server_options, myM1, &myM1len);
> +-    if (result) {
> +-      params->utils->seterror(params->utils->conn, 0,
> +-                              "Error calculating M1");
> +-      goto cleanup;
> +-    }
> +-
> +-    if (myM1len !=3D M1len) {
> +-      params->utils->seterror(params->utils->conn, 0,
> +-                              "SRP M1 lengths do not match");
> +-      result =3D SASL_BADAUTH;
> +-      goto cleanup;
> +-    }
> +-
> +-    for (i =3D 0; i < myM1len; i++) {
> +-      if (myM1[i] !=3D M1[i]) {
> +-          params->utils->seterror(params->utils->conn, 0,
> +-                                  "client evidence does not match what
> we "
> +-                                  "calculated. Probably a password
> error");
> +-          result =3D SASL_BADAUTH;
> +-          goto cleanup;
> +-      }
> +-    }
> +-
> +-    /* calculate M2 to send */
> +-    result =3D CalculateM2(text, text->A, M1, M1len, text->K, text->Kle=
n,
> +-                       text->userid, text->client_options, "", 0,
> +-                       M2, &M2len);
> +-    if (result) {
> +-      params->utils->seterror(params->utils->conn, 0,
> +-                              "Error calculating M2 (server evidence)")=
;
> +-      goto cleanup;
> +-    }
> +-
> +-    /* Create sIV (server initial vector) */
> +-    text->utils->rand(text->utils->rpool, (char *) sIV, sizeof(sIV));
> +-
> +-    /*
> +-     * Send out:
> +-     * M2 - server evidence
> +-     * sIV - server's initial vector
> +-     * sid - session id
> +-     * ttl - time to live
> +-     *
> +-     * { os(M2) os(sIV) utf8(sid) uint(ttl) }
> +-     */
> +-    result =3D MakeBuffer(text->utils, &text->out_buf, &text->out_buf_l=
en,
> +-                      serveroutlen, "%o%o%s%u", M2len, M2,
> +-                      sizeof(sIV), sIV, "", 0);
> +-    if (result) {
> +-      params->utils->seterror(params->utils->conn, 0,
> +-                              "Error making output buffer in SRP step
> 3");
> +-      goto cleanup;
> +-    }
> +-    *serverout =3D text->out_buf;
> +-
> +-    /* configure security layer */
> +-    result =3D LayerInit(&client_opts, text, oparams, cIV, sIV,
> +-                     params->props.maxbufsize);
> +-    if (result) {
> +-      params->utils->seterror(params->utils->conn, 0,
> +-                              "Error initializing security layer");
> +-      return result;
> +-    }
> +-
> +-    /* set oparams */
> +-    oparams->doneflag =3D 1;
> +-    oparams->param_version =3D 0;
> +-
> +-    result =3D SASL_OK;
> +-
> +-  cleanup:
> +-
> +-    return result;
> +-}
> +-
> +-static int srp_server_mech_step(void *conn_context,
> +-                              sasl_server_params_t *sparams,
> +-                              const char *clientin,
> +-                              unsigned clientinlen,
> +-                              const char **serverout,
> +-                              unsigned *serveroutlen,
> +-                              sasl_out_params_t *oparams)
> +-{
> +-    context_t *text =3D (context_t *) conn_context;
> +-
> +-    if (!sparams
> +-      || !serverout
> +-      || !serveroutlen
> +-      || !oparams)
> +-      return SASL_BADPARAM;
> +-
> +-    *serverout =3D NULL;
> +-    *serveroutlen =3D 0;
> +-
> +-    if (text =3D=3D NULL) {
> +-      return SASL_BADPROT;
> +-    }
> +-
> +-    sparams->utils->log(NULL, SASL_LOG_DEBUG,
> +-                      "SRP server step %d\n", text->state);
> +-
> +-    switch (text->state) {
> +-
> +-    case 1:
> +-      return srp_server_mech_step1(text, sparams, clientin, clientinlen=
,
> +-                                   serverout, serveroutlen, oparams);
> +-
> +-    case 2:
> +-      return srp_server_mech_step2(text, sparams, clientin, clientinlen=
,
> +-                                   serverout, serveroutlen, oparams);
> +-
> +-    default:
> +-      sparams->utils->seterror(sparams->utils->conn, 0,
> +-                               "Invalid SRP server step %d",
> text->state);
> +-      return SASL_FAIL;
> +-    }
> +-
> +-    return SASL_FAIL; /* should never get here */
> +-}
> +-
> +-#ifdef DO_SRP_SETPASS
> +-static int srp_setpass(void *glob_context __attribute__((unused)),
> +-                     sasl_server_params_t *sparams,
> +-                     const char *userstr,
> +-                     const char *pass,
> +-                     unsigned passlen __attribute__((unused)),
> +-                     const char *oldpass __attribute__((unused)),
> +-                     unsigned oldpasslen __attribute__((unused)),
> +-                     unsigned flags)
> +-{
> +-    int r;
> +-    char *user =3D NULL;
> +-    char *user_only =3D NULL;
> +-    char *realm =3D NULL;
> +-    sasl_secret_t *sec =3D NULL;
> +-    struct propctx *propctx =3D NULL;
> +-    const char *store_request[] =3D { "cmusaslsecretSRP",
> +-                                   NULL };
> +-
> +-    /* Do we have a backend that can store properties? */
> +-    if (!sparams->utils->auxprop_store ||
> +-      sparams->utils->auxprop_store(NULL, NULL, NULL) !=3D SASL_OK) {
> +-      SETERROR(sparams->utils, "SRP: auxprop backend can't store
> properties");
> +-      return SASL_NOMECH;
> +-    }
> +-
> +-    /* NB: Ideally we need to canonicalize userstr here */
> +-    r =3D _plug_parseuser(sparams->utils, &user_only, &realm,
> sparams->user_realm,
> +-                      sparams->serverFQDN, userstr);
> +-
> +-    if (r) {
> +-      sparams->utils->seterror(sparams->utils->conn, 0,
> +-                               "Error parsing user");
> +-      return r;
> +-    }
> +-
> +-    r =3D _plug_make_fulluser(sparams->utils, &user, user_only, realm);
> +-
> +-    if (r) {
> +-      goto cleanup;
> +-    }
> +-
> +-    if ((flags & SASL_SET_DISABLE) || pass =3D=3D NULL) {
> +-      sec =3D NULL;
> +-    } else {
> +-      context_t *text =3D NULL;
> +-      BIGNUM *N =3D NULL;
> +-      BIGNUM *g =3D NULL;
> +-      BIGNUM *v =3D NULL;
> +-      char *salt;
> +-      int saltlen;
> +-      char *buffer =3D NULL;
> +-      unsigned int bufferlen, alloclen, encodelen;
> +-
> +-      text =3D sparams->utils->malloc(sizeof(context_t));
> +-      if (text =3D=3D NULL) {
> +-          MEMERROR(sparams->utils);
> +-          return SASL_NOMEM;
> +-      }
> +-
> +-      memset(text, 0, sizeof(context_t));
> +-
> +-      text->utils =3D sparams->utils;
> +-      text->md =3D EVP_get_digestbyname(server_mda->evp_name);
> +-
> +-      r =3D generate_N_and_g(&N, &g);
> +-      if (r) {
> +-          sparams->utils->seterror(sparams->utils->conn, 0,
> +-                                   "Error calculating N and g");
> +-          goto end;
> +-      }
> +-
> +-      /* user is a full username here */
> +-      r =3D CalculateV(text, N, g, user,
> +-                       (unsigned char *) pass, passlen, &v, &salt,
> &saltlen);
> +-      if (r) {
> +-          sparams->utils->seterror(sparams->utils->conn, 0,
> +-                                   "Error calculating v");
> +-          goto end;
> +-      }
> +-
> +-      /* The secret data is stored as suggested in RFC 2945:
> +-       *
> +-       *  { utf8(mda) mpi(v) os(salt) }  (base64 encoded)
> +-       */
> +-
> +-      r =3D MakeBuffer(text->utils, &text->out_buf, &text->out_buf_len,
> +-                     &bufferlen, "%s%m%o",
> +-                     server_mda->name, &v, saltlen, salt);
> +-
> +-      if (r) {
> +-          sparams->utils->seterror(sparams->utils->conn, 0,
> +-                                   "Error making buffer for secret");
> +-          goto end;
> +-      }
> +-      buffer =3D text->out_buf;
> +-
> +-      /* Put 'buffer' into sasl_secret_t.
> +-       * This will be base64 encoded, so make sure its big enough.
> +-       */
> +-      alloclen =3D (bufferlen/3 + 1) * 4 + 1;
> +-      sec =3D sparams->utils->malloc(sizeof(sasl_secret_t)+alloclen);
> +-      if (!sec) {
> +-          r =3D SASL_NOMEM;
> +-          goto end;
> +-      }
> +-      sparams->utils->encode64(buffer, bufferlen, (char *) sec->data,
> alloclen,
> +-                               &encodelen);
> +-      sec->len =3D encodelen;
> +-
> +-      /* Clean everything up */
> +-      end:
> +-      if (buffer) sparams->utils->free((void *) buffer);
> +-      BN_clear_free(N);
> +-      BN_clear_free(g);
> +-      BN_clear_free(v);
> +-      sparams->utils->free(text);
> +-
> +-      if (r) return r;
> +-    }
> +-
> +-    /* do the store */
> +-    propctx =3D sparams->utils->prop_new(0);
> +-    if (!propctx)
> +-      r =3D SASL_FAIL;
> +-    if (!r)
> +-      r =3D sparams->utils->prop_request(propctx, store_request);
> +-    if (!r)
> +-      r =3D sparams->utils->prop_set(propctx, "cmusaslsecretSRP",
> +-                                   (char *) (sec ? sec->data : NULL),
> +-                                   (sec ? sec->len : 0));
> +-    if (!r)
> +-      r =3D sparams->utils->auxprop_store(sparams->utils->conn, propctx=
,
> user);
> +-    if (propctx)
> +-      sparams->utils->prop_dispose(&propctx);
> +-
> +-    if (r) {
> +-      sparams->utils->seterror(sparams->utils->conn, 0,
> +-                               "Error putting SRP secret");
> +-      goto cleanup;
> +-    }
> +-
> +-    sparams->utils->log(NULL, SASL_LOG_DEBUG, "Setpass for SRP
> successful\n");
> +-
> +-  cleanup:
> +-
> +-    if (user)         _plug_free_string(sparams->utils, &user);
> +-    if (user_only)    _plug_free_string(sparams->utils, &user_only);
> +-    if (realm)        _plug_free_string(sparams->utils, &realm);
> +-    if (sec)    _plug_free_secret(sparams->utils, &sec);
> +-
> +-    return r;
> +-}
> +-#endif /* DO_SRP_SETPASS */
> +-
> +-static int srp_mech_avail(void *glob_context __attribute__((unused)),
> +-                        sasl_server_params_t *sparams,
> +-                        void **conn_context __attribute__((unused)))
> +-{
> +-    /* Do we have access to the selected MDA? */
> +-    if (!server_mda || !server_mda->enabled) {
> +-      SETERROR(sparams->utils,
> +-               "SRP unavailable due to selected MDA unavailable");
> +-      return SASL_NOMECH;
> +-    }
> +-
> +-    return SASL_OK;
> +-}
> +-
> +-static sasl_server_plug_t srp_server_plugins[] =3D
> +-{
> +-    {
> +-      "SRP",                          /* mech_name */
> +-      0,                              /* max_ssf */
> +-      SASL_SEC_NOPLAINTEXT
> +-      | SASL_SEC_NOANONYMOUS
> +-      | SASL_SEC_NOACTIVE
> +-      | SASL_SEC_NODICTIONARY
> +-      | SASL_SEC_FORWARD_SECRECY
> +-      | SASL_SEC_MUTUAL_AUTH,         /* security_flags */
> +-      SASL_FEAT_WANT_CLIENT_FIRST
> +-      | SASL_FEAT_ALLOWS_PROXY,       /* features */
> +-      NULL,                           /* glob_context */
> +-      &srp_server_mech_new,           /* mech_new */
> +-      &srp_server_mech_step,          /* mech_step */
> +-      &srp_common_mech_dispose,       /* mech_dispose */
> +-      &srp_common_mech_free,          /* mech_free */
> +-#ifdef DO_SRP_SETPASS
> +-      &srp_setpass,                   /* setpass */
> +-#else
> +-      NULL,
> +-#endif
> +-      NULL,                           /* user_query */
> +-      NULL,                           /* idle */
> +-      &srp_mech_avail,                /* mech avail */
> +-      NULL                            /* spare */
> +-    }
> +-};
> +-
> +-int srp_server_plug_init(const sasl_utils_t *utils,
> +-                       int maxversion,
> +-                       int *out_version,
> +-                       const sasl_server_plug_t **pluglist,
> +-                       int *plugcount,
> +-                       const char *plugname __attribute__((unused)))
> +-{
> +-    const char *mda;
> +-    unsigned int len;
> +-    layer_option_t *opts;
> +-
> +-    if (maxversion < SASL_SERVER_PLUG_VERSION) {
> +-      SETERROR(utils, "SRP version mismatch");
> +-      return SASL_BADVERS;
> +-    }
> +-
> +-    utils->getopt(utils->getopt_context, "SRP", "srp_mda", &mda, &len);
> +-    if (!mda) mda =3D DEFAULT_MDA;
> +-
> +-    /* Add all digests and ciphers */
> +-    OpenSSL_add_all_algorithms();
> +-
> +-    /* See which digests we have available and set max_ssf accordingly =
*/
> +-    opts =3D digest_options;
> +-    while (opts->name) {
> +-      if (EVP_get_digestbyname(opts->evp_name)) {
> +-          opts->enabled =3D 1;
> +-
> +-          srp_server_plugins[0].max_ssf =3D opts->ssf;
> +-      }
> +-
> +-      /* Locate the server MDA */
> +-      if (!strcasecmp(opts->name, mda) || !strcasecmp(opts->evp_name,
> mda)) {
> +-          server_mda =3D opts;
> +-      }
> +-
> +-      opts++;
> +-    }
> +-
> +-    /* See which ciphers we have available and set max_ssf accordingly =
*/
> +-    opts =3D cipher_options;
> +-    while (opts->name) {
> +-      if (EVP_get_cipherbyname(opts->evp_name)) {
> +-          opts->enabled =3D 1;
> +-
> +-          if (opts->ssf > srp_server_plugins[0].max_ssf) {
> +-              srp_server_plugins[0].max_ssf =3D opts->ssf;
> +-          }
> +-      }
> +-
> +-      opts++;
> +-    }
> +-
> +-    *out_version =3D SASL_SERVER_PLUG_VERSION;
> +-    *pluglist =3D srp_server_plugins;
> +-    *plugcount =3D 1;
> +-
> +-    return SASL_OK;
> +-}
> +-
> +-/*****************************  Client Section
> *****************************/
> +-
> +-/* Check to see if N,g is in the recommended list */
> +-static int check_N_and_g(const sasl_utils_t *utils, BIGNUM *N, BIGNUM *=
g)
> +-{
> +-    char *N_prime;
> +-    unsigned long g_prime;
> +-    unsigned i;
> +-    int r =3D SASL_FAIL;
> +-
> +-    N_prime =3D BN_bn2hex(N);
> +-    g_prime =3D BN_get_word(g);
> +-
> +-    for (i =3D 0; i < NUM_Ng; i++) {
> +-      if (!strcasecmp(N_prime, Ng_tab[i].N) && (g_prime =3D=3D Ng_tab[i=
].g))
> {
> +-          r =3D SASL_OK;
> +-          break;
> +-      }
> +-    }
> +-
> +-    if (N_prime) utils->free(N_prime);
> +-
> +-    return r;
> +-}
> +-
> +-static int CalculateA(context_t *text  __attribute__((unused)),
> +-                    BIGNUM *N, BIGNUM *g, BIGNUM **a, BIGNUM **A)
> +-{
> +-    BN_CTX *ctx =3D BN_CTX_new();
> +-
> +-    /* Generate a */
> +-    GetRandBigInt(a);
> +-
> +-    /* Per [SRP]: make sure a > log[g](N) -- g is always 2 */
> +-    BN_add_word(*a, BN_num_bits(N));
> +-
> +-    /* A =3D g^a % N */
> +-    *A =3D BN_new();
> +-    BN_mod_exp(*A, g, *a, N, ctx);
> +-
> +-    BN_CTX_free(ctx);
> +-
> +-    return SASL_OK;
> +-}
> +-
> +-static int ClientCalculateK(context_t *text, char *salt, int saltlen,
> +-                          char *user, unsigned char *pass, int passlen,
> +-                          BIGNUM *N, BIGNUM *g, BIGNUM *a, BIGNUM *A,
> +-                          BIGNUM *B, unsigned char *K, unsigned int
> *Klen)
> +-{
> +-    int r;
> +-    unsigned char hash[EVP_MAX_MD_SIZE];
> +-    unsigned int hashlen;
> +-    BIGNUM *x =3D NULL;
> +-    BIGNUM *u =3D BN_new();
> +-    BIGNUM *aux =3D BN_new();
> +-    BIGNUM *gx =3D BN_new();
> +-    BIGNUM *gx3 =3D BN_new();
> +-    BIGNUM *base =3D BN_new();
> +-    BIGNUM *S =3D BN_new();
> +-    BN_CTX *ctx =3D BN_CTX_new();
> +-
> +-    /* u =3D H(A | B) */
> +-    r =3D MakeHash(text->md, hash, &hashlen, "%m%m", A, B);
> +-    if (r) goto err;
> +-    u =3D BN_new();
> +-    BN_bin2bn(hash, hashlen, u);
> +-
> +-    /* per Tom Wu: make sure u !=3D 0 */
> +-    if (BN_is_zero(u)) {
> +-      SETERROR(text->utils, "SRP: Illegal value for 'u'\n");
> +-      r =3D SASL_BADPROT;
> +-      goto err;
> +-    }
> +-
> +-    /* S =3D (B - 3(g^x)) ^ (a + ux) % N */
> +-
> +-    r =3D CalculateX(text, salt, saltlen, user, pass, passlen, &x);
> +-    if (r) return r;
> +-
> +-    /* a + ux */
> +-    BN_mul(aux, u, x, ctx);
> +-    BN_add(aux, aux, a);
> +-
> +-    /* gx3 =3D 3(g^x) % N */
> +-    BN_mod_exp(gx, g, x, N, ctx);
> +-    BN_set_word(gx3, 3);
> +-    BN_mod_mul(gx3, gx3, gx, N, ctx);
> +-
> +-    /* base =3D (B - 3(g^x)) % N */
> +-#if OPENSSL_VERSION_NUMBER >=3D 0x00907000L
> +-    BN_mod_sub(base, B, gx3, N, ctx);
> +-#else
> +-    BN_sub(base, B, gx3);
> +-    BN_mod(base, base, N, ctx);
> +-    if (BigIntCmpWord(base, 0) < 0) {
> +-      BN_add(base, base, N);
> +-    }
> +-#endif
> +-
> +-    /* S =3D base^aux % N */
> +-    BN_mod_exp(S, base, aux, N, ctx);
> +-
> +-    /* K =3D H(S) */
> +-    r =3D MakeHash(text->md, K, Klen, "%m", S);
> +-    if (r) goto err;
> +-
> +-    r =3D SASL_OK;
> +-
> +-  err:
> +-    BN_CTX_free(ctx);
> +-    BN_clear_free(x);
> +-    BN_clear_free(u);
> +-    BN_clear_free(aux);
> +-    BN_clear_free(gx);
> +-    BN_clear_free(gx3);
> +-    BN_clear_free(base);
> +-    BN_clear_free(S);
> +-
> +-    return r;
> +-}
> +-
> +-static int CreateClientOpts(sasl_client_params_t *params,
> +-                          srp_options_t *available,
> +-                          srp_options_t *out)
> +-{
> +-    layer_option_t *opt;
> +-    sasl_ssf_t external;
> +-    sasl_ssf_t limit;
> +-    sasl_ssf_t musthave;
> +-
> +-    /* zero out output */
> +-    memset(out, 0, sizeof(srp_options_t));
> +-
> +-    params->utils->log(NULL, SASL_LOG_DEBUG,
> +-                     "Available MDA =3D %d\n", available->mda);
> +-
> +-    /* mda */
> +-    opt =3D FindBest(available->mda, 0, 256, digest_options);
> +-
> +-    if (opt) {
> +-      out->mda =3D opt->bit;
> +-    }
> +-    else {
> +-      SETERROR(params->utils, "Can't find an acceptable SRP MDA\n");
> +-      return SASL_BADAUTH;
> +-    }
> +-
> +-    /* get requested ssf */
> +-    external =3D params->external_ssf;
> +-
> +-    /* what do we _need_?  how much is too much? */
> +-    if(params->props.maxbufsize =3D=3D 0) {
> +-      musthave =3D 0;
> +-      limit =3D 0;
> +-    } else {
> +-      if (params->props.max_ssf > external) {
> +-          limit =3D params->props.max_ssf - external;
> +-      } else {
> +-          limit =3D 0;
> +-      }
> +-      if (params->props.min_ssf > external) {
> +-          musthave =3D params->props.min_ssf - external;
> +-      } else {
> +-          musthave =3D 0;
> +-      }
> +-    }
> +-
> +-    /* we now go searching for an option that gives us at least
> "musthave"
> +-       and at most "limit" bits of ssf. */
> +-    params->utils->log(NULL, SASL_LOG_DEBUG,
> +-                     "Available confidentiality =3D %d  "
> +-                     "musthave =3D %d  limit =3D %d",
> +-                     available->confidentiality, musthave, limit);
> +-
> +-    /* confidentiality */
> +-    if (limit > 1) {
> +-
> +-      opt =3D FindBest(available->confidentiality, musthave, limit,
> +-                     cipher_options);
> +-
> +-      if (opt) {
> +-          out->confidentiality =3D opt->bit;
> +-          /* we've already satisfied the SSF with the confidentiality
> +-           * layer, but we'll also use an integrity layer if we can
> +-           */
> +-          musthave =3D 0;
> +-      }
> +-      else if (musthave > 1) {
> +-          SETERROR(params->utils,
> +-                   "Can't find an acceptable SRP confidentiality
> layer\n");
> +-          return SASL_TOOWEAK;
> +-      }
> +-    }
> +-
> +-    params->utils->log(NULL, SASL_LOG_DEBUG,
> +-                     "Available integrity =3D %d "
> +-                     "musthave =3D %d  limit =3D %d",
> +-                     available->integrity, musthave, limit);
> +-
> +-    /* integrity */
> +-    if ((limit >=3D 1) && (musthave <=3D 1)) {
> +-
> +-      opt =3D FindBest(available->integrity, musthave, limit,
> +-                     digest_options);
> +-
> +-      if (opt) {
> +-          out->integrity =3D opt->bit;
> +-
> +-          /* if we set an integrity option we can set replay detection =
*/
> +-          out->replay_detection =3D available->replay_detection;
> +-      }
> +-      else if (musthave > 0) {
> +-          SETERROR(params->utils,
> +-                   "Can't find an acceptable SRP integrity layer\n");
> +-          return SASL_TOOWEAK;
> +-      }
> +-    }
> +-
> +-    /* Check to see if we've satisfied all of the servers mandatory
> layers */
> +-    params->utils->log(NULL, SASL_LOG_DEBUG,
> +-                     "Mandatory layers =3D %d\n",available->mandatory);
> +-
> +-    if ((!out->replay_detection &&
> +-       (available->mandatory & BIT_REPLAY_DETECTION)) ||
> +-      (!out->integrity &&
> +-       (available->mandatory & BIT_INTEGRITY)) ||
> +-      (!out->confidentiality &&
> +-       (available->mandatory & BIT_CONFIDENTIALITY))) {
> +-      SETERROR(params->utils, "Mandatory SRP layer not supported\n");
> +-      return SASL_BADAUTH;
> +-    }
> +-
> +-    /* Add maxbuffersize */
> +-    out->maxbufsize =3D SRP_MAXBUFFERSIZE;
> +-    if (params->props.maxbufsize && params->props.maxbufsize <
> out->maxbufsize)
> +-      out->maxbufsize =3D params->props.maxbufsize;
> +-
> +-    return SASL_OK;
> +-}
> +-
> +-static int srp_client_mech_new(void *glob_context
> __attribute__((unused)),
> +-                             sasl_client_params_t *params,
> +-                             void **conn_context)
> +-{
> +-    context_t *text;
> +-
> +-    /* holds state are in */
> +-    text =3D params->utils->malloc(sizeof(context_t));
> +-    if (text =3D=3D NULL) {
> +-      MEMERROR( params->utils );
> +-      return SASL_NOMEM;
> +-    }
> +-
> +-    memset(text, 0, sizeof(context_t));
> +-
> +-    text->state =3D 1;
> +-    text->utils =3D params->utils;
> +-
> +-    *conn_context =3D text;
> +-
> +-    return SASL_OK;
> +-}
> +-
> +-static int
> +-srp_client_mech_step1(context_t *text,
> +-                    sasl_client_params_t *params,
> +-                    const char *serverin __attribute__((unused)),
> +-                    unsigned serverinlen,
> +-                    sasl_interact_t **prompt_need,
> +-                    const char **clientout,
> +-                    unsigned *clientoutlen,
> +-                    sasl_out_params_t *oparams)
> +-{
> +-    const char *authid =3D NULL, *userid =3D NULL;
> +-    int auth_result =3D SASL_OK;
> +-    int pass_result =3D SASL_OK;
> +-    int user_result =3D SASL_OK;
> +-    int result;
> +-
> +-    /* Expect:
> +-     *   absolutely nothing
> +-     *
> +-     */
> +-    if (serverinlen > 0) {
> +-      SETERROR(params->utils, "Invalid input to first step of SRP\n");
> +-      return SASL_BADPROT;
> +-    }
> +-
> +-    /* try to get the authid */
> +-    if (oparams->authid=3D=3DNULL) {
> +-      auth_result =3D _plug_get_authid(params->utils, &authid,
> prompt_need);
> +-
> +-      if ((auth_result !=3D SASL_OK) && (auth_result !=3D SASL_INTERACT=
))
> +-          return auth_result;
> +-    }
> +-
> +-    /* try to get the userid */
> +-    if (oparams->user =3D=3D NULL) {
> +-      user_result =3D _plug_get_userid(params->utils, &userid,
> prompt_need);
> +-
> +-      if ((user_result !=3D SASL_OK) && (user_result !=3D SASL_INTERACT=
))
> +-          return user_result;
> +-    }
> +-
> +-    /* try to get the password */
> +-    if (text->password =3D=3D NULL) {
> +-      pass_result=3D_plug_get_password(params->utils, &text->password,
> +-                                     &text->free_password, prompt_need)=
;
> +-
> +-      if ((pass_result !=3D SASL_OK) && (pass_result !=3D SASL_INTERACT=
))
> +-          return pass_result;
> +-    }
> +-
> +-    /* free prompts we got */
> +-    if (prompt_need && *prompt_need) {
> +-      params->utils->free(*prompt_need);
> +-      *prompt_need =3D NULL;
> +-    }
> +-
> +-    /* if there are prompts not filled in */
> +-    if ((auth_result =3D=3D SASL_INTERACT) || (user_result =3D=3D SASL_=
INTERACT)
> ||
> +-      (pass_result =3D=3D SASL_INTERACT)) {
> +-      /* make the prompt list */
> +-      result =3D
> +-          _plug_make_prompts(params->utils, prompt_need,
> +-                             user_result =3D=3D SASL_INTERACT ?
> +-                             "Please enter your authorization name" :
> NULL,
> +-                             NULL,
> +-                             auth_result =3D=3D SASL_INTERACT ?
> +-                             "Please enter your authentication name" :
> NULL,
> +-                             NULL,
> +-                             pass_result =3D=3D SASL_INTERACT ?
> +-                             "Please enter your password" : NULL, NULL,
> +-                             NULL, NULL, NULL,
> +-                             NULL, NULL, NULL);
> +-      if (result !=3D SASL_OK) return result;
> +-
> +-      return SASL_INTERACT;
> +-    }
> +-
> +-    if (!userid || !*userid) {
> +-      result =3D params->canon_user(params->utils->conn, authid, 0,
> +-                                  SASL_CU_AUTHID | SASL_CU_AUTHZID,
> oparams);
> +-    }
> +-    else {
> +-      result =3D params->canon_user(params->utils->conn, authid, 0,
> +-                                  SASL_CU_AUTHID, oparams);
> +-      if (result !=3D SASL_OK) return result;
> +-
> +-      result =3D params->canon_user(params->utils->conn, userid, 0,
> +-                                  SASL_CU_AUTHZID, oparams);
> +-    }
> +-    if (result !=3D SASL_OK) return result;
> +-
> +-    /* Send out:
> +-     *
> +-     * U - authentication identity
> +-     * I - authorization identity
> +-     * sid - previous session id
> +-     * cn - client nonce
> +-     *
> +-     * { utf8(U) utf8(I) utf8(sid) os(cn) }
> +-     */
> +-    result =3D MakeBuffer(text->utils, &text->out_buf, &text->out_buf_l=
en,
> +-                      clientoutlen, "%s%s%s%o",
> +-                      (char *) oparams->authid, (char *) oparams->user,
> +-                      "", 0, "");
> +-    if (result) {
> +-      params->utils->log(NULL, SASL_LOG_ERR, "Error making output
> buffer\n");
> +-      goto cleanup;
> +-    }
> +-    *clientout =3D text->out_buf;
> +-
> +-    text->state =3D 2;
> +-
> +-    result =3D SASL_CONTINUE;
> +-
> +-  cleanup:
> +-
> +-    return result;
> +-}
> +-
> +-static int
> +-srp_client_mech_step2(context_t *text,
> +-                    sasl_client_params_t *params,
> +-                    const char *serverin,
> +-                    unsigned serverinlen,
> +-                    sasl_interact_t **prompt_need
> __attribute__((unused)),
> +-                    const char **clientout,
> +-                    unsigned *clientoutlen,
> +-                    sasl_out_params_t *oparams)
> +-{
> +-    int result;
> +-    char reuse;
> +-    srp_options_t server_opts;
> +-
> +-    /* Expect:
> +-     *
> +-     *  { 0x00 mpi(N) mpi(g) os(s) mpi(B) utf8(L) }
> +-     */
> +-    result =3D UnBuffer(params->utils, serverin, serverinlen,
> +-                    "%c%m%m%o%m%s", &reuse, &text->N, &text->g,
> +-                    &text->saltlen, &text->salt, &text->B,
> +-                    &text->server_options);
> +-    if (result) {
> +-      params->utils->seterror(params->utils->conn, 0,
> +-                              "Error UnBuffering input in step 2");
> +-      goto cleanup;
> +-    }
> +-
> +-    /* Check N and g to see if they are one of the recommended pairs */
> +-    result =3D check_N_and_g(params->utils, text->N, text->g);
> +-    if (result) {
> +-      params->utils->log(NULL, SASL_LOG_ERR,
> +-                         "Values of 'N' and 'g' are not recommended\n")=
;
> +-      goto cleanup;
> +-    }
> +-
> +-    /* Per [SRP]: reject B <=3D 0, B >=3D N */
> +-    if (BigIntCmpWord(text->B, 0) <=3D 0 || BN_cmp(text->B, text->N) >=
=3D 0)
> {
> +-      SETERROR(params->utils, "Illegal value for 'B'\n");
> +-      result =3D SASL_BADPROT;
> +-      goto cleanup;
> +-    }
> +-
> +-    /* parse server options */
> +-    memset(&server_opts, 0, sizeof(srp_options_t));
> +-    result =3D ParseOptions(params->utils, text->server_options,
> &server_opts, 0);
> +-    if (result) {
> +-      params->utils->log(NULL, SASL_LOG_ERR,
> +-                         "Error parsing SRP server options\n");
> +-      goto cleanup;
> +-    }
> +-
> +-    /* Create o */
> +-    result =3D CreateClientOpts(params, &server_opts, &text->client_opt=
s);
> +-    if (result) {
> +-      params->utils->log(NULL, SASL_LOG_ERR,
> +-                         "Error creating client options\n");
> +-      goto cleanup;
> +-    }
> +-
> +-    result =3D OptionsToString(params->utils, &text->client_opts,
> +-                           &text->client_options);
> +-    if (result) {
> +-      params->utils->log(NULL, SASL_LOG_ERR,
> +-                         "Error converting client options to an option
> string\n");
> +-      goto cleanup;
> +-    }
> +-
> +-    result =3D SetMDA(&text->client_opts, text);
> +-    if (result) {
> +-      params->utils->seterror(params->utils->conn, 0,
> +-                              "Error setting MDA");
> +-      goto cleanup;
> +-    }
> +-
> +-    /* Calculate A */
> +-    result =3D CalculateA(text, text->N, text->g, &text->a, &text->A);
> +-    if (result) {
> +-      params->utils->seterror(params->utils->conn, 0,
> +-                              "Error calculating A");
> +-      return result;
> +-    }
> +-
> +-    /* Calculate shared context key K */
> +-    result =3D ClientCalculateK(text, text->salt, text->saltlen,
> +-                            (char *) oparams->authid,
> +-                            text->password->data, text->password->len,
> +-                            text->N, text->g, text->a, text->A, text->B=
,
> +-                            text->K, &text->Klen);
> +-    if (result) {
> +-      params->utils->log(NULL, SASL_LOG_ERR,
> +-                         "Error creating K\n");
> +-      goto cleanup;
> +-    }
> +-
> +-    /* Calculate M1 (client evidence) */
> +-    result =3D CalculateM1(text, text->N, text->g, (char *)
> oparams->authid,
> +-                       text->salt, text->saltlen, text->A, text->B,
> +-                       text->K, text->Klen, (char *) oparams->user,
> +-                       text->server_options, text->M1, &text->M1len);
> +-    if (result) {
> +-      params->utils->log(NULL, SASL_LOG_ERR,
> +-                         "Error creating M1\n");
> +-      goto cleanup;
> +-    }
> +-
> +-    /* Create cIV (client initial vector) */
> +-    text->utils->rand(text->utils->rpool, (char *) text->cIV,
> sizeof(text->cIV));
> +-
> +-    /* Send out:
> +-     *
> +-     * A - client's public key
> +-     * M1 - client evidence
> +-     * o - client option list
> +-     * cIV - client initial vector
> +-     *
> +-     * { mpi(A) os(M1) utf8(o) os(cIV) }
> +-     */
> +-    result =3D MakeBuffer(text->utils, &text->out_buf, &text->out_buf_l=
en,
> +-                      clientoutlen, "%m%o%s%o",
> +-                      text->A, text->M1len, text->M1,
> text->client_options,
> +-                      sizeof(text->cIV), text->cIV);
> +-    if (result) {
> +-      params->utils->log(NULL, SASL_LOG_ERR, "Error making output
> buffer\n");
> +-      goto cleanup;
> +-    }
> +-    *clientout =3D text->out_buf;
> +-
> +-    text->state =3D 3;
> +-
> +-    result =3D SASL_CONTINUE;
> +-
> +-  cleanup:
> +-
> +-    return result;
> +-}
> +-
> +-static int
> +-srp_client_mech_step3(context_t *text,
> +-                    sasl_client_params_t *params,
> +-                    const char *serverin,
> +-                    unsigned serverinlen,
> +-                    sasl_interact_t **prompt_need
> __attribute__((unused)),
> +-                    const char **clientout __attribute__((unused)),
> +-                    unsigned *clientoutlen __attribute__((unused)),
> +-                    sasl_out_params_t *oparams)
> +-{
> +-    int result;
> +-    unsigned char *M2 =3D NULL, *sIV =3D NULL; /* don't free */
> +-    char *sid =3D NULL;
> +-    unsigned int M2len, sIVlen;
> +-    uint32 ttl;
> +-    unsigned int i;
> +-    unsigned char myM2[EVP_MAX_MD_SIZE];
> +-    unsigned int myM2len;
> +-
> +-    /* Expect:
> +-     *
> +-     * M2 - server evidence
> +-     * sIV - server initial vector
> +-     * sid - session id
> +-     * ttl - time to live
> +-     *
> +-     *   { os(M2) os(sIV) utf8(sid) uint(ttl) }
> +-     */
> +-    result =3D UnBuffer(params->utils, serverin, serverinlen,
> +-                    "%-o%-o%s%u", &M2len, &M2, &sIVlen, &sIV,
> +-                    &sid, &ttl);
> +-    if (result) {
> +-      params->utils->seterror(params->utils->conn, 0,
> +-                              "Error UnBuffering input in step 3");
> +-      goto cleanup;
> +-    }
> +-
> +-    /* calculate our own M2 */
> +-    result =3D CalculateM2(text, text->A, text->M1, text->M1len,
> +-                       text->K, text->Klen, (char *) oparams->user,
> +-                       text->client_options, "", 0,
> +-                       myM2, &myM2len);
> +-    if (result) {
> +-      params->utils->log(NULL, SASL_LOG_ERR,
> +-                         "Error calculating our own M2 (server
> evidence)\n");
> +-      goto cleanup;
> +-    }
> +-
> +-    /* compare to see if is server spoof */
> +-    if (myM2len !=3D M2len) {
> +-      SETERROR(params->utils, "SRP Server M2 length wrong\n");
> +-      result =3D SASL_BADSERV;
> +-      goto cleanup;
> +-    }
> +-
> +-
> +-    for (i =3D 0; i < myM2len; i++) {
> +-      if (M2[i] !=3D myM2[i]) {
> +-          SETERROR(params->utils,
> +-                   "SRP Server spoof detected. M2 incorrect\n");
> +-          result =3D SASL_BADSERV;
> +-          goto cleanup;
> +-      }
> +-    }
> +-
> +-    /*
> +-     * Send out: nothing
> +-     */
> +-
> +-    /* configure security layer */
> +-    result =3D LayerInit(&text->client_opts, text, oparams, sIV, text->=
cIV,
> +-                     params->props.maxbufsize);
> +-    if (result) {
> +-      params->utils->seterror(params->utils->conn, 0,
> +-                              "Error initializing security layer");
> +-      return result;
> +-    }
> +-
> +-    /* set oparams */
> +-    oparams->doneflag =3D 1;
> +-    oparams->param_version =3D 0;
> +-
> +-    result =3D SASL_OK;
> +-
> +-  cleanup:
> +-    if (sid) params->utils->free(sid);
> +-
> +-    return result;
> +-}
> +-
> +-static int srp_client_mech_step(void *conn_context,
> +-                              sasl_client_params_t *params,
> +-                              const char *serverin,
> +-                              unsigned serverinlen,
> +-                              sasl_interact_t **prompt_need,
> +-                              const char **clientout,
> +-                              unsigned *clientoutlen,
> +-                              sasl_out_params_t *oparams)
> +-{
> +-    context_t *text =3D (context_t *) conn_context;
> +-
> +-    params->utils->log(NULL, SASL_LOG_DEBUG,
> +-                     "SRP client step %d\n", text->state);
> +-
> +-    *clientout =3D NULL;
> +-    *clientoutlen =3D 0;
> +-
> +-    switch (text->state) {
> +-
> +-    case 1:
> +-      return srp_client_mech_step1(text, params, serverin, serverinlen,
> +-                                   prompt_need, clientout, clientoutlen=
,
> +-                                   oparams);
> +-
> +-    case 2:
> +-      return srp_client_mech_step2(text, params, serverin, serverinlen,
> +-                                   prompt_need, clientout, clientoutlen=
,
> +-                                   oparams);
> +-
> +-    case 3:
> +-      return srp_client_mech_step3(text, params, serverin, serverinlen,
> +-                                   prompt_need, clientout, clientoutlen=
,
> +-                                   oparams);
> +-
> +-    default:
> +-      params->utils->log(NULL, SASL_LOG_ERR,
> +-                         "Invalid SRP client step %d\n", text->state);
> +-      return SASL_FAIL;
> +-    }
> +-
> +-    return SASL_FAIL; /* should never get here */
> +-}
> +-
> +-
> +-static sasl_client_plug_t srp_client_plugins[] =3D
> +-{
> +-    {
> +-      "SRP",                          /* mech_name */
> +-      0,                              /* max_ssf */
> +-      SASL_SEC_NOPLAINTEXT
> +-      | SASL_SEC_NOANONYMOUS
> +-      | SASL_SEC_NOACTIVE
> +-      | SASL_SEC_NODICTIONARY
> +-      | SASL_SEC_FORWARD_SECRECY
> +-      | SASL_SEC_MUTUAL_AUTH,         /* security_flags */
> +-      SASL_FEAT_WANT_CLIENT_FIRST
> +-      | SASL_FEAT_ALLOWS_PROXY,       /* features */
> +-      NULL,                           /* required_prompts */
> +-      NULL,                           /* glob_context */
> +-      &srp_client_mech_new,           /* mech_new */
> +-      &srp_client_mech_step,          /* mech_step */
> +-      &srp_common_mech_dispose,       /* mech_dispose */
> +-      &srp_common_mech_free,          /* mech_free */
> +-      NULL,                           /* idle */
> +-      NULL,                           /* spare */
> +-      NULL                            /* spare */
> +-    }
> +-};
> +-
> +-int srp_client_plug_init(const sasl_utils_t *utils
> __attribute__((unused)),
> +-                       int maxversion,
> +-                       int *out_version,
> +-                       const sasl_client_plug_t **pluglist,
> +-                       int *plugcount,
> +-                       const char *plugname __attribute__((unused)))
> +-{
> +-    layer_option_t *opts;
> +-
> +-    if (maxversion < SASL_CLIENT_PLUG_VERSION) {
> +-      SETERROR(utils, "SRP version mismatch");
> +-      return SASL_BADVERS;
> +-    }
> +-
> +-    /* Add all digests and ciphers */
> +-    OpenSSL_add_all_algorithms();
> +-
> +-    /* See which digests we have available and set max_ssf accordingly =
*/
> +-    opts =3D digest_options;
> +-    while (opts->name) {
> +-      if (EVP_get_digestbyname(opts->evp_name)) {
> +-          opts->enabled =3D 1;
> +-
> +-          srp_client_plugins[0].max_ssf =3D opts->ssf;
> +-      }
> +-
> +-      opts++;
> +-    }
> +-
> +-    /* See which ciphers we have available and set max_ssf accordingly =
*/
> +-    opts =3D cipher_options;
> +-    while (opts->name) {
> +-      if (EVP_get_cipherbyname(opts->evp_name)) {
> +-          opts->enabled =3D 1;
> +-
> +-          if (opts->ssf > srp_client_plugins[0].max_ssf) {
> +-              srp_client_plugins[0].max_ssf =3D opts->ssf;
> +-          }
> +-      }
> +-
> +-      opts++;
> +-    }
> +-
> +-    *out_version =3D SASL_CLIENT_PLUG_VERSION;
> +-    *pluglist =3D srp_client_plugins;
> +-    *plugcount=3D1;
> +-
> +-    return SASL_OK;
> +-}
> +diff --git a/utils/Makefile.am b/utils/Makefile.am
> +index 99c49e1d..599d6c0c 100644
> +--- a/utils/Makefile.am
> ++++ b/utils/Makefile.am
> +@@ -43,7 +43,7 @@
> + ################################################################
> +
> + all_sasl_libs =3D ../lib/libsasl2.la $(SASL_DB_LIB) $(LIB_SOCKET)
> +-all_sasl_static_libs =3D ../lib/.libs/libsasl2.a $(SASL_DB_LIB)
> $(LIB_SOCKET) $(GSSAPIBASE_LIBS) $(GSSAPI_LIBS) $(SASL_KRB_LIB) $(LIB_DES=
)
> $(PLAIN_LIBS) $(SRP_LIBS) $(LIB_MYSQL) $(LIB_PGSQL) $(LIB_SQLITE)
> ++all_sasl_static_libs =3D ../lib/.libs/libsasl2.a $(SASL_DB_LIB)
> $(LIB_SOCKET) $(GSSAPIBASE_LIBS) $(GSSAPI_LIBS) $(SASL_KRB_LIB) $(LIB_DES=
)
> $(PLAIN_LIBS) $(LIB_MYSQL) $(LIB_PGSQL) $(LIB_SQLITE)
> +
> + sbin_PROGRAMS =3D @SASL_DB_UTILS@ @SMTPTEST_PROGRAM@ pluginviewer
> + EXTRA_PROGRAMS =3D saslpasswd2 sasldblistusers2 testsuite testsuitestat=
ic
> smtptest pluginviewer
> +diff --git a/utils/saslpasswd2.8 b/utils/saslpasswd2.8
> +index d9838402..34a3cc62 100644
> +--- a/utils/saslpasswd2.8
> ++++ b/utils/saslpasswd2.8
> +@@ -80,7 +80,7 @@ Deletes the entry for the user.  This is mutually
> exclusive with the
> + .TP
> + .B -n
> + Don't set the plaintext \fIuserPassword\fR property for the user.  Only
> +-mechanism-specific secrets will be set (e.g. OTP, SCRAM, SRP)
> ++mechanism-specific secrets will be set (e.g. OTP, SCRAM)
> + .TP
> + .B -u domain
> + use
> +diff --git a/win32/include/config.h b/win32/include/config.h
> +index 0935054d..f8672d29 100755
> +--- a/win32/include/config.h
> ++++ b/win32/include/config.h
> +@@ -107,7 +107,6 @@ typedef int                    intptr_t;
> + #define STATIC_PLAIN 1
> + /* #define STATIC_SASLDB 1 */
> + #define STATIC_SCRAM 1
> +-/* #define STATIC_SRP 1 */
> + #endif
> +
> + /* ------------------------------------------------------------ */
> +diff --git a/win32/makeinit.ps1 b/win32/makeinit.ps1
> +index 7300ba44..1242ea76 100644
> +--- a/win32/makeinit.ps1
> ++++ b/win32/makeinit.ps1
> +@@ -1,4 +1,4 @@
> +-$mechanism =3D @("anonymous", "crammd5", "digestmd5", "scram", "gssapiv=
2",
> "kerberos4", "login", "ntlm", "otp", "passdss", "plain", "srp", "gs2")
> ++$mechanism =3D @("anonymous", "crammd5", "digestmd5", "scram", "gssapiv=
2",
> "kerberos4", "login", "ntlm", "otp", "passdss", "plain", "gs2")
> + $pluginsDir =3D "..\plugins\"
> +
> + for ($i =3D 0; $i -le $mechanism.Count - 1; $i++)
> +--
> +2.53.0
> +
> diff --git a/meta-oe/recipes-networking/cyrus-sasl/cyrus-sasl_2.1.28.bb
> b/meta-oe/recipes-networking/cyrus-sasl/cyrus-sasl_2.1.28.bb
> index 4f15a666ac..897be88f77 100644
> --- a/meta-oe/recipes-networking/cyrus-sasl/cyrus-sasl_2.1.28.bb
> +++ b/meta-oe/recipes-networking/cyrus-sasl/cyrus-sasl_2.1.28.bb
> @@ -21,6 +21,7 @@ SRC_URI =3D " \
>      file://0002-Fix-incompatible-pointer-types-error-with-gcc-15.patch \
>      file://0003-Add-compatibility-for-gcc-15-869.patch \
>
>  file://0001-style-convert-K-R-function-definitions-to-ANSI-C-sty.patch \
> +    file://CVE-2026-129483.patch \
>  "
>
>  UPSTREAM_CHECK_URI =3D "https://github.com/cyrusimap/cyrus-sasl/archives=
"
> --
> 2.35.5
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#133834):
> https://lists.openembedded.org/g/openembedded-devel/message/133834
> Mute This Topic: https://lists.openembedded.org/mt/122552987/3619737
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [
> ankur.tyagi85@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--00000000000098f9b30661d66bd0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-family:verdana,sans-serif">same as=C2=A0<a href=3D"https://lists.openembe=
dded.org/g/openembedded-devel/message/133430">https://lists.openembedded.or=
g/g/openembedded-devel/message/133430</a></div></div><br><div class=3D"gmai=
l_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Thu=
, Dec 3, 2026 at 12:52=E2=80=AFAM Lokesh, Poornima via openembedded-devel &=
lt;Poornima.Lokesh=3D<a href=3D"mailto:windriver.com@lists.openembedded.org=
">windriver.com@lists.openembedded.org</a>&gt; wrote:<br></div><blockquote =
class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px sol=
id rgb(204,204,204);padding-left:1ex">Cyrus SASL through 2.1.28 contains an=
 authentication bypass<br>
vulnerability in the SRP server mechanism because<br>
srp_server_mech_step2 does not reject client public values<br>
A that are multiples of N. Unauthenticated network clients<br>
can send A equal to N to force a zero shared secret, authenticating<br>
as any existing user without the password and learning session keys.<br>
<br>
Reference:<br>
[<a href=3D"https://nvd.nist.gov/vuln/detail/cve-2026-129483" rel=3D"norefe=
rrer" target=3D"_blank">https://nvd.nist.gov/vuln/detail/cve-2026-129483</a=
>]<br>
[<a href=3D"https://security-tracker.debian.org/tracker/CVE-2026-129483" re=
l=3D"noreferrer" target=3D"_blank">https://security-tracker.debian.org/trac=
ker/CVE-2026-129483</a>]<br>
<br>
Backport the patch to fix CVE-2026-129483<br>
[<a href=3D"https://github.com/cyrusimap/cyrus-sasl/commit/fb3724f43dc50247=
ff2bf02135457d6d77031654" rel=3D"noreferrer" target=3D"_blank">https://gith=
ub.com/cyrusimap/cyrus-sasl/commit/fb3724f43dc50247ff2bf02135457d6d77031654=
</a>]<br>
<br>
Signed-off-by: Poornima Lokesh &lt;<a href=3D"mailto:Poornima.Lokesh@windri=
ver.com" target=3D"_blank">Poornima.Lokesh@windriver.com</a>&gt;<br>
---<br>
Note: CVE-2026-129483.patch modifies CRLF files under docsrc/;<br>
please apply with &quot;git am --keep-cr&quot;.<br>
<br>
=C2=A0.../cyrus-sasl/CVE-2026-129483.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 | 3703 +++++++++++++++++<br>
=C2=A0.../cyrus-sasl/<a href=3D"http://cyrus-sasl_2.1.28.bb" rel=3D"norefer=
rer" target=3D"_blank">cyrus-sasl_2.1.28.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0|=C2=A0 =C2=A0 1 +<br>
=C2=A02 files changed, 3704 insertions(+)<br>
=C2=A0create mode 100644 meta-oe/recipes-networking/cyrus-sasl/cyrus-sasl/C=
VE-2026-129483.patch<br>
<br>
diff --git a/meta-oe/recipes-networking/cyrus-sasl/cyrus-sasl/CVE-2026-1294=
83.patch b/meta-oe/recipes-networking/cyrus-sasl/cyrus-sasl/CVE-2026-129483=
.patch<br>
new file mode 100644<br>
index 0000000000..6ec49f6fd5<br>
--- /dev/null<br>
+++ b/meta-oe/recipes-networking/cyrus-sasl/cyrus-sasl/CVE-2026-129483.patc=
h<br>
@@ -0,0 +1,3703 @@<br>
+From b6b21d75d4eb7ab4b4cb7487905132dfb4f5bce8 Mon Sep 17 00:00:00 2001<br>
+From: Ken Murchison &lt;<a href=3D"mailto:murch@fastmail.com" target=3D"_b=
lank">murch@fastmail.com</a>&gt;<br>
+Date: Thu, 12 Nov 2026 12:37:33 -0500<br>
+Subject: [PATCH] Remove the SRP plugin<br>
+<br>
+The SRP SASL mechanism was never standardized: it exists only as the<br>
+expired Internet-Draft draft-burdis-cat-srp-sasl and was never published<b=
r>
+as an RFC.=C2=A0 (The underlying SRP protocol is documented in RFC 2945 an=
d<br>
+RFC 5054, but those do not define a SASL mechanism.)<br>
+<br>
+Remove plugins/srp.c along with its autoconf options (--enable-srp,<br>
+--enable-srp-setpass), Automake/NTMakefile build rules, static plugin<br>
+hooks, init-file generation, and current documentation.<br>
+<br>
+Historical references (ChangeLog, release notes, doc/legacy) are left inta=
ct.<br>
+<br>
+Co-Authored-By: Claude Opus 5.5 &lt;<a href=3D"mailto:noreply@anthropic.co=
m" target=3D"_blank">noreply@anthropic.com</a>&gt;<br>
+Signed-off-by: Ken Murchison &lt;<a href=3D"mailto:murch@fastmail.com" tar=
get=3D"_blank">murch@fastmail.com</a>&gt;<br>
+<br>
+CVE: CVE-2026-129483<br>
+<br>
+Upstream-Status: Backport [<a href=3D"https://github.com/cyrusimap/cyrus-s=
asl/commit/fb3724f43dc50247ff2bf02135457d6d77031654" rel=3D"noreferrer" tar=
get=3D"_blank">https://github.com/cyrusimap/cyrus-sasl/commit/fb3724f43dc50=
247ff2bf02135457d6d77031654</a>]<br>
+<br>
+Signed-off-by: Poornima Lokesh &lt;<a href=3D"mailto:Poornima.Lokesh@windr=
iver.com" target=3D"_blank">Poornima.Lokesh@windriver.com</a>&gt;<br>
+---<br>
+ <a href=3D"http://configure.ac" rel=3D"noreferrer" target=3D"_blank">conf=
igure.ac</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A040 -<br>
+ docsrc/index.rst=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A0 2 +-<br>
+ docsrc/sasl/authentication_mechanisms.rst |=C2=A0 =C2=A011 -<br>
+ docsrc/sasl/components.rst=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 |=C2=A0 =C2=A0 6 +-<br>
+ docsrc/sasl/developer/plugprog.rst=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=
=A0 2 +-<br>
+ docsrc/sasl/faqs/rfcs.rst=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0|=C2=A0 =C2=A0 1 -<br>
+ docsrc/sasl/options.rst=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A011 +-<br>
+ docsrc/sasl/quickstart.rst=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 |=C2=A0 =C2=A0 1 -<br>
+ docsrc/sasl/resources.rst=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0|=C2=A0 =C2=A0 1 -<br>
+ docsrc/sasl/sysadmin.rst=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 |=C2=A0 =C2=A0 6 +-<br>
+ docsrc/sasl/upgrading.rst=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0|=C2=A0 =C2=A0 2 +-<br>
+ docsrc/sasl/windows.rst=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 7 +-<br>
+ lib/staticopen.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A0 8 -<br>
+ plugins/Makefile.am=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 7 +-<br>
+ plugins/NTMakefile=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A022 +-<br>
+ plugins/makeinit.sh=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 2 +-<br>
+ plugins/srp.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 3197 ---------------------<b=
r>
+ utils/Makefile.am=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 2 +-<br>
+ utils/saslpasswd2.8=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 2 +-<br>
+ win32/include/config.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A0 1 -<br>
+ win32/makeinit.ps1=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A0 2 +-<br>
+ 21 files changed, 22 insertions(+), 3311 deletions(-)<br>
+ delete mode 100644 plugins/srp.c<br>
+<br>
+diff --git a/<a href=3D"http://configure.ac" rel=3D"noreferrer" target=3D"=
_blank">configure.ac</a> b/<a href=3D"http://configure.ac" rel=3D"noreferre=
r" target=3D"_blank">configure.ac</a><br>
+index a6c994f5..bd268739 100644<br>
+--- a/<a href=3D"http://configure.ac" rel=3D"noreferrer" target=3D"_blank"=
>configure.ac</a><br>
++++ b/<a href=3D"http://configure.ac" rel=3D"noreferrer" target=3D"_blank"=
>configure.ac</a><br>
+@@ -453,46 +453,6 @@ else<br>
+=C2=A0 =C2=A0AC_MSG_RESULT(disabled)<br>
+ fi<br>
+ <br>
+-dnl SRP<br>
+-AC_ARG_ENABLE(srp, [=C2=A0 --enable-srp=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 enable SRP authentication [[no]] ],<br>
+-=C2=A0 srp=3D$enableval,<br>
+-=C2=A0 srp=3Dno)<br>
+-<br>
+-if test &quot;$with_openssl&quot; =3D no; then<br>
+-=C2=A0 AC_MSG_WARN(OpenSSL not found -- SRP will be disabled)<br>
+-=C2=A0 srp=3Dno<br>
+-fi<br>
+-<br>
+-AC_MSG_CHECKING(SRP)<br>
+-if test &quot;$srp&quot; !=3D no; then<br>
+-=C2=A0 AC_MSG_RESULT(enabled)<br>
+-=C2=A0 SRP_LIBS=3D&quot;-lcrypto $LIB_RSAREF&quot;<br>
+-<br>
+-=C2=A0 SASL_MECHS=3D&quot;$SASL_MECHS <a href=3D"http://libsrp.la" rel=3D=
"noreferrer" target=3D"_blank">libsrp.la</a>&quot;<br>
+-=C2=A0 if test &quot;$enable_static&quot; =3D yes; then<br>
+-=C2=A0 =C2=A0 SASL_STATIC_SRCS=3D&quot;$SASL_STATIC_SRCS \$(top_srcdir)/p=
lugins/srp.c&quot;<br>
+-=C2=A0 =C2=A0 SASL_STATIC_OBJS=3D&quot;$SASL_STATIC_OBJS srp.o&quot;<br>
+-=C2=A0 =C2=A0 AC_DEFINE(STATIC_SRP, [], [Link SRP Statically])<br>
+-=C2=A0 fi<br>
+-<br>
+-dnl srp_setpass support<br>
+-=C2=A0 AC_ARG_ENABLE(srp_setpass, [=C2=A0 --enable-srp-setpass=C2=A0 =C2=
=A0 enable setting SRP secrets with saslpasswd [[no]]],<br>
+-=C2=A0 =C2=A0 =C2=A0 srp_setpass=3D$enableval,<br>
+-=C2=A0 =C2=A0 =C2=A0 srp_setpass=3Dno)<br>
+-<br>
+-=C2=A0 AC_MSG_CHECKING(if we should enable setting SRP secrets with saslp=
asswd)<br>
+-=C2=A0 if test &quot;$srp_setpass&quot; !=3D no; then<br>
+-=C2=A0 =C2=A0 AC_MSG_RESULT(enabled)<br>
+-=C2=A0 =C2=A0 AC_DEFINE(DO_SRP_SETPASS, [], [should we support setpass() =
for SRP?])<br>
+-=C2=A0 else<br>
+-=C2=A0 =C2=A0 AC_MSG_RESULT(disabled)<br>
+-=C2=A0 fi<br>
+-<br>
+-=C2=A0 AC_SUBST(SRP_LIBS)<br>
+-else<br>
+-=C2=A0 AC_MSG_RESULT(disabled)<br>
+-fi<br>
+-<br>
+ dnl Kerberos based Mechanisms<br>
+ SASL_KERBEROS_V4_CHK<br>
+ SASL_GSSAPI_CHK<br>
+diff --git a/docsrc/index.rst b/docsrc/index.rst<br>
+index 87d5f26e..03b0470e 100644<br>
+--- a/docsrc/index.rst<br>
++++ b/docsrc/index.rst<br>
+@@ -18,7 +18,7 @@ Features<br>
+ --------<br>
+ Cyrus SASL provides a number of authentication plugins out of the box.<br=
>
+ <br>
+-=C2=A0 =C2=A0 Berkeley DB, GDBM, or NDBM (sasldb), PAM, MySQL, PostgreSQL=
, SQLite, LDAP, Active Directory (LDAP), DCE, Kerberos 4 and 5, proxied IMA=
P auth, getpwent, shadow, SIA, Courier Authdaemon, httpform, APOP and SASL =
mechanisms: ANONYMOUS, CRAM-MD5, DIGEST-MD5, EXTERNAL, GSSAPI, LOGIN, NTLM,=
 OTP, PASSDSS, PLAIN, SCRAM, SRP<br>
++=C2=A0 =C2=A0 Berkeley DB, GDBM, or NDBM (sasldb), PAM, MySQL, PostgreSQL=
, SQLite, LDAP, Active Directory (LDAP), DCE, Kerberos 4 and 5, proxied IMA=
P auth, getpwent, shadow, SIA, Courier Authdaemon, httpform, APOP and SASL =
mechanisms: ANONYMOUS, CRAM-MD5, DIGEST-MD5, EXTERNAL, GSSAPI, LOGIN, NTLM,=
 OTP, PASSDSS, PLAIN, SCRAM<br>
+ <br>
+ .. _SASL: <a href=3D"https://en.wikipedia.org/wiki/Simple_Authentication_=
and_Security_Layer" rel=3D"noreferrer" target=3D"_blank">https://en.wikiped=
ia.org/wiki/Simple_Authentication_and_Security_Layer</a><br>
+ <br>
+diff --git a/docsrc/sasl/authentication_mechanisms.rst b/docsrc/sasl/authe=
ntication_mechanisms.rst<br>
+index 2544ffd9..e3f31068 100644<br>
+--- a/docsrc/sasl/authentication_mechanisms.rst<br>
++++ b/docsrc/sasl/authentication_mechanisms.rst<br>
+@@ -109,15 +109,6 @@ SCRAM<br>
+ .. todo::<br>
+=C2=A0 =C2=A0 Content needed here<br>
+ <br>
+-SRP<br>
+----<br>
+-<br>
+-=C2=A0 * mda=3Dsha1,rmd160,md5<br>
+-=C2=A0 * confidentiality=3Ddes-ofb,des-ede-ofb,aes-128-ofb,bf-ofb,cast5-o=
fb,idea-ofb<br>
+-<br>
+-.. todo::<br>
+-=C2=A0 =C2=A0Content needed here<br>
+-<br>
+ Non-SASL Authentication<br>
+ -----------------------<br>
+ <br>
+@@ -165,8 +156,6 @@ of the mechanisms provided by the Cyrus SASL Library.<=
br>
+ +-------------+---------+---------+----------+--------+---------+--------=
+------+--------+-----------+--------------+----------+-------+------+-----=
-+<br>
+ | SCRAM=C2=A0 =C2=A0 =C2=A0 =C2=A0| 0=C2=A0 =C2=A0 =C2=A0 =C2=A0| X=C2=A0=
 =C2=A0 =C2=A0 =C2=A0| X=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 |=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| X=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
=C2=A0 =C2=A0 | X=C2=A0 =C2=A0 =C2=A0 | X=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
|=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | X=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 | X=C2=A0 =C2=A0 =C2=A0| X=C2=A0 =C2=A0 | X=C2=A0 =C2=A0 |<br>
+ +-------------+---------+---------+----------+--------+---------+--------=
+------+--------+-----------+--------------+----------+-------+------+-----=
-+<br>
+-| SRP=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 128=C2=A0 =C2=A0 =C2=A0| X=C2=A0=
 =C2=A0 =C2=A0 =C2=A0| X=C2=A0 =C2=A0 =C2=A0 =C2=A0 | X=C2=A0 =C2=A0 =C2=A0=
 | X=C2=A0 =C2=A0 =C2=A0 =C2=A0| X=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A0 =C2=
=A0 | X=C2=A0 =C2=A0 =C2=A0 | X=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | X=C2=A0 =C2=A0 =C2=A0 =C2=A0 | =
X=C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A0 =C2=A0 |<br>
+-+-------------+---------+---------+----------+--------+---------+--------=
+------+--------+-----------+--------------+----------+-------+------+-----=
-+<br>
+ <br>
+ ..=C2=A0 Helpfully generated=C2=A0 from <a href=3D"http://www.tablesgener=
ator.com/text_tables#" rel=3D"noreferrer" target=3D"_blank">http://www.tabl=
esgenerator.com/text_tables#</a><br>
+ <br>
+diff --git a/docsrc/sasl/components.rst b/docsrc/sasl/components.rst<br>
+index 72d563fe..09db9fa8 100644<br>
+--- a/docsrc/sasl/components.rst<br>
++++ b/docsrc/sasl/components.rst<br>
+@@ -99,7 +99,7 @@ Plugins: SASL Mechanisms<br>
+ ------------------------<br>
+ <br>
+ The simplest types of plugins to understand are those which provide<br>
+-SASL mechanisms, such as CRAM-MD5, DIGEST-MD5, GSSAPI, PLAIN, SCRAM, SRP,=
 and so on.<br>
++SASL mechanisms, such as CRAM-MD5, DIGEST-MD5, GSSAPI, PLAIN, SCRAM, and =
so on.<br>
+ These mechanisms take care of both server-side and client-side parts<br>
+ of the SASL negotiation.=C2=A0 If the given mechanism supports a security=
 layer<br>
+ (that is, makes guarantees about privacy or integrity of data after the<b=
r>
+@@ -125,13 +125,13 @@ Password Verification Mechanisms<br>
+=C2=A0 =C2=A0 =C2=A0of the password.<br>
+ Shared Secret Mechanisms<br>
+=C2=A0 =C2=A0 =C2=A0For these mechanisms,<br>
+-=C2=A0 =C2=A0 such as CRAM-MD5, DIGEST-MD5, OTP, SCRAM, and SRP,<br>
++=C2=A0 =C2=A0 such as CRAM-MD5, DIGEST-MD5, OTP and SCRAM,<br>
+=C2=A0 =C2=A0 =C2=A0there is a shared secret between the server and client=
 (e.g. a password).<br>
+=C2=A0 =C2=A0 =C2=A0However, in this case the password itself does not tra=
vel on the wire.<br>
+=C2=A0 =C2=A0 =C2=A0Instead, the client passes a server a token that prove=
s that it knows<br>
+=C2=A0 =C2=A0 =C2=A0the secret (without actually sending the secret across=
 the wire).<br>
+=C2=A0 =C2=A0 =C2=A0For these mechanisms, the server generally needs a pla=
intext equivalent of<br>
+-=C2=A0 =C2=A0 the secret to be in local storage (not true for SRP).<br>
++=C2=A0 =C2=A0 the secret to be in local storage.<br>
+ Kerberos Mechanisms<br>
+=C2=A0 =C2=A0 =C2=A0Kerberos mechanisms use a trusted<br>
+=C2=A0 =C2=A0 =C2=A0third party to authenticate the client.=C2=A0 These me=
chanisms don&#39;t require<br>
+diff --git a/docsrc/sasl/developer/plugprog.rst b/docsrc/sasl/developer/pl=
ugprog.rst<br>
+index 81b9952b..e9e0fad7 100644<br>
+--- a/docsrc/sasl/developer/plugprog.rst<br>
++++ b/docsrc/sasl/developer/plugprog.rst<br>
+@@ -157,7 +157,7 @@ setting \*serverout when the step function returns SAS=
L_OK.<br>
+=C2=A0 =C2=A0mechanisms which always send last (e.g. DIGEST-MD5), \*server=
out must<br>
+=C2=A0 =C2=A0point to the success data.<br>
+ * For mechanisms in which the server may or<br>
+-=C2=A0 may not send last (e.g. SRP), \*serverout must be set accordingly.=
<br>
++=C2=A0 may not send last (e.g. SCRAM), \*serverout must be set accordingl=
y.<br>
+ <br>
+ .. _plugprog-client:<br>
+ <br>
+diff --git a/docsrc/sasl/faqs/rfcs.rst b/docsrc/sasl/faqs/rfcs.rst<br>
+index 65a820c4..b27398b6 100644<br>
+--- a/docsrc/sasl/faqs/rfcs.rst<br>
++++ b/docsrc/sasl/faqs/rfcs.rst<br>
+@@ -21,7 +21,6 @@ RFCs and drafts<br>
+ * :rfc:`7613` - Preparation, Enforcement, and Comparison of International=
ized Strings Representing Usernames and Passwords<br>
+ * :rfc:`7677` - SCRAM-SHA-256 and SCRAM-SHA-256-PLUS: Simple Authenticati=
on and Security Layer (SASL) Mechanisms<br>
+ * :rfc:`7804` - Salted Challenge Response HTTP Authentication Mechanism<b=
r>
+-* `draft-burdis-cat-srp-sasl &lt;<a href=3D"https://tools.ietf.org/html/d=
raft-burdis-cat-srp-sasl-08" rel=3D"noreferrer" target=3D"_blank">https://t=
ools.ietf.org/html/draft-burdis-cat-srp-sasl-08</a>&gt;`_ - Secure Remote P=
assword SASL Mechanism (SRP)<br>
+ * `draft-ietf-sasl-crammd5 &lt;<a href=3D"https://tools.ietf.org/html/dra=
ft-ietf-sasl-crammd5" rel=3D"noreferrer" target=3D"_blank">https://tools.ie=
tf.org/html/draft-ietf-sasl-crammd5</a>&gt;`_ - The CRAM-MD5 SASL Mechanism=
 (CRAM-MD5)<br>
+ * `draft-murchison-sasl-login &lt;<a href=3D"https://tools.ietf.org/html/=
draft-murchison-sasl-login" rel=3D"noreferrer" target=3D"_blank">https://to=
ols.ietf.org/html/draft-murchison-sasl-login</a>&gt;`_ - The LOGIN SASL Mec=
hanism<br>
+ * `draft-newman-sasl-c-api &lt;<a href=3D"https://tools.ietf.org/html/dra=
ft-newman-sasl-c-api" rel=3D"noreferrer" target=3D"_blank">https://tools.ie=
tf.org/html/draft-newman-sasl-c-api</a>&gt;`_ - The SASL C API<br>
+diff --git a/docsrc/sasl/options.rst b/docsrc/sasl/options.rst<br>
+index ecea908f..a86ab1df 100644<br>
+--- a/docsrc/sasl/options.rst<br>
++++ b/docsrc/sasl/options.rst<br>
+@@ -33,7 +33,7 @@ SASL Library<br>
+=C2=A0 =C2=A0 authentication.=C2=A0 When set to &#39;noplain&#39;, only no=
n-plaintext secrets<br>
+=C2=A0 =C2=A0 will be written.=C2=A0 *Note that the only mechanisms (as cu=
rrently<br>
+=C2=A0 =C2=A0 implemented) which don&#39;t use plaintext secrets are<br>
+-=C2=A0 =C2=A0OTP, SCRAM and SRP.*<br>
++=C2=A0 =C2=A0OTP and SCRAM.*<br>
+ <br>
+=C2=A0 =C2=A0 Default: no<br>
+ <br>
+@@ -403,15 +403,6 @@ is a valid value for sql_select.<br>
+ <br>
+ <br>
+ <br>
+-SRP<br>
+-=3D=3D=3D<br>
+-<br>
+-.. option:: srp_mda [md5 | sha1 | rmd160]<br>
+-<br>
+-=C2=A0 =C2=A0Message digest algorithm for SRP calculations<br>
+-<br>
+-=C2=A0 =C2=A0Default: sha1<br>
+-<br>
+ Kerberos V4<br>
+ =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D<br>
+ <br>
+diff --git a/docsrc/sasl/quickstart.rst b/docsrc/sasl/quickstart.rst<br>
+index fab36b87..eb8337be 100644<br>
+--- a/docsrc/sasl/quickstart.rst<br>
++++ b/docsrc/sasl/quickstart.rst<br>
+@@ -28,7 +28,6 @@ this distribution:<br>
+ *=C2=A0 PASSDSS (requires OpenSSL libcrypto)<br>
+ *=C2=A0 PLAIN<br>
+ *=C2=A0 SCRAM (requires OpenSSL libcrypto)<br>
+-*=C2=A0 SRP (requires OpenSSL libcrypto)<br>
+ <br>
+ <br>
+ The library also supports storing user secrets in either a hash<br>
+diff --git a/docsrc/sasl/resources.rst b/docsrc/sasl/resources.rst<br>
+index 663dc473..eed7a37e 100644<br>
+--- a/docsrc/sasl/resources.rst<br>
++++ b/docsrc/sasl/resources.rst<br>
+@@ -9,7 +9,6 @@ Other Documentation &amp; Resources<br>
+ * `Using SASL: CMU&#39;s Cyrus SASL Library &lt;<a href=3D"http://www.ore=
illynet.com/pub/a/network/2002/04/30/sasl2.html" rel=3D"noreferrer" target=
=3D"_blank">http://www.oreillynet.com/pub/a/network/2002/04/30/sasl2.html</=
a>&gt;`_<br>
+ * `Information on SASL mechanisms, profiles, servers and clients implemen=
ting SASL &lt;<a href=3D"http://www.melnikov.ca/mel/devel/SASL_info.html" r=
el=3D"noreferrer" target=3D"_blank">http://www.melnikov.ca/mel/devel/SASL_i=
nfo.html</a>&gt;`_<br>
+ * `FAQ from Sendmail &lt;<a href=3D"http://www.sendmail.org/~ca/email/aut=
h.html" rel=3D"noreferrer" target=3D"_blank">http://www.sendmail.org/~ca/em=
ail/auth.html</a>&gt;`_<br>
+-* `The Secure Remote Password Protocol &lt;<a href=3D"http://www-cs-stude=
nts.stanford.edu/~tjw/srp/ndss.html" rel=3D"noreferrer" target=3D"_blank">h=
ttp://www-cs-students.stanford.edu/~tjw/srp/ndss.html</a>&gt;`_ paper by Th=
omas Wu<br>
+ * `TCL extensions for SASL &lt;<a href=3D"http://beepcore-tcl.sourceforge=
.net/tclsasl.html" rel=3D"noreferrer" target=3D"_blank">http://beepcore-tcl=
.sourceforge.net/tclsasl.html</a>&gt;`_<br>
+ *=C2=A0 `The NTLM Authentication Protocol &lt;<a href=3D"http://davenport=
.sourceforge.net/ntlm.html" rel=3D"noreferrer" target=3D"_blank">http://dav=
enport.sourceforge.net/ntlm.html</a>&gt;`_ (NTLM)<br>
+ * `Common Internet File System (CIFS) Technical Reference &lt;<a href=3D"=
http://www.snia.org/tech_activities/CIFS/CIFS-TR-1p00_FINAL.pdf" rel=3D"nor=
eferrer" target=3D"_blank">http://www.snia.org/tech_activities/CIFS/CIFS-TR=
-1p00_FINAL.pdf</a>&gt;`_ (SMB/NTLM)<br>
+diff --git a/docsrc/sasl/sysadmin.rst b/docsrc/sasl/sysadmin.rst<br>
+index 3fc80c72..8110ee7e 100644<br>
+--- a/docsrc/sasl/sysadmin.rst<br>
++++ b/docsrc/sasl/sysadmin.rst<br>
+@@ -302,7 +302,7 @@ The OTP mechanism<br>
+ <br>
+ The Cyrus SASL library also supports the One-Time-Password (OTP)<br>
+ mechanism.=C2=A0 This mechanism is similar to CRAM-MD5, DIGEST-MD5, SCRAM=
<br>
+-and SRP in that is uses a shared secret and a challenge/response exchange=
.<br>
++in that it uses a shared secret and a challenge/response exchange.<br>
+ However, OTP is more secure than the other shared secret mechanisms in<br=
>
+ that the secret is used to generate a sequence of one-time (single<br>
+ use) passwords which prevents reply attacks, and that secret need<br>
+@@ -403,8 +403,8 @@ I&#39;m having performance problems on each authentica=
tion, there is a noticeable sl<br>
+=C2=A0 =C2=A0 =C2=A0``config.h`` to be ``/dev/urandom`` and recompile<br>
+=C2=A0 =C2=A0 =C2=A0libsasl. ``/dev/urandom`` offers less secure random nu=
mbers but<br>
+=C2=A0 =C2=A0 =C2=A0should return immediately. The included mechanisms, be=
sides OTP and<br>
+-=C2=A0 =C2=A0 SRP, use random numbers only to generate nonces, so using<b=
r>
+-=C2=A0 =C2=A0 ``/dev/urandom`` is safe if you aren&#39;t using OTP or SRP=
.<br>
++=C2=A0 =C2=A0 use random numbers only to generate nonces, so using<br>
++=C2=A0 =C2=A0 ``/dev/urandom`` is safe if you aren&#39;t using OTP.<br>
+ <br>
+ <br>
+ I&#39;ve converted the sasldb database to the new format. Why can&#39;t a=
nybody authenticate?<br>
+diff --git a/docsrc/sasl/upgrading.rst b/docsrc/sasl/upgrading.rst<br>
+index 77025bd8..cb3b2b8a 100644<br>
+--- a/docsrc/sasl/upgrading.rst<br>
++++ b/docsrc/sasl/upgrading.rst<br>
+@@ -62,7 +62,7 @@ sasldb will compromise all services with the same passwo=
rds.=C2=A0 (This<br>
+ situation isn&#39;t significantly worse, cryptographically speaking, than=
<br>
+ the old method and allows the database to be easy to transition to<br>
+ another format, when the need arises.)=C2=A0 Mechanisms requiring a more<=
br>
+-secure password database backend (e.g. SRP) should implement their own<br=
>
++secure password database backend should implement their own<br>
+ or use alternate property names within sasldb.<br>
+ <br>
+ .. _coexist:<br>
+diff --git a/docsrc/sasl/windows.rst b/docsrc/sasl/windows.rst<br>
+index c498a501..300e3f5f 100644<br>
+--- a/docsrc/sasl/windows.rst<br>
++++ b/docsrc/sasl/windows.rst<br>
+@@ -124,18 +124,15 @@ You can either specify them on the command line or e=
dit the defaults in win32\co<br>
+ Specify &quot;NTLM=3D1&quot; parameter if you want to enable NTLM plugin.=
<br>
+ I.e. ``nmake /f NTMakefile NTLM=3D1``<br>
+ <br>
+-Specify &quot;SRP=3D1&quot; parameter if you want to enable SRP plugin.<b=
r>
+-You can also specify &quot;DO_SRP_SETPASS=3D1&quot; if you want to enable=
 SRP setpass functionality.<br>
+-<br>
+ Specify &quot;OTP=3D1&quot; parameter if you want to enable OTP plugin.<b=
r>
+ <br>
+-NTLM, SRP and OTP plugins depend on OpenSSL. You can either specify<br>
++NTLM and OTP plugins depend on OpenSSL. You can either specify<br>
+ ``OPENSSL_INCLUDE`` and ``OPENSSL_LIBPATH`` parameters on the command<br>
+ line or edit the defaults in win32\common.mak<br>
+ Note, that unless you are building one of those plugins, OpenSSL is not r=
equired!<br>
+ <br>
+ If you want to build multiple additional plugins at once, you can specify=
<br>
+-multiple parameters described above, for example ``nmake /f NTMakefile NT=
LM=3D1 SRP=3D1 OPT=3D1``<br>
++multiple parameters described above, for example ``nmake /f NTMakefile NT=
LM=3D1 OTP=3D1``<br>
+ <br>
+ Limitations<br>
+ -----------<br>
+diff --git a/lib/staticopen.h b/lib/staticopen.h<br>
+index d1983163..6c27a557 100644<br>
+--- a/lib/staticopen.h<br>
++++ b/lib/staticopen.h<br>
+@@ -116,10 +116,6 @@ extern SPECIFIC_CLIENT_PLUG_INIT_PROTO( otp );<br>
+ extern SPECIFIC_SERVER_PLUG_INIT_PROTO( plain );<br>
+ extern SPECIFIC_CLIENT_PLUG_INIT_PROTO( plain );<br>
+ #endif<br>
+-#ifdef STATIC_SRP<br>
+-extern SPECIFIC_SERVER_PLUG_INIT_PROTO( srp );<br>
+-extern SPECIFIC_CLIENT_PLUG_INIT_PROTO( srp );<br>
+-#endif<br>
+ #ifdef STATIC_SASLDB<br>
+ extern SPECIFIC_AUXPROP_PLUG_INIT_PROTO( sasldb );<br>
+ #endif<br>
+@@ -171,10 +167,6 @@ _sasl_plug_rec _sasl_static_plugins[] =3D {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0SPECIFIC_SERVER_PLUG_INIT( scram, &quot;=
SCRAM&quot; ),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0SPECIFIC_CLIENT_PLUG_INIT( scram, &quot;=
SCRAM&quot; ),<br>
+ #endif<br>
+-#ifdef STATIC_SRP<br>
+-=C2=A0 =C2=A0 =C2=A0 SPECIFIC_SERVER_PLUG_INIT( srp, &quot;SRP&quot; ),<b=
r>
+-=C2=A0 =C2=A0 =C2=A0 SPECIFIC_CLIENT_PLUG_INIT( srp, &quot;SRP&quot; ),<b=
r>
+-#endif<br>
+ #ifdef STATIC_SASLDB<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0SPECIFIC_AUXPROP_PLUG_INIT( sasldb, &quot;SASLD=
B&quot; ),<br>
+ #endif<br>
+diff --git a/plugins/Makefile.am b/plugins/Makefile.am<br>
+index 11d0e70e..6cc21eaa 100644<br>
+--- a/plugins/Makefile.am<br>
++++ b/plugins/Makefile.am<br>
+@@ -67,7 +67,7 @@ plugindir =3D @plugindir@<br>
+ plugin_LTLIBRARIES =3D @SASL_MECHS@<br>
+ <br>
+ EXTRA_LTLIBRARIES =3D <a href=3D"http://libplain.la" rel=3D"noreferrer" t=
arget=3D"_blank">libplain.la</a> <a href=3D"http://libanonymous.la" rel=3D"=
noreferrer" target=3D"_blank">libanonymous.la</a> <a href=3D"http://libkerb=
eros4.la" rel=3D"noreferrer" target=3D"_blank">libkerberos4.la</a> <a href=
=3D"http://libcrammd5.la" rel=3D"noreferrer" target=3D"_blank">libcrammd5.l=
a</a> \<br>
+-=C2=A0 =C2=A0 =C2=A0 <a href=3D"http://libgs2.la" rel=3D"noreferrer" targ=
et=3D"_blank">libgs2.la</a> <a href=3D"http://libgssapiv2.la" rel=3D"norefe=
rrer" target=3D"_blank">libgssapiv2.la</a> <a href=3D"http://libdigestmd5.l=
a" rel=3D"noreferrer" target=3D"_blank">libdigestmd5.la</a> <a href=3D"http=
://liblogin.la" rel=3D"noreferrer" target=3D"_blank">liblogin.la</a> <a hre=
f=3D"http://libsrp.la" rel=3D"noreferrer" target=3D"_blank">libsrp.la</a> <=
a href=3D"http://libotp.la" rel=3D"noreferrer" target=3D"_blank">libotp.la<=
/a> \<br>
++=C2=A0 =C2=A0 =C2=A0 <a href=3D"http://libgs2.la" rel=3D"noreferrer" targ=
et=3D"_blank">libgs2.la</a> <a href=3D"http://libgssapiv2.la" rel=3D"norefe=
rrer" target=3D"_blank">libgssapiv2.la</a> <a href=3D"http://libdigestmd5.l=
a" rel=3D"noreferrer" target=3D"_blank">libdigestmd5.la</a> <a href=3D"http=
://liblogin.la" rel=3D"noreferrer" target=3D"_blank">liblogin.la</a> <a hre=
f=3D"http://libotp.la" rel=3D"noreferrer" target=3D"_blank">libotp.la</a> \=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0<a href=3D"http://libscram.la" rel=3D"noreferre=
r" target=3D"_blank">libscram.la</a> <a href=3D"http://libntlm.la" rel=3D"n=
oreferrer" target=3D"_blank">libntlm.la</a> <a href=3D"http://libpassdss.la=
" rel=3D"noreferrer" target=3D"_blank">libpassdss.la</a> <a href=3D"http://=
libsasldb.la" rel=3D"noreferrer" target=3D"_blank">libsasldb.la</a> <a href=
=3D"http://libsql.la" rel=3D"noreferrer" target=3D"_blank">libsql.la</a> <a=
 href=3D"http://libldapdb.la" rel=3D"noreferrer" target=3D"_blank">libldapd=
b.la</a><br>
+ <br>
+ libplain_la_SOURCES =3D plain.c plain_init.c<br>
+@@ -106,9 +106,6 @@ liblogin_la_SOURCES =3D login.c login_init.c<br>
+ liblogin_la_DEPENDENCIES =3D $(COMPAT_OBJS) $(PLUGIN_COMMON_OBJS)<br>
+ liblogin_la_LIBADD =3D $(PLAIN_LIBS) $(LIB_SOCKET) $(COMPAT_OBJS) $(PLUGI=
N_COMMON_OBJS)<br>
+ <br>
+-libsrp_la_SOURCES =3D srp.c srp_init.c<br>
+-libsrp_la_DEPENDENCIES =3D $(COMPAT_OBJS) $(PLUGIN_COMMON_OBJS) $(CRYPTO_=
COMPAT_OBJS)<br>
+-libsrp_la_LIBADD =3D $(SRP_LIBS) $(LIB_SOCKET) $(COMPAT_OBJS) $(PLUGIN_CO=
MMON_OBJS) $(CRYPTO_COMPAT_OBJS)<br>
+ <br>
+ libotp_la_SOURCES =3D otp.c otp_init.c otp.h<br>
+ libotp_la_DEPENDENCIES =3D $(COMPAT_OBJS) $(PLUGIN_COMMON_OBJS)<br>
+@@ -141,7 +138,7 @@ libsql_la_LIBADD =3D $(COMPAT_OBJS) $(PLUGIN_COMMON_OB=
JS)<br>
+ # Instructions for making the _init files<br>
+ <br>
+ init_src=3Danonymous_init.c crammd5_init.c digestmd5_init.c scram_init.c =
gs2_init.c gssapiv2_init.c \<br>
+-kerberos4_init.c login_init.c plain_init.c srp_init.c otp_init.c ntlm_ini=
t.c \<br>
++kerberos4_init.c login_init.c plain_init.c otp_init.c ntlm_init.c \<br>
+ passdss_init.c sasldb_init.c sql_init.c ldapdb_init.c<br>
+ <br>
+ <br>
+diff --git a/plugins/NTMakefile b/plugins/NTMakefile<br>
+index 554e9363..d4f8167a 100755<br>
+--- a/plugins/NTMakefile<br>
++++ b/plugins/NTMakefile<br>
+@@ -12,13 +12,6 @@ PLUGINS_EXT=3D<br>
+ PLUGINS_EXT=3D$(PLUGINS_EXT) saslGSSAPI.dll<br>
+ !ENDIF <br>
+ <br>
+-!IF &quot;$(SRP)&quot; =3D=3D &quot;1&quot;<br>
+-PLUGINS_EXT=3D$(PLUGINS_EXT) saslSRP.dll<br>
+-!IF &quot;$(DO_SRP_SETPASS)&quot; =3D=3D &quot;1&quot;<br>
+-SRP_FLAGS=3D/DDO_SRP_SETPASS=3D1<br>
+-!ENDIF <br>
+-!ENDIF <br>
+-<br>
+ !IF &quot;$(OTP)&quot; =3D=3D &quot;1&quot;<br>
+ PLUGINS_EXT=3D$(PLUGINS_EXT) saslOTP.dll<br>
+ !ENDIF<br>
+@@ -51,7 +44,7 @@ PLUGINS=3DsaslANONYMOUS.dll \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0$(PLUGINS_EXT) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0saslSASLDB.dll<br>
+ <br>
+-generated_rc=3DsaslANONYMOUS.rc saslPLAIN.rc saslCRAMMD5.rc saslDIGESTMD5=
.rc saslLOGIN.rc saslNTLM.rc saslSCRAM.rc saslGSSAPI.rc saslSRP.rc saslOTP.=
rc saslSASLDB.rc saslSQLITE.rc saslLDAPDB.rc<br>
++generated_rc=3DsaslANONYMOUS.rc saslPLAIN.rc saslCRAMMD5.rc saslDIGESTMD5=
.rc saslLOGIN.rc saslNTLM.rc saslSCRAM.rc saslGSSAPI.rc saslOTP.rc saslSASL=
DB.rc saslSQLITE.rc saslLDAPDB.rc<br>
+ <br>
+ # WS2tcpip.h included in Visual Studio 7 provides getaddrinfo, ...<br>
+ # emulation on Windows, so there is no need to build getaddrinfo.c<br>
+@@ -86,8 +79,6 @@ saslNTLM_out =3D saslNTLM.dll saslNTLM.exp saslNTLM.lib<=
br>
+ saslGSSAPI_objs =3D gssapi.obj gssapiv2_init.obj $(common_objs)<br>
+ saslGSSAPI_out =3D saslGSSAPI.dll saslGSSAPI.exp saslGSSAPI.lib<br>
+ <br>
+-saslSRP_objs =3D srp.obj srp_init.obj $(common_objs)<br>
+-saslSRP_out =3D saslSRP.dll saslSRP.exp saslSRP.lib<br>
+ <br>
+ saslOTP_objs =3D otp.obj otp_init.obj $(common_objs)<br>
+ saslOTP_out =3D saslOTP.dll saslOTP.exp saslOTP.lib<br>
+@@ -145,8 +136,8 @@ SCRAM_FLAGS=3D/DHAVE_SHA512=3D1<br>
+ saslSASLDB_objs =3D sasldb.obj sasldb_init.obj $(libsasldb_objs) $(common=
_objs)<br>
+ saslSASLDB_out =3D saslSASLDB.dll saslSASLDB.exp saslSASLDB.lib<br>
+ <br>
+-all_objs =3D $(saslANONYMOUS_objs) $(saslPLAIN_objs) $(saslCRAMMD5_objs) =
$(saslDIGESTMD5_objs) $(saslLOGIN_objs) $(saslSCRAM_objs) $(saslNTLM_objs) =
$(saslGSSAPI_objs) $(saslSRP_objs) $(saslOTP_objs) $(saslSASLDB_objs) $(sas=
lSQL_objs) $(saslLDAPDB_objs)<br>
+-all_out =3D $(saslANONYMOUS_out) $(saslPLAIN_out) $(saslCRAMMD5_out) $(sa=
slDIGESTMD5_out) $(saslLOGIN_out) $(saslSCRAM_out) $(saslNTLM_out) $(saslGS=
SAPI_out) $(saslSRP_out) $(saslOTP_out) $(saslSASLDB_out) $(saslSQL_out) $(=
saslLDAPDB_out)<br>
++all_objs =3D $(saslANONYMOUS_objs) $(saslPLAIN_objs) $(saslCRAMMD5_objs) =
$(saslDIGESTMD5_objs) $(saslLOGIN_objs) $(saslSCRAM_objs) $(saslNTLM_objs) =
$(saslGSSAPI_objs) $(saslOTP_objs) $(saslSASLDB_objs) $(saslSQL_objs) $(sas=
lLDAPDB_objs)<br>
++all_out =3D $(saslANONYMOUS_out) $(saslPLAIN_out) $(saslCRAMMD5_out) $(sa=
slDIGESTMD5_out) $(saslLOGIN_out) $(saslSCRAM_out) $(saslNTLM_out) $(saslGS=
SAPI_out) $(saslOTP_out) $(saslSASLDB_out) $(saslSQL_out) $(saslLDAPDB_out)=
<br>
+ <br>
+ # LIBSASL_EXPORTS is required to export additional DB routines from sasld=
b<br>
+ DB_FLAGS =3D /I &quot;$(DB_INCLUDE)&quot; /I &quot;..\sasldb&quot; /D &qu=
ot;LIBSASL_EXPORTS&quot; /D &quot;KEEP_DB_OPEN&quot;<br>
+@@ -155,7 +146,7 @@ DB_FLAGS =3D /I &quot;$(DB_INCLUDE)&quot; /I &quot;..\=
sasldb&quot; /D &quot;LIBSASL_EXPORTS&quot; /D &quot;KEEP_DB_OP<br>
+ EXTRA_FLAGS =3D /D TARGET_WIN_SYSTEM=3D$(TARGET_WIN_SYSTEM) $(EXTRA_FLAGS=
)<br>
+ !ENDIF<br>
+ <br>
+-EXTRA_FLAGS=3D$(EXTRA_FLAGS) $(DB_FLAGS) $(OPENSSL_FLAGS) $(GSS_FLAGS) $(=
SRP_FLAGS) $(SQL_FLAGS) $(DIGEST_FLAGS) $(CRAM_FLAGS) $(SCRAM_FLAGS) $(LDAP=
_FLAGS)<br>
++EXTRA_FLAGS=3D$(EXTRA_FLAGS) $(DB_FLAGS) $(OPENSSL_FLAGS) $(GSS_FLAGS) $(=
SQL_FLAGS) $(DIGEST_FLAGS) $(CRAM_FLAGS) $(SCRAM_FLAGS) $(LDAP_FLAGS)<br>
+ CPPFLAGS =3D /I &quot;..\win32\include&quot; /I &quot;.&quot; /I &quot;..=
\include&quot; /I &quot;..\common&quot; $(EXTRA_FLAGS) /D &quot;_WIN32&quot=
; $(COMMON_CPPFLAGS)<br>
+ <br>
+ OPENSSL_LIBS=3D&quot;/libpath:$(OPENSSL_LIBPATH)&quot;<br>
+@@ -234,11 +225,6 @@ saslGSSAPI.dll: $(saslGSSAPI_objs) saslGSSAPI.res<br>
+ &lt;&lt;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0IF EXIST $@.manifest mt -manifest $@.manifest -=
outputresource:$@;2<br>
+ <br>
+-saslSRP.dll: $(saslSRP_objs) saslSRP.res<br>
+-=C2=A0 =C2=A0 =C2=A0 $(LINK32DLL) @&lt;&lt; $(OPENSSL_LIBS) $(LINK32DLL_F=
LAGS) /out:&quot;saslSRP.dll&quot; /implib:&quot;saslSRP.lib&quot; $(saslSR=
P_objs) saslSRP.res<br>
+-&lt;&lt;<br>
+-=C2=A0 =C2=A0 =C2=A0 IF EXIST $@.manifest mt -manifest $@.manifest -outpu=
tresource:$@;2<br>
+-<br>
+ saslOTP.dll: $(saslOTP_objs) saslOTP.res<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0$(LINK32DLL) @&lt;&lt; $(OPENSSL_LIBS) $(LINK32=
DLL_FLAGS) /out:&quot;saslOTP.dll&quot; /implib:&quot;saslOTP.lib&quot; $(s=
aslOTP_objs) saslOTP.res<br>
+ &lt;&lt;<br>
+diff --git a/plugins/makeinit.sh b/plugins/makeinit.sh<br>
+index 3131877a..79659848 100644<br>
+--- a/plugins/makeinit.sh<br>
++++ b/plugins/makeinit.sh<br>
+@@ -1,6 +1,6 @@<br>
+ plugin_init=3D&quot;$1&quot;<br>
+ # mechanism plugins<br>
+-for mech in anonymous crammd5 digestmd5 scram gssapiv2 kerberos4 login nt=
lm otp passdss plain srp gs2; do<br>
++for mech in anonymous crammd5 digestmd5 scram gssapiv2 kerberos4 login nt=
lm otp passdss plain gs2; do<br>
+=C2=A0 =C2=A0 =C2=A0if [ ${plugin_init} =3D &quot;${mech}_init.c&quot; ];t=
hen<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0echo &quot;<br>
+diff --git a/plugins/srp.c b/plugins/srp.c<br>
+deleted file mode 100644<br>
+index 7cf36c27..00000000<br>
+--- a/plugins/srp.c<br>
++++ /dev/null<br>
+@@ -1,3197 +0,0 @@<br>
+-/* SRP SASL plugin<br>
+- * Ken Murchison<br>
+- * Tim Martin=C2=A0 3/17/00<br>
+- */<br>
+-/* <br>
+- * Copyright (c) 1998-2016 Carnegie Mellon University.=C2=A0 All rights r=
eserved.<br>
+- *<br>
+- * Redistribution and use in source and binary forms, with or without<br>
+- * modification, are permitted provided that the following conditions<br>
+- * are met:<br>
+- *<br>
+- * 1. Redistributions of source code must retain the above copyright<br>
+- *=C2=A0 =C2=A0 notice, this list of conditions and the following disclai=
mer. <br>
+- *<br>
+- * 2. Redistributions in binary form must reproduce the above copyright<b=
r>
+- *=C2=A0 =C2=A0 notice, this list of conditions and the following disclai=
mer in<br>
+- *=C2=A0 =C2=A0 the documentation and/or other materials provided with th=
e<br>
+- *=C2=A0 =C2=A0 distribution.<br>
+- *<br>
+- * 3. The name &quot;Carnegie Mellon University&quot; must not be used to=
<br>
+- *=C2=A0 =C2=A0 endorse or promote products derived from this software wi=
thout<br>
+- *=C2=A0 =C2=A0 prior written permission. For permission or any other leg=
al<br>
+- *=C2=A0 =C2=A0 details, please contact=C2=A0 <br>
+- *=C2=A0 =C2=A0 =C2=A0 Carnegie Mellon University<br>
+- *=C2=A0 =C2=A0 =C2=A0 Center for Technology Transfer and Enterprise Crea=
tion<br>
+- *=C2=A0 =C2=A0 =C2=A0 4615 Forbes Avenue<br>
+- *=C2=A0 =C2=A0 =C2=A0 Suite 302<br>
+- *=C2=A0 =C2=A0 =C2=A0 Pittsburgh, PA=C2=A0 15213<br>
+- *=C2=A0 =C2=A0 =C2=A0 <a href=3D"tel:(412)%20268-7393" value=3D"+1412268=
7393" target=3D"_blank">(412) 268-7393</a>, fax: <a href=3D"tel:(412)%20268=
-7395" value=3D"+14122687395" target=3D"_blank">(412) 268-7395</a><br>
+- *=C2=A0 =C2=A0 =C2=A0 <a href=3D"mailto:innovation@andrew.cmu.edu" targe=
t=3D"_blank">innovation@andrew.cmu.edu</a><br>
+- *<br>
+- * 4. Redistributions of any form whatsoever must retain the following<br=
>
+- *=C2=A0 =C2=A0 acknowledgment:<br>
+- *=C2=A0 =C2=A0 &quot;This product includes software developed by Computi=
ng Services<br>
+- *=C2=A0 =C2=A0 =C2=A0at Carnegie Mellon University (<a href=3D"http://ww=
w.cmu.edu/computing/)" rel=3D"noreferrer" target=3D"_blank">http://www.cmu.=
edu/computing/)</a>.&quot;<br>
+- *<br>
+- * CARNEGIE MELLON UNIVERSITY DISCLAIMS ALL WARRANTIES WITH REGARD TO<br>
+- * THIS SOFTWARE, INCLUDING ALL IMPLIED WARRANTIES OF MERCHANTABILITY<br>
+- * AND FITNESS, IN NO EVENT SHALL CARNEGIE MELLON UNIVERSITY BE LIABLE<br=
>
+- * FOR ANY SPECIAL, INDIRECT OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES<br>
+- * WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN<br>
+- * AN ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING<br=
>
+- * OUT OF OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.<=
br>
+- */<br>
+-<br>
+-/*<br>
+- * Notes:<br>
+- *<br>
+- * - The authentication exchanges *should* be correct (per draft -08)<br>
+- *=C2=A0 =C2=A0but we won&#39;t know until we do some interop testing.<br=
>
+- *<br>
+- * - The security layers don&#39;t conform to draft -08:<br>
+- *=C2=A0 =C2=A0 o=C2=A0 We don&#39;t use eos() and os() elements in an SR=
P buffer, we send<br>
+- *=C2=A0 =C2=A0 =C2=A0 just the bare octets.<br>
+- *=C2=A0 =C2=A0 o=C2=A0 We don&#39;t yet use the PRNG() and KDF() primati=
ves described in<br>
+- *=C2=A0 =C2=A0 =C2=A0 =C2=A0section 5.1.<br>
+- *<br>
+- * - Are we using cIV and sIV correctly for encrypt/decrypt?<br>
+- *<br>
+- * - We don&#39;t implement fast reauth.<br>
+- */<br>
+-<br>
+-#include &lt;config.h&gt;<br>
+-#include &lt;assert.h&gt;<br>
+-#include &lt;ctype.h&gt;<br>
+-#include &lt;stdio.h&gt;<br>
+-#include &lt;limits.h&gt;<br>
+-#include &lt;stdarg.h&gt;<br>
+-<br>
+-#ifndef UINT32_MAX<br>
+-#define UINT32_MAX 4294967295U<br>
+-#endif<br>
+-<br>
+-#if UINT_MAX =3D=3D UINT32_MAX<br>
+-typedef unsigned int uint32;<br>
+-#elif ULONG_MAX =3D=3D UINT32_MAX<br>
+-typedef unsigned long uint32;<br>
+-#elif USHRT_MAX =3D=3D UINT32_MAX<br>
+-typedef unsigned short uint32;<br>
+-#else<br>
+-#error dont know what to use for uint32<br>
+-#endif<br>
+-<br>
+-/* for big number support */<br>
+-#include &lt;openssl/bn.h&gt;<br>
+-<br>
+-/* for digest and cipher support */<br>
+-#include &lt;openssl/evp.h&gt;<br>
+-#include &lt;openssl/hmac.h&gt;<br>
+-#include &lt;openssl/md5.h&gt;<br>
+-<br>
+-/* for legacy libcrypto support */<br>
+-#include &quot;crypto-compat.h&quot;<br>
+-<br>
+-#include &lt;sasl.h&gt;<br>
+-#define MD5_H=C2=A0 /* suppress internal MD5 */<br>
+-#include &lt;saslplug.h&gt;<br>
+-<br>
+-#include &quot;plugin_common.h&quot;<br>
+-<br>
+-#ifdef macintosh<br>
+-#include &lt;sasl_srp_plugin_decl.h&gt;<br>
+-#endif <br>
+-<br>
+-/*****************************=C2=A0 Common Section=C2=A0 ***************=
**************/<br>
+-<br>
+-/* Size limit of cipher block size */<br>
+-#define SRP_MAXBLOCKSIZE 16<br>
+-/* Size limit of SRP buffer */<br>
+-#define SRP_MAXBUFFERSIZE 2147483643UL<br>
+-<br>
+-#define DEFAULT_MDA=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;SHA-1&q=
uot;<br>
+-<br>
+-#define OPTION_MDA=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;mda=3D&=
quot;<br>
+-#define OPTION_REPLAY_DETECTION=C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;replay_de=
tection&quot;<br>
+-#define OPTION_INTEGRITY=C2=A0 =C2=A0 =C2=A0 &quot;integrity=3D&quot;<br>
+-#define OPTION_CONFIDENTIALITY=C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;confident=
iality=3D&quot;<br>
+-#define OPTION_MANDATORY=C2=A0 =C2=A0 =C2=A0 &quot;mandatory=3D&quot;<br>
+-#define OPTION_MAXBUFFERSIZE=C2=A0 &quot;maxbuffersize=3D&quot;<br>
+-<br>
+-/* Table of recommended Modulus (base 16) and Generator pairs */<br>
+-struct Ng {<br>
+-=C2=A0 =C2=A0 char *N;<br>
+-=C2=A0 =C2=A0 unsigned long g;<br>
+-} Ng_tab[] =3D {<br>
+-=C2=A0 =C2=A0 /* [264 bits] */<br>
+-=C2=A0 =C2=A0 { &quot;115B8B692E0E045692CF280B436735C77A5A9E8A9E7ED56C965=
F87DB5B2A2ECE3&quot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 2<br>
+-=C2=A0 =C2=A0 },<br>
+-=C2=A0 =C2=A0 /* [384 bits] */<br>
+-=C2=A0 =C2=A0 { &quot;8025363296FB943FCE54BE717E0E2958A02A9672EF561953B2B=
AA3BAACC3ED5754EB764C7AB7184578C57D5949CCB41B&quot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 2<br>
+-=C2=A0 =C2=A0 },<br>
+-=C2=A0 =C2=A0 /* [512 bits] */<br>
+-=C2=A0 =C2=A0 { &quot;D4C7F8A2B32C11B8FBA9581EC4BA4F1B04215642EF7355E37C0=
FC0443EF756EA2C6B8EEB755A1C723027663CAA265EF785B8FF6A9B35227A52D86633DBDFCA=
43&quot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 2<br>
+-=C2=A0 =C2=A0 },<br>
+-=C2=A0 =C2=A0 /* [640 bits] */<br>
+-=C2=A0 =C2=A0 { &quot;C94D67EB5B1A2346E8AB422FC6A0EDAEDA8C7F894C9EEEC42F9=
ED250FD7F0046E5AF2CF73D6B2FA26BB08033DA4DE322E144E7A8E9B12A0E4637F6371F34A2=
071C4B3836CBEEAB15034460FAA7ADF483&quot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 2<br>
+-=C2=A0 =C2=A0 },<br>
+-=C2=A0 =C2=A0 /* [768 bits] */<br>
+-=C2=A0 =C2=A0 { &quot;B344C7C4F8C495031BB4E04FF8F84EE95008163940B95582767=
44D91F7CC9F402653BE7147F00F576B93754BCDDF71B636F2099E6FFF90E79575F3D0DE694A=
FF737D9BE9713CEF8D837ADA6380B1093E94B6A529A8C6C2BE33E0867C60C3262B&quot;,<b=
r>
+-=C2=A0 =C2=A0 =C2=A0 2<br>
+-=C2=A0 =C2=A0 },<br>
+-=C2=A0 =C2=A0 /* [1024 bits] */<br>
+-=C2=A0 =C2=A0 { &quot;EEAF0AB9ADB38DD69C33F80AFA8FC5E86072618775FF3C0B9EA=
2314C9C256576D674DF7496EA81D3383B4813D692C6E0E0D5D8E250B98BE48E495C1D6089DA=
D15DC7D7B46154D6B6CE8EF4AD69B15D4982559B297BCF1885C529F566660E57EC68EDBC3C0=
5726CC02FD4CBF4976EAA9AFD5138FE8376435B9FC61D2FC0EB06E3&quot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 2<br>
+-=C2=A0 =C2=A0 },<br>
+-=C2=A0 =C2=A0 /* [1280 bits] */<br>
+-=C2=A0 =C2=A0 { &quot;D77946826E811914B39401D56A0A7843A8E7575D738C672A090=
AB1187D690DC43872FC06A7B6A43F3B95BEAEC7DF04B9D242EBDC481111283216CE816E004B=
786C5FCE856780D41837D95AD787A50BBE90BD3A9C98AC0F5FC0DE744B1CDE1891690894BC1=
F65E00DE15B4B2AA6D87100C9ECC2527E45EB849DEB14BB2049B163EA04187FD27C1BD9C795=
8CD40CE7067A9C024F9B7C5A0B4F5003686161F0605B&quot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 2<br>
+-=C2=A0 =C2=A0 },<br>
+-=C2=A0 =C2=A0 /* [1536 bits] */<br>
+-=C2=A0 =C2=A0 { &quot;9DEF3CAFB939277AB1F12A8617A47BBBDBA51DF499AC4C80BEE=
EA9614B19CC4D5F4F5F556E27CBDE51C6A94BE4607A291558903BA0D0F84380B655BB9A22E8=
DCDF028A7CEC67F0D08134B1C8B97989149B609E0BE3BAB63D47548381DBC5B1FC764E3F4B5=
3DD9DA1158BFD3E2B9C8CF56EDF019539349627DB2FD53D24B7C48665772E437D6C7F8CE442=
734AF7CCB7AE837C264AE3A9BEB87F8A2FE9B8B5292E5A021FFF5E91479E8CE7A28C2442C6F=
315180F93499A234DCF76E3FED135F9BB&quot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 2<br>
+-=C2=A0 =C2=A0 },<br>
+-=C2=A0 =C2=A0 /* [2048 bits] */<br>
+-=C2=A0 =C2=A0 { &quot;AC6BDB41324A9A9BF166DE5E1389582FAF72B6651987EE07FC3=
192943DB56050A37329CBB4A099ED8193E0757767A13DD52312AB4B03310DCD7F48A9DA04FD=
50E8083969EDB767B0CF6095179A163AB3661A05FBD5FAAAE82918A9962F0B93B855F97993E=
C975EEAA80D740ADBF4FF747359D041D5C33EA71D281E446B14773BCA97B43A23FB801676BD=
207A436C6481F1D2B9078717461A5B9D32E688F87748544523B524B0D57D5EA77A2775D2ECF=
A032CFBDBF52FB3786160279004E57AE6AF874E7303CE53299CCC041C7BC308D82A5698F3A8=
D0C38271AE35F8E9DBFBB694B5C803D89F7AE435DE236D525F54759B65E372FCD68EF20FA71=
11F9E4AFF73&quot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 2<br>
+-=C2=A0 =C2=A0 }<br>
+-};<br>
+-<br>
+-#define NUM_Ng (sizeof(Ng_tab) / sizeof(struct Ng))<br>
+-<br>
+-<br>
+-typedef struct layer_option_s {<br>
+-=C2=A0 =C2=A0 const char *name;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* name =
used in option strings */<br>
+-=C2=A0 =C2=A0 unsigned enabled;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* enabl=
ed?=C2=A0 determined at run-time */<br>
+-=C2=A0 =C2=A0 unsigned bit;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0/* unique bit in bitmask */<br>
+-=C2=A0 =C2=A0 sasl_ssf_t ssf;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* =
ssf of layer */<br>
+-=C2=A0 =C2=A0 const char *evp_name;=C2=A0 =C2=A0 =C2=A0/* name used for l=
ookup in EVP table */<br>
+-} layer_option_t;<br>
+-<br>
+-static layer_option_t digest_options[] =3D {<br>
+-=C2=A0 =C2=A0 { &quot;SHA-1&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 0, (1&lt;&lt;0), 1,=C2=A0 =C2=A0&quot;sha1&quot; },<br>
+-=C2=A0 =C2=A0 { &quot;RIPEMD-160&quot;,=C2=A0 =C2=A00, (1&lt;&lt;1), 1,=
=C2=A0 =C2=A0&quot;rmd160&quot; },<br>
+-=C2=A0 =C2=A0 { &quot;MD5&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0, (1&=
lt;&lt;2), 1,=C2=A0 =C2=A0&quot;md5&quot; },<br>
+-=C2=A0 =C2=A0 { NULL,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00,=C2=A0 =
=C2=A0 =C2=A0 0, 0,=C2=A0 =C2=A0NULL }<br>
+-};<br>
+-static layer_option_t *default_digest =3D &amp;digest_options[0];<br>
+-static layer_option_t *server_mda =3D NULL;<br>
+-<br>
+-static layer_option_t cipher_options[] =3D {<br>
+-=C2=A0 =C2=A0 { &quot;DES&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0, (1&=
lt;&lt;0), 56,=C2=A0 &quot;des-ofb&quot; },<br>
+-=C2=A0 =C2=A0 { &quot;3DES&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00, (1&=
lt;&lt;1), 112, &quot;des-ede-ofb&quot; },<br>
+-=C2=A0 =C2=A0 { &quot;AES&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0, (1&=
lt;&lt;2), 128, &quot;aes-128-ofb&quot; },<br>
+-=C2=A0 =C2=A0 { &quot;Blowfish&quot;,=C2=A0 =C2=A0 =C2=A00, (1&lt;&lt;3),=
 128, &quot;bf-ofb&quot; },<br>
+-=C2=A0 =C2=A0 { &quot;CAST-128&quot;,=C2=A0 =C2=A0 =C2=A00, (1&lt;&lt;4),=
 128, &quot;cast5-ofb&quot; },<br>
+-=C2=A0 =C2=A0 { &quot;IDEA&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00, (1&=
lt;&lt;5), 128, &quot;idea-ofb&quot; },<br>
+-=C2=A0 =C2=A0 { NULL,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00,=C2=A0 =
=C2=A0 =C2=A0 0, 0,=C2=A0 =C2=A0NULL}<br>
+-};<br>
+-/* XXX Hack until OpenSSL 0.9.7 */<br>
+-#if OPENSSL_VERSION_NUMBER &lt; 0x00907000L<br>
+-static layer_option_t *default_cipher =3D &amp;cipher_options[0];<br>
+-#else<br>
+-static layer_option_t *default_cipher =3D &amp;cipher_options[2];<br>
+-#endif<br>
+-<br>
+-<br>
+-enum {<br>
+-=C2=A0 =C2=A0 BIT_REPLAY_DETECTION=3D=C2=A0 =C2=A0 =C2=A0(1&lt;&lt;0),<br=
>
+-=C2=A0 =C2=A0 BIT_INTEGRITY=3D=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (=
1&lt;&lt;1),<br>
+-=C2=A0 =C2=A0 BIT_CONFIDENTIALITY=3D=C2=A0 =C2=A0 =C2=A0 (1&lt;&lt;2)<br>
+-};<br>
+-<br>
+-typedef struct srp_options_s {<br>
+-=C2=A0 =C2=A0 unsigned mda;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0/* bitmask of MDAs */<br>
+-=C2=A0 =C2=A0 unsigned replay_detection;=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* re=
play detection on/off flag */<br>
+-=C2=A0 =C2=A0 unsigned integrity;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0/* bitmask of integrity layers */<br>
+-=C2=A0 =C2=A0 unsigned confidentiality; /* bitmask of confidentiality lay=
ers */<br>
+-=C2=A0 =C2=A0 unsigned mandatory;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0/* bitmask of mandatory layers */<br>
+-=C2=A0 =C2=A0 unsigned long maxbufsize; /* max # bytes processed by secur=
ity layer */<br>
+-} srp_options_t;<br>
+-<br>
+-/* The main SRP context */<br>
+-typedef struct context {<br>
+-=C2=A0 =C2=A0 int state;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 BIGNUM *N;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* safe prime modulus */<br>
+-=C2=A0 =C2=A0 BIGNUM *g;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* generator */<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 BIGNUM *v;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* password verifier */<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 BIGNUM *b;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* server private key */<br>
+-=C2=A0 =C2=A0 BIGNUM *B;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* server public key */<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 BIGNUM *a;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* client private key */<br>
+-=C2=A0 =C2=A0 BIGNUM *A;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* client public key */<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 unsigned char K[EVP_MAX_MD_SIZE]; /* shared context key */<=
br>
+-=C2=A0 =C2=A0 unsigned int Klen;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 unsigned char M1[EVP_MAX_MD_SIZE];=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 /* client evidence */<br>
+-=C2=A0 =C2=A0 unsigned int M1len;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 char *authid;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0/* authentication id (server) */<br>
+-=C2=A0 =C2=A0 char *userid;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0/* authorization id (server) */<br>
+-=C2=A0 =C2=A0 sasl_secret_t *password;=C2=A0 /* user secret (client) */<b=
r>
+-=C2=A0 =C2=A0 unsigned int free_password; /* set if we need to free passw=
ord */<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 char *client_options;<br>
+-=C2=A0 =C2=A0 char *server_options;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 srp_options_t client_opts;=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* ca=
che between client steps */<br>
+-=C2=A0 =C2=A0 unsigned char cIV[SRP_MAXBLOCKSIZE];=C2=A0 =C2=A0 =C2=A0 /*=
 cache between client steps */<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 char *salt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* password salt */<br>
+-=C2=A0 =C2=A0 int saltlen;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 const EVP_MD *md;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* under=
lying MDA */<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* copy of utils from the params structures */<br>
+-=C2=A0 =C2=A0 const sasl_utils_t *utils;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* per-step mem management */<br>
+-=C2=A0 =C2=A0 char *out_buf;<br>
+-=C2=A0 =C2=A0 unsigned out_buf_len;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Layer foo */<br>
+-=C2=A0 =C2=A0 unsigned layer;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* =
bitmask of enabled layers */<br>
+-=C2=A0 =C2=A0 const EVP_MD *hmac_md;=C2=A0 =C2=A0 /* HMAC for integrity *=
/<br>
+-=C2=A0 =C2=A0 HMAC_CTX *hmac_send_ctx;<br>
+-=C2=A0 =C2=A0 HMAC_CTX *hmac_recv_ctx;<br>
+-<br>
+-=C2=A0 =C2=A0 const EVP_CIPHER *cipher; /* cipher for confidentiality */<=
br>
+-=C2=A0 =C2=A0 EVP_CIPHER_CTX *cipher_enc_ctx;<br>
+-=C2=A0 =C2=A0 EVP_CIPHER_CTX *cipher_dec_ctx;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* replay detection sequence numbers */<br>
+-=C2=A0 =C2=A0 int seqnum_out;<br>
+-=C2=A0 =C2=A0 int seqnum_in;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* for encoding/decoding mem management */<br>
+-=C2=A0 =C2=A0 char=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*encode_buf, *=
decode_buf, *decode_pkt_buf;<br>
+-=C2=A0 =C2=A0 unsigned=C2=A0 =C2=A0 =C2=A0 =C2=A0encode_buf_len, decode_b=
uf_len, decode_pkt_buf_len;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* layers buffering */<br>
+-=C2=A0 =C2=A0 decode_context_t decode_context;<br>
+-=C2=A0 =C2=A0 <br>
+-} context_t;<br>
+-<br>
+-static int srp_encode(void *context,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 con=
st struct iovec *invec,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 uns=
igned numiov,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 con=
st char **output,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 uns=
igned *outputlen)<br>
+-{<br>
+-=C2=A0 =C2=A0 context_t *text =3D (context_t *) context;<br>
+-=C2=A0 =C2=A0 unsigned i;<br>
+-=C2=A0 =C2=A0 char *input;<br>
+-=C2=A0 =C2=A0 unsigned long inputlen, tmpnum;<br>
+-=C2=A0 =C2=A0 int ret;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (!context || !invec || !numiov || !output || !outputlen)=
 {<br>
+-=C2=A0 =C2=A0 =C2=A0 PARAMERROR( text-&gt;utils );<br>
+-=C2=A0 =C2=A0 =C2=A0 return SASL_BADPARAM;<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 /* calculate total size of input */<br>
+-=C2=A0 =C2=A0 for (i =3D 0, inputlen =3D 0; i &lt; numiov; i++)<br>
+-=C2=A0 =C2=A0 =C2=A0 inputlen +=3D invec[i].iov_len;<br>
+-<br>
+-=C2=A0 =C2=A0 /* allocate a buffer for the output */<br>
+-=C2=A0 =C2=A0 ret =3D _plug_buf_alloc(text-&gt;utils, &amp;text-&gt;encod=
e_buf,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &amp;text-&gt;encode_buf_len,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 4 +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0/* for length */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 inputlen +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* for conte=
nt */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 SRP_MAXBLOCKSIZE +=C2=A0 =C2=A0 /* for PKCS padding */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 EVP_MAX_MD_SIZE);=C2=A0 =C2=A0 =C2=A0/* for HMAC */<br>
+-=C2=A0 =C2=A0 if (ret !=3D SASL_OK) return ret;<br>
+-<br>
+-=C2=A0 =C2=A0 *outputlen =3D 4; /* length */<br>
+-<br>
+-=C2=A0 =C2=A0 /* operate on each iovec */<br>
+-=C2=A0 =C2=A0 for (i =3D 0; i &lt; numiov; i++) {<br>
+-=C2=A0 =C2=A0 =C2=A0 input =3D invec[i].iov_base;<br>
+-=C2=A0 =C2=A0 =C2=A0 inputlen =3D invec[i].iov_len;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if (text-&gt;layer &amp; BIT_CONFIDENTIALITY) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int enclen;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* encrypt the data into the output bu=
ffer */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 EVP_EncryptUpdate(text-&gt;cipher_enc_=
ctx,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 (unsigned char *) text-&gt;encode_buf + *outputlen=
,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;enclen, (unsigned char *) input, input=
len);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *outputlen +=3D enclen;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* switch the input to the encrypted d=
ata */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 input =3D text-&gt;encode_buf + 4;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 inputlen =3D *outputlen - 4;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 else {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* copy the raw input to the output */=
<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 memcpy(text-&gt;encode_buf + *outputle=
n, input, inputlen);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *outputlen +=3D inputlen;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (text-&gt;layer &amp; BIT_CONFIDENTIALITY) {<br>
+-=C2=A0 =C2=A0 =C2=A0 int enclen;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 /* encrypt the last block of data into the output bu=
ffer */<br>
+-=C2=A0 =C2=A0 =C2=A0 EVP_EncryptFinal(text-&gt;cipher_enc_ctx,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0(unsigned char *) text-&gt;encode_buf + *outputlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&amp;enclen);<br>
+-=C2=A0 =C2=A0 =C2=A0 *outputlen +=3D enclen;<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 if (text-&gt;layer &amp; BIT_INTEGRITY) {<br>
+-=C2=A0 =C2=A0 =C2=A0 unsigned hashlen;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 /* hash the content */<br>
+-=C2=A0 =C2=A0 =C2=A0 HMAC_Update(text-&gt;hmac_send_ctx,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (un=
signed char *) text-&gt;encode_buf+4, *outputlen-4);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if (text-&gt;layer &amp; BIT_REPLAY_DETECTION) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* hash the sequence number */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 tmpnum =3D htonl(text-&gt;seqnum_out);=
<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 HMAC_Update(text-&gt;hmac_send_ctx, (u=
nsigned char *) &amp;tmpnum, 4);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 text-&gt;seqnum_out++;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 /* append the HMAC into the output buffer */<br>
+-=C2=A0 =C2=A0 =C2=A0 HMAC_Final(text-&gt;hmac_send_ctx,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(uns=
igned char *) text-&gt;encode_buf + *outputlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;hashle=
n);<br>
+-=C2=A0 =C2=A0 =C2=A0 *outputlen +=3D hashlen;<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 /* prepend the length of the output */<br>
+-=C2=A0 =C2=A0 tmpnum =3D *outputlen - 4;<br>
+-=C2=A0 =C2=A0 tmpnum =3D htonl(tmpnum);<br>
+-=C2=A0 =C2=A0 memcpy(text-&gt;encode_buf, &amp;tmpnum, 4);<br>
+-<br>
+-=C2=A0 =C2=A0 *output =3D text-&gt;encode_buf;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return SASL_OK;<br>
+-}<br>
+-<br>
+-/* decode a single SRP packet */<br>
+-static int srp_decode_packet(void *context,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0const char *input,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0unsigned inputlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0char **output,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0unsigned *outputlen)<br>
+-{<br>
+-=C2=A0 =C2=A0 context_t *text =3D (context_t *) context;<br>
+-=C2=A0 =C2=A0 int ret;<br>
+-<br>
+-=C2=A0 =C2=A0 if (text-&gt;layer &amp; BIT_INTEGRITY) {<br>
+-=C2=A0 =C2=A0 =C2=A0 const char *hash;<br>
+-=C2=A0 =C2=A0 =C2=A0 unsigned char myhash[EVP_MAX_MD_SIZE];<br>
+-=C2=A0 =C2=A0 =C2=A0 unsigned hashlen;<br>
+-=C2=A0 =C2=A0 =C2=A0 unsigned long tmpnum;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 hashlen =3D EVP_MD_size(text-&gt;hmac_md);<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 if (inputlen &lt; hashlen) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 text-&gt;utils-&gt;seterror(text-&gt;u=
tils-&gt;conn, 0,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;SRP input is smaller &quot;<br=
>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;than hash length: %d vs %d\n&q=
uot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 inputlen, hashlen);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 inputlen -=3D hashlen;<br>
+-=C2=A0 =C2=A0 =C2=A0 hash =3D input + inputlen;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 /* create our own hash from the input */<br>
+-=C2=A0 =C2=A0 =C2=A0 HMAC_Update(text-&gt;hmac_recv_ctx, (unsigned char *=
) input, inputlen);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if (text-&gt;layer &amp; BIT_REPLAY_DETECTION) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* hash the sequence number */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 tmpnum =3D htonl(text-&gt;seqnum_in);<=
br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 HMAC_Update(text-&gt;hmac_recv_ctx, (u=
nsigned char *) &amp;tmpnum, 4);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 text-&gt;seqnum_in++;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 HMAC_Final(text-&gt;hmac_recv_ctx, myhash, &amp;hash=
len);<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 /* compare hashes */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (memcmp(hash, myhash, hashlen)) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 SETERROR(text-&gt;utils, &quot;=
Hash is incorrect\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return SASL_BADMAC;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 ret =3D _plug_buf_alloc(text-&gt;utils, &amp;(text-&gt;deco=
de_pkt_buf),<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &amp;(text-&gt;decode_pkt_buf_len),<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 inputlen);<br>
+-=C2=A0 =C2=A0 if (ret !=3D SASL_OK) return ret;<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (text-&gt;layer &amp; BIT_CONFIDENTIALITY) {<br>
+-=C2=A0 =C2=A0 =C2=A0 int declen;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 /* decrypt the data into the output buffer */<br>
+-=C2=A0 =C2=A0 =C2=A0 EVP_DecryptUpdate(text-&gt;cipher_dec_ctx,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 (unsigned char *) text-&gt;decode_pkt_buf, &amp;declen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 (unsigned char *) input, inputlen);<br>
+-=C2=A0 =C2=A0 =C2=A0 *outputlen =3D declen;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 EVP_DecryptFinal(text-&gt;cipher_dec_ctx,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0(unsigned char *) text-&gt;decode_pkt_buf + declen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&amp;declen);<br>
+-=C2=A0 =C2=A0 =C2=A0 *outputlen +=3D declen;<br>
+-=C2=A0 =C2=A0 } else {<br>
+-=C2=A0 =C2=A0 =C2=A0 /* copy the raw input to the output */<br>
+-=C2=A0 =C2=A0 =C2=A0 memcpy(text-&gt;decode_pkt_buf, input, inputlen);<br=
>
+-=C2=A0 =C2=A0 =C2=A0 *outputlen =3D inputlen;<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 *output =3D text-&gt;decode_pkt_buf;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return SASL_OK;<br>
+-}<br>
+-<br>
+-/* decode and concatenate multiple SRP packets */<br>
+-static int srp_decode(void *context,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 con=
st char *input, unsigned inputlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 con=
st char **output, unsigned *outputlen)<br>
+-{<br>
+-=C2=A0 =C2=A0 context_t *text =3D (context_t *) context;<br>
+-=C2=A0 =C2=A0 int ret;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 ret =3D _plug_decode(&amp;text-&gt;decode_context, input, i=
nputlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0&amp;text-&gt;decode_buf, &amp;text-&gt;decode_buf_len, outputlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0srp_decode_packet, text);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 *output =3D text-&gt;decode_buf;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return ret;<br>
+-}<br>
+-<br>
+-/*<br>
+- * Convert a big integer to it&#39;s byte representation<br>
+- */<br>
+-static int BigIntToBytes(BIGNUM *num, unsigned char *out, int maxoutlen,<=
br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0unsigned int *outlen)<br>
+-{<br>
+-=C2=A0 =C2=A0 int len;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 len =3D BN_num_bytes(num);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (len &gt; maxoutlen) return SASL_FAIL;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 *outlen =3D BN_bn2bin(num, out);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return SASL_OK;=C2=A0 =C2=A0 <br>
+-}<br>
+-<br>
+-/*<br>
+- * Compare a big integer against a word.<br>
+- */<br>
+-static int BigIntCmpWord(BIGNUM *a, BN_ULONG w)<br>
+-{<br>
+-=C2=A0 =C2=A0 BIGNUM *b =3D BN_new();<br>
+-=C2=A0 =C2=A0 int r;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 BN_set_word(b, w);<br>
+-=C2=A0 =C2=A0 r =3D BN_cmp(a, b);<br>
+-=C2=A0 =C2=A0 BN_free(b);<br>
+-=C2=A0 =C2=A0 return r;<br>
+-}<br>
+-<br>
+-/*<br>
+- * Generate a random big integer.<br>
+- */<br>
+-static void GetRandBigInt(BIGNUM **out)<br>
+-{<br>
+-=C2=A0 =C2=A0 *out =3D BN_new();<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* xxx likely should use sasl random funcs */<br>
+-=C2=A0 =C2=A0 BN_rand(*out, SRP_MAXBLOCKSIZE*8, 0, 0);<br>
+-}<br>
+-<br>
+-#define MAX_BUFFER_LEN <a href=3D"tel:(214)%20748-3643" value=3D"+1214748=
3643" target=3D"_blank">2147483643</a><br>
+-#define MAX_MPI_LEN 65535<br>
+-#define MAX_UTF8_LEN 65535<br>
+-#define MAX_OS_LEN 255<br>
+-<br>
+-/*<br>
+- * Make an SRP buffer from the data specified by the fmt string.<br>
+- */<br>
+-static int MakeBuffer(const sasl_utils_t *utils, char **buf, unsigned *bu=
flen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 uns=
igned *outlen, const char *fmt, ...)<br>
+-{<br>
+-=C2=A0 =C2=A0 va_list ap;<br>
+-=C2=A0 =C2=A0 char *p, *out =3D NULL;<br>
+-=C2=A0 =C2=A0 int r, alloclen, len;<br>
+-=C2=A0 =C2=A0 BIGNUM *mpi;<br>
+-=C2=A0 =C2=A0 char *os, *str, c;<br>
+-=C2=A0 =C2=A0 uint32 u;<br>
+-=C2=A0 =C2=A0 short ns;<br>
+-=C2=A0 =C2=A0 long totlen;<br>
+-<br>
+-=C2=A0 =C2=A0 /* first pass to calculate size of buffer */<br>
+-=C2=A0 =C2=A0 va_start(ap, fmt);<br>
+-=C2=A0 =C2=A0 for (p =3D (char *) fmt, alloclen =3D 0; *p; p++) {<br>
+-=C2=A0 =C2=A0 =C2=A0 if (*p !=3D &#39;%&#39;) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 alloclen++;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 switch (*++p) {<br>
+-=C2=A0 =C2=A0 =C2=A0 case &#39;m&#39;:<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* MPI */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 mpi =3D va_arg(ap, BIGNUM *);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 len =3D BN_num_bytes(mpi);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (len &gt; MAX_MPI_LEN) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 utils-&gt;log(NULL, SASL=
_LOG_ERR,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&quot;String too long to create mpi string\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D SASL_FAIL;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto done;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 alloclen +=3D len + 2;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 case &#39;o&#39;:<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* octet sequence (len followed by dat=
a) */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 len =3D va_arg(ap, int);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (len &gt; MAX_OS_LEN) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 utils-&gt;log(NULL, SASL=
_LOG_ERR,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&quot;String too long to create os string\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D SASL_FAIL;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto done;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 alloclen +=3D len + 1;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 os =3D va_arg(ap, char *);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 case &#39;s&#39;:<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* string */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 str =3D va_arg(ap, char *);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 len =3D strlen(str);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (len &gt; MAX_UTF8_LEN) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 utils-&gt;log(NULL, SASL=
_LOG_ERR,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&quot;String too long to create utf8 string\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D SASL_FAIL;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto done;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 alloclen +=3D len + 2;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 case &#39;u&#39;:<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* unsigned int */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 u =3D va_arg(ap, uint32);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 alloclen +=3D sizeof(uint32);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 case &#39;c&#39;:<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* char */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 c =3D va_arg(ap, int) &amp; 0xFF;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 alloclen +=3D 1;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 default:<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 alloclen +=3D 1;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 va_end(ap);<br>
+-<br>
+-=C2=A0 =C2=A0 if (alloclen &gt; MAX_BUFFER_LEN) {<br>
+-=C2=A0 =C2=A0 =C2=A0 utils-&gt;log(NULL, SASL_LOG_ERR,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;Strin=
g too long to create SRP buffer string\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 return SASL_FAIL;<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 alloclen +=3D 4;<br>
+-=C2=A0 =C2=A0 r =3D _plug_buf_alloc(utils, buf, buflen, alloclen);<br>
+-=C2=A0 =C2=A0 if (r !=3D SASL_OK) return r;<br>
+-<br>
+-=C2=A0 =C2=A0 out =3D *buf + 4; /* skip size for now */<br>
+-<br>
+-=C2=A0 =C2=A0 /* second pass to fill buffer */<br>
+-=C2=A0 =C2=A0 va_start(ap, fmt);<br>
+-=C2=A0 =C2=A0 for (p =3D (char *) fmt; *p; p++) {<br>
+-=C2=A0 =C2=A0 =C2=A0 if (*p !=3D &#39;%&#39;) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *out =3D *p;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 out++;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 switch (*++p) {<br>
+-=C2=A0 =C2=A0 =C2=A0 case &#39;m&#39;:<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* MPI */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 mpi =3D va_arg(ap, BIGNUM *);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D BigIntToBytes(mpi, (unsigned cha=
r *) out+2,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 BN_num_bytes(mpi), (unsigned *) &amp;len);<=
br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (r) goto done;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ns =3D htons(len);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 memcpy(out, &amp;ns, 2);=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* add 2 byte len (network order) */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 out +=3D len + 2;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 case &#39;o&#39;:<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* octet sequence (len followed by dat=
a) */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 len =3D va_arg(ap, int);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 os =3D va_arg(ap, char *);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *out =3D len &amp; 0xFF;=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 /* add 1 byte len */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 memcpy(out+1, os, len);=C2=A0 =C2=A0 =
=C2=A0/* add data */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 out +=3D len+1;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 case &#39;s&#39;:<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* string */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 str =3D va_arg(ap, char *);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* xxx do actual utf8 conversion */<br=
>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 len =3D strlen(str);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ns =3D htons(len);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 memcpy(out, &amp;ns, 2);=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* add 2 byte len (network order) */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 memcpy(out+2, str, len);=C2=A0 =C2=A0 =
/* add string */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 out +=3D len + 2;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 case &#39;u&#39;:<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* unsigned int */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 u =3D va_arg(ap, uint32);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 u =3D htonl(u);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 memcpy(out, &amp;u, sizeof(uint32));<b=
r>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 out +=3D sizeof(uint32);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 case &#39;c&#39;:<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* char */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 c =3D va_arg(ap, int) &amp; 0xFF;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *out =3D c;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 out++;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 default:<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *out =3D *p;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 out++;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 done:<br>
+-=C2=A0 =C2=A0 va_end(ap);<br>
+-<br>
+-=C2=A0 =C2=A0 *outlen =3D out - *buf;<br>
+-<br>
+-=C2=A0 =C2=A0 /* add 4 byte len (network order) */<br>
+-=C2=A0 =C2=A0 totlen =3D htonl(*outlen - 4);<br>
+-=C2=A0 =C2=A0 memcpy(*buf, &amp;totlen, 4);<br>
+-<br>
+-=C2=A0 =C2=A0 return r;<br>
+-}<br>
+-<br>
+-/* <br>
+- * Extract an SRP buffer into the data specified by the fmt string.<br>
+- *<br>
+- * A &#39;-&#39; flag means don&#39;t allocate memory for the data (&#39;=
o&#39; only).<br>
+- */<br>
+-static int UnBuffer(const sasl_utils_t *utils, const char *buf,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 unsigned b=
uflen, const char *fmt, ...)<br>
+-{<br>
+-=C2=A0 =C2=A0 va_list ap;<br>
+-=C2=A0 =C2=A0 char *p;<br>
+-=C2=A0 =C2=A0 int r =3D SASL_OK, noalloc;<br>
+-=C2=A0 =C2=A0 BIGNUM **mpi;<br>
+-=C2=A0 =C2=A0 char **os, **str;<br>
+-=C2=A0 =C2=A0 uint32 *u;<br>
+-=C2=A0 =C2=A0 unsigned short ns;<br>
+-=C2=A0 =C2=A0 unsigned len;<br>
+-<br>
+-=C2=A0 =C2=A0 if (!buf || buflen &lt; 4) {<br>
+-=C2=A0 =C2=A0 =C2=A0 utils-&gt;seterror(utils-&gt;conn, 0,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &quot;Buffer is not big enough to be SRP buffer: %d\n&quot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 buflen);<br>
+-=C2=A0 =C2=A0 =C2=A0 return SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* get the length */<br>
+-=C2=A0 =C2=A0 memcpy(&amp;len, buf, 4);<br>
+-=C2=A0 =C2=A0 len =3D ntohl(len);<br>
+-=C2=A0 =C2=A0 buf +=3D 4;<br>
+-=C2=A0 =C2=A0 buflen -=3D 4;<br>
+-<br>
+-=C2=A0 =C2=A0 /* make sure it&#39;s right */<br>
+-=C2=A0 =C2=A0 if (len !=3D buflen) {<br>
+-=C2=A0 =C2=A0 =C2=A0 SETERROR(utils, &quot;SRP Buffer isn&#39;t of the ri=
ght length\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 return SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 va_start(ap, fmt);<br>
+-=C2=A0 =C2=A0 for (p =3D (char *) fmt; *p; p++) {<br>
+-=C2=A0 =C2=A0 =C2=A0 if (*p !=3D &#39;%&#39;) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (*buf !=3D *p) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto done;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 buf++;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 buflen--;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 /* check for noalloc flag */<br>
+-=C2=A0 =C2=A0 =C2=A0 if ((noalloc =3D (*++p =3D=3D &#39;-&#39;))) ++p;<br=
>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 switch (*p) {<br>
+-=C2=A0 =C2=A0 =C2=A0 case &#39;m&#39;:<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* MPI */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (buflen &lt; 2) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 SETERROR(utils, &quot;Bu=
ffer is not big enough to be SRP MPI\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto done;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* get the length */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 memcpy(&amp;ns, buf, 2);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 len =3D ntohs(ns);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 buf +=3D 2;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 buflen -=3D 2;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* make sure it&#39;s right */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (len &gt; buflen) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 SETERROR(utils, &quot;No=
t enough data for this SRP MPI\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto done;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 mpi =3D va_arg(ap, BIGNUM **);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (mpi) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!*mpi) *mpi =
=3D BN_new();<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else BN_clear(*mp=
i);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 BN_bin2bn((unsign=
ed char *) buf, len, *mpi);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 case &#39;o&#39;:<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* octet sequence (len followed by dat=
a) */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (buflen &lt; 1) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 SETERROR(utils, &quot;Bu=
ffer is not big enough to be SRP os\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto done;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* get the length */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 len =3D (unsigned char) *buf;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 buf++;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 buflen--;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* make sure it&#39;s right */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (len &gt; buflen) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 SETERROR(utils, &quot;No=
t enough data for this SRP os\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto done;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *(va_arg(ap, int *)) =3D len;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 os =3D va_arg(ap, char **);<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (noalloc)<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *os =3D (char *) buf;<br=
>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *os =3D (char *) utils-&=
gt;malloc(len);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!*os) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D SASL=
_NOMEM;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto done;=
<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 memcpy(*os, buf, len);<b=
r>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 case &#39;s&#39;:<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* string */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (buflen &lt; 2) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 SETERROR(utils, &quot;Bu=
ffer is not big enough to be SRP UTF8\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto done;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* get the length */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 memcpy(&amp;ns, buf, 2);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 len =3D ntohs(ns);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 buf +=3D 2;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 buflen -=3D 2;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* make sure it&#39;s right */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (len &gt; buflen) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 SETERROR(utils, &quot;No=
t enough data for this SRP UTF8\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto done;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 str =3D va_arg(ap, char **);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *str =3D (char *) utils-&gt;malloc(len=
+1); /* +1 for NUL */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!*str) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D SASL_NOMEM;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto done;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 memcpy(*str, buf, len);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (*str)[len] =3D &#39;\0&#39;;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 case &#39;u&#39;:<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* unsigned int */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (buflen &lt; sizeof(uint32)) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 SETERROR(utils, &quot;Bu=
ffer is not big enough to be SRP uint\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto done;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 len =3D sizeof(uint32);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 u =3D va_arg(ap, uint32*);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 memcpy(u, buf, len);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *u =3D ntohs(*u);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 case &#39;c&#39;:<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* char */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (buflen &lt; 1) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 SETERROR(utils, &quot;Bu=
ffer is not big enough to be SRP char\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto done;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 len =3D 1;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *(va_arg(ap, char *)) =3D *buf;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 default:<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 len =3D 1;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (*buf !=3D *p) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto done;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 buf +=3D len;<br>
+-=C2=A0 =C2=A0 =C2=A0 buflen -=3D len;<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 done:<br>
+-=C2=A0 =C2=A0 va_end(ap);<br>
+-<br>
+-=C2=A0 =C2=A0 if (buflen !=3D 0) {<br>
+-=C2=A0 =C2=A0 =C2=A0 SETERROR(utils, &quot;Extra data in SRP buffer\n&quo=
t;);<br>
+-=C2=A0 =C2=A0 =C2=A0 r =3D SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 return r;<br>
+-}<br>
+-<br>
+-/*<br>
+- * Apply the hash function to the data specifed by the fmt string.<br>
+- */<br>
+-static int MakeHash(const EVP_MD *md,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 uns=
igned char hash[], unsigned int *hashlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char=
 *fmt, ...)<br>
+-{<br>
+-=C2=A0 =C2=A0 va_list ap;<br>
+-=C2=A0 =C2=A0 char *p, buf[4096], *in;<br>
+-=C2=A0 =C2=A0 unsigned int inlen;<br>
+-=C2=A0 =C2=A0 EVP_MD_CTX *mdctx =3D EVP_MD_CTX_new();<br>
+-=C2=A0 =C2=A0 int r =3D 0, hflag;<br>
+-<br>
+-=C2=A0 =C2=A0 EVP_DigestInit(mdctx, md);<br>
+-<br>
+-=C2=A0 =C2=A0 va_start(ap, fmt);<br>
+-=C2=A0 =C2=A0 for (p =3D (char *) fmt; *p; p++) {<br>
+-=C2=A0 =C2=A0 =C2=A0 if (*p !=3D &#39;%&#39;) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 in =3D p;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 inlen =3D 1;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 hflag =3D 0;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 else {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if ((hflag =3D (*++p =3D=3D &#39;h&#39=
;))) ++p;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 switch (*p) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case &#39;m&#39;: {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* MPI */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 BIGNUM *mval =3D va_arg(=
ap, BIGNUM *);<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 in =3D buf;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D BigIntToBytes(mval=
, (unsigned char *) buf, sizeof(buf)-1, &amp;inlen);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (r) goto done;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case &#39;o&#39;: {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* octet sequence (len f=
ollowed by data) */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 inlen =3D va_arg(ap, int=
);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 in =3D va_arg(ap, char *=
);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case &#39;s&#39;:<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* string */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 in =3D va_arg(ap, char *=
);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 inlen =3D strlen(in);<br=
>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case &#39;u&#39;: {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* unsigned int */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 uint32 uval =3D va_arg(a=
p, uint32);<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 in =3D buf;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 inlen =3D sizeof(uint32)=
;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *((uint32 *) buf) =3D ht=
onl(uval);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 default:<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 in =3D p;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 inlen =3D 1;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 if (hflag) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* hash data separately before adding =
to current hash */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 EVP_MD_CTX *tmpctx =3D EVP_MD_CTX_new(=
);<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 EVP_DigestInit(tmpctx, md);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 EVP_DigestUpdate(tmpctx, in, inlen);<b=
r>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 EVP_DigestFinal(tmpctx, (unsigned char=
 *) buf, &amp;inlen);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 EVP_MD_CTX_free(tmpctx);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 in =3D buf;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 EVP_DigestUpdate(mdctx, in, inlen);<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 done:<br>
+-=C2=A0 =C2=A0 va_end(ap);<br>
+-<br>
+-=C2=A0 =C2=A0 EVP_DigestFinal(mdctx, hash, hashlen);<br>
+-=C2=A0 =C2=A0 EVP_MD_CTX_free(mdctx);<br>
+-<br>
+-=C2=A0 =C2=A0 return r;<br>
+-}<br>
+-<br>
+-static int CalculateX(context_t *text, const char *salt, int saltlen, <br=
>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 con=
st char *user, const unsigned char *pass, int passlen, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 BIG=
NUM **x)<br>
+-{<br>
+-=C2=A0 =C2=A0 unsigned char hash[EVP_MAX_MD_SIZE];<br>
+-=C2=A0 =C2=A0 unsigned int hashlen;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* x =3D H(salt | H(user | &#39;:&#39; | pass)) */<br>
+-=C2=A0 =C2=A0 MakeHash(text-&gt;md, hash, &amp;hashlen, &quot;%s:%o&quot;=
, user, passlen, pass);<br>
+-=C2=A0 =C2=A0 MakeHash(text-&gt;md, hash, &amp;hashlen, &quot;%o%o&quot;,=
 saltlen, salt, hashlen, hash);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 *x =3D BN_new();<br>
+-=C2=A0 =C2=A0 BN_bin2bn(hash, hashlen, *x);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return SASL_OK;<br>
+-}<br>
+-<br>
+-static int CalculateM1(context_t *text, BIGNUM *N, BIGNUM *g,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0char *U, char *salt, int saltlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0BIGNUM *A, BIGNUM *B,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0unsigned char *K, unsigned int Klen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0char *I, char *L,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0unsigned char *M1, unsigned int *M1len)<br>
+-{<br>
+-=C2=A0 =C2=A0 int r;<br>
+-=C2=A0 =C2=A0 unsigned int i, len;<br>
+-=C2=A0 =C2=A0 unsigned char Nhash[EVP_MAX_MD_SIZE];<br>
+-=C2=A0 =C2=A0 unsigned char ghash[EVP_MAX_MD_SIZE];<br>
+-=C2=A0 =C2=A0 unsigned char Ng[EVP_MAX_MD_SIZE];<br>
+-<br>
+-=C2=A0 =C2=A0 /* bytes(H( bytes(N) )) ^ bytes( H( bytes(g) ))<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0^ is the bitwise XOR operator. */<br>
+-=C2=A0 =C2=A0 r =3D MakeHash(text-&gt;md, Nhash, &amp;len, &quot;%m&quot;=
, N);<br>
+-=C2=A0 =C2=A0 if (r) return r;<br>
+-=C2=A0 =C2=A0 r =3D MakeHash(text-&gt;md, ghash, &amp;len, &quot;%m&quot;=
, g);<br>
+-=C2=A0 =C2=A0 if (r) return r;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 for (i =3D 0; i &lt; len; i++) {<br>
+-=C2=A0 =C2=A0 =C2=A0 Ng[i] =3D (Nhash[i] ^ ghash[i]);<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 r =3D MakeHash(text-&gt;md, M1, M1len, &quot;%o%hs%o%m%m%o%=
hs%hs&quot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0len, Ng, U, saltle=
n, salt, A, B, Klen, K, I, L);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return r;<br>
+-}<br>
+-<br>
+-static int CalculateM2(context_t *text, BIGNUM *A,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0unsigned char *M1, unsigned int M1len,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0unsigned char *K, unsigned int Klen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0char *I, char *o, char *sid, uint32 ttl,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0unsigned char *M2, unsigned int *M2len)<br>
+-{<br>
+-=C2=A0 =C2=A0 int r;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 r =3D MakeHash(text-&gt;md, M2, M2len, &quot;%m%o%o%hs%hs%s=
%u&quot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0A, M1len, M1, Klen=
, K, I, o, sid, ttl);<br>
+-<br>
+-=C2=A0 =C2=A0 return r;<br>
+-}<br>
+-<br>
+-/* Parse an option out of an option string<br>
+- * Place found option in &#39;option&#39;<br>
+- * &#39;nextptr&#39; points to rest of string or NULL if at end<br>
+- */<br>
+-static int ParseOption(const sasl_utils_t *utils,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0char *in, char **option, char **nextptr)<br>
+-{<br>
+-=C2=A0 =C2=A0 char *comma;<br>
+-=C2=A0 =C2=A0 int len;<br>
+-=C2=A0 =C2=A0 int i;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (strlen(in) =3D=3D 0) {<br>
+-=C2=A0 =C2=A0 =C2=A0 *option =3D NULL;<br>
+-=C2=A0 =C2=A0 =C2=A0 return SASL_OK;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 comma =3D strchr(in,&#39;,&#39;);=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (comma =3D=3D NULL) comma =3D in + strlen(in);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 len =3D comma - in;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 *option =3D utils-&gt;malloc(len + 1);<br>
+-=C2=A0 =C2=A0 if (!*option) return SASL_NOMEM;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* lowercase string */<br>
+-=C2=A0 =C2=A0 for (i =3D 0; i &lt; len; i++) {<br>
+-=C2=A0 =C2=A0 =C2=A0 (*option)[i] =3D tolower((int)in[i]);<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 (*option)[len] =3D &#39;\0&#39;;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (*comma) {<br>
+-=C2=A0 =C2=A0 =C2=A0 *nextptr =3D comma+1;<br>
+-=C2=A0 =C2=A0 } else {<br>
+-=C2=A0 =C2=A0 =C2=A0 *nextptr =3D NULL;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return SASL_OK;<br>
+-}<br>
+-<br>
+-static int FindBit(char *name, layer_option_t *opts)<br>
+-{<br>
+-=C2=A0 =C2=A0 while (opts-&gt;name) {<br>
+-=C2=A0 =C2=A0 =C2=A0 if (!strcasecmp(name, opts-&gt;name)) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return opts-&gt;bit;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 opts++;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return 0;<br>
+-}<br>
+-<br>
+-static layer_option_t *FindOptionFromBit(unsigned bit, layer_option_t *op=
ts)<br>
+-{<br>
+-=C2=A0 =C2=A0 while (opts-&gt;name) {<br>
+-=C2=A0 =C2=A0 =C2=A0 if (opts-&gt;bit =3D=3D bit) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return opts;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 opts++;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return NULL;<br>
+-}<br>
+-<br>
+-static int ParseOptionString(const sasl_utils_t *utils,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0char *str, srp_options_t *opts, int isserver)<br>
+-{<br>
+-=C2=A0 =C2=A0 if (!strncasecmp(str, OPTION_MDA, strlen(OPTION_MDA))) {<br=
>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 int bit =3D FindBit(str+strlen(OPTION_MDA), digest_o=
ptions);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if (isserver &amp;&amp; (!bit || opts-&gt;mda)) {<br=
>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 opts-&gt;mda =3D -1;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!bit)<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 utils-&gt;seterror(utils=
-&gt;conn, 0,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;SRP MDA %s not supported\n&quot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 str+strlen(OPTION_MDA));<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 SETERROR(utils, &quot;Mu=
ltiple SRP MDAs given\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 opts-&gt;mda |=3D bit;<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 } else if (!strcasecmp(str, OPTION_REPLAY_DETECTION)) {<br>
+-=C2=A0 =C2=A0 =C2=A0 if (opts-&gt;replay_detection) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 SETERROR(utils, &quot;SRP Replay Detec=
tion option appears twice\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 opts-&gt;replay_detection =3D 1;<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 } else if (!strncasecmp(str, OPTION_INTEGRITY, strlen(OPTIO=
N_INTEGRITY)) &amp;&amp;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0!strncasecmp(str+strlen(O=
PTION_INTEGRITY), &quot;HMAC-&quot;, 5)) {<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 int bit =3D FindBit(str+strlen(OPTION_INTEGRITY)+5, =
digest_options);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if (isserver &amp;&amp; (!bit || opts-&gt;integrity)=
) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 opts-&gt;integrity =3D -1;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!bit)<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 utils-&gt;seterror(utils=
-&gt;conn, 0,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;SRP Integrity option %s not supported=
\n&quot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 str+strlen(OPTION_INTEGRITY));<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 SETERROR(utils, &quot;Mu=
ltiple SRP Integrity options given\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 opts-&gt;integrity |=3D bit;<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 } else if (!strncasecmp(str, OPTION_CONFIDENTIALITY,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 strlen(OPTION_CONFIDENTIALITY))) {<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 int bit =3D FindBit(str+strlen(OPTION_CONFIDENTIALIT=
Y),<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 cipher_options);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if (isserver &amp;&amp; (!bit || opts-&gt;confidenti=
ality)) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 opts-&gt;confidentiality =3D -1;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!bit)<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 utils-&gt;seterror(utils=
-&gt;conn, 0,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;SRP Confidentiality option %s not sup=
ported\n&quot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 str+strlen(OPTION_CONFIDENTIALITY));<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 SETERROR(utils,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&quot;Multiple SRP Confidentiality options given\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return SASL_FAIL;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 opts-&gt;confidentiality |=3D bit;<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 } else if (!isserver &amp;&amp; !strncasecmp(str, OPTION_MA=
NDATORY,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strlen(OP=
TION_MANDATORY))) {<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 char *layer =3D str+strlen(OPTION_MANDATORY);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if (!strcasecmp(layer, OPTION_REPLAY_DETECTION))<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 opts-&gt;mandatory |=3D BIT_REPLAY_DET=
ECTION;<br>
+-=C2=A0 =C2=A0 =C2=A0 else if (!strncasecmp(layer, OPTION_INTEGRITY,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 strlen(OPTION_INTEGRITY)-1))<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 opts-&gt;mandatory |=3D BIT_INTEGRITY;=
<br>
+-=C2=A0 =C2=A0 =C2=A0 else if (!strncasecmp(layer, OPTION_CONFIDENTIALITY,=
<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 strlen(OPTION_CONFIDENTIALITY)-1))<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 opts-&gt;mandatory |=3D BIT_CONFIDENTI=
ALITY;<br>
+-=C2=A0 =C2=A0 =C2=A0 else {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 utils-&gt;seterror(utils-&gt;conn, 0,<=
br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 &quot;Mandatory SRP option %s not supported\n&quot;, laye=
r);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 } else if (!strncasecmp(str, OPTION_MAXBUFFERSIZE,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 strlen(OPTION_MAXBUFFERSIZE))) {<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 opts-&gt;maxbufsize =3D strtoul(str+strlen(OPTION_MA=
XBUFFERSIZE), NULL, 10);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if (opts-&gt;maxbufsize &gt; SRP_MAXBUFFERSIZE) {<br=
>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 utils-&gt;seterror(utils-&gt;conn, 0,<=
br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 &quot;SRP Maxbuffersize %lu too big (&gt; %lu)\n&quot;,<b=
r>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 opts-&gt;maxbufsize, SRP_MAXBUFFERSIZE);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 } else {<br>
+-=C2=A0 =C2=A0 =C2=A0 /* Ignore unknown options */<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return SASL_OK;<br>
+-}<br>
+-<br>
+-static int ParseOptions(const sasl_utils_t *utils,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 char *in, srp_options_t *out, int isserver)<br>
+-{<br>
+-=C2=A0 =C2=A0 int r;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 memset(out, 0, sizeof(srp_options_t));<br>
+-=C2=A0 =C2=A0 out-&gt;maxbufsize =3D SRP_MAXBUFFERSIZE;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 while (in) {<br>
+-=C2=A0 =C2=A0 =C2=A0 char *opt;<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 r =3D ParseOption(utils, in, &amp;opt, &amp;in);<br>
+-=C2=A0 =C2=A0 =C2=A0 if (r) return r;<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if (opt =3D=3D NULL) return SASL_OK;<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 utils-&gt;log(NULL, SASL_LOG_DEBUG, &quot;Got option=
: [%s]\n&quot;,opt);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 r =3D ParseOptionString(utils, opt, out, isserver);<=
br>
+-=C2=A0 =C2=A0 =C2=A0 utils-&gt;free(opt);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if (r) return r;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return SASL_OK;<br>
+-}<br>
+-<br>
+-static layer_option_t *FindBest(int available, sasl_ssf_t min_ssf,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sasl_ssf_t max_ssf, layer_option_t *opts)<b=
r>
+-{<br>
+-=C2=A0 =C2=A0 layer_option_t *best =3D NULL;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (!available) return NULL;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 while (opts-&gt;name) {<br>
+-=C2=A0 =C2=A0 =C2=A0 if (opts-&gt;enabled &amp;&amp; (available &amp; opt=
s-&gt;bit) &amp;&amp;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (opts-&gt;ssf &gt;=3D min_ssf) &amp;&a=
mp; (opts-&gt;ssf &lt;=3D max_ssf) &amp;&amp;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (!best || (opts-&gt;ssf &gt; best-&gt;=
ssf))) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 best =3D opts;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 opts++;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return best;<br>
+-}<br>
+-<br>
+-static int OptionsToString(const sasl_utils_t *utils,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0srp_options_t *opts, char **out)<br>
+-{<br>
+-=C2=A0 =C2=A0 char *ret =3D NULL;<br>
+-=C2=A0 =C2=A0 int alloced =3D 0;<br>
+-=C2=A0 =C2=A0 int first =3D 1;<br>
+-=C2=A0 =C2=A0 layer_option_t *optlist;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 ret =3D utils-&gt;malloc(1);<br>
+-=C2=A0 =C2=A0 if (!ret) return SASL_NOMEM;<br>
+-=C2=A0 =C2=A0 alloced =3D 1;<br>
+-=C2=A0 =C2=A0 ret[0] =3D &#39;\0&#39;;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 optlist =3D digest_options;<br>
+-=C2=A0 =C2=A0 while(optlist-&gt;name) {<br>
+-=C2=A0 =C2=A0 =C2=A0 if (opts-&gt;mda &amp; optlist-&gt;bit) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 alloced +=3D strlen(OPTION_MDA)+strlen=
(optlist-&gt;name)+1;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ret =3D utils-&gt;realloc(ret, alloced=
);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!ret) return SASL_NOMEM;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!first) strcat(ret, &quot;,&quot;)=
;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 strcat(ret, OPTION_MDA);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 strcat(ret, optlist-&gt;name);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 first =3D 0;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 optlist++;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (opts-&gt;replay_detection) {<br>
+-=C2=A0 =C2=A0 =C2=A0 alloced +=3D strlen(OPTION_REPLAY_DETECTION)+1;<br>
+-=C2=A0 =C2=A0 =C2=A0 ret =3D utils-&gt;realloc(ret, alloced);<br>
+-=C2=A0 =C2=A0 =C2=A0 if (!ret) return SASL_NOMEM;<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if (!first) strcat(ret, &quot;,&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 strcat(ret, OPTION_REPLAY_DETECTION);<br>
+-=C2=A0 =C2=A0 =C2=A0 first =3D 0;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 optlist =3D digest_options;<br>
+-=C2=A0 =C2=A0 while(optlist-&gt;name) {<br>
+-=C2=A0 =C2=A0 =C2=A0 if (opts-&gt;integrity &amp; optlist-&gt;bit) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 alloced +=3D strlen(OPTION_INTEGRITY)+=
5+strlen(optlist-&gt;name)+1;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ret =3D utils-&gt;realloc(ret, alloced=
);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!ret) return SASL_NOMEM;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!first) strcat(ret, &quot;,&quot;)=
;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 strcat(ret, OPTION_INTEGRITY);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 strcat(ret, &quot;HMAC-&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 strcat(ret, optlist-&gt;name);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 first =3D 0;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 optlist++;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 optlist =3D cipher_options;<br>
+-=C2=A0 =C2=A0 while(optlist-&gt;name) {<br>
+-=C2=A0 =C2=A0 =C2=A0 if (opts-&gt;confidentiality &amp; optlist-&gt;bit) =
{<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 alloced +=3D strlen(OPTION_CONFIDENTIA=
LITY)+strlen(optlist-&gt;name)+1;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ret =3D utils-&gt;realloc(ret, alloced=
);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!ret) return SASL_NOMEM;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!first) strcat(ret, &quot;,&quot;)=
;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 strcat(ret, OPTION_CONFIDENTIALITY);<b=
r>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 strcat(ret, optlist-&gt;name);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 first =3D 0;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 optlist++;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if ((opts-&gt;integrity || opts-&gt;confidentiality) &amp;&=
amp;<br>
+-=C2=A0 =C2=A0 =C2=A0 opts-&gt;maxbufsize &lt; SRP_MAXBUFFERSIZE) {<br>
+-=C2=A0 =C2=A0 =C2=A0 alloced +=3D strlen(OPTION_MAXBUFFERSIZE)+10+1;<br>
+-=C2=A0 =C2=A0 =C2=A0 ret =3D utils-&gt;realloc(ret, alloced);<br>
+-=C2=A0 =C2=A0 =C2=A0 if (!ret) return SASL_NOMEM;<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if (!first) strcat(ret, &quot;,&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 strcat(ret, OPTION_MAXBUFFERSIZE);<br>
+-=C2=A0 =C2=A0 =C2=A0 sprintf(ret+strlen(ret), &quot;%lu&quot;, opts-&gt;m=
axbufsize);<br>
+-=C2=A0 =C2=A0 =C2=A0 first =3D 0;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (opts-&gt;mandatory &amp; BIT_REPLAY_DETECTION) {<br>
+-=C2=A0 =C2=A0 =C2=A0 alloced +=3D strlen(OPTION_MANDATORY)+strlen(OPTION_=
REPLAY_DETECTION)+1;<br>
+-=C2=A0 =C2=A0 =C2=A0 ret =3D utils-&gt;realloc(ret, alloced);<br>
+-=C2=A0 =C2=A0 =C2=A0 if (!ret) return SASL_NOMEM;<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if (!first) strcat(ret, &quot;,&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 strcat(ret, OPTION_MANDATORY);<br>
+-=C2=A0 =C2=A0 =C2=A0 strcat(ret, OPTION_REPLAY_DETECTION);<br>
+-=C2=A0 =C2=A0 =C2=A0 first =3D 0;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (opts-&gt;mandatory &amp; BIT_INTEGRITY) {<br>
+-=C2=A0 =C2=A0 =C2=A0 alloced +=3D strlen(OPTION_MANDATORY)+strlen(OPTION_=
INTEGRITY)-1+1;<br>
+-=C2=A0 =C2=A0 =C2=A0 ret =3D utils-&gt;realloc(ret, alloced);<br>
+-=C2=A0 =C2=A0 =C2=A0 if (!ret) return SASL_NOMEM;<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if (!first) strcat(ret, &quot;,&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 strcat(ret, OPTION_MANDATORY);<br>
+-=C2=A0 =C2=A0 =C2=A0 strncat(ret, OPTION_INTEGRITY, strlen(OPTION_INTEGRI=
TY)-1);<br>
+-=C2=A0 =C2=A0 =C2=A0 /* terminate string */<br>
+-=C2=A0 =C2=A0 =C2=A0 ret[alloced-1] =3D &#39;\0&#39;;<br>
+-=C2=A0 =C2=A0 =C2=A0 first =3D 0;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (opts-&gt;mandatory &amp; BIT_CONFIDENTIALITY) {<br>
+-=C2=A0 =C2=A0 =C2=A0 alloced +=3D strlen(OPTION_MANDATORY)+strlen(OPTION_=
CONFIDENTIALITY)-1+1;<br>
+-=C2=A0 =C2=A0 =C2=A0 ret =3D utils-&gt;realloc(ret, alloced);<br>
+-=C2=A0 =C2=A0 =C2=A0 if (!ret) return SASL_NOMEM;<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if (!first) strcat(ret, &quot;,&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 strcat(ret, OPTION_MANDATORY);<br>
+-=C2=A0 =C2=A0 =C2=A0 strncat(ret, OPTION_CONFIDENTIALITY, strlen(OPTION_C=
ONFIDENTIALITY)-1);<br>
+-=C2=A0 =C2=A0 =C2=A0 /* terminate string */<br>
+-=C2=A0 =C2=A0 =C2=A0 ret[alloced-1] =3D &#39;\0&#39;;<br>
+-=C2=A0 =C2=A0 =C2=A0 first =3D 0;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 *out =3D ret;<br>
+-=C2=A0 =C2=A0 return SASL_OK;<br>
+-}<br>
+-<br>
+-<br>
+-/*<br>
+- * Set the selected MDA.<br>
+- */<br>
+-static int SetMDA(srp_options_t *opts, context_t *text)<br>
+-{<br>
+-=C2=A0 =C2=A0 layer_option_t *opt;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 opt =3D FindOptionFromBit(opts-&gt;mda, digest_options);<br=
>
+-=C2=A0 =C2=A0 if (!opt) {<br>
+-=C2=A0 =C2=A0 =C2=A0 text-&gt;utils-&gt;log(NULL, SASL_LOG_ERR,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&quot;Unable to find SRP MDA option now\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 return SASL_FAIL;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 text-&gt;md =3D EVP_get_digestbyname(opt-&gt;evp_name);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return SASL_OK;<br>
+-}<br>
+-<br>
+-/*<br>
+- * Setup the selected security layer.<br>
+- */<br>
+-static int LayerInit(srp_options_t *opts, context_t *text,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sasl=
_out_params_t *oparams,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0unsigned char *enc_IV, unsigned char *dec_IV,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0unsi=
gned maxbufsize)<br>
+-{<br>
+-=C2=A0 =C2=A0 layer_option_t *opt;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if ((opts-&gt;integrity =3D=3D 0) &amp;&amp; (opts-&gt;conf=
identiality =3D=3D 0)) {<br>
+-=C2=A0 =C2=A0 =C2=A0 oparams-&gt;encode =3D NULL;<br>
+-=C2=A0 =C2=A0 =C2=A0 oparams-&gt;decode =3D NULL;<br>
+-=C2=A0 =C2=A0 =C2=A0 oparams-&gt;mech_ssf =3D 0;<br>
+-=C2=A0 =C2=A0 =C2=A0 text-&gt;utils-&gt;log(NULL, SASL_LOG_DEBUG, &quot;U=
sing no protection\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 return SASL_OK;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 oparams-&gt;encode =3D &amp;srp_encode;<br>
+-=C2=A0 =C2=A0 oparams-&gt;decode =3D &amp;srp_decode;<br>
+-=C2=A0 =C2=A0 oparams-&gt;maxoutbuf =3D opts-&gt;maxbufsize - 4; /* accou=
nt for 4-byte length */<br>
+-<br>
+-=C2=A0 =C2=A0 _plug_decode_init(&amp;text-&gt;decode_context, text-&gt;ut=
ils, maxbufsize);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (opts-&gt;replay_detection) {<br>
+-=C2=A0 =C2=A0 =C2=A0 text-&gt;utils-&gt;log(NULL, SASL_LOG_DEBUG, &quot;U=
sing replay detection\n&quot;);<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 text-&gt;layer |=3D BIT_REPLAY_DETECTION;<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 /* If no integrity layer specified, use default */<b=
r>
+-=C2=A0 =C2=A0 =C2=A0 if (!opts-&gt;integrity)<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 opts-&gt;integrity =3D default_digest-=
&gt;bit;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (opts-&gt;integrity) {<br>
+-=C2=A0 =C2=A0 =C2=A0 text-&gt;utils-&gt;log(NULL, SASL_LOG_DEBUG, &quot;U=
sing integrity protection\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 text-&gt;layer |=3D BIT_INTEGRITY;<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 opt =3D FindOptionFromBit(opts-&gt;integrity, digest=
_options);<br>
+-=C2=A0 =C2=A0 =C2=A0 if (!opt) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 text-&gt;utils-&gt;log(NULL, SASL_LOG_=
ERR,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0&quot;Unable to find SRP integrity layer option\n&q=
uot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return SASL_FAIL;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 oparams-&gt;mech_ssf =3D opt-&gt;ssf;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 /* Initialize the HMACs */<br>
+-=C2=A0 =C2=A0 =C2=A0 text-&gt;hmac_md =3D EVP_get_digestbyname(opt-&gt;ev=
p_name);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 text-&gt;hmac_send_ctx =3D HMAC_CTX_new();<br=
>
+-=C2=A0 =C2=A0 =C2=A0 HMAC_Init_ex(text-&gt;hmac_send_ctx, text-&gt;K, tex=
t-&gt;Klen, text-&gt;hmac_md, NULL);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 text-&gt;hmac_recv_ctx =3D HMAC_CTX_new();<br=
>
+-=C2=A0 =C2=A0 =C2=A0 HMAC_Init_ex(text-&gt;hmac_recv_ctx, text-&gt;K, tex=
t-&gt;Klen, text-&gt;hmac_md, NULL);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 /* account for HMAC */<br>
+-=C2=A0 =C2=A0 =C2=A0 oparams-&gt;maxoutbuf -=3D EVP_MD_size(text-&gt;hmac=
_md);<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (opts-&gt;confidentiality) {<br>
+-=C2=A0 =C2=A0 =C2=A0 text-&gt;utils-&gt;log(NULL, SASL_LOG_DEBUG,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&quot;Using confidentiality protection\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 text-&gt;layer |=3D BIT_CONFIDENTIALITY;<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 opt =3D FindOptionFromBit(opts-&gt;confidentiality, =
cipher_options);<br>
+-=C2=A0 =C2=A0 =C2=A0 if (!opt) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 text-&gt;utils-&gt;log(NULL, SASL_LOG_=
ERR,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0&quot;Unable to find SRP confidentiality layer opti=
on\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return SASL_FAIL;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 oparams-&gt;mech_ssf =3D opt-&gt;ssf;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 /* Initialize the ciphers */<br>
+-=C2=A0 =C2=A0 =C2=A0 text-&gt;cipher =3D EVP_get_cipherbyname(opt-&gt;evp=
_name);<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 text-&gt;cipher_enc_ctx =3D EVP_CIPHER_CTX_ne=
w();<br>
+-=C2=A0 =C2=A0 =C2=A0 EVP_CIPHER_CTX_init(text-&gt;cipher_enc_ctx);<br>
+-=C2=A0 =C2=A0 =C2=A0 EVP_EncryptInit(text-&gt;cipher_enc_ctx, text-&gt;ci=
pher, text-&gt;K, enc_IV);<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 text-&gt;cipher_dec_ctx =3D EVP_CIPHER_CTX_ne=
w();<br>
+-=C2=A0 =C2=A0 =C2=A0 EVP_CIPHER_CTX_init(text-&gt;cipher_dec_ctx);<br>
+-=C2=A0 =C2=A0 =C2=A0 EVP_DecryptInit(text-&gt;cipher_dec_ctx, text-&gt;ci=
pher, text-&gt;K, dec_IV);<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return SASL_OK;<br>
+-}<br>
+-<br>
+-static void LayerCleanup(context_t *text)<br>
+-{<br>
+-=C2=A0 =C2=A0 if (text-&gt;layer &amp; BIT_INTEGRITY) {<br>
+-=C2=A0 =C2=A0 =C2=A0 HMAC_CTX_free(text-&gt;hmac_send_ctx);<br>
+-=C2=A0 =C2=A0 =C2=A0 HMAC_CTX_free(text-&gt;hmac_recv_ctx);<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 if (text-&gt;layer &amp; BIT_CONFIDENTIALITY) {<br>
+-=C2=A0 =C2=A0 =C2=A0 EVP_CIPHER_CTX_free(text-&gt;cipher_enc_ctx);<br>
+-=C2=A0 =C2=A0 =C2=A0 EVP_CIPHER_CTX_free(text-&gt;cipher_dec_ctx);<br>
+-=C2=A0 =C2=A0 }<br>
+-}<br>
+-=C2=A0 =C2=A0 <br>
+-<br>
+-/*<br>
+- * Dispose of a SRP context (could be server or client)<br>
+- */ <br>
+-static void srp_common_mech_dispose(void *conn_context,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const sasl_utils_t *utils)<br=
>
+-{<br>
+-=C2=A0 =C2=A0 context_t *text =3D (context_t *) conn_context;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (!text) return;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 BN_clear_free(text-&gt;N);<br>
+-=C2=A0 =C2=A0 BN_clear_free(text-&gt;g);<br>
+-=C2=A0 =C2=A0 BN_clear_free(text-&gt;v);<br>
+-=C2=A0 =C2=A0 BN_clear_free(text-&gt;b);<br>
+-=C2=A0 =C2=A0 BN_clear_free(text-&gt;B);<br>
+-=C2=A0 =C2=A0 BN_clear_free(text-&gt;a);<br>
+-=C2=A0 =C2=A0 BN_clear_free(text-&gt;A);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (text-&gt;authid)=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0utils=
-&gt;free(text-&gt;authid);<br>
+-=C2=A0 =C2=A0 if (text-&gt;userid)=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0utils=
-&gt;free(text-&gt;userid);<br>
+-=C2=A0 =C2=A0 if (text-&gt;free_password)=C2=A0 _plug_free_secret(utils, =
&amp;(text-&gt;password));<br>
+-=C2=A0 =C2=A0 if (text-&gt;salt)=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
utils-&gt;free(text-&gt;salt);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (text-&gt;client_options) utils-&gt;free(text-&gt;client=
_options);<br>
+-=C2=A0 =C2=A0 if (text-&gt;server_options) utils-&gt;free(text-&gt;server=
_options);<br>
+- <br>
+-=C2=A0 =C2=A0 LayerCleanup(text);<br>
+-=C2=A0 =C2=A0 _plug_decode_free(&amp;text-&gt;decode_context);<br>
+-<br>
+-=C2=A0 =C2=A0 if (text-&gt;encode_buf)=C2=A0 =C2=A0 =C2=A0utils-&gt;free(=
text-&gt;encode_buf);<br>
+-=C2=A0 =C2=A0 if (text-&gt;decode_buf)=C2=A0 =C2=A0 =C2=A0utils-&gt;free(=
text-&gt;decode_buf);<br>
+-=C2=A0 =C2=A0 if (text-&gt;decode_pkt_buf) utils-&gt;free(text-&gt;decode=
_pkt_buf);<br>
+-=C2=A0 =C2=A0 if (text-&gt;out_buf)=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 utils-&gt;free(text-&gt;out_buf);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 utils-&gt;free(text);<br>
+-}<br>
+-<br>
+-static void<br>
+-srp_common_mech_free(void *global_context __attribute__((unused)),<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cons=
t sasl_utils_t *utils __attribute__((unused)))<br>
+-{<br>
+-=C2=A0 =C2=A0 /* Don&#39;t call EVP_cleanup(); here, as this might confus=
e the calling<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0application if it also uses OpenSSL */<br>
+-}<br>
+-<br>
+-<br>
+-/*****************************=C2=A0 Server Section=C2=A0 ***************=
**************/<br>
+-<br>
+-/* A large safe prime (N =3D 2q+1, where q is prime)<br>
+- *<br>
+- * Use N with the most bits from our table.<br>
+- *<br>
+- * All arithmetic is done modulo N<br>
+- */<br>
+-static int generate_N_and_g(BIGNUM **N, BIGNUM **g)<br>
+-{<br>
+-=C2=A0 =C2=A0 int result;<br>
+-<br>
+-=C2=A0 =C2=A0 *N =3D BN_new();<br>
+-=C2=A0 =C2=A0 result =3D BN_hex2bn(N, Ng_tab[NUM_Ng-1].N);<br>
+-=C2=A0 =C2=A0 if (!result) return SASL_FAIL;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 *g =3D BN_new();<br>
+-=C2=A0 =C2=A0 BN_set_word(*g, Ng_tab[NUM_Ng-1].g);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return SASL_OK;<br>
+-}<br>
+-<br>
+-static int CalculateV(context_t *text,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 BIG=
NUM *N, BIGNUM *g,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 con=
st char *user,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 con=
st unsigned char *pass, unsigned passlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 BIG=
NUM **v, char **salt, int *saltlen)<br>
+-{<br>
+-=C2=A0 =C2=A0 BIGNUM *x =3D NULL;<br>
+-=C2=A0 =C2=A0 BN_CTX *ctx =3D BN_CTX_new();<br>
+-=C2=A0 =C2=A0 int r;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* generate &lt;salt&gt; */=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 *saltlen =3D SRP_MAXBLOCKSIZE;<br>
+-=C2=A0 =C2=A0 *salt =3D (char *)text-&gt;utils-&gt;malloc(*saltlen);<br>
+-=C2=A0 =C2=A0 if (!*salt) return SASL_NOMEM;<br>
+-=C2=A0 =C2=A0 text-&gt;utils-&gt;rand(text-&gt;utils-&gt;rpool, *salt, *s=
altlen);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 r =3D CalculateX(text, *salt, *saltlen, user, pass, passlen=
, &amp;x);<br>
+-=C2=A0 =C2=A0 if (r) {<br>
+-=C2=A0 =C2=A0 =C2=A0 text-&gt;utils-&gt;seterror(text-&gt;utils-&gt;conn,=
 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Error calculating &#39;x&#39;&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 return r;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* v =3D g^x % N */<br>
+-=C2=A0 =C2=A0 *v =3D BN_new();<br>
+-=C2=A0 =C2=A0 BN_mod_exp(*v, g, x, N, ctx);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 BN_CTX_free(ctx);<br>
+-=C2=A0 =C2=A0 BN_clear_free(x);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return r;=C2=A0 =C2=A0<br>
+-}<br>
+-<br>
+-static int CalculateB(context_t *text=C2=A0 __attribute__((unused)),<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 BIG=
NUM *v, BIGNUM *N, BIGNUM *g, BIGNUM **b, BIGNUM **B)<br>
+-{<br>
+-=C2=A0 =C2=A0 BIGNUM *v3 =3D BN_new();<br>
+-=C2=A0 =C2=A0 BN_CTX *ctx =3D BN_CTX_new();<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Generate b */<br>
+-=C2=A0 =C2=A0 GetRandBigInt(b);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Per [SRP]: make sure b &gt; log[g](N) -- g is always 2 *=
/<br>
+-=C2=A0 =C2=A0 BN_add_word(*b, BN_num_bits(N));<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* B =3D (3v + g^b) % N */<br>
+-=C2=A0 =C2=A0 BN_set_word(v3, 3);<br>
+-=C2=A0 =C2=A0 BN_mod_mul(v3, v3, v, N, ctx);<br>
+-<br>
+-=C2=A0 =C2=A0 *B =3D BN_new();<br>
+-=C2=A0 =C2=A0 BN_mod_exp(*B, g, *b, N, ctx);<br>
+-#if OPENSSL_VERSION_NUMBER &gt;=3D 0x00907000L<br>
+-=C2=A0 =C2=A0 BN_mod_add(*B, *B, v3, N, ctx);<br>
+-#else<br>
+-=C2=A0 =C2=A0 BN_add(*B, *B, v3);<br>
+-=C2=A0 =C2=A0 BN_mod(*B, *B, N, ctx);<br>
+-#endif<br>
+-<br>
+-=C2=A0 =C2=A0 BN_clear_free(v3);<br>
+-=C2=A0 =C2=A0 BN_CTX_free(ctx);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return SASL_OK;<br>
+-}<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-static int ServerCalculateK(context_t *text, BIGNUM *v,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 BIGNUM *N, BIGNUM *A, BIGNUM *b, BIGNUM *B,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 unsigned char *K, unsigned int *Klen)<br>
+-{<br>
+-=C2=A0 =C2=A0 unsigned char hash[EVP_MAX_MD_SIZE];<br>
+-=C2=A0 =C2=A0 unsigned int hashlen;<br>
+-=C2=A0 =C2=A0 BIGNUM *u =3D BN_new();<br>
+-=C2=A0 =C2=A0 BIGNUM *base =3D BN_new();<br>
+-=C2=A0 =C2=A0 BIGNUM *S =3D BN_new();<br>
+-=C2=A0 =C2=A0 BN_CTX *ctx =3D BN_CTX_new();<br>
+-=C2=A0 =C2=A0 int r;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* u =3D H(A | B) */<br>
+-=C2=A0 =C2=A0 r =3D MakeHash(text-&gt;md, hash, &amp;hashlen, &quot;%m%m&=
quot;, A, B);<br>
+-=C2=A0 =C2=A0 if (r) return r;<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 BN_bin2bn(hash, hashlen, u);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* S =3D (Av^u) ^ b % N */<br>
+-=C2=A0 =C2=A0 BN_mod_exp(base, v, u, N, ctx);<br>
+-=C2=A0 =C2=A0 BN_mod_mul(base, base, A, N, ctx);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 BN_mod_exp(S, base, b, N, ctx);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* per Tom Wu: make sure Av^u !=3D 1 (mod N) */<br>
+-=C2=A0 =C2=A0 if (BN_is_one(base)) {<br>
+-=C2=A0 =C2=A0 =C2=A0 SETERROR(text-&gt;utils, &quot;Unsafe SRP value for =
&#39;Av^u&#39;\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 r =3D SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 =C2=A0 goto err;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* per Tom Wu: make sure Av^u !=3D -1 (mod N) */<br>
+-=C2=A0 =C2=A0 BN_add_word(base, 1);<br>
+-=C2=A0 =C2=A0 if (BN_cmp(S, N) =3D=3D 0) {<br>
+-=C2=A0 =C2=A0 =C2=A0 SETERROR(text-&gt;utils, &quot;Unsafe SRP value for =
&#39;Av^u&#39;\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 r =3D SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 =C2=A0 goto err;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* K =3D H(S) */<br>
+-=C2=A0 =C2=A0 r =3D MakeHash(text-&gt;md, K, Klen, &quot;%m&quot;, S);<br=
>
+-=C2=A0 =C2=A0 if (r) goto err;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 r =3D SASL_OK;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 err:<br>
+-=C2=A0 =C2=A0 BN_CTX_free(ctx);<br>
+-=C2=A0 =C2=A0 BN_clear_free(u);<br>
+-=C2=A0 =C2=A0 BN_clear_free(base);<br>
+-=C2=A0 =C2=A0 BN_clear_free(S);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return r;<br>
+-}<br>
+-<br>
+-static int ParseUserSecret(const sasl_utils_t *utils,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0char *secret, size_t seclen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0char **mda, BIGNUM **v, char **salt, int *saltlen)<br>
+-{<br>
+-=C2=A0 =C2=A0 int r;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* The secret data is stored as suggested in RFC 2945:<br>
+-=C2=A0 =C2=A0 =C2=A0*<br>
+-=C2=A0 =C2=A0 =C2=A0*=C2=A0 { utf8(mda) mpi(v) os(salt) }=C2=A0 (base64 e=
ncoded)<br>
+-=C2=A0 =C2=A0 =C2=A0*/<br>
+-=C2=A0 =C2=A0 r =3D utils-&gt;decode64(secret, seclen, secret, seclen, (u=
nsigned *) &amp;seclen);<br>
+-<br>
+-=C2=A0 =C2=A0 if (!r)<br>
+-=C2=A0 =C2=A0 =C2=A0 r =3D UnBuffer(utils, secret, seclen, &quot;%s%m%o&q=
uot;, mda, v, saltlen, salt);<br>
+-=C2=A0 =C2=A0 if (r) {<br>
+-=C2=A0 =C2=A0 =C2=A0 utils-&gt;seterror(utils-&gt;conn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &quot;Error UnBuffering user secret&quot;);<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 return r;<br>
+-}<br>
+-<br>
+-static int CreateServerOptions(sasl_server_params_t *sparams, char **out)=
<br>
+-{<br>
+-=C2=A0 =C2=A0 srp_options_t opts;<br>
+-=C2=A0 =C2=A0 sasl_ssf_t limitssf, requiressf;<br>
+-=C2=A0 =C2=A0 layer_option_t *optlist;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* zero out options */<br>
+-=C2=A0 =C2=A0 memset(&amp;opts,0,sizeof(srp_options_t));<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Add mda */<br>
+-=C2=A0 =C2=A0 opts.mda =3D server_mda-&gt;bit;<br>
+-<br>
+-=C2=A0 =C2=A0 if(sparams-&gt;props.maxbufsize =3D=3D 0) {<br>
+-=C2=A0 =C2=A0 =C2=A0 limitssf =3D 0;<br>
+-=C2=A0 =C2=A0 =C2=A0 requiressf =3D 0;<br>
+-=C2=A0 =C2=A0 } else {<br>
+-=C2=A0 =C2=A0 =C2=A0 if (sparams-&gt;props.max_ssf &lt; sparams-&gt;exter=
nal_ssf) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 limitssf =3D 0;<br>
+-=C2=A0 =C2=A0 =C2=A0 } else {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 limitssf =3D sparams-&gt;props.max_ssf=
 - sparams-&gt;external_ssf;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 if (sparams-&gt;props.min_ssf &lt; sparams-&gt;exter=
nal_ssf) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 requiressf =3D 0;<br>
+-=C2=A0 =C2=A0 =C2=A0 } else {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 requiressf =3D sparams-&gt;props.min_s=
sf - sparams-&gt;external_ssf;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /*<br>
+-=C2=A0 =C2=A0 =C2=A0* Add integrity options<br>
+-=C2=A0 =C2=A0 =C2=A0* Can&#39;t advertise integrity w/o support for defau=
lt HMAC<br>
+-=C2=A0 =C2=A0 =C2=A0*/<br>
+-=C2=A0 =C2=A0 if (default_digest-&gt;enabled) {<br>
+-=C2=A0 =C2=A0 =C2=A0 optlist =3D digest_options;<br>
+-=C2=A0 =C2=A0 =C2=A0 while(optlist-&gt;name) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (optlist-&gt;enabled &amp;&amp;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /*(requiressf &lt;=3D 1)=
 &amp;&amp;*/ (limitssf &gt;=3D 1)) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 opts.integrity |=3D optl=
ist-&gt;bit;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 optlist++;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* if we set any integrity options we can advertise replay =
detection */<br>
+-=C2=A0 =C2=A0 if (opts.integrity) {<br>
+-=C2=A0 =C2=A0 =C2=A0 opts.replay_detection =3D 1;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /*<br>
+-=C2=A0 =C2=A0 =C2=A0* Add confidentiality options<br>
+-=C2=A0 =C2=A0 =C2=A0* Can&#39;t advertise confidentiality w/o support for=
 default cipher<br>
+-=C2=A0 =C2=A0 =C2=A0*/<br>
+-=C2=A0 =C2=A0 if (default_cipher-&gt;enabled) {<br>
+-=C2=A0 =C2=A0 =C2=A0 optlist =3D cipher_options;<br>
+-=C2=A0 =C2=A0 =C2=A0 while(optlist-&gt;name) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (optlist-&gt;enabled &amp;&amp;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (requiressf &lt;=3D optl=
ist-&gt;ssf) &amp;&amp;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (limitssf &gt;=3D optlis=
t-&gt;ssf)) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 opts.confidentiality |=
=3D optlist-&gt;bit;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 optlist++;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Add mandatory options */<br>
+-=C2=A0 =C2=A0 if (requiressf &gt;=3D 1)<br>
+-=C2=A0 =C2=A0 =C2=A0 opts.mandatory =3D BIT_REPLAY_DETECTION | BIT_INTEGR=
ITY;<br>
+-=C2=A0 =C2=A0 if (requiressf &gt; 1)<br>
+-=C2=A0 =C2=A0 =C2=A0 opts.mandatory |=3D BIT_CONFIDENTIALITY;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Add maxbuffersize */<br>
+-=C2=A0 =C2=A0 opts.maxbufsize =3D SRP_MAXBUFFERSIZE;<br>
+-=C2=A0 =C2=A0 if (sparams-&gt;props.maxbufsize &amp;&amp;<br>
+-=C2=A0 =C2=A0 =C2=A0 sparams-&gt;props.maxbufsize &lt; opts.maxbufsize)<b=
r>
+-=C2=A0 =C2=A0 =C2=A0 opts.maxbufsize =3D sparams-&gt;props.maxbufsize;<br=
>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return OptionsToString(sparams-&gt;utils, &amp;opts, out);<=
br>
+-}<br>
+-<br>
+-static int<br>
+-srp_server_mech_new(void *glob_context __attribute__((unused)),<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sasl_serve=
r_params_t *params,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char=
 *challenge __attribute__((unused)),<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 unsigned c=
hallen __attribute__((unused)),<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 void **con=
n_context)<br>
+-{<br>
+-=C2=A0 =C2=A0 context_t *text;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* holds state are in */<br>
+-=C2=A0 =C2=A0 text =3D params-&gt;utils-&gt;malloc(sizeof(context_t));<br=
>
+-=C2=A0 =C2=A0 if (text =3D=3D NULL) {<br>
+-=C2=A0 =C2=A0 =C2=A0 MEMERROR(params-&gt;utils);<br>
+-=C2=A0 =C2=A0 =C2=A0 return SASL_NOMEM;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 memset(text, 0, sizeof(context_t));<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 text-&gt;state =3D 1;<br>
+-=C2=A0 =C2=A0 text-&gt;utils =3D params-&gt;utils;<br>
+-=C2=A0 =C2=A0 text-&gt;md =3D EVP_get_digestbyname(server_mda-&gt;evp_nam=
e);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 *conn_context =3D text;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return SASL_OK;<br>
+-}<br>
+-<br>
+-static int srp_server_mech_step1(context_t *text,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sasl_server_params_t *params,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *clientin,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned clientinlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char **serverout,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned *serveroutlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sasl_out_params_t *oparams)<br>
+-{<br>
+-=C2=A0 =C2=A0 int result;<br>
+-=C2=A0 =C2=A0 char *sid =3D NULL;<br>
+-=C2=A0 =C2=A0 char *cn =3D NULL;<br>
+-=C2=A0 =C2=A0 int cnlen;<br>
+-=C2=A0 =C2=A0 char *realm =3D NULL;<br>
+-=C2=A0 =C2=A0 char *user =3D NULL;<br>
+-=C2=A0 =C2=A0 const char *password_request[] =3D { &quot;*cmusaslsecretSR=
P&quot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0SASL_AUX_PASSWOR=
D,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0NULL };<br>
+-=C2=A0 =C2=A0 struct propval auxprop_values[3];<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Expect:<br>
+-=C2=A0 =C2=A0 =C2=A0*<br>
+-=C2=A0 =C2=A0 =C2=A0* U - authentication identity<br>
+-=C2=A0 =C2=A0 =C2=A0* I - authorization identity<br>
+-=C2=A0 =C2=A0 =C2=A0* sid - session id<br>
+-=C2=A0 =C2=A0 =C2=A0* cn - client nonce<br>
+-=C2=A0 =C2=A0 =C2=A0*<br>
+-=C2=A0 =C2=A0 =C2=A0* { utf8(U) utf8(I) utf8(sid) os(cn) }<br>
+-=C2=A0 =C2=A0 =C2=A0*<br>
+-=C2=A0 =C2=A0 =C2=A0*/<br>
+-=C2=A0 =C2=A0 result =3D UnBuffer(params-&gt;utils, clientin, clientinlen=
,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &qu=
ot;%s%s%s%o&quot;, &amp;text-&gt;authid, &amp;text-&gt;userid, &amp;sid,<br=
>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &am=
p;cnlen, &amp;cn);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&gt;utils-&gt;c=
onn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Error UnBuffering input in step 1&quo=
t;);<br>
+-=C2=A0 =C2=A0 =C2=A0 return result;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 /* Get the realm */<br>
+-=C2=A0 =C2=A0 result =3D _plug_parseuser(params-&gt;utils, &amp;user, &am=
p;realm, params-&gt;user_realm,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0params-&gt;serverFQDN, text-&gt;authid);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&gt;utils-&gt;c=
onn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Error getting realm&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Generate N and g */<br>
+-=C2=A0 =C2=A0 result =3D generate_N_and_g(&amp;text-&gt;N, &amp;text-&gt;=
g);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(text-&gt;utils-&gt;con=
n, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Error calculating N and g&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 return result;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Get user secret */<br>
+-=C2=A0 =C2=A0 result =3D params-&gt;utils-&gt;prop_request(params-&gt;pro=
pctx, password_request);<br>
+-=C2=A0 =C2=A0 if (result !=3D SASL_OK) goto cleanup;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* this will trigger the getting of the aux properties */<b=
r>
+-=C2=A0 =C2=A0 result =3D params-&gt;canon_user(params-&gt;utils-&gt;conn,=
<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 text-&gt;authid, 0, SASL_CU_AUTHID, oparams=
);<br>
+-=C2=A0 =C2=A0 if (result !=3D SASL_OK) goto cleanup;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 result =3D params-&gt;canon_user(params-&gt;utils-&gt;conn,=
<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 text-&gt;userid, 0, SASL_CU_AUTHZID, oparam=
s);<br>
+-=C2=A0 =C2=A0 if (result !=3D SASL_OK) goto cleanup;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 result =3D params-&gt;utils-&gt;prop_getnames(params-&gt;pr=
opctx, password_request,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 auxprop_=
values);<br>
+-=C2=A0 =C2=A0 if (result &lt; 0 ||<br>
+-=C2=A0 =C2=A0 =C2=A0 ((!auxprop_values[0].name || !auxprop_values[0].valu=
es) &amp;&amp;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0(!auxprop_values[1].name || !auxprop_values[1]=
.values))) {<br>
+-=C2=A0 =C2=A0 =C2=A0 /* We didn&#39;t find this username */<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&gt;utils-&gt;c=
onn,0,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;no secret in database&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 result =3D params-&gt;transition ? SASL_TRANS : SASL=
_NOUSER;<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (auxprop_values[0].name &amp;&amp; auxprop_values[0].val=
ues) {<br>
+-=C2=A0 =C2=A0 =C2=A0 char *mda =3D NULL;<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 /* We have a precomputed verifier */<br>
+-=C2=A0 =C2=A0 =C2=A0 result =3D ParseUserSecret(params-&gt;utils,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(char*) auxprop_values[0].values[0],<=
br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0auxprop_values[0].valsize,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;mda, &amp;text-&gt;v, &amp;text-=
&gt;salt, &amp;text-&gt;saltlen);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* ParseUserSecret sets error, if any =
*/<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (mda) params-&gt;utils-&gt;free(mda=
);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 /* find mda */<br>
+-=C2=A0 =C2=A0 =C2=A0 server_mda =3D digest_options;<br>
+-=C2=A0 =C2=A0 =C2=A0 while (server_mda-&gt;name) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!strcasecmp(server_mda-&gt;name, m=
da))<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 server_mda++;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if (!server_mda-&gt;name) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&=
gt;utils-&gt;conn, 0,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;unknown SRP mda &#39;%s=
&#39;&quot;, mda);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;free(mda);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 result =3D SASL_FAIL;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;free(mda);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 } else if (auxprop_values[1].name &amp;&amp; auxprop_values=
[1].values) {<br>
+-=C2=A0 =C2=A0 =C2=A0 /* We only have the password -- calculate the verifi=
er */<br>
+-=C2=A0 =C2=A0 =C2=A0 int len =3D strlen(auxprop_values[1].values[0]);<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 if (len =3D=3D 0) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&=
gt;utils-&gt;conn,0,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;empty secret&quot;);<br=
>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 result =3D SASL_FAIL;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 result =3D CalculateV(text, text-&gt;N, text-&gt;g, =
text-&gt;authid,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 (unsigned char *) auxprop_values[1].values[0], len,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 &amp;text-&gt;v, &amp;text-&gt;salt, &amp;text-&gt;saltle=
n);<br>
+-=C2=A0 =C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&=
gt;utils-&gt;conn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Error calculating v&quo=
t;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 } else {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&gt;utils-&gt;c=
onn, 0,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Have neither type of secret&quot;);<b=
r>
+-=C2=A0 =C2=A0 =C2=A0 result =3D SASL_FAIL;<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* erase the plaintext password */<br>
+-=C2=A0 =C2=A0 params-&gt;utils-&gt;prop_erase(params-&gt;propctx, passwor=
d_request[1]);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Calculate B */<br>
+-=C2=A0 =C2=A0 result =3D CalculateB(text, text-&gt;v, text-&gt;N, text-&g=
t;g, &amp;text-&gt;b, &amp;text-&gt;B);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&gt;utils-&gt;c=
onn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Error calculating B&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 return result;<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 /* Create L */<br>
+-=C2=A0 =C2=A0 result =3D CreateServerOptions(params, &amp;text-&gt;server=
_options);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&gt;utils-&gt;c=
onn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Error creating server options&quot;);=
<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Send out:<br>
+-=C2=A0 =C2=A0 =C2=A0*<br>
+-=C2=A0 =C2=A0 =C2=A0* N - safe prime modulus<br>
+-=C2=A0 =C2=A0 =C2=A0* g - generator<br>
+-=C2=A0 =C2=A0 =C2=A0* s - salt<br>
+-=C2=A0 =C2=A0 =C2=A0* B - server&#39;s public key<br>
+-=C2=A0 =C2=A0 =C2=A0* L - server options (available layers etc)<br>
+-=C2=A0 =C2=A0 =C2=A0*<br>
+-=C2=A0 =C2=A0 =C2=A0* { 0x00 mpi(N) mpi(g) os(s) mpi(B) utf8(L) }<br>
+-=C2=A0 =C2=A0 =C2=A0*<br>
+-=C2=A0 =C2=A0 =C2=A0*/<br>
+-=C2=A0 =C2=A0 result =3D MakeBuffer(text-&gt;utils, &amp;text-&gt;out_buf=
, &amp;text-&gt;out_buf_len,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 serveroutlen, &quot;%c%m%m%o%m%s&quot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 0x00, text-&gt;N, text-&gt;g, text-&gt;saltlen, text-&gt;salt,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 text-&gt;B, text-&gt;server_options);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&gt;utils-&gt;c=
onn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Error creating SRP buffer from data i=
n step 1&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 *serverout =3D text-&gt;out_buf;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 text-&gt;state =3D 2;<br>
+-=C2=A0 =C2=A0 result =3D SASL_CONTINUE;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 cleanup:<br>
+-=C2=A0 =C2=A0 if (sid) params-&gt;utils-&gt;free(sid);<br>
+-=C2=A0 =C2=A0 if (cn) params-&gt;utils-&gt;free(cn);<br>
+-=C2=A0 =C2=A0 if (user) params-&gt;utils-&gt;free(user);<br>
+-=C2=A0 =C2=A0 if (realm) params-&gt;utils-&gt;free(realm);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return result;<br>
+-}<br>
+-<br>
+-static int srp_server_mech_step2(context_t *text,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 sasl_server_params_t *params,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 const char *clientin,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 unsigned clientinlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 const char **serverout,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 unsigned *serveroutlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 sasl_out_params_t *oparams)<br>
+-{<br>
+-=C2=A0 =C2=A0 int result;=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 unsigned char *M1 =3D NULL, *cIV =3D NULL; /* don&#39;t fre=
e */<br>
+-=C2=A0 =C2=A0 unsigned int M1len, cIVlen;<br>
+-=C2=A0 =C2=A0 srp_options_t client_opts;<br>
+-=C2=A0 =C2=A0 unsigned char myM1[EVP_MAX_MD_SIZE];<br>
+-=C2=A0 =C2=A0 unsigned int myM1len;<br>
+-=C2=A0 =C2=A0 unsigned int i;<br>
+-=C2=A0 =C2=A0 unsigned char M2[EVP_MAX_MD_SIZE];<br>
+-=C2=A0 =C2=A0 unsigned int M2len;<br>
+-=C2=A0 =C2=A0 unsigned char sIV[SRP_MAXBLOCKSIZE];<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Expect:<br>
+-=C2=A0 =C2=A0 =C2=A0*<br>
+-=C2=A0 =C2=A0 =C2=A0* A - client&#39;s public key<br>
+-=C2=A0 =C2=A0 =C2=A0* M1 - client evidence<br>
+-=C2=A0 =C2=A0 =C2=A0* o - client option list<br>
+-=C2=A0 =C2=A0 =C2=A0* cIV - client&#39;s initial vector<br>
+-=C2=A0 =C2=A0 =C2=A0*<br>
+-=C2=A0 =C2=A0 =C2=A0* { mpi(A) os(M1) utf8(o) os(cIV) }<br>
+-=C2=A0 =C2=A0 =C2=A0*<br>
+-=C2=A0 =C2=A0 =C2=A0*/<br>
+-=C2=A0 =C2=A0 result =3D UnBuffer(params-&gt;utils, clientin, clientinlen=
,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &qu=
ot;%m%-o%s%-o&quot;, &amp;text-&gt;A, &amp;M1len, &amp;M1,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &am=
p;text-&gt;client_options, &amp;cIVlen, &amp;cIV);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&gt;utils-&gt;c=
onn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Error UnBuffering input in step 2&quo=
t;);<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Per [SRP]: reject A &lt;=3D 0 */<br>
+-=C2=A0 =C2=A0 if (BigIntCmpWord(text-&gt;A, 0) &lt;=3D 0) {<br>
+-=C2=A0 =C2=A0 =C2=A0 SETERROR(params-&gt;utils, &quot;Illegal value for &=
#39;A&#39;\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 result =3D SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 /* parse client options */<br>
+-=C2=A0 =C2=A0 result =3D ParseOptions(params-&gt;utils, text-&gt;client_o=
ptions, &amp;client_opts, 1);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&gt;utils-&gt;c=
onn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Error parsing user&#39;s options&quot=
;);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if (client_opts.confidentiality) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Mark that we attempted confidential=
ity layer negotiation */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 oparams-&gt;mech_ssf =3D 2;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 else if (client_opts.integrity || client_opts.replay=
_detection) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Mark that we attempted integrity la=
yer negotiation */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 oparams-&gt;mech_ssf =3D 1;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 return result;<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 result =3D SetMDA(&amp;client_opts, text);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&gt;utils-&gt;c=
onn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Error setting options&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 return result;=C2=A0 =C2=A0<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 /* Calculate K */<br>
+-=C2=A0 =C2=A0 result =3D ServerCalculateK(text, text-&gt;v, text-&gt;N, t=
ext-&gt;A,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 text-&gt;b, text-&gt;B, text-&gt;K, &amp;text-&gt;=
Klen);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&gt;utils-&gt;c=
onn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Error calculating K&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 return result;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* See if M1 is correct */<br>
+-=C2=A0 =C2=A0 result =3D CalculateM1(text, text-&gt;N, text-&gt;g, text-&=
gt;authid,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0text-&gt;salt, text-&gt;saltlen, text-&gt;A, text-&gt;B,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0text-&gt;K, text-&gt;Klen, text-&gt;userid,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0text-&gt;server_options, myM1, &amp;myM1len);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&gt;utils-&gt;c=
onn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Error calculating M1&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (myM1len !=3D M1len) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&gt;utils-&gt;c=
onn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;SRP M1 lengths do not match&quot;);<b=
r>
+-=C2=A0 =C2=A0 =C2=A0 result =3D SASL_BADAUTH;<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 for (i =3D 0; i &lt; myM1len; i++) {<br>
+-=C2=A0 =C2=A0 =C2=A0 if (myM1[i] !=3D M1[i]) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&=
gt;utils-&gt;conn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;client evidence does no=
t match what we &quot;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;calculated. Probably a =
password error&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 result =3D SASL_BADAUTH;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* calculate M2 to send */<br>
+-=C2=A0 =C2=A0 result =3D CalculateM2(text, text-&gt;A, M1, M1len, text-&g=
t;K, text-&gt;Klen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0text-&gt;userid, text-&gt;client_options, &quot;&quot;, 0,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0M2, &amp;M2len);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&gt;utils-&gt;c=
onn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Error calculating M2 (server evidence=
)&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Create sIV (server initial vector) */<br>
+-=C2=A0 =C2=A0 text-&gt;utils-&gt;rand(text-&gt;utils-&gt;rpool, (char *) =
sIV, sizeof(sIV));<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /*<br>
+-=C2=A0 =C2=A0 =C2=A0* Send out:<br>
+-=C2=A0 =C2=A0 =C2=A0* M2 - server evidence<br>
+-=C2=A0 =C2=A0 =C2=A0* sIV - server&#39;s initial vector<br>
+-=C2=A0 =C2=A0 =C2=A0* sid - session id<br>
+-=C2=A0 =C2=A0 =C2=A0* ttl - time to live<br>
+-=C2=A0 =C2=A0 =C2=A0*<br>
+-=C2=A0 =C2=A0 =C2=A0* { os(M2) os(sIV) utf8(sid) uint(ttl) }<br>
+-=C2=A0 =C2=A0 =C2=A0*/<br>
+-=C2=A0 =C2=A0 result =3D MakeBuffer(text-&gt;utils, &amp;text-&gt;out_buf=
, &amp;text-&gt;out_buf_len,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 serveroutlen, &quot;%o%o%s%u&quot;, M2len, M2,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 sizeof(sIV), sIV, &quot;&quot;, 0);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&gt;utils-&gt;c=
onn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Error making output buffer in SRP ste=
p 3&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 *serverout =3D text-&gt;out_buf;<br>
+-<br>
+-=C2=A0 =C2=A0 /* configure security layer */<br>
+-=C2=A0 =C2=A0 result =3D LayerInit(&amp;client_opts, text, oparams, cIV, =
sIV,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0params-&gt;props.maxbufsize);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&gt;utils-&gt;c=
onn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Error initializing security layer&quo=
t;);<br>
+-=C2=A0 =C2=A0 =C2=A0 return result;=C2=A0 =C2=A0<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 /* set oparams */<br>
+-=C2=A0 =C2=A0 oparams-&gt;doneflag =3D 1;<br>
+-=C2=A0 =C2=A0 oparams-&gt;param_version =3D 0;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 result =3D SASL_OK;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 cleanup:<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return result;<br>
+-}<br>
+-<br>
+-static int srp_server_mech_step(void *conn_context,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sasl_server_params_t *sparams,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char *clientin,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 unsigned clientinlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char **serverout,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 unsigned *serveroutlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sasl_out_params_t *oparams)<br>
+-{<br>
+-=C2=A0 =C2=A0 context_t *text =3D (context_t *) conn_context;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (!sparams<br>
+-=C2=A0 =C2=A0 =C2=A0 || !serverout<br>
+-=C2=A0 =C2=A0 =C2=A0 || !serveroutlen<br>
+-=C2=A0 =C2=A0 =C2=A0 || !oparams)<br>
+-=C2=A0 =C2=A0 =C2=A0 return SASL_BADPARAM;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 *serverout =3D NULL;<br>
+-=C2=A0 =C2=A0 *serveroutlen =3D 0;<br>
+-<br>
+-=C2=A0 =C2=A0 if (text =3D=3D NULL) {<br>
+-=C2=A0 =C2=A0 =C2=A0 return SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 sparams-&gt;utils-&gt;log(NULL, SASL_LOG_DEBUG,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &quot;SRP server step %d\n&quot;, text-&gt;state);<br>
+-<br>
+-=C2=A0 =C2=A0 switch (text-&gt;state) {<br>
+-<br>
+-=C2=A0 =C2=A0 case 1:<br>
+-=C2=A0 =C2=A0 =C2=A0 return srp_server_mech_step1(text, sparams, clientin=
, clientinlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0serverout, serveroutlen=
, oparams);<br>
+-<br>
+-=C2=A0 =C2=A0 case 2:<br>
+-=C2=A0 =C2=A0 =C2=A0 return srp_server_mech_step2(text, sparams, clientin=
, clientinlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0serverout, serveroutlen=
, oparams);<br>
+-<br>
+-=C2=A0 =C2=A0 default:<br>
+-=C2=A0 =C2=A0 =C2=A0 sparams-&gt;utils-&gt;seterror(sparams-&gt;utils-&gt=
;conn, 0,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;Invalid SRP server step %d&quot=
;, text-&gt;state);<br>
+-=C2=A0 =C2=A0 =C2=A0 return SASL_FAIL;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return SASL_FAIL; /* should never get here */<br>
+-}<br>
+-<br>
+-#ifdef DO_SRP_SETPASS<br>
+-static int srp_setpass(void *glob_context __attribute__((unused)),<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0sasl_server_params_t *sparams,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0const char *userstr,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0const char *pass,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0unsigned passlen __attribute__((unused)),<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0const char *oldpass __attribute__((unused)),<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0unsigned oldpasslen __attribute__((unused)),<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0unsigned flags)<br>
+-{<br>
+-=C2=A0 =C2=A0 int r;<br>
+-=C2=A0 =C2=A0 char *user =3D NULL;<br>
+-=C2=A0 =C2=A0 char *user_only =3D NULL;<br>
+-=C2=A0 =C2=A0 char *realm =3D NULL;<br>
+-=C2=A0 =C2=A0 sasl_secret_t *sec =3D NULL;<br>
+-=C2=A0 =C2=A0 struct propctx *propctx =3D NULL;<br>
+-=C2=A0 =C2=A0 const char *store_request[] =3D { &quot;cmusaslsecretSRP&qu=
ot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0NULL };<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Do we have a backend that can store properties? */<br>
+-=C2=A0 =C2=A0 if (!sparams-&gt;utils-&gt;auxprop_store ||<br>
+-=C2=A0 =C2=A0 =C2=A0 sparams-&gt;utils-&gt;auxprop_store(NULL, NULL, NULL=
) !=3D SASL_OK) {<br>
+-=C2=A0 =C2=A0 =C2=A0 SETERROR(sparams-&gt;utils, &quot;SRP: auxprop backe=
nd can&#39;t store properties&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 return SASL_NOMECH;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* NB: Ideally we need to canonicalize userstr here */<br>
+-=C2=A0 =C2=A0 r =3D _plug_parseuser(sparams-&gt;utils, &amp;user_only, &a=
mp;realm, sparams-&gt;user_realm,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 sparams-&gt;serverFQDN, userstr);<br>
+-<br>
+-=C2=A0 =C2=A0 if (r) {<br>
+-=C2=A0 =C2=A0 =C2=A0 sparams-&gt;utils-&gt;seterror(sparams-&gt;utils-&gt=
;conn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;Error parsing user&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 return r;<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 r =3D _plug_make_fulluser(sparams-&gt;utils, &amp;user, use=
r_only, realm);<br>
+-<br>
+-=C2=A0 =C2=A0 if (r) {<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 if ((flags &amp; SASL_SET_DISABLE) || pass =3D=3D NULL) {<b=
r>
+-=C2=A0 =C2=A0 =C2=A0 sec =3D NULL;<br>
+-=C2=A0 =C2=A0 } else {<br>
+-=C2=A0 =C2=A0 =C2=A0 context_t *text =3D NULL;<br>
+-=C2=A0 =C2=A0 =C2=A0 BIGNUM *N =3D NULL;<br>
+-=C2=A0 =C2=A0 =C2=A0 BIGNUM *g =3D NULL;<br>
+-=C2=A0 =C2=A0 =C2=A0 BIGNUM *v =3D NULL;<br>
+-=C2=A0 =C2=A0 =C2=A0 char *salt;<br>
+-=C2=A0 =C2=A0 =C2=A0 int saltlen;<br>
+-=C2=A0 =C2=A0 =C2=A0 char *buffer =3D NULL;<br>
+-=C2=A0 =C2=A0 =C2=A0 unsigned int bufferlen, alloclen, encodelen;<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 text =3D sparams-&gt;utils-&gt;malloc(sizeof(context=
_t));<br>
+-=C2=A0 =C2=A0 =C2=A0 if (text =3D=3D NULL) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 MEMERROR(sparams-&gt;utils);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return SASL_NOMEM;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 memset(text, 0, sizeof(context_t));<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 text-&gt;utils =3D sparams-&gt;utils;<br>
+-=C2=A0 =C2=A0 =C2=A0 text-&gt;md =3D EVP_get_digestbyname(server_mda-&gt;=
evp_name);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 r =3D generate_N_and_g(&amp;N, &amp;g);<br>
+-=C2=A0 =C2=A0 =C2=A0 if (r) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sparams-&gt;utils-&gt;seterror(sparams=
-&gt;utils-&gt;conn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;Error calculating=
 N and g&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto end;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 /* user is a full username here */<br>
+-=C2=A0 =C2=A0 =C2=A0 r =3D CalculateV(text, N, g, user,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0(unsigned char *) pass, passlen, &amp;v, &amp;salt, &amp;saltlen)=
;<br>
+-=C2=A0 =C2=A0 =C2=A0 if (r) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sparams-&gt;utils-&gt;seterror(sparams=
-&gt;utils-&gt;conn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;Error calculating=
 v&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto end;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 /* The secret data is stored as suggested in RFC 294=
5:<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0*<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0*=C2=A0 { utf8(mda) mpi(v) os(salt) }=C2=A0 (b=
ase64 encoded)<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 r =3D MakeBuffer(text-&gt;utils, &amp;text-&gt;out_b=
uf, &amp;text-&gt;out_buf_len,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0&amp;bufferlen, &quot;%s%m%o&quot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0server_mda-&gt;name, &amp;v, saltlen, salt);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if (r) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sparams-&gt;utils-&gt;seterror(sparams=
-&gt;utils-&gt;conn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;Error making buff=
er for secret&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto end;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 buffer =3D text-&gt;out_buf;<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 /* Put &#39;buffer&#39; into sasl_secret_t.<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0* This will be base64 encoded, so make sure it=
s big enough.<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
+-=C2=A0 =C2=A0 =C2=A0 alloclen =3D (bufferlen/3 + 1) * 4 + 1;<br>
+-=C2=A0 =C2=A0 =C2=A0 sec =3D sparams-&gt;utils-&gt;malloc(sizeof(sasl_sec=
ret_t)+alloclen);<br>
+-=C2=A0 =C2=A0 =C2=A0 if (!sec) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D SASL_NOMEM;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto end;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 sparams-&gt;utils-&gt;encode64(buffer, bufferlen, (c=
har *) sec-&gt;data, alloclen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;encodelen);<br>
+-=C2=A0 =C2=A0 =C2=A0 sec-&gt;len =3D encodelen;<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 /* Clean everything up */<br>
+-=C2=A0 =C2=A0 =C2=A0 end:<br>
+-=C2=A0 =C2=A0 =C2=A0 if (buffer) sparams-&gt;utils-&gt;free((void *) buff=
er);<br>
+-=C2=A0 =C2=A0 =C2=A0 BN_clear_free(N);<br>
+-=C2=A0 =C2=A0 =C2=A0 BN_clear_free(g);<br>
+-=C2=A0 =C2=A0 =C2=A0 BN_clear_free(v);<br>
+-=C2=A0 =C2=A0 =C2=A0 sparams-&gt;utils-&gt;free(text);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if (r) return r;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* do the store */<br>
+-=C2=A0 =C2=A0 propctx =3D sparams-&gt;utils-&gt;prop_new(0);<br>
+-=C2=A0 =C2=A0 if (!propctx)<br>
+-=C2=A0 =C2=A0 =C2=A0 r =3D SASL_FAIL;<br>
+-=C2=A0 =C2=A0 if (!r)<br>
+-=C2=A0 =C2=A0 =C2=A0 r =3D sparams-&gt;utils-&gt;prop_request(propctx, st=
ore_request);<br>
+-=C2=A0 =C2=A0 if (!r)<br>
+-=C2=A0 =C2=A0 =C2=A0 r =3D sparams-&gt;utils-&gt;prop_set(propctx, &quot;=
cmusaslsecretSRP&quot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(char *) (sec ? sec-&gt=
;data : NULL),<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(sec ? sec-&gt;len : 0)=
);<br>
+-=C2=A0 =C2=A0 if (!r)<br>
+-=C2=A0 =C2=A0 =C2=A0 r =3D sparams-&gt;utils-&gt;auxprop_store(sparams-&g=
t;utils-&gt;conn, propctx, user);<br>
+-=C2=A0 =C2=A0 if (propctx)<br>
+-=C2=A0 =C2=A0 =C2=A0 sparams-&gt;utils-&gt;prop_dispose(&amp;propctx);<br=
>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (r) {<br>
+-=C2=A0 =C2=A0 =C2=A0 sparams-&gt;utils-&gt;seterror(sparams-&gt;utils-&gt=
;conn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;Error putting SRP secret&quot;)=
;<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 sparams-&gt;utils-&gt;log(NULL, SASL_LOG_DEBUG, &quot;Setpa=
ss for SRP successful\n&quot;);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 cleanup:<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (user)=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0_plug_free_strin=
g(sparams-&gt;utils, &amp;user);<br>
+-=C2=A0 =C2=A0 if (user_only)=C2=A0 =C2=A0 _plug_free_string(sparams-&gt;u=
tils, &amp;user_only);<br>
+-=C2=A0 =C2=A0 if (realm)=C2=A0 =C2=A0 =C2=A0 =C2=A0 _plug_free_string(spa=
rams-&gt;utils, &amp;realm);<br>
+-=C2=A0 =C2=A0 if (sec)=C2=A0 =C2=A0 _plug_free_secret(sparams-&gt;utils, =
&amp;sec);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return r;<br>
+-}<br>
+-#endif /* DO_SRP_SETPASS */<br>
+-<br>
+-static int srp_mech_avail(void *glob_context __attribute__((unused)),<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 sasl_server_params_t *sparams,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 void **conn_context __attribute__((unused))) <br>
+-{<br>
+-=C2=A0 =C2=A0 /* Do we have access to the selected MDA? */<br>
+-=C2=A0 =C2=A0 if (!server_mda || !server_mda-&gt;enabled) {<br>
+-=C2=A0 =C2=A0 =C2=A0 SETERROR(sparams-&gt;utils,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;SRP unavaila=
ble due to selected MDA unavailable&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 return SASL_NOMECH;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return SASL_OK;<br>
+-}<br>
+-<br>
+-static sasl_server_plug_t srp_server_plugins[] =3D <br>
+-{<br>
+-=C2=A0 =C2=A0 {<br>
+-=C2=A0 =C2=A0 =C2=A0 &quot;SRP&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* mech_name */<br>
+-=C2=A0 =C2=A0 =C2=A0 0,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* max_ssf */<br>
+-=C2=A0 =C2=A0 =C2=A0 SASL_SEC_NOPLAINTEXT<br>
+-=C2=A0 =C2=A0 =C2=A0 | SASL_SEC_NOANONYMOUS<br>
+-=C2=A0 =C2=A0 =C2=A0 | SASL_SEC_NOACTIVE<br>
+-=C2=A0 =C2=A0 =C2=A0 | SASL_SEC_NODICTIONARY<br>
+-=C2=A0 =C2=A0 =C2=A0 | SASL_SEC_FORWARD_SECRECY<br>
+-=C2=A0 =C2=A0 =C2=A0 | SASL_SEC_MUTUAL_AUTH,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0/* security_flags */<br>
+-=C2=A0 =C2=A0 =C2=A0 SASL_FEAT_WANT_CLIENT_FIRST<br>
+-=C2=A0 =C2=A0 =C2=A0 | SASL_FEAT_ALLOWS_PROXY,=C2=A0 =C2=A0 =C2=A0 =C2=A0=
/* features */<br>
+-=C2=A0 =C2=A0 =C2=A0 NULL,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* glob_context */<br>
+-=C2=A0 =C2=A0 =C2=A0 &amp;srp_server_mech_new,=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0/* mech_new */<br>
+-=C2=A0 =C2=A0 =C2=A0 &amp;srp_server_mech_step,=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 /* mech_step */<br>
+-=C2=A0 =C2=A0 =C2=A0 &amp;srp_common_mech_dispose,=C2=A0 =C2=A0 =C2=A0 =
=C2=A0/* mech_dispose */<br>
+-=C2=A0 =C2=A0 =C2=A0 &amp;srp_common_mech_free,=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 /* mech_free */<br>
+-#ifdef DO_SRP_SETPASS<br>
+-=C2=A0 =C2=A0 =C2=A0 &amp;srp_setpass,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* setpass */<br>
+-#else<br>
+-=C2=A0 =C2=A0 =C2=A0 NULL,<br>
+-#endif<br>
+-=C2=A0 =C2=A0 =C2=A0 NULL,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* user_query */<br>
+-=C2=A0 =C2=A0 =C2=A0 NULL,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* idle */<br>
+-=C2=A0 =C2=A0 =C2=A0 &amp;srp_mech_avail,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 /* mech avail */<br>
+-=C2=A0 =C2=A0 =C2=A0 NULL=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* spare */<br>
+-=C2=A0 =C2=A0 }<br>
+-};<br>
+-<br>
+-int srp_server_plug_init(const sasl_utils_t *utils,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0int maxversion,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0int *out_version,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0const sasl_server_plug_t **pluglist,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0int *plugcount,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0const char *plugname __attribute__((unused)))<br>
+-{<br>
+-=C2=A0 =C2=A0 const char *mda;<br>
+-=C2=A0 =C2=A0 unsigned int len;<br>
+-=C2=A0 =C2=A0 layer_option_t *opts;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (maxversion &lt; SASL_SERVER_PLUG_VERSION) {<br>
+-=C2=A0 =C2=A0 =C2=A0 SETERROR(utils, &quot;SRP version mismatch&quot;);<b=
r>
+-=C2=A0 =C2=A0 =C2=A0 return SASL_BADVERS;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 utils-&gt;getopt(utils-&gt;getopt_context, &quot;SRP&quot;,=
 &quot;srp_mda&quot;, &amp;mda, &amp;len);<br>
+-=C2=A0 =C2=A0 if (!mda) mda =3D DEFAULT_MDA;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Add all digests and ciphers */<br>
+-=C2=A0 =C2=A0 OpenSSL_add_all_algorithms();<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* See which digests we have available and set max_ssf acco=
rdingly */<br>
+-=C2=A0 =C2=A0 opts =3D digest_options;<br>
+-=C2=A0 =C2=A0 while (opts-&gt;name) {<br>
+-=C2=A0 =C2=A0 =C2=A0 if (EVP_get_digestbyname(opts-&gt;evp_name)) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 opts-&gt;enabled =3D 1;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 srp_server_plugins[0].max_ssf =3D opts=
-&gt;ssf;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 /* Locate the server MDA */<br>
+-=C2=A0 =C2=A0 =C2=A0 if (!strcasecmp(opts-&gt;name, mda) || !strcasecmp(o=
pts-&gt;evp_name, mda)) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 server_mda =3D opts;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 opts++;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* See which ciphers we have available and set max_ssf acco=
rdingly */<br>
+-=C2=A0 =C2=A0 opts =3D cipher_options;<br>
+-=C2=A0 =C2=A0 while (opts-&gt;name) {<br>
+-=C2=A0 =C2=A0 =C2=A0 if (EVP_get_cipherbyname(opts-&gt;evp_name)) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 opts-&gt;enabled =3D 1;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (opts-&gt;ssf &gt; srp_server_plugi=
ns[0].max_ssf) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 srp_server_plugins[0].ma=
x_ssf =3D opts-&gt;ssf;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 opts++;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 *out_version =3D SASL_SERVER_PLUG_VERSION;<br>
+-=C2=A0 =C2=A0 *pluglist =3D srp_server_plugins;<br>
+-=C2=A0 =C2=A0 *plugcount =3D 1;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return SASL_OK;<br>
+-}<br>
+-<br>
+-/*****************************=C2=A0 Client Section=C2=A0 ***************=
**************/<br>
+-<br>
+-/* Check to see if N,g is in the recommended list */<br>
+-static int check_N_and_g(const sasl_utils_t *utils, BIGNUM *N, BIGNUM *g)=
<br>
+-{<br>
+-=C2=A0 =C2=A0 char *N_prime;<br>
+-=C2=A0 =C2=A0 unsigned long g_prime;<br>
+-=C2=A0 =C2=A0 unsigned i;<br>
+-=C2=A0 =C2=A0 int r =3D SASL_FAIL;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 N_prime =3D BN_bn2hex(N);<br>
+-=C2=A0 =C2=A0 g_prime =3D BN_get_word(g);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 for (i =3D 0; i &lt; NUM_Ng; i++) {<br>
+-=C2=A0 =C2=A0 =C2=A0 if (!strcasecmp(N_prime, Ng_tab[i].N) &amp;&amp; (g_=
prime =3D=3D Ng_tab[i].g)) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D SASL_OK;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (N_prime) utils-&gt;free(N_prime);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return r;<br>
+-}<br>
+-<br>
+-static int CalculateA(context_t *text=C2=A0 __attribute__((unused)),<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 BIG=
NUM *N, BIGNUM *g, BIGNUM **a, BIGNUM **A)<br>
+-{<br>
+-=C2=A0 =C2=A0 BN_CTX *ctx =3D BN_CTX_new();<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Generate a */<br>
+-=C2=A0 =C2=A0 GetRandBigInt(a);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Per [SRP]: make sure a &gt; log[g](N) -- g is always 2 *=
/<br>
+-=C2=A0 =C2=A0 BN_add_word(*a, BN_num_bits(N));<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* A =3D g^a % N */<br>
+-=C2=A0 =C2=A0 *A =3D BN_new();<br>
+-=C2=A0 =C2=A0 BN_mod_exp(*A, g, *a, N, ctx);<br>
+-<br>
+-=C2=A0 =C2=A0 BN_CTX_free(ctx);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return SASL_OK;<br>
+-}<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-static int ClientCalculateK(context_t *text, char *salt, int saltlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 char *user, unsigned char *pass, int passlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 BIGNUM *N, BIGNUM *g, BIGNUM *a, BIGNUM *A,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 BIGNUM *B, unsigned char *K, unsigned int *Klen)<br>
+-{<br>
+-=C2=A0 =C2=A0 int r;<br>
+-=C2=A0 =C2=A0 unsigned char hash[EVP_MAX_MD_SIZE];<br>
+-=C2=A0 =C2=A0 unsigned int hashlen;<br>
+-=C2=A0 =C2=A0 BIGNUM *x =3D NULL;<br>
+-=C2=A0 =C2=A0 BIGNUM *u =3D BN_new();<br>
+-=C2=A0 =C2=A0 BIGNUM *aux =3D BN_new();<br>
+-=C2=A0 =C2=A0 BIGNUM *gx =3D BN_new();<br>
+-=C2=A0 =C2=A0 BIGNUM *gx3 =3D BN_new();<br>
+-=C2=A0 =C2=A0 BIGNUM *base =3D BN_new();<br>
+-=C2=A0 =C2=A0 BIGNUM *S =3D BN_new();<br>
+-=C2=A0 =C2=A0 BN_CTX *ctx =3D BN_CTX_new();<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* u =3D H(A | B) */<br>
+-=C2=A0 =C2=A0 r =3D MakeHash(text-&gt;md, hash, &amp;hashlen, &quot;%m%m&=
quot;, A, B);<br>
+-=C2=A0 =C2=A0 if (r) goto err;<br>
+-=C2=A0 =C2=A0 u =3D BN_new();<br>
+-=C2=A0 =C2=A0 BN_bin2bn(hash, hashlen, u);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* per Tom Wu: make sure u !=3D 0 */<br>
+-=C2=A0 =C2=A0 if (BN_is_zero(u)) {<br>
+-=C2=A0 =C2=A0 =C2=A0 SETERROR(text-&gt;utils, &quot;SRP: Illegal value fo=
r &#39;u&#39;\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 r =3D SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 =C2=A0 goto err;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* S =3D (B - 3(g^x)) ^ (a + ux) % N */<br>
+-<br>
+-=C2=A0 =C2=A0 r =3D CalculateX(text, salt, saltlen, user, pass, passlen, =
&amp;x);<br>
+-=C2=A0 =C2=A0 if (r) return r;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* a + ux */<br>
+-=C2=A0 =C2=A0 BN_mul(aux, u, x, ctx);<br>
+-=C2=A0 =C2=A0 BN_add(aux, aux, a);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* gx3 =3D 3(g^x) % N */<br>
+-=C2=A0 =C2=A0 BN_mod_exp(gx, g, x, N, ctx);<br>
+-=C2=A0 =C2=A0 BN_set_word(gx3, 3);<br>
+-=C2=A0 =C2=A0 BN_mod_mul(gx3, gx3, gx, N, ctx);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* base =3D (B - 3(g^x)) % N */<br>
+-#if OPENSSL_VERSION_NUMBER &gt;=3D 0x00907000L<br>
+-=C2=A0 =C2=A0 BN_mod_sub(base, B, gx3, N, ctx);<br>
+-#else<br>
+-=C2=A0 =C2=A0 BN_sub(base, B, gx3);<br>
+-=C2=A0 =C2=A0 BN_mod(base, base, N, ctx);<br>
+-=C2=A0 =C2=A0 if (BigIntCmpWord(base, 0) &lt; 0) {<br>
+-=C2=A0 =C2=A0 =C2=A0 BN_add(base, base, N);<br>
+-=C2=A0 =C2=A0 }<br>
+-#endif<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* S =3D base^aux % N */<br>
+-=C2=A0 =C2=A0 BN_mod_exp(S, base, aux, N, ctx);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* K =3D H(S) */<br>
+-=C2=A0 =C2=A0 r =3D MakeHash(text-&gt;md, K, Klen, &quot;%m&quot;, S);<br=
>
+-=C2=A0 =C2=A0 if (r) goto err;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 r =3D SASL_OK;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 err:<br>
+-=C2=A0 =C2=A0 BN_CTX_free(ctx);<br>
+-=C2=A0 =C2=A0 BN_clear_free(x);<br>
+-=C2=A0 =C2=A0 BN_clear_free(u);<br>
+-=C2=A0 =C2=A0 BN_clear_free(aux);<br>
+-=C2=A0 =C2=A0 BN_clear_free(gx);<br>
+-=C2=A0 =C2=A0 BN_clear_free(gx3);<br>
+-=C2=A0 =C2=A0 BN_clear_free(base);<br>
+-=C2=A0 =C2=A0 BN_clear_free(S);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return r;<br>
+-}<br>
+-<br>
+-static int CreateClientOpts(sasl_client_params_t *params, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 srp_options_t *available, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 srp_options_t *out)<br>
+-{<br>
+-=C2=A0 =C2=A0 layer_option_t *opt;<br>
+-=C2=A0 =C2=A0 sasl_ssf_t external;<br>
+-=C2=A0 =C2=A0 sasl_ssf_t limit;<br>
+-=C2=A0 =C2=A0 sasl_ssf_t musthave;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* zero out output */<br>
+-=C2=A0 =C2=A0 memset(out, 0, sizeof(srp_options_t));<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 params-&gt;utils-&gt;log(NULL, SASL_LOG_DEBUG,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0&quot;Available MDA =3D %d\n&quot;, available-&gt;mda);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* mda */<br>
+-=C2=A0 =C2=A0 opt =3D FindBest(available-&gt;mda, 0, 256, digest_options)=
;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (opt) {<br>
+-=C2=A0 =C2=A0 =C2=A0 out-&gt;mda =3D opt-&gt;bit;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 else {<br>
+-=C2=A0 =C2=A0 =C2=A0 SETERROR(params-&gt;utils, &quot;Can&#39;t find an a=
cceptable SRP MDA\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 return SASL_BADAUTH;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* get requested ssf */<br>
+-=C2=A0 =C2=A0 external =3D params-&gt;external_ssf;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* what do we _need_?=C2=A0 how much is too much? */<br>
+-=C2=A0 =C2=A0 if(params-&gt;props.maxbufsize =3D=3D 0) {<br>
+-=C2=A0 =C2=A0 =C2=A0 musthave =3D 0;<br>
+-=C2=A0 =C2=A0 =C2=A0 limit =3D 0;<br>
+-=C2=A0 =C2=A0 } else {<br>
+-=C2=A0 =C2=A0 =C2=A0 if (params-&gt;props.max_ssf &gt; external) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 limit =3D params-&gt;props.max_ssf - e=
xternal;<br>
+-=C2=A0 =C2=A0 =C2=A0 } else {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 limit =3D 0;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 if (params-&gt;props.min_ssf &gt; external) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 musthave =3D params-&gt;props.min_ssf =
- external;<br>
+-=C2=A0 =C2=A0 =C2=A0 } else {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 musthave =3D 0;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* we now go searching for an option that gives us at least=
 &quot;musthave&quot;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0and at most &quot;limit&quot; bits of ssf. */<=
br>
+-=C2=A0 =C2=A0 params-&gt;utils-&gt;log(NULL, SASL_LOG_DEBUG,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0&quot;Available confidentiality =3D %d=C2=A0 &quot;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0&quot;musthave =3D %d=C2=A0 limit =3D %d&quot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0available-&gt;confidentiality, musthave, limit);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* confidentiality */<br>
+-=C2=A0 =C2=A0 if (limit &gt; 1) {<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 opt =3D FindBest(available-&gt;confidentiality, must=
have, limit,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0cipher_options);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if (opt) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 out-&gt;confidentiality =3D opt-&gt;bi=
t;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* we&#39;ve already satisfied the SSF=
 with the confidentiality<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* layer, but we&#39;ll also use =
an integrity layer if we can<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 musthave =3D 0;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 else if (musthave &gt; 1) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 SETERROR(params-&gt;utils,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quo=
t;Can&#39;t find an acceptable SRP confidentiality layer\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return SASL_TOOWEAK;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 params-&gt;utils-&gt;log(NULL, SASL_LOG_DEBUG,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0&quot;Available integrity =3D %d &quot;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0&quot;musthave =3D %d=C2=A0 limit =3D %d&quot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0available-&gt;integrity, musthave, limit);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* integrity */<br>
+-=C2=A0 =C2=A0 if ((limit &gt;=3D 1) &amp;&amp; (musthave &lt;=3D 1)) {<br=
>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 opt =3D FindBest(available-&gt;integrity, musthave, =
limit,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0digest_options);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if (opt) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 out-&gt;integrity =3D opt-&gt;bit;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* if we set an integrity option we ca=
n set replay detection */<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 out-&gt;replay_detection =3D available=
-&gt;replay_detection;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 else if (musthave &gt; 0) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 SETERROR(params-&gt;utils,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quo=
t;Can&#39;t find an acceptable SRP integrity layer\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return SASL_TOOWEAK;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Check to see if we&#39;ve satisfied all of the servers m=
andatory layers */<br>
+-=C2=A0 =C2=A0 params-&gt;utils-&gt;log(NULL, SASL_LOG_DEBUG,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0&quot;Mandatory layers =3D %d\n&quot;,available-&gt;mandatory);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if ((!out-&gt;replay_detection &amp;&amp;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0(available-&gt;mandatory &amp; BIT_REPLAY_DETE=
CTION)) ||<br>
+-=C2=A0 =C2=A0 =C2=A0 (!out-&gt;integrity &amp;&amp;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0(available-&gt;mandatory &amp; BIT_INTEGRITY))=
 ||<br>
+-=C2=A0 =C2=A0 =C2=A0 (!out-&gt;confidentiality &amp;&amp;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0(available-&gt;mandatory &amp; BIT_CONFIDENTIA=
LITY))) {<br>
+-=C2=A0 =C2=A0 =C2=A0 SETERROR(params-&gt;utils, &quot;Mandatory SRP layer=
 not supported\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 return SASL_BADAUTH;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Add maxbuffersize */<br>
+-=C2=A0 =C2=A0 out-&gt;maxbufsize =3D SRP_MAXBUFFERSIZE;<br>
+-=C2=A0 =C2=A0 if (params-&gt;props.maxbufsize &amp;&amp; params-&gt;props=
.maxbufsize &lt; out-&gt;maxbufsize)<br>
+-=C2=A0 =C2=A0 =C2=A0 out-&gt;maxbufsize =3D params-&gt;props.maxbufsize;<=
br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return SASL_OK;<br>
+-}<br>
+-<br>
+-static int srp_client_mech_new(void *glob_context __attribute__((unused))=
,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sasl_client_params_t *params,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0void **conn_context)<br>
+-{<br>
+-=C2=A0 =C2=A0 context_t *text;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* holds state are in */<br>
+-=C2=A0 =C2=A0 text =3D params-&gt;utils-&gt;malloc(sizeof(context_t));<br=
>
+-=C2=A0 =C2=A0 if (text =3D=3D NULL) {<br>
+-=C2=A0 =C2=A0 =C2=A0 MEMERROR( params-&gt;utils );<br>
+-=C2=A0 =C2=A0 =C2=A0 return SASL_NOMEM;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 memset(text, 0, sizeof(context_t));<br>
+-<br>
+-=C2=A0 =C2=A0 text-&gt;state =3D 1;<br>
+-=C2=A0 =C2=A0 text-&gt;utils =3D params-&gt;utils;<br>
+-<br>
+-=C2=A0 =C2=A0 *conn_context =3D text;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return SASL_OK;<br>
+-}<br>
+-<br>
+-static int<br>
+-srp_client_mech_step1(context_t *text,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sas=
l_client_params_t *params,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 con=
st char *serverin __attribute__((unused)),<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 uns=
igned serverinlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sas=
l_interact_t **prompt_need,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 con=
st char **clientout,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 uns=
igned *clientoutlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sas=
l_out_params_t *oparams)<br>
+-{<br>
+-=C2=A0 =C2=A0 const char *authid =3D NULL, *userid =3D NULL;<br>
+-=C2=A0 =C2=A0 int auth_result =3D SASL_OK;<br>
+-=C2=A0 =C2=A0 int pass_result =3D SASL_OK;<br>
+-=C2=A0 =C2=A0 int user_result =3D SASL_OK;<br>
+-=C2=A0 =C2=A0 int result;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Expect: <br>
+-=C2=A0 =C2=A0 =C2=A0*=C2=A0 =C2=A0absolutely nothing<br>
+-=C2=A0 =C2=A0 =C2=A0* <br>
+-=C2=A0 =C2=A0 =C2=A0*/<br>
+-=C2=A0 =C2=A0 if (serverinlen &gt; 0) {<br>
+-=C2=A0 =C2=A0 =C2=A0 SETERROR(params-&gt;utils, &quot;Invalid input to fi=
rst step of SRP\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 return SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* try to get the authid */<br>
+-=C2=A0 =C2=A0 if (oparams-&gt;authid=3D=3DNULL) {<br>
+-=C2=A0 =C2=A0 =C2=A0 auth_result =3D _plug_get_authid(params-&gt;utils, &=
amp;authid, prompt_need);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if ((auth_result !=3D SASL_OK) &amp;&amp; (auth_resu=
lt !=3D SASL_INTERACT))<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return auth_result;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* try to get the userid */<br>
+-=C2=A0 =C2=A0 if (oparams-&gt;user =3D=3D NULL) {<br>
+-=C2=A0 =C2=A0 =C2=A0 user_result =3D _plug_get_userid(params-&gt;utils, &=
amp;userid, prompt_need);<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if ((user_result !=3D SASL_OK) &amp;&amp; (user_resu=
lt !=3D SASL_INTERACT))<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return user_result;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* try to get the password */<br>
+-=C2=A0 =C2=A0 if (text-&gt;password =3D=3D NULL) {<br>
+-=C2=A0 =C2=A0 =C2=A0 pass_result=3D_plug_get_password(params-&gt;utils, &=
amp;text-&gt;password,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;text-&gt;fr=
ee_password, prompt_need);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 if ((pass_result !=3D SASL_OK) &amp;&amp; (pass_resu=
lt !=3D SASL_INTERACT))<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return pass_result;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* free prompts we got */<br>
+-=C2=A0 =C2=A0 if (prompt_need &amp;&amp; *prompt_need) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;free(*prompt_need);<br>
+-=C2=A0 =C2=A0 =C2=A0 *prompt_need =3D NULL;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* if there are prompts not filled in */<br>
+-=C2=A0 =C2=A0 if ((auth_result =3D=3D SASL_INTERACT) || (user_result =3D=
=3D SASL_INTERACT) ||<br>
+-=C2=A0 =C2=A0 =C2=A0 (pass_result =3D=3D SASL_INTERACT)) {<br>
+-=C2=A0 =C2=A0 =C2=A0 /* make the prompt list */<br>
+-=C2=A0 =C2=A0 =C2=A0 result =3D<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 _plug_make_prompts(params-&gt;utils, p=
rompt_need,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0user_result =3D=3D SASL_INTERACT ?<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;Please enter your authorization name&q=
uot; : NULL,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0NULL,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0auth_result =3D=3D SASL_INTERACT ?<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;Please enter your authentication name&=
quot; : NULL,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0NULL,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pass_result =3D=3D SASL_INTERACT ?<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;Please enter your password&quot; : NUL=
L, NULL,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0NULL, NULL, NULL,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0NULL, NULL, NULL);<br>
+-=C2=A0 =C2=A0 =C2=A0 if (result !=3D SASL_OK) return result;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 return SASL_INTERACT;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (!userid || !*userid) {<br>
+-=C2=A0 =C2=A0 =C2=A0 result =3D params-&gt;canon_user(params-&gt;utils-&g=
t;conn, authid, 0,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 SASL_CU_AUTHID | SASL_CU_AUTH=
ZID, oparams);<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 else {<br>
+-=C2=A0 =C2=A0 =C2=A0 result =3D params-&gt;canon_user(params-&gt;utils-&g=
t;conn, authid, 0,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 SASL_CU_AUTHID, oparams);<br>
+-=C2=A0 =C2=A0 =C2=A0 if (result !=3D SASL_OK) return result;<br>
+-<br>
+-=C2=A0 =C2=A0 =C2=A0 result =3D params-&gt;canon_user(params-&gt;utils-&g=
t;conn, userid, 0,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 SASL_CU_AUTHZID, oparams);<br=
>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 if (result !=3D SASL_OK) return result;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Send out:<br>
+-=C2=A0 =C2=A0 =C2=A0*<br>
+-=C2=A0 =C2=A0 =C2=A0* U - authentication identity <br>
+-=C2=A0 =C2=A0 =C2=A0* I - authorization identity<br>
+-=C2=A0 =C2=A0 =C2=A0* sid - previous session id<br>
+-=C2=A0 =C2=A0 =C2=A0* cn - client nonce<br>
+-=C2=A0 =C2=A0 =C2=A0*<br>
+-=C2=A0 =C2=A0 =C2=A0* { utf8(U) utf8(I) utf8(sid) os(cn) }<br>
+-=C2=A0 =C2=A0 =C2=A0*/<br>
+-=C2=A0 =C2=A0 result =3D MakeBuffer(text-&gt;utils, &amp;text-&gt;out_buf=
, &amp;text-&gt;out_buf_len,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 clientoutlen, &quot;%s%s%s%o&quot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 (char *) oparams-&gt;authid, (char *) oparams-&gt;user,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &quot;&quot;, 0, &quot;&quot;);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;log(NULL, SASL_LOG_ERR, &quot;E=
rror making output buffer\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 *clientout =3D text-&gt;out_buf;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 text-&gt;state =3D 2;<br>
+-<br>
+-=C2=A0 =C2=A0 result =3D SASL_CONTINUE;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 cleanup:<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return result;<br>
+-}<br>
+-<br>
+-static int<br>
+-srp_client_mech_step2(context_t *text,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sas=
l_client_params_t *params,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 con=
st char *serverin,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 uns=
igned serverinlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sas=
l_interact_t **prompt_need __attribute__((unused)),<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 con=
st char **clientout,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 uns=
igned *clientoutlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sas=
l_out_params_t *oparams)<br>
+-{<br>
+-=C2=A0 =C2=A0 int result;<br>
+-=C2=A0 =C2=A0 char reuse;<br>
+-=C2=A0 =C2=A0 srp_options_t server_opts;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Expect:<br>
+-=C2=A0 =C2=A0 =C2=A0*<br>
+-=C2=A0 =C2=A0 =C2=A0*=C2=A0 { 0x00 mpi(N) mpi(g) os(s) mpi(B) utf8(L) }<b=
r>
+-=C2=A0 =C2=A0 =C2=A0*/<br>
+-=C2=A0 =C2=A0 result =3D UnBuffer(params-&gt;utils, serverin, serverinlen=
,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &qu=
ot;%c%m%m%o%m%s&quot;, &amp;reuse, &amp;text-&gt;N, &amp;text-&gt;g,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &am=
p;text-&gt;saltlen, &amp;text-&gt;salt, &amp;text-&gt;B,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &am=
p;text-&gt;server_options);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&gt;utils-&gt;c=
onn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Error UnBuffering input in step 2&quo=
t;);<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 /* Check N and g to see if they are one of the recommended =
pairs */<br>
+-=C2=A0 =C2=A0 result =3D check_N_and_g(params-&gt;utils, text-&gt;N, text=
-&gt;g);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;log(NULL, SASL_LOG_ERR,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&quot;Values of &#39;N&#39; and &#39;g&#39; are not recomm=
ended\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Per [SRP]: reject B &lt;=3D 0, B &gt;=3D N */<br>
+-=C2=A0 =C2=A0 if (BigIntCmpWord(text-&gt;B, 0) &lt;=3D 0 || BN_cmp(text-&=
gt;B, text-&gt;N) &gt;=3D 0) {<br>
+-=C2=A0 =C2=A0 =C2=A0 SETERROR(params-&gt;utils, &quot;Illegal value for &=
#39;B&#39;\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 result =3D SASL_BADPROT;<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 /* parse server options */<br>
+-=C2=A0 =C2=A0 memset(&amp;server_opts, 0, sizeof(srp_options_t));<br>
+-=C2=A0 =C2=A0 result =3D ParseOptions(params-&gt;utils, text-&gt;server_o=
ptions, &amp;server_opts, 0);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;log(NULL, SASL_LOG_ERR,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&quot;Error parsing SRP server options\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Create o */<br>
+-=C2=A0 =C2=A0 result =3D CreateClientOpts(params, &amp;server_opts, &amp;=
text-&gt;client_opts);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;log(NULL, SASL_LOG_ERR,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&quot;Error creating client options\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 result =3D OptionsToString(params-&gt;utils, &amp;text-&gt;=
client_opts,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0&amp;text-&gt;client_options);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;log(NULL, SASL_LOG_ERR,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&quot;Error converting client options to an option string\=
n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 result =3D SetMDA(&amp;text-&gt;client_opts, text);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&gt;utils-&gt;c=
onn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Error setting MDA&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 /* Calculate A */<br>
+-=C2=A0 =C2=A0 result =3D CalculateA(text, text-&gt;N, text-&gt;g, &amp;te=
xt-&gt;a, &amp;text-&gt;A);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&gt;utils-&gt;c=
onn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Error calculating A&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 return result;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Calculate shared context key K */<br>
+-=C2=A0 =C2=A0 result =3D ClientCalculateK(text, text-&gt;salt, text-&gt;s=
altlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 (char *) oparams-&gt;authid, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 text-&gt;password-&gt;data, text-&gt;password-&gt;=
len,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 text-&gt;N, text-&gt;g, text-&gt;a, text-&gt;A, te=
xt-&gt;B,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 text-&gt;K, &amp;text-&gt;Klen);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;log(NULL, SASL_LOG_ERR,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&quot;Error creating K\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Calculate M1 (client evidence) */<br>
+-=C2=A0 =C2=A0 result =3D CalculateM1(text, text-&gt;N, text-&gt;g, (char =
*) oparams-&gt;authid,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0text-&gt;salt, text-&gt;saltlen, text-&gt;A, text-&gt;B,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0text-&gt;K, text-&gt;Klen, (char *) oparams-&gt;user,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0text-&gt;server_options, text-&gt;M1, &amp;text-&gt;M1len);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;log(NULL, SASL_LOG_ERR,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&quot;Error creating M1\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 /* Create cIV (client initial vector) */<br>
+-=C2=A0 =C2=A0 text-&gt;utils-&gt;rand(text-&gt;utils-&gt;rpool, (char *) =
text-&gt;cIV, sizeof(text-&gt;cIV));<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Send out:<br>
+-=C2=A0 =C2=A0 =C2=A0*<br>
+-=C2=A0 =C2=A0 =C2=A0* A - client&#39;s public key<br>
+-=C2=A0 =C2=A0 =C2=A0* M1 - client evidence<br>
+-=C2=A0 =C2=A0 =C2=A0* o - client option list<br>
+-=C2=A0 =C2=A0 =C2=A0* cIV - client initial vector<br>
+-=C2=A0 =C2=A0 =C2=A0*<br>
+-=C2=A0 =C2=A0 =C2=A0* { mpi(A) os(M1) utf8(o) os(cIV) }<br>
+-=C2=A0 =C2=A0 =C2=A0*/<br>
+-=C2=A0 =C2=A0 result =3D MakeBuffer(text-&gt;utils, &amp;text-&gt;out_buf=
, &amp;text-&gt;out_buf_len,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 clientoutlen, &quot;%m%o%s%o&quot;,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 text-&gt;A, text-&gt;M1len, text-&gt;M1, text-&gt;client_options,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 sizeof(text-&gt;cIV), text-&gt;cIV);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;log(NULL, SASL_LOG_ERR, &quot;E=
rror making output buffer\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 *clientout =3D text-&gt;out_buf;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 text-&gt;state =3D 3;<br>
+-<br>
+-=C2=A0 =C2=A0 result =3D SASL_CONTINUE;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 cleanup:<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return result;<br>
+-}<br>
+-<br>
+-static int<br>
+-srp_client_mech_step3(context_t *text,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sas=
l_client_params_t *params,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 con=
st char *serverin,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 uns=
igned serverinlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sas=
l_interact_t **prompt_need __attribute__((unused)),<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 con=
st char **clientout __attribute__((unused)),<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 uns=
igned *clientoutlen __attribute__((unused)),<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sas=
l_out_params_t *oparams)<br>
+-{<br>
+-=C2=A0 =C2=A0 int result;=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 unsigned char *M2 =3D NULL, *sIV =3D NULL; /* don&#39;t fre=
e */<br>
+-=C2=A0 =C2=A0 char *sid =3D NULL;<br>
+-=C2=A0 =C2=A0 unsigned int M2len, sIVlen;<br>
+-=C2=A0 =C2=A0 uint32 ttl;<br>
+-=C2=A0 =C2=A0 unsigned int i;<br>
+-=C2=A0 =C2=A0 unsigned char myM2[EVP_MAX_MD_SIZE];<br>
+-=C2=A0 =C2=A0 unsigned int myM2len;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Expect:<br>
+-=C2=A0 =C2=A0 =C2=A0*<br>
+-=C2=A0 =C2=A0 =C2=A0* M2 - server evidence<br>
+-=C2=A0 =C2=A0 =C2=A0* sIV - server initial vector<br>
+-=C2=A0 =C2=A0 =C2=A0* sid - session id<br>
+-=C2=A0 =C2=A0 =C2=A0* ttl - time to live<br>
+-=C2=A0 =C2=A0 =C2=A0*<br>
+-=C2=A0 =C2=A0 =C2=A0*=C2=A0 =C2=A0{ os(M2) os(sIV) utf8(sid) uint(ttl) }<=
br>
+-=C2=A0 =C2=A0 =C2=A0*/<br>
+-=C2=A0 =C2=A0 result =3D UnBuffer(params-&gt;utils, serverin, serverinlen=
,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &qu=
ot;%-o%-o%s%u&quot;, &amp;M2len, &amp;M2, &amp;sIVlen, &amp;sIV,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &am=
p;sid, &amp;ttl);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&gt;utils-&gt;c=
onn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Error UnBuffering input in step 3&quo=
t;);<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 /* calculate our own M2 */<br>
+-=C2=A0 =C2=A0 result =3D CalculateM2(text, text-&gt;A, text-&gt;M1, text-=
&gt;M1len,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0text-&gt;K, text-&gt;Klen, (char *) oparams-&gt;user,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0text-&gt;client_options, &quot;&quot;, 0,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0myM2, &amp;myM2len);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;log(NULL, SASL_LOG_ERR,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&quot;Error calculating our own M2 (server evidence)\n&quo=
t;);<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* compare to see if is server spoof */<br>
+-=C2=A0 =C2=A0 if (myM2len !=3D M2len) {<br>
+-=C2=A0 =C2=A0 =C2=A0 SETERROR(params-&gt;utils, &quot;SRP Server M2 lengt=
h wrong\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 result =3D SASL_BADSERV;<br>
+-=C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 for (i =3D 0; i &lt; myM2len; i++) {<br>
+-=C2=A0 =C2=A0 =C2=A0 if (M2[i] !=3D myM2[i]) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 SETERROR(params-&gt;utils,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quo=
t;SRP Server spoof detected. M2 incorrect\n&quot;);<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 result =3D SASL_BADSERV;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto cleanup;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /*<br>
+-=C2=A0 =C2=A0 =C2=A0* Send out: nothing<br>
+-=C2=A0 =C2=A0 =C2=A0*/<br>
+-<br>
+-=C2=A0 =C2=A0 /* configure security layer */<br>
+-=C2=A0 =C2=A0 result =3D LayerInit(&amp;text-&gt;client_opts, text, opara=
ms, sIV, text-&gt;cIV,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0params-&gt;props.maxbufsize);<br>
+-=C2=A0 =C2=A0 if (result) {<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;seterror(params-&gt;utils-&gt;c=
onn, 0, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Error initializing security layer&quo=
t;);<br>
+-=C2=A0 =C2=A0 =C2=A0 return result;=C2=A0 =C2=A0<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+-=C2=A0 =C2=A0 /* set oparams */<br>
+-=C2=A0 =C2=A0 oparams-&gt;doneflag =3D 1;<br>
+-=C2=A0 =C2=A0 oparams-&gt;param_version =3D 0;<br>
+-<br>
+-=C2=A0 =C2=A0 result =3D SASL_OK;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 cleanup:<br>
+-=C2=A0 =C2=A0 if (sid) params-&gt;utils-&gt;free(sid);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return result;<br>
+-}<br>
+-<br>
+-static int srp_client_mech_step(void *conn_context,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sasl_client_params_t *params,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char *serverin,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 unsigned serverinlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sasl_interact_t **prompt_need,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char **clientout,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 unsigned *clientoutlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sasl_out_params_t *oparams)<br>
+-{<br>
+-=C2=A0 =C2=A0 context_t *text =3D (context_t *) conn_context;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 params-&gt;utils-&gt;log(NULL, SASL_LOG_DEBUG,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0&quot;SRP client step %d\n&quot;, text-&gt;state);<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 *clientout =3D NULL;<br>
+-=C2=A0 =C2=A0 *clientoutlen =3D 0;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 switch (text-&gt;state) {<br>
+-<br>
+-=C2=A0 =C2=A0 case 1:<br>
+-=C2=A0 =C2=A0 =C2=A0 return srp_client_mech_step1(text, params, serverin,=
 serverinlen, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0prompt_need, clientout,=
 clientoutlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0oparams);<br>
+-<br>
+-=C2=A0 =C2=A0 case 2:<br>
+-=C2=A0 =C2=A0 =C2=A0 return srp_client_mech_step2(text, params, serverin,=
 serverinlen, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0prompt_need, clientout,=
 clientoutlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0oparams);<br>
+-<br>
+-=C2=A0 =C2=A0 case 3:<br>
+-=C2=A0 =C2=A0 =C2=A0 return srp_client_mech_step3(text, params, serverin,=
 serverinlen, <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0prompt_need, clientout,=
 clientoutlen,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0oparams);<br>
+-<br>
+-=C2=A0 =C2=A0 default:<br>
+-=C2=A0 =C2=A0 =C2=A0 params-&gt;utils-&gt;log(NULL, SASL_LOG_ERR,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&quot;Invalid SRP client step %d\n&quot;, text-&gt;state);=
<br>
+-=C2=A0 =C2=A0 =C2=A0 return SASL_FAIL;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return SASL_FAIL; /* should never get here */<br>
+-}<br>
+-<br>
+-<br>
+-static sasl_client_plug_t srp_client_plugins[] =3D <br>
+-{<br>
+-=C2=A0 =C2=A0 {<br>
+-=C2=A0 =C2=A0 =C2=A0 &quot;SRP&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* mech_name */<br>
+-=C2=A0 =C2=A0 =C2=A0 0,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* max_ssf */<br>
+-=C2=A0 =C2=A0 =C2=A0 SASL_SEC_NOPLAINTEXT<br>
+-=C2=A0 =C2=A0 =C2=A0 | SASL_SEC_NOANONYMOUS<br>
+-=C2=A0 =C2=A0 =C2=A0 | SASL_SEC_NOACTIVE<br>
+-=C2=A0 =C2=A0 =C2=A0 | SASL_SEC_NODICTIONARY<br>
+-=C2=A0 =C2=A0 =C2=A0 | SASL_SEC_FORWARD_SECRECY<br>
+-=C2=A0 =C2=A0 =C2=A0 | SASL_SEC_MUTUAL_AUTH,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0/* security_flags */<br>
+-=C2=A0 =C2=A0 =C2=A0 SASL_FEAT_WANT_CLIENT_FIRST<br>
+-=C2=A0 =C2=A0 =C2=A0 | SASL_FEAT_ALLOWS_PROXY,=C2=A0 =C2=A0 =C2=A0 =C2=A0=
/* features */<br>
+-=C2=A0 =C2=A0 =C2=A0 NULL,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* required_prompts */<=
br>
+-=C2=A0 =C2=A0 =C2=A0 NULL,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* glob_context */<br>
+-=C2=A0 =C2=A0 =C2=A0 &amp;srp_client_mech_new,=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0/* mech_new */<br>
+-=C2=A0 =C2=A0 =C2=A0 &amp;srp_client_mech_step,=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 /* mech_step */<br>
+-=C2=A0 =C2=A0 =C2=A0 &amp;srp_common_mech_dispose,=C2=A0 =C2=A0 =C2=A0 =
=C2=A0/* mech_dispose */<br>
+-=C2=A0 =C2=A0 =C2=A0 &amp;srp_common_mech_free,=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 /* mech_free */<br>
+-=C2=A0 =C2=A0 =C2=A0 NULL,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* idle */<br>
+-=C2=A0 =C2=A0 =C2=A0 NULL,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* spare */<br>
+-=C2=A0 =C2=A0 =C2=A0 NULL=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* spare */<br>
+-=C2=A0 =C2=A0 }<br>
+-};<br>
+-<br>
+-int srp_client_plug_init(const sasl_utils_t *utils __attribute__((unused)=
),<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0int maxversion,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0int *out_version,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0const sasl_client_plug_t **pluglist,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0int *plugcount,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0const char *plugname __attribute__((unused)))<br>
+-{<br>
+-=C2=A0 =C2=A0 layer_option_t *opts;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 if (maxversion &lt; SASL_CLIENT_PLUG_VERSION) {<br>
+-=C2=A0 =C2=A0 =C2=A0 SETERROR(utils, &quot;SRP version mismatch&quot;);<b=
r>
+-=C2=A0 =C2=A0 =C2=A0 return SASL_BADVERS;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* Add all digests and ciphers */<br>
+-=C2=A0 =C2=A0 OpenSSL_add_all_algorithms();<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* See which digests we have available and set max_ssf acco=
rdingly */<br>
+-=C2=A0 =C2=A0 opts =3D digest_options;<br>
+-=C2=A0 =C2=A0 while (opts-&gt;name) {<br>
+-=C2=A0 =C2=A0 =C2=A0 if (EVP_get_digestbyname(opts-&gt;evp_name)) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 opts-&gt;enabled =3D 1;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 srp_client_plugins[0].max_ssf =3D opts=
-&gt;ssf;<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 opts++;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 /* See which ciphers we have available and set max_ssf acco=
rdingly */<br>
+-=C2=A0 =C2=A0 opts =3D cipher_options;<br>
+-=C2=A0 =C2=A0 while (opts-&gt;name) {<br>
+-=C2=A0 =C2=A0 =C2=A0 if (EVP_get_cipherbyname(opts-&gt;evp_name)) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 opts-&gt;enabled =3D 1;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (opts-&gt;ssf &gt; srp_client_plugi=
ns[0].max_ssf) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 srp_client_plugins[0].ma=
x_ssf =3D opts-&gt;ssf;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 =C2=A0 opts++;<br>
+-=C2=A0 =C2=A0 }<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 *out_version =3D SASL_CLIENT_PLUG_VERSION;<br>
+-=C2=A0 =C2=A0 *pluglist =3D srp_client_plugins;<br>
+-=C2=A0 =C2=A0 *plugcount=3D1;<br>
+-=C2=A0 =C2=A0 <br>
+-=C2=A0 =C2=A0 return SASL_OK;<br>
+-}<br>
+diff --git a/utils/Makefile.am b/utils/Makefile.am<br>
+index 99c49e1d..599d6c0c 100644<br>
+--- a/utils/Makefile.am<br>
++++ b/utils/Makefile.am<br>
+@@ -43,7 +43,7 @@<br>
+ ################################################################<br>
+ <br>
+ all_sasl_libs =3D ../lib/<a href=3D"http://libsasl2.la" rel=3D"noreferrer=
" target=3D"_blank">libsasl2.la</a> $(SASL_DB_LIB) $(LIB_SOCKET)<br>
+-all_sasl_static_libs =3D ../lib/.libs/libsasl2.a $(SASL_DB_LIB) $(LIB_SOC=
KET) $(GSSAPIBASE_LIBS) $(GSSAPI_LIBS) $(SASL_KRB_LIB) $(LIB_DES) $(PLAIN_L=
IBS) $(SRP_LIBS) $(LIB_MYSQL) $(LIB_PGSQL) $(LIB_SQLITE)<br>
++all_sasl_static_libs =3D ../lib/.libs/libsasl2.a $(SASL_DB_LIB) $(LIB_SOC=
KET) $(GSSAPIBASE_LIBS) $(GSSAPI_LIBS) $(SASL_KRB_LIB) $(LIB_DES) $(PLAIN_L=
IBS) $(LIB_MYSQL) $(LIB_PGSQL) $(LIB_SQLITE)<br>
+ <br>
+ sbin_PROGRAMS =3D @SASL_DB_UTILS@ @SMTPTEST_PROGRAM@ pluginviewer<br>
+ EXTRA_PROGRAMS =3D saslpasswd2 sasldblistusers2 testsuite testsuitestatic=
 smtptest pluginviewer<br>
+diff --git a/utils/saslpasswd2.8 b/utils/saslpasswd2.8<br>
+index d9838402..34a3cc62 100644<br>
+--- a/utils/saslpasswd2.8<br>
++++ b/utils/saslpasswd2.8<br>
+@@ -80,7 +80,7 @@ Deletes the entry for the user.=C2=A0 This is mutually e=
xclusive with the<br>
+ .TP<br>
+ .B -n<br>
+ Don&#39;t set the plaintext \fIuserPassword\fR property for the user.=C2=
=A0 Only<br>
+-mechanism-specific secrets will be set (e.g. OTP, SCRAM, SRP)<br>
++mechanism-specific secrets will be set (e.g. OTP, SCRAM)<br>
+ .TP<br>
+ .B -u domain<br>
+ use<br>
+diff --git a/win32/include/config.h b/win32/include/config.h<br>
+index 0935054d..f8672d29 100755<br>
+--- a/win32/include/config.h<br>
++++ b/win32/include/config.h<br>
+@@ -107,7 +107,6 @@ typedef int=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 intptr_t;<br>
+ #define STATIC_PLAIN 1<br>
+ /* #define STATIC_SASLDB 1 */<br>
+ #define STATIC_SCRAM 1<br>
+-/* #define STATIC_SRP 1 */<br>
+ #endif<br>
+ <br>
+ /* ------------------------------------------------------------ */<br>
+diff --git a/win32/makeinit.ps1 b/win32/makeinit.ps1<br>
+index 7300ba44..1242ea76 100644<br>
+--- a/win32/makeinit.ps1<br>
++++ b/win32/makeinit.ps1<br>
+@@ -1,4 +1,4 @@<br>
+-$mechanism =3D @(&quot;anonymous&quot;, &quot;crammd5&quot;, &quot;digest=
md5&quot;, &quot;scram&quot;, &quot;gssapiv2&quot;, &quot;kerberos4&quot;, =
&quot;login&quot;, &quot;ntlm&quot;, &quot;otp&quot;, &quot;passdss&quot;, =
&quot;plain&quot;, &quot;srp&quot;, &quot;gs2&quot;)<br>
++$mechanism =3D @(&quot;anonymous&quot;, &quot;crammd5&quot;, &quot;digest=
md5&quot;, &quot;scram&quot;, &quot;gssapiv2&quot;, &quot;kerberos4&quot;, =
&quot;login&quot;, &quot;ntlm&quot;, &quot;otp&quot;, &quot;passdss&quot;, =
&quot;plain&quot;, &quot;gs2&quot;)<br>
+ $pluginsDir =3D &quot;..\plugins\&quot;<br>
+ <br>
+ for ($i =3D 0; $i -le $mechanism.Count - 1; $i++)<br>
+-- <br>
+2.53.0<br>
+<br>
diff --git a/meta-oe/recipes-networking/cyrus-sasl/<a href=3D"http://cyrus-=
sasl_2.1.28.bb" rel=3D"noreferrer" target=3D"_blank">cyrus-sasl_2.1.28.bb</=
a> b/meta-oe/recipes-networking/cyrus-sasl/<a href=3D"http://cyrus-sasl_2.1=
.28.bb" rel=3D"noreferrer" target=3D"_blank">cyrus-sasl_2.1.28.bb</a><br>
index 4f15a666ac..897be88f77 100644<br>
--- a/meta-oe/recipes-networking/cyrus-sasl/<a href=3D"http://cyrus-sasl_2.=
1.28.bb" rel=3D"noreferrer" target=3D"_blank">cyrus-sasl_2.1.28.bb</a><br>
+++ b/meta-oe/recipes-networking/cyrus-sasl/<a href=3D"http://cyrus-sasl_2.=
1.28.bb" rel=3D"noreferrer" target=3D"_blank">cyrus-sasl_2.1.28.bb</a><br>
@@ -21,6 +21,7 @@ SRC_URI =3D &quot; \<br>
=C2=A0 =C2=A0 =C2=A0file://0002-Fix-incompatible-pointer-types-error-with-g=
cc-15.patch \<br>
=C2=A0 =C2=A0 =C2=A0file://0003-Add-compatibility-for-gcc-15-869.patch \<br=
>
=C2=A0 =C2=A0 =C2=A0file://0001-style-convert-K-R-function-definitions-to-A=
NSI-C-sty.patch \<br>
+=C2=A0 =C2=A0 file://CVE-2026-129483.patch \<br>
=C2=A0&quot;<br>
<br>
=C2=A0UPSTREAM_CHECK_URI =3D &quot;<a href=3D"https://github.com/cyrusimap/=
cyrus-sasl/archives" rel=3D"noreferrer" target=3D"_blank">https://github.co=
m/cyrusimap/cyrus-sasl/archives</a>&quot;<br>
-- <br>
2.35.5<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#133834): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-devel/message/133834" rel=3D"noreferrer" target=3D"_blank">https=
://lists.openembedded.org/g/openembedded-devel/message/133834</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122552987/361=
9737" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122552987/3619737</a><br>
Group Owner: <a href=3D"mailto:openembedded-devel%2Bowner@lists.openembedde=
d.org" target=3D"_blank">openembedded-devel+owner@lists.openembedded.org</a=
><br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-devel=
/unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org=
/g/openembedded-devel/unsub</a> [<a href=3D"mailto:ankur.tyagi85@gmail.com"=
 target=3D"_blank">ankur.tyagi85@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div></div>

--00000000000098f9b30661d66bd0--
