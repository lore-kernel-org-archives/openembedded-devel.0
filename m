Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3522.1796792678338282946
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:04:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VGhChcec;
 spf=pass (domain: gmail.com, ip: 209.85.128.178, mailfrom: raj.khem@gmail.com)
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b724a664ebso5305487b3.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 21:04:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796792677; cv=none;
        d=google.com; s=arc-20260327;
        b=DHLk6Dc9ouSpiawoJlZAldK6CP3rI+/Hz7um4wPp7KLI0ZWwU06iwDymVzLRFpT2UE
         NlcMDujE9SARs7dP2QaGiccuHa62rtO/svmkwsBCnbC1tt07lkGVAOmlGXUB7BWoKkCZ
         fQK8/EaorrgxBxlt1nQN5gX0tNuiPkHitrZA750EnizXizfpXb0Ngwmw6lYoB9eY7a5B
         Fo/V2/Msywe0onVS68gR+bDkPYaaxdpG4YFvcXNtvVH4GHB0Q4EAl+pddHHOd1hI0LKx
         tm+qHTYqT0zFP+EKbd00AwShGeGVx6rOFumdGHcare2exQfjU/tEngF85I0AnkuRvq9h
         sjYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=U97V5oNTkWDKtQofy5VBXNhbh7WXIorYlZuPsNbyHqg=;
        fh=sQq4UwMItvi2zQkbQsQ7gG/lHqOQ30Mc0djsN0hkevw=;
        b=OYBenPQKiqrN7TIAtjJzd9qaHU2RZLiWDPSNRLmSiBzWIl6siZKtmTB2zOUMvhDkJG
         RDsVHk3NyXkWf00dmu7bo+zTm/iCRMbasOI+z+XRq7AMO3Pgm7NXmZU0oHifGm9V/+Rp
         hvTFhB0elsfOclo3OEZyu094bAK3nQlNL7Kgl5RBqsN9mckbS0ItE3R4AKoJWkQxTGrh
         P5a1Zv6R9u+CUfqXQTSI6Ov5bPzql+/xpbkxtnAdp5xOuWad6smQnYgj7bKe328ZlFuF
         ST5xMxZYOuqmvN4UL0YU97UWKXaM25g+iToR5Slashm4tMFmqUb698XlyxySgbVWHmDk
         do3g==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796792677; x=1797397477; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U97V5oNTkWDKtQofy5VBXNhbh7WXIorYlZuPsNbyHqg=;
        b=VGhChceckgrTxdNGB4b5OoiYWkliFzz0luKe3Y6bxl0wqyF3QqI4VfgMMeUuOqYTQ+
         ik7nXOnWftarJGcEK5psEW6oXy2QHH+25wmAK/ywdg5w80R8sODwknc0HkKGg1vaIsu6
         fKREWOnDfssNmglPAHsSXVtpEgr9T7IiDBnLqv0hNpM+SlB3xq9hXUaCtJJ81ybl9Q6U
         hrfJMsFK3JGbYKZU4DNlelCj7aKu3pxhaHqz9irvHNUrZupM2xuxU32/pD2etXfxyXtq
         hL9B7MXDHke3jmcr3oOVmKquDl1qOqUvQgQKaNJV0rOhc6mZZFbyih1l5asfv3YntrCf
         Naqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796792677; x=1797397477;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U97V5oNTkWDKtQofy5VBXNhbh7WXIorYlZuPsNbyHqg=;
        b=BmRVk7ntS0T3GMil0seXFe9ZM4ArHmhmoNyQwPriOJb83hLYTXtlSazhrwgVeBpB66
         4AbDmChPL0jdCPeW0tHYX3YPUR8dtkZjz4aTEB3npdfPjGue43GKE+QNcjedJK4QjvWC
         hCHfzL3tI5zKGIp3TqBt6oKGIYe2VY4zTAh5GJtZc/AR+q06737EWNgfPpkV0SYXmAuj
         Ljx592NDhOvKVrUpNj+cqBp5tsG82YH4Ubp0PtUbbYCXzK2+ljXEgCfxgD2o2MREQE27
         u+MasKqq04EEkD475s85+ZBZAn16GOKM1DIXPqaIyRiROnVJefFsdN8hWQIVDjO0UDqc
         CTNA==
X-Gm-Message-State: APuU4Z/5LAigm9HbpGsPxzc/+7FkpD1A17z2yW9NgkuOMzRKGChIh4AE
	Rh+nkIAfze6aYzlAyI8T7Df5eJf9pjDsxi+AJyhyeXGnuDeSO9klF9P1IAwYpNOMQ60/TdYOS6D
	Jb5b71y8bonLiQO+9Xm0U9GfXaGkLAiM=
X-Gm-Gg: AZFdTZf0pw7PLZnrcWpHJboB99ZD225wHoucP4VmEeqlAPdJU1qZZMJtbvqvQ7I/9jp
	94a6zObfjN/YFG3lIUSNFejXoxfYyEpaBOWiSZDU8bAidE3nlckCC8W0mGADV9U+ZGQzMiMkj0S
	ILIQvOW8SK7xcKRm06/lhKYvM/QLabiDJkNLG6O8hz1cJ49TPr67B+yjkjYt9Ms00ECGVmbDMrO
	xLxLylV/i5K60ScyuG5vqi7T37/UW7fSYZ7j+Jjbcicco8RwxC1j8kLdJUYv8mzYC3/Cmh5BLIe
	czMiBXZ1nKca6o2DPka0oN2RqSrkN7DLgUWg1ZOtXBTNtXIUI3GbG037uxDPi3GyiQ34UlvJpTW
	qqBY7lILl7z0eWEuNvmpfXreXBHhpsVDSeaqzD5PKIjBM3Hpd4NUJt7FK6oj4VFxHRRscGBI3r0
	nmXcVy8bK3kZxHJcT8Kxe5peqfWdbbMSIqkQ79fTuN+Nw+wjJBbqQsfBrXRmN+zL1GU5O03k75n
	IA4s4qi3bQEeDokq1g2+yDnRIJWbISk00JhJLNkjyxF2rqhJ40DqJEU0m0PHM+7pNKHzwaIcBaZ
	3lPLqwh4oiNzAk4/X6x0IhjUweMZtgfMHkuRgeECwRAtRhfChBAGaONvHaCTySrDgsoMHVPeo0K
	ElHadMH0dtw==
X-Received: by 2002:a05:690c:c511:b0:8b3:2d65:2c80 with SMTP id
 00721157ae682-8b735b1c4camr6089407b3.54.1796792677085; Tue, 08 Dec 2026
 21:04:37 -0800 (PST)
MIME-Version: 1.0
References: <cover.1796780490.git.anuj.mittal@oss.qualcomm.com>
In-Reply-To: <cover.1796780490.git.anuj.mittal@oss.qualcomm.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Wed, 9 Dec 2026 10:34:10 +0530
X-Gm-Features: Aa3M54q0Y9IxpUvaqbutJbEUHlFsgW7DYB5G9xdIAEn3kUHV2NwvAEDmgSV2IDk
Message-ID: <CAMKF1soXdBQKD+tNrDXCZJr4USmFmjXgp=CPFpf8aUs1CLmEFQ@mail.gmail.com>
Subject: Re: [oe] [PATCH 00/55] Scarthgap pull request
To: anuj.mittal@oss.qualcomm.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="00000000000040b4b506622c65fe"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 05:04:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134235

--00000000000040b4b506622c65fe
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

merged now, thanks Anuj

On Wed, Dec 9, 2026 at 7:21=E2=80=AFAM Anuj Mittal via openembedded-devel
<anuj.mittal=3Doss.qualcomm.com@lists.openembedded.org> wrote:

> Please merge these changes in scarthgap. Tested on autobuilder and locall=
y.
>
> https://autobuilder.yoctoproject.org/valkyrie/#/builders/81/builds/2040
>
> The following changes since commit
> 96c2c78e13ff1b954715ff3c6d26bddd50a02509:
>
>   fftw: Fix planner hang on musl with CLOCK_SGI_CYCLE (2026-11-23 19:47:2=
4
> +0530)
>
> are available in the Git repository at:
>
>   https://git.openembedded.org/meta-openembedded-contrib anujm/scarthgap
>
> https://git.openembedded.org/meta-openembedded-contrib/log/?h=3Danujm/sca=
rthgap
>
> for you to fetch changes up to 4cfdccb464215941c86909ed2539908d6e264adb:
>
>   ttf-noto-emoji: disable git LFS fetching (2026-12-08 11:25:54 +0530)
>
> ----------------------------------------------------------------
>
> Ankur Tyagi (1):
>   apache2: upgrade 2.4.69 -> 2.4.70
>
> Anuj Mittal (2):
>   ttf-google-fira: disable git LFS fetching
>   ttf-noto-emoji: disable git LFS fetching
>
> Bansi Raychura (3):
>   samba: Conditionally report CVE-2026-125634
>   samba: Conditionally report CVE-2026-125633
>   samba: Conditionally report CVE-2026-125627
>
> Darsh Kelaiya (9):
>   python3-aiohttp: fix CVE-2026-111750
>   python3-aiohttp: fix CVE-2026-111749
>   python3-aiohttp: fix CVE-2026-111748
>   python3-aiohttp: fix CVE-2026-111066
>   python3-aiohttp: fix CVE-2026-111065
>   python3-aiohttp: fix CVE-2026-111064
>   python3-aiohttp: fix CVE-2026-111063
>   python3-aiohttp: fix CVE-2026-69243 and CVE-2026-128129
>   python3-aiohttp: fix CVE-2026-69244
>
> Devansh Patel (1):
>   jq: backport CVE-2026-40164 entropy follow-up
>
> Dickson Wu (4):
>   python3-pillow: patch CVE-2026-112398 and CVE-2026-112403
>   python3-pillow: patch CVE-2026-112900
>   python3-pillow: patch CVE-2026-112400
>   python3-pillow: patch CVE-2026-112406
>
> Hetvi Thakar (15):
>   python3-virtualenv: fix CVE-2024-53899
>   python3-virtualenv: fix CVE-2026-113776
>   python3-virtualenv: fix CVE-2026-113732
>   python3-virtualenv: fix CVE-2026-113726
>   python3-virtualenv: fix CVE-2026-113725
>   python3-virtualenv: fix CVE-2026-113715
>   python3-virtualenv: fix CVE-2026-113716
>   python3-virtualenv: fix CVE-2026-113723
>   python3-virtualenv: fix CVE-2026-113720
>   python3-virtualenv: fix CVE-2026-113719
>   python3-virtualenv: fix CVE-2026-113721
>   python3-virtualenv: fix CVE-2026-113722
>   python3-virtualenv: fix CVE-2026-102938
>   python3-virtualenv: fix CVE-2026-113713
>   python3-virtualenv: fix CVE-2026-102930
>
> Hitendra Prajapati (3):
>   libdbi-perl: fix for CVE-2026-88815
>   libdbi-perl: fix for CVE-2026-88816
>   python3-pillow: Fix CVE-2026-55380
>
> Jason Schonberg (1):
>   php: upgrade 8.2.35 -> 8.2.36
>
> Joao Marcos Costa (1):
>   nginx: fix CVE-2026-97205
>
> Khem Raj (5):
>   mbedtls: upgrade 3.6.6 -> 3.6.7
>   mbedtls: upgrade 3.6.7 -> 3.6.8
>   libgtop: upgrade 2.41.3 -> 2.41.4
>   owfs: Register systemd services on the server packages
>   phoronix-test-suite: Fetch from GitHub releases
>
> Leon Anavi (1):
>   usb-modeswitch: Upgrade 2.6.2 -> 2.6.3
>
> Patrick Vogelaar (5):
>   nginx: fix for CVE-2026-123007
>   nginx: fix for CVE-2026-123634
>   nginx: fix for CVE-2026-123633
>   nginx: fix for CVE-2026-121810
>   nginx: fix for CVE-2026-113425
>
> Peter Marko (3):
>   nss: patch CVE-2024-11704
>   zchunk: patch CVE-2026-117556
>   mosquitto: upgrade 2.0.22 -> 2.0.23
>
> Virendrasinh Chauhan (1):
>   rsyslog: fix CVE-2026-129837
>
>  .../recipes-filesystems/owfs/owfs_3.2p3.bb    |   8 +-
>  .../{libgtop_2.41.3.bb =3D> libgtop_2.41.4.bb}  |   2 +-
>  .../{mbedtls_3.6.6.bb =3D> mbedtls_3.6.8.bb}    |   2 +-
>  .../mosquitto/files/2895.patch                |  38 -
>  ...osquitto_2.0.22.bb =3D> mosquitto_2.0.23.bb} |   5 +-
>  .../samba/samba_4.19.9.bb                     |   3 +
>  .../phoronix-test-suite_10.8.4.bb             |   2 +-
>  .../jq/jq/CVE-2026-40164-follow-up.patch      |  61 ++
>  meta-oe/recipes-devtools/jq/jq_1.7.1.bb       |   1 +
>  .../perl/libdbi-perl/CVE-2026-88815.patch     |  68 ++
>  .../perl/libdbi-perl/CVE-2026-88816.patch     |  59 ++
>  .../perl/libdbi-perl_1.643.bb                 |   2 +
>  ...o-inline-XXH3_hashLong_withSecret-to.patch |   5 +-
>  ...ext-opcache-config.m4-enable-opcache.patch |   7 +-
>  ...d-php.m4-don-t-unset-cache-variables.patch |  11 +-
>  ...-host-specific-info-from-header-file.patch |  11 +-
>  ...re.ac-don-t-include-build-libtool.m4.patch |   9 +-
>  ...005-pear-fix-Makefile.frag-for-Yocto.patch |  13 +-
>  ...har-Makefile.frag-Fix-phar-packaging.patch |   8 +-
>  ...pi-cli-config.m4-fix-build-directory.patch |   9 +-
>  ...ext-imap-config.m4-fix-include-paths.patch |  13 +-
>  ...p-don-t-use-broken-wrapper-for-mkdir.patch |   9 +-
>  .../php/php/0010-iconv-fix-detection.patch    |  11 +-
>  .../php/{php_8.2.35.bb =3D> php_8.2.36.bb}      |   2 +-
>  .../rsyslog/rsyslog/CVE-2026-129837.patch     | 109 +++
>  .../rsyslog/rsyslog_8.2402.0.bb               |   1 +
>  .../ttf-fonts/ttf-google-fira.bb              |  10 +-
>  .../ttf-fonts/ttf-noto-emoji_20200916.bb      |   2 +-
>  .../nss/nss/CVE-2024-11704.patch              |  30 +
>  meta-oe/recipes-support/nss/nss_3.98.bb       |   1 +
>  ...witch_2.6.2.bb =3D> usb-modeswitch_2.6.3.bb} |   2 +-
>  .../zchunk/zchunk/CVE-2026-117556-01.patch    | 150 ++++
>  .../zchunk/zchunk/CVE-2026-117556-02.patch    | 329 +++++++++
>  .../zchunk/zchunk/CVE-2026-117556-03.patch    | 150 ++++
>  .../recipes-support/zchunk/zchunk_1.4.0.bb    |   7 +-
>  .../python3-aiohttp/CVE-2026-111063_p1.patch  | 122 ++++
>  .../python3-aiohttp/CVE-2026-111063_p2.patch  | 257 +++++++
>  .../python3-aiohttp/CVE-2026-111064.patch     | 398 +++++++++++
>  .../python3-aiohttp/CVE-2026-111065.patch     | 171 +++++
>  .../python3-aiohttp/CVE-2026-111066_p1.patch  | 397 +++++++++++
>  .../python3-aiohttp/CVE-2026-111066_p2.patch  |  59 ++
>  .../python3-aiohttp/CVE-2026-111748_p1.patch  | 410 +++++++++++
>  .../python3-aiohttp/CVE-2026-111748_p2.patch  | 259 +++++++
>  .../python3-aiohttp/CVE-2026-111749.patch     | 197 +++++
>  .../python3-aiohttp/CVE-2026-111750.patch     |  84 +++
>  .../CVE-2026-69243_CVE-2026-128129.patch      | 673 ++++++++++++++++++
>  .../python3-aiohttp/CVE-2026-69243_p1.patch   | 300 ++++++++
>  .../python3-aiohttp/CVE-2026-69243_p2.patch   |  93 +++
>  .../python3-aiohttp/CVE-2026-69244.patch      | 248 +++++++
>  .../python/python3-aiohttp_3.9.5.bb           |  14 +
>  .../CVE-2026-112398_CVE-2026-112403.patch     |  37 +
>  .../python3-pillow/CVE-2026-112400.patch      |  30 +
>  .../python3-pillow/CVE-2026-112406.patch      |  26 +
>  .../python3-pillow/CVE-2026-112900.patch      |  28 +
>  .../python3-pillow/CVE-2026-55380.patch       |  66 ++
>  .../python/python3-pillow_10.3.0.bb           |   5 +
>  .../python3-virtualenv/CVE-2024-53899.patch   | 427 +++++++++++
>  .../python3-virtualenv/CVE-2026-102930.patch  | 285 ++++++++
>  .../python3-virtualenv/CVE-2026-102938.patch  |  59 ++
>  .../python3-virtualenv/CVE-2026-113713.patch  |  36 +
>  .../python3-virtualenv/CVE-2026-113715.patch  | 107 +++
>  .../python3-virtualenv/CVE-2026-113716.patch  | 117 +++
>  .../python3-virtualenv/CVE-2026-113719.patch  | 141 ++++
>  .../python3-virtualenv/CVE-2026-113720.patch  | 135 ++++
>  .../python3-virtualenv/CVE-2026-113721.patch  | 294 ++++++++
>  .../python3-virtualenv/CVE-2026-113722.patch  | 207 ++++++
>  .../python3-virtualenv/CVE-2026-113723.patch  |  96 +++
>  .../python3-virtualenv/CVE-2026-113725.patch  |  76 ++
>  .../python3-virtualenv/CVE-2026-113726.patch  |  97 +++
>  .../python3-virtualenv/CVE-2026-113732.patch  |  66 ++
>  .../python3-virtualenv/CVE-2026-113776.patch  | 148 ++++
>  .../bash-prompt-escaping-prerequisite.patch   |  42 ++
>  .../bash-prompt-state-followup.patch          | 160 +++++
>  .../ensure-within-prerequisite.patch          | 107 +++
>  .../fish3-multibyte-quoting.patch             | 165 +++++
>  .../powershell-curly-quotes.patch             | 103 +++
>  .../seed-isolate-pip-install.patch            | 104 +++
>  .../seed-isolate-wheel-cache.patch            | 287 ++++++++
>  .../seed-pypi-verified-https.patch            | 178 +++++
>  .../seed-record-exclusive-write.patch         |  48 ++
>  .../seed-require-wheel-digests.patch          | 205 ++++++
>  .../seed-verify-wheels-before-caching.patch   | 359 ++++++++++
>  .../python/python3-virtualenv_20.25.3.bb      |  30 +-
>  .../{apache2_2.4.69.bb =3D> apache2_2.4.70.bb}  |   2 +-
>  .../nginx/files/CVE-2026-97205.patch          | 156 ++++
>  .../nginx-1.26.3/CVE-2026-113425-01.patch     |  94 +++
>  .../nginx-1.26.3/CVE-2026-113425-02.patch     |  44 ++
>  .../nginx-1.26.3/CVE-2026-113425-03.patch     |  87 +++
>  .../nginx-1.26.3/CVE-2026-113425-04.patch     |  72 ++
>  .../nginx-1.26.3/CVE-2026-113425-05.patch     | 116 +++
>  .../nginx/nginx-1.26.3/CVE-2026-121810.patch  |  70 ++
>  .../nginx/nginx-1.26.3/CVE-2026-123007.patch  |  95 +++
>  .../nginx/nginx-1.26.3/CVE-2026-123633.patch  |  52 ++
>  .../nginx-1.26.3/CVE-2026-123634-01.patch     |  75 ++
>  .../nginx-1.26.3/CVE-2026-123634-02.patch     | 139 ++++
>  meta-webserver/recipes-httpd/nginx/nginx.inc  |   1 +
>  .../recipes-httpd/nginx/nginx_1.26.3.bb       |  14 +-
>  97 files changed, 9994 insertions(+), 126 deletions(-)
>  rename meta-gnome/recipes-gnome/libgtop/{libgtop_2.41.3.bb =3D>
> libgtop_2.41.4.bb} (80%)
>  rename meta-networking/recipes-connectivity/mbedtls/{mbedtls_3.6.6.bb =
=3D>
> mbedtls_3.6.8.bb} (98%)
>  delete mode 100644
> meta-networking/recipes-connectivity/mosquitto/files/2895.patch
>  rename meta-networking/recipes-connectivity/mosquitto/{
> mosquitto_2.0.22.bb =3D> mosquitto_2.0.23.bb} (95%)
>  create mode 100644
> meta-oe/recipes-devtools/jq/jq/CVE-2026-40164-follow-up.patch
>  create mode 100644
> meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026-88815.patch
>  create mode 100644
> meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026-88816.patch
>  rename meta-oe/recipes-devtools/php/{php_8.2.35.bb =3D> php_8.2.36.bb}
> (99%)
>  create mode 100644
> meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-129837.patch
>  create mode 100644 meta-oe/recipes-support/nss/nss/CVE-2024-11704.patch
>  rename meta-oe/recipes-support/usb-modeswitch/{usb-modeswitch_2.6.2.bb
> =3D> usb-modeswitch_2.6.3.bb} (91%)
>  create mode 100644
> meta-oe/recipes-support/zchunk/zchunk/CVE-2026-117556-01.patch
>  create mode 100644
> meta-oe/recipes-support/zchunk/zchunk/CVE-2026-117556-02.patch
>  create mode 100644
> meta-oe/recipes-support/zchunk/zchunk/CVE-2026-117556-03.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-111063_p1.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-111063_p2.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-111064.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-111065.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-111066_p1.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-111066_p2.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-111748_p1.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-111748_p2.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-111749.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-111750.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-69243_CVE-20=
26-128129.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-69243_p1.pat=
ch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-69243_p2.pat=
ch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-69244.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-pillow/CVE-2026-112398_CVE-20=
26-112403.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-pillow/CVE-2026-112400.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-pillow/CVE-2026-112406.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-pillow/CVE-2026-112900.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-pillow/CVE-2026-55380.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/CVE-2024-53899.pat=
ch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-102930.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-102938.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113713.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113715.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113716.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113719.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113720.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113721.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113722.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113723.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113725.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113726.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113732.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113776.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/bash-prompt-escapi=
ng-prerequisite.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/bash-prompt-state-=
followup.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/ensure-within-prer=
equisite.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/fish3-multibyte-qu=
oting.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/powershell-curly-q=
uotes.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/seed-isolate-pip-i=
nstall.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/seed-isolate-wheel=
-cache.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/seed-pypi-verified=
-https.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/seed-record-exclus=
ive-write.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/seed-require-wheel=
-digests.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-virtualenv/seed-verify-wheels=
-before-caching.patch
>  rename meta-webserver/recipes-httpd/apache2/{apache2_2.4.69.bb =3D>
> apache2_2.4.70.bb} (99%)
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/files/CVE-2026-97205.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CVE-2026-113425-01.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CVE-2026-113425-02.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CVE-2026-113425-03.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CVE-2026-113425-04.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CVE-2026-113425-05.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CVE-2026-121810.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CVE-2026-123007.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CVE-2026-123633.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CVE-2026-123634-01.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CVE-2026-123634-02.patch
>
> --
> 2.55.0
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#134234):
> https://lists.openembedded.org/g/openembedded-devel/message/134234
> Mute This Topic: https://lists.openembedded.org/mt/122665526/1997914
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [
> raj.khem@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--00000000000040b4b506622c65fe
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">merged now, thanks Anuj</div><br><div class=3D"gmail_quote=
 gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, Dec 9=
, 2026 at 7:21=E2=80=AFAM Anuj Mittal via openembedded-devel &lt;anuj.mitta=
l=3D<a href=3D"mailto:oss.qualcomm.com@lists.openembedded.org">oss.qualcomm=
.com@lists.openembedded.org</a>&gt; wrote:<br></div><blockquote class=3D"gm=
ail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,=
204,204);padding-left:1ex">Please merge these changes in scarthgap. Tested =
on autobuilder and locally.<br>
<br>
<a href=3D"https://autobuilder.yoctoproject.org/valkyrie/#/builders/81/buil=
ds/2040" rel=3D"noreferrer" target=3D"_blank">https://autobuilder.yoctoproj=
ect.org/valkyrie/#/builders/81/builds/2040</a><br>
<br>
The following changes since commit 96c2c78e13ff1b954715ff3c6d26bddd50a02509=
:<br>
<br>
=C2=A0 fftw: Fix planner hang on musl with CLOCK_SGI_CYCLE (2026-11-23 19:4=
7:24 +0530)<br>
<br>
are available in the Git repository at:<br>
<br>
=C2=A0 <a href=3D"https://git.openembedded.org/meta-openembedded-contrib" r=
el=3D"noreferrer" target=3D"_blank">https://git.openembedded.org/meta-opene=
mbedded-contrib</a> anujm/scarthgap<br>
=C2=A0 <a href=3D"https://git.openembedded.org/meta-openembedded-contrib/lo=
g/?h=3Danujm/scarthgap" rel=3D"noreferrer" target=3D"_blank">https://git.op=
enembedded.org/meta-openembedded-contrib/log/?h=3Danujm/scarthgap</a><br>
<br>
for you to fetch changes up to 4cfdccb464215941c86909ed2539908d6e264adb:<br=
>
<br>
=C2=A0 ttf-noto-emoji: disable git LFS fetching (2026-12-08 11:25:54 +0530)=
<br>
<br>
----------------------------------------------------------------<br>
<br>
Ankur Tyagi (1):<br>
=C2=A0 apache2: upgrade 2.4.69 -&gt; 2.4.70<br>
<br>
Anuj Mittal (2):<br>
=C2=A0 ttf-google-fira: disable git LFS fetching<br>
=C2=A0 ttf-noto-emoji: disable git LFS fetching<br>
<br>
Bansi Raychura (3):<br>
=C2=A0 samba: Conditionally report CVE-2026-125634<br>
=C2=A0 samba: Conditionally report CVE-2026-125633<br>
=C2=A0 samba: Conditionally report CVE-2026-125627<br>
<br>
Darsh Kelaiya (9):<br>
=C2=A0 python3-aiohttp: fix CVE-2026-111750<br>
=C2=A0 python3-aiohttp: fix CVE-2026-111749<br>
=C2=A0 python3-aiohttp: fix CVE-2026-111748<br>
=C2=A0 python3-aiohttp: fix CVE-2026-111066<br>
=C2=A0 python3-aiohttp: fix CVE-2026-111065<br>
=C2=A0 python3-aiohttp: fix CVE-2026-111064<br>
=C2=A0 python3-aiohttp: fix CVE-2026-111063<br>
=C2=A0 python3-aiohttp: fix CVE-2026-69243 and CVE-2026-128129<br>
=C2=A0 python3-aiohttp: fix CVE-2026-69244<br>
<br>
Devansh Patel (1):<br>
=C2=A0 jq: backport CVE-2026-40164 entropy follow-up<br>
<br>
Dickson Wu (4):<br>
=C2=A0 python3-pillow: patch CVE-2026-112398 and CVE-2026-112403<br>
=C2=A0 python3-pillow: patch CVE-2026-112900<br>
=C2=A0 python3-pillow: patch CVE-2026-112400<br>
=C2=A0 python3-pillow: patch CVE-2026-112406<br>
<br>
Hetvi Thakar (15):<br>
=C2=A0 python3-virtualenv: fix CVE-2024-53899<br>
=C2=A0 python3-virtualenv: fix CVE-2026-113776<br>
=C2=A0 python3-virtualenv: fix CVE-2026-113732<br>
=C2=A0 python3-virtualenv: fix CVE-2026-113726<br>
=C2=A0 python3-virtualenv: fix CVE-2026-113725<br>
=C2=A0 python3-virtualenv: fix CVE-2026-113715<br>
=C2=A0 python3-virtualenv: fix CVE-2026-113716<br>
=C2=A0 python3-virtualenv: fix CVE-2026-113723<br>
=C2=A0 python3-virtualenv: fix CVE-2026-113720<br>
=C2=A0 python3-virtualenv: fix CVE-2026-113719<br>
=C2=A0 python3-virtualenv: fix CVE-2026-113721<br>
=C2=A0 python3-virtualenv: fix CVE-2026-113722<br>
=C2=A0 python3-virtualenv: fix CVE-2026-102938<br>
=C2=A0 python3-virtualenv: fix CVE-2026-113713<br>
=C2=A0 python3-virtualenv: fix CVE-2026-102930<br>
<br>
Hitendra Prajapati (3):<br>
=C2=A0 libdbi-perl: fix for CVE-2026-88815<br>
=C2=A0 libdbi-perl: fix for CVE-2026-88816<br>
=C2=A0 python3-pillow: Fix CVE-2026-55380<br>
<br>
Jason Schonberg (1):<br>
=C2=A0 php: upgrade 8.2.35 -&gt; 8.2.36<br>
<br>
Joao Marcos Costa (1):<br>
=C2=A0 nginx: fix CVE-2026-97205<br>
<br>
Khem Raj (5):<br>
=C2=A0 mbedtls: upgrade 3.6.6 -&gt; 3.6.7<br>
=C2=A0 mbedtls: upgrade 3.6.7 -&gt; 3.6.8<br>
=C2=A0 libgtop: upgrade 2.41.3 -&gt; 2.41.4<br>
=C2=A0 owfs: Register systemd services on the server packages<br>
=C2=A0 phoronix-test-suite: Fetch from GitHub releases<br>
<br>
Leon Anavi (1):<br>
=C2=A0 usb-modeswitch: Upgrade 2.6.2 -&gt; 2.6.3<br>
<br>
Patrick Vogelaar (5):<br>
=C2=A0 nginx: fix for CVE-2026-123007<br>
=C2=A0 nginx: fix for CVE-2026-123634<br>
=C2=A0 nginx: fix for CVE-2026-123633<br>
=C2=A0 nginx: fix for CVE-2026-121810<br>
=C2=A0 nginx: fix for CVE-2026-113425<br>
<br>
Peter Marko (3):<br>
=C2=A0 nss: patch CVE-2024-11704<br>
=C2=A0 zchunk: patch CVE-2026-117556<br>
=C2=A0 mosquitto: upgrade 2.0.22 -&gt; 2.0.23<br>
<br>
Virendrasinh Chauhan (1):<br>
=C2=A0 rsyslog: fix CVE-2026-129837<br>
<br>
=C2=A0.../recipes-filesystems/owfs/<a href=3D"http://owfs_3.2p3.bb" rel=3D"=
noreferrer" target=3D"_blank">owfs_3.2p3.bb</a>=C2=A0 =C2=A0 |=C2=A0 =C2=A0=
8 +-<br>
=C2=A0.../{<a href=3D"http://libgtop_2.41.3.bb" rel=3D"noreferrer" target=
=3D"_blank">libgtop_2.41.3.bb</a> =3D&gt; <a href=3D"http://libgtop_2.41.4.=
bb" rel=3D"noreferrer" target=3D"_blank">libgtop_2.41.4.bb</a>}=C2=A0 |=C2=
=A0 =C2=A02 +-<br>
=C2=A0.../{<a href=3D"http://mbedtls_3.6.6.bb" rel=3D"noreferrer" target=3D=
"_blank">mbedtls_3.6.6.bb</a> =3D&gt; <a href=3D"http://mbedtls_3.6.8.bb" r=
el=3D"noreferrer" target=3D"_blank">mbedtls_3.6.8.bb</a>}=C2=A0 =C2=A0 |=C2=
=A0 =C2=A02 +-<br>
=C2=A0.../mosquitto/files/2895.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 |=C2=A0 38 -<br>
=C2=A0...<a href=3D"http://osquitto_2.0.22.bb" rel=3D"noreferrer" target=3D=
"_blank">osquitto_2.0.22.bb</a> =3D&gt; <a href=3D"http://mosquitto_2.0.23.=
bb" rel=3D"noreferrer" target=3D"_blank">mosquitto_2.0.23.bb</a>} |=C2=A0 =
=C2=A05 +-<br>
=C2=A0.../samba/<a href=3D"http://samba_4.19.9.bb" rel=3D"noreferrer" targe=
t=3D"_blank">samba_4.19.9.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A03 +<br>
=C2=A0.../<a href=3D"http://phoronix-test-suite_10.8.4.bb" rel=3D"noreferre=
r" target=3D"_blank">phoronix-test-suite_10.8.4.bb</a>=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A02 +-<br>
=C2=A0.../jq/jq/CVE-2026-40164-follow-up.patch=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
61 ++<br>
=C2=A0meta-oe/recipes-devtools/jq/<a href=3D"http://jq_1.7.1.bb" rel=3D"nor=
eferrer" target=3D"_blank">jq_1.7.1.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=
=A0 =C2=A01 +<br>
=C2=A0.../perl/libdbi-perl/CVE-2026-88815.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
68 ++<br>
=C2=A0.../perl/libdbi-perl/CVE-2026-88816.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
59 ++<br>
=C2=A0.../perl/<a href=3D"http://libdbi-perl_1.643.bb" rel=3D"noreferrer" t=
arget=3D"_blank">libdbi-perl_1.643.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A02 +<br>
=C2=A0...o-inline-XXH3_hashLong_withSecret-to.patch |=C2=A0 =C2=A05 +-<br>
=C2=A0...ext-opcache-config.m4-enable-opcache.patch |=C2=A0 =C2=A07 +-<br>
=C2=A0...d-php.m4-don-t-unset-cache-variables.patch |=C2=A0 11 +-<br>
=C2=A0...-host-specific-info-from-header-file.patch |=C2=A0 11 +-<br>
=C2=A0...re.ac-don-t-include-build-libtool.m4.patch |=C2=A0 =C2=A09 +-<br>
=C2=A0...005-pear-fix-Makefile.frag-for-Yocto.patch |=C2=A0 13 +-<br>
=C2=A0...har-Makefile.frag-Fix-phar-packaging.patch |=C2=A0 =C2=A08 +-<br>
=C2=A0...pi-cli-config.m4-fix-build-directory.patch |=C2=A0 =C2=A09 +-<br>
=C2=A0...ext-imap-config.m4-fix-include-paths.patch |=C2=A0 13 +-<br>
=C2=A0...p-don-t-use-broken-wrapper-for-mkdir.patch |=C2=A0 =C2=A09 +-<br>
=C2=A0.../php/php/0010-iconv-fix-detection.patch=C2=A0 =C2=A0 |=C2=A0 11 +-=
<br>
=C2=A0.../php/{<a href=3D"http://php_8.2.35.bb" rel=3D"noreferrer" target=
=3D"_blank">php_8.2.35.bb</a> =3D&gt; <a href=3D"http://php_8.2.36.bb" rel=
=3D"noreferrer" target=3D"_blank">php_8.2.36.bb</a>}=C2=A0 =C2=A0 =C2=A0 |=
=C2=A0 =C2=A02 +-<br>
=C2=A0.../rsyslog/rsyslog/CVE-2026-129837.patch=C2=A0 =C2=A0 =C2=A0| 109 ++=
+<br>
=C2=A0.../rsyslog/<a href=3D"http://rsyslog_8.2402.0.bb" rel=3D"noreferrer"=
 target=3D"_blank">rsyslog_8.2402.0.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A01 +<br>
=C2=A0.../ttf-fonts/<a href=3D"http://ttf-google-fira.bb" rel=3D"noreferrer=
" target=3D"_blank">ttf-google-fira.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 |=C2=A0 10 +-<br>
=C2=A0.../ttf-fonts/<a href=3D"http://ttf-noto-emoji_20200916.bb" rel=3D"no=
referrer" target=3D"_blank">ttf-noto-emoji_20200916.bb</a>=C2=A0 =C2=A0 =C2=
=A0 |=C2=A0 =C2=A02 +-<br>
=C2=A0.../nss/nss/CVE-2024-11704.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 |=C2=A0 30 +<br>
=C2=A0meta-oe/recipes-support/nss/<a href=3D"http://nss_3.98.bb" rel=3D"nor=
eferrer" target=3D"_blank">nss_3.98.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=
=A0 =C2=A01 +<br>
=C2=A0...<a href=3D"http://witch_2.6.2.bb" rel=3D"noreferrer" target=3D"_bl=
ank">witch_2.6.2.bb</a> =3D&gt; <a href=3D"http://usb-modeswitch_2.6.3.bb" =
rel=3D"noreferrer" target=3D"_blank">usb-modeswitch_2.6.3.bb</a>} |=C2=A0 =
=C2=A02 +-<br>
=C2=A0.../zchunk/zchunk/CVE-2026-117556-01.patch=C2=A0 =C2=A0 | 150 ++++<br=
>
=C2=A0.../zchunk/zchunk/CVE-2026-117556-02.patch=C2=A0 =C2=A0 | 329 +++++++=
++<br>
=C2=A0.../zchunk/zchunk/CVE-2026-117556-03.patch=C2=A0 =C2=A0 | 150 ++++<br=
>
=C2=A0.../recipes-support/zchunk/<a href=3D"http://zchunk_1.4.0.bb" rel=3D"=
noreferrer" target=3D"_blank">zchunk_1.4.0.bb</a>=C2=A0 =C2=A0 |=C2=A0 =C2=
=A07 +-<br>
=C2=A0.../python3-aiohttp/CVE-2026-111063_p1.patch=C2=A0 | 122 ++++<br>
=C2=A0.../python3-aiohttp/CVE-2026-111063_p2.patch=C2=A0 | 257 +++++++<br>
=C2=A0.../python3-aiohttp/CVE-2026-111064.patch=C2=A0 =C2=A0 =C2=A0| 398 ++=
+++++++++<br>
=C2=A0.../python3-aiohttp/CVE-2026-111065.patch=C2=A0 =C2=A0 =C2=A0| 171 ++=
+++<br>
=C2=A0.../python3-aiohttp/CVE-2026-111066_p1.patch=C2=A0 | 397 +++++++++++<=
br>
=C2=A0.../python3-aiohttp/CVE-2026-111066_p2.patch=C2=A0 |=C2=A0 59 ++<br>
=C2=A0.../python3-aiohttp/CVE-2026-111748_p1.patch=C2=A0 | 410 +++++++++++<=
br>
=C2=A0.../python3-aiohttp/CVE-2026-111748_p2.patch=C2=A0 | 259 +++++++<br>
=C2=A0.../python3-aiohttp/CVE-2026-111749.patch=C2=A0 =C2=A0 =C2=A0| 197 ++=
+++<br>
=C2=A0.../python3-aiohttp/CVE-2026-111750.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
84 +++<br>
=C2=A0.../CVE-2026-69243_CVE-2026-128129.patch=C2=A0 =C2=A0 =C2=A0 | 673 ++=
++++++++++++++++<br>
=C2=A0.../python3-aiohttp/CVE-2026-69243_p1.patch=C2=A0 =C2=A0| 300 +++++++=
+<br>
=C2=A0.../python3-aiohttp/CVE-2026-69243_p2.patch=C2=A0 =C2=A0|=C2=A0 93 ++=
+<br>
=C2=A0.../python3-aiohttp/CVE-2026-69244.patch=C2=A0 =C2=A0 =C2=A0 | 248 ++=
+++++<br>
=C2=A0.../python/<a href=3D"http://python3-aiohttp_3.9.5.bb" rel=3D"norefer=
rer" target=3D"_blank">python3-aiohttp_3.9.5.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0|=C2=A0 14 +<br>
=C2=A0.../CVE-2026-112398_CVE-2026-112403.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
37 +<br>
=C2=A0.../python3-pillow/CVE-2026-112400.patch=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
30 +<br>
=C2=A0.../python3-pillow/CVE-2026-112406.patch=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
26 +<br>
=C2=A0.../python3-pillow/CVE-2026-112900.patch=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
28 +<br>
=C2=A0.../python3-pillow/CVE-2026-55380.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 66 ++<br>
=C2=A0.../python/<a href=3D"http://python3-pillow_10.3.0.bb" rel=3D"norefer=
rer" target=3D"_blank">python3-pillow_10.3.0.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A05 +<br>
=C2=A0.../python3-virtualenv/CVE-2024-53899.patch=C2=A0 =C2=A0| 427 +++++++=
++++<br>
=C2=A0.../python3-virtualenv/CVE-2026-102930.patch=C2=A0 | 285 ++++++++<br>
=C2=A0.../python3-virtualenv/CVE-2026-102938.patch=C2=A0 |=C2=A0 59 ++<br>
=C2=A0.../python3-virtualenv/CVE-2026-113713.patch=C2=A0 |=C2=A0 36 +<br>
=C2=A0.../python3-virtualenv/CVE-2026-113715.patch=C2=A0 | 107 +++<br>
=C2=A0.../python3-virtualenv/CVE-2026-113716.patch=C2=A0 | 117 +++<br>
=C2=A0.../python3-virtualenv/CVE-2026-113719.patch=C2=A0 | 141 ++++<br>
=C2=A0.../python3-virtualenv/CVE-2026-113720.patch=C2=A0 | 135 ++++<br>
=C2=A0.../python3-virtualenv/CVE-2026-113721.patch=C2=A0 | 294 ++++++++<br>
=C2=A0.../python3-virtualenv/CVE-2026-113722.patch=C2=A0 | 207 ++++++<br>
=C2=A0.../python3-virtualenv/CVE-2026-113723.patch=C2=A0 |=C2=A0 96 +++<br>
=C2=A0.../python3-virtualenv/CVE-2026-113725.patch=C2=A0 |=C2=A0 76 ++<br>
=C2=A0.../python3-virtualenv/CVE-2026-113726.patch=C2=A0 |=C2=A0 97 +++<br>
=C2=A0.../python3-virtualenv/CVE-2026-113732.patch=C2=A0 |=C2=A0 66 ++<br>
=C2=A0.../python3-virtualenv/CVE-2026-113776.patch=C2=A0 | 148 ++++<br>
=C2=A0.../bash-prompt-escaping-prerequisite.patch=C2=A0 =C2=A0|=C2=A0 42 ++=
<br>
=C2=A0.../bash-prompt-state-followup.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 | 160 +++++<br>
=C2=A0.../ensure-within-prerequisite.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 | 107 +++<br>
=C2=A0.../fish3-multibyte-quoting.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0| 165 +++++<br>
=C2=A0.../powershell-curly-quotes.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0| 103 +++<br>
=C2=A0.../seed-isolate-pip-install.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 | 104 +++<br>
=C2=A0.../seed-isolate-wheel-cache.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 | 287 ++++++++<br>
=C2=A0.../seed-pypi-verified-https.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 | 178 +++++<br>
=C2=A0.../seed-record-exclusive-write.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0|=C2=A0 48 ++<br>
=C2=A0.../seed-require-wheel-digests.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 | 205 ++++++<br>
=C2=A0.../seed-verify-wheels-before-caching.patch=C2=A0 =C2=A0| 359 +++++++=
+++<br>
=C2=A0.../python/<a href=3D"http://python3-virtualenv_20.25.3.bb" rel=3D"no=
referrer" target=3D"_blank">python3-virtualenv_20.25.3.bb</a>=C2=A0 =C2=A0 =
=C2=A0 |=C2=A0 30 +-<br>
=C2=A0.../{<a href=3D"http://apache2_2.4.69.bb" rel=3D"noreferrer" target=
=3D"_blank">apache2_2.4.69.bb</a> =3D&gt; <a href=3D"http://apache2_2.4.70.=
bb" rel=3D"noreferrer" target=3D"_blank">apache2_2.4.70.bb</a>}=C2=A0 |=C2=
=A0 =C2=A02 +-<br>
=C2=A0.../nginx/files/CVE-2026-97205.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 | 156 ++++<br>
=C2=A0.../nginx-1.26.3/CVE-2026-113425-01.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
94 +++<br>
=C2=A0.../nginx-1.26.3/CVE-2026-113425-02.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
44 ++<br>
=C2=A0.../nginx-1.26.3/CVE-2026-113425-03.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
87 +++<br>
=C2=A0.../nginx-1.26.3/CVE-2026-113425-04.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
72 ++<br>
=C2=A0.../nginx-1.26.3/CVE-2026-113425-05.patch=C2=A0 =C2=A0 =C2=A0| 116 ++=
+<br>
=C2=A0.../nginx/nginx-1.26.3/CVE-2026-121810.patch=C2=A0 |=C2=A0 70 ++<br>
=C2=A0.../nginx/nginx-1.26.3/CVE-2026-123007.patch=C2=A0 |=C2=A0 95 +++<br>
=C2=A0.../nginx/nginx-1.26.3/CVE-2026-123633.patch=C2=A0 |=C2=A0 52 ++<br>
=C2=A0.../nginx-1.26.3/CVE-2026-123634-01.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
75 ++<br>
=C2=A0.../nginx-1.26.3/CVE-2026-123634-02.patch=C2=A0 =C2=A0 =C2=A0| 139 ++=
++<br>
=C2=A0meta-webserver/recipes-httpd/nginx/nginx.inc=C2=A0 |=C2=A0 =C2=A01 +<=
br>
=C2=A0.../recipes-httpd/nginx/<a href=3D"http://nginx_1.26.3.bb" rel=3D"nor=
eferrer" target=3D"_blank">nginx_1.26.3.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 14 +-<br>
=C2=A097 files changed, 9994 insertions(+), 126 deletions(-)<br>
=C2=A0rename meta-gnome/recipes-gnome/libgtop/{<a href=3D"http://libgtop_2.=
41.3.bb" rel=3D"noreferrer" target=3D"_blank">libgtop_2.41.3.bb</a> =3D&gt;=
 <a href=3D"http://libgtop_2.41.4.bb" rel=3D"noreferrer" target=3D"_blank">=
libgtop_2.41.4.bb</a>} (80%)<br>
=C2=A0rename meta-networking/recipes-connectivity/mbedtls/{<a href=3D"http:=
//mbedtls_3.6.6.bb" rel=3D"noreferrer" target=3D"_blank">mbedtls_3.6.6.bb</=
a> =3D&gt; <a href=3D"http://mbedtls_3.6.8.bb" rel=3D"noreferrer" target=3D=
"_blank">mbedtls_3.6.8.bb</a>} (98%)<br>
=C2=A0delete mode 100644 meta-networking/recipes-connectivity/mosquitto/fil=
es/2895.patch<br>
=C2=A0rename meta-networking/recipes-connectivity/mosquitto/{<a href=3D"htt=
p://mosquitto_2.0.22.bb" rel=3D"noreferrer" target=3D"_blank">mosquitto_2.0=
.22.bb</a> =3D&gt; <a href=3D"http://mosquitto_2.0.23.bb" rel=3D"noreferrer=
" target=3D"_blank">mosquitto_2.0.23.bb</a>} (95%)<br>
=C2=A0create mode 100644 meta-oe/recipes-devtools/jq/jq/CVE-2026-40164-foll=
ow-up.patch<br>
=C2=A0create mode 100644 meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026=
-88815.patch<br>
=C2=A0create mode 100644 meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026=
-88816.patch<br>
=C2=A0rename meta-oe/recipes-devtools/php/{<a href=3D"http://php_8.2.35.bb"=
 rel=3D"noreferrer" target=3D"_blank">php_8.2.35.bb</a> =3D&gt; <a href=3D"=
http://php_8.2.36.bb" rel=3D"noreferrer" target=3D"_blank">php_8.2.36.bb</a=
>} (99%)<br>
=C2=A0create mode 100644 meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-=
129837.patch<br>
=C2=A0create mode 100644 meta-oe/recipes-support/nss/nss/CVE-2024-11704.pat=
ch<br>
=C2=A0rename meta-oe/recipes-support/usb-modeswitch/{<a href=3D"http://usb-=
modeswitch_2.6.2.bb" rel=3D"noreferrer" target=3D"_blank">usb-modeswitch_2.=
6.2.bb</a> =3D&gt; <a href=3D"http://usb-modeswitch_2.6.3.bb" rel=3D"norefe=
rrer" target=3D"_blank">usb-modeswitch_2.6.3.bb</a>} (91%)<br>
=C2=A0create mode 100644 meta-oe/recipes-support/zchunk/zchunk/CVE-2026-117=
556-01.patch<br>
=C2=A0create mode 100644 meta-oe/recipes-support/zchunk/zchunk/CVE-2026-117=
556-02.patch<br>
=C2=A0create mode 100644 meta-oe/recipes-support/zchunk/zchunk/CVE-2026-117=
556-03.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-111063_p1.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-111063_p2.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-111064.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-111065.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-111066_p1.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-111066_p2.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-111748_p1.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-111748_p2.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-111749.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-111750.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-69243_CVE-2026-128129.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-69243_p1.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-69243_p2.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-69244.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-pillow=
/CVE-2026-112398_CVE-2026-112403.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-pillow=
/CVE-2026-112400.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-pillow=
/CVE-2026-112406.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-pillow=
/CVE-2026-112900.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-pillow=
/CVE-2026-55380.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/CVE-2024-53899.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/CVE-2026-102930.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/CVE-2026-102938.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/CVE-2026-113713.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/CVE-2026-113715.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/CVE-2026-113716.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/CVE-2026-113719.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/CVE-2026-113720.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/CVE-2026-113721.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/CVE-2026-113722.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/CVE-2026-113723.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/CVE-2026-113725.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/CVE-2026-113726.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/CVE-2026-113732.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/CVE-2026-113776.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/bash-prompt-escaping-prerequisite.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/bash-prompt-state-followup.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/ensure-within-prerequisite.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/fish3-multibyte-quoting.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/powershell-curly-quotes.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/seed-isolate-pip-install.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/seed-isolate-wheel-cache.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/seed-pypi-verified-https.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/seed-record-exclusive-write.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/seed-require-wheel-digests.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-virtua=
lenv/seed-verify-wheels-before-caching.patch<br>
=C2=A0rename meta-webserver/recipes-httpd/apache2/{<a href=3D"http://apache=
2_2.4.69.bb" rel=3D"noreferrer" target=3D"_blank">apache2_2.4.69.bb</a> =3D=
&gt; <a href=3D"http://apache2_2.4.70.bb" rel=3D"noreferrer" target=3D"_bla=
nk">apache2_2.4.70.bb</a>} (99%)<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
97205.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CV=
E-2026-113425-01.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CV=
E-2026-113425-02.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CV=
E-2026-113425-03.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CV=
E-2026-113425-04.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CV=
E-2026-113425-05.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CV=
E-2026-121810.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CV=
E-2026-123007.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CV=
E-2026-123633.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CV=
E-2026-123634-01.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CV=
E-2026-123634-02.patch<br>
<br>
-- <br>
2.55.0<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#134234): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-devel/message/134234" rel=3D"noreferrer" target=3D"_blank">https=
://lists.openembedded.org/g/openembedded-devel/message/134234</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122665526/199=
7914" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122665526/1997914</a><br>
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

--00000000000040b4b506622c65fe--
