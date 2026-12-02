Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28436.1796181740114191699
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 19:22:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=04hw+9zt;
 spf=pass (domain: gmail.com, ip: 74.125.224.44, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67da564d9f2so16312353d50.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 19:22:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796181739; cv=none;
        d=google.com; s=arc-20260327;
        b=q3NmBr0za/NjEQgHxN4LkRnmi4Goqr3ZuGNFp1bp14fwuc6Ms4HwfpIH2m4gXLQhBq
         xlvNDasZMeHnam3IBpyrUGemqmtibsmKbDPD9+Nc3wLT8BYJQwSp+P4rcVaa3vuY87lr
         z6V1aSLcJnkE0JpwAuBYsU/FS/ldSYLs3CoZEpeyF2Y7xjqhfh5JtbaoriINc4fvMflJ
         wuRYa7arbz9UX+S2ICn/wCCtgmJGRwTdrOVKWSAtfXnHGw/SpLBme39zn3WmK4AcS9iR
         gQQEEeM4PrJHi/f1zeHhnAfhmG6KL3Kz36yeheXvMB66FSIaoyknyQC3Y+Z2N1SGUSCs
         YflA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XUTFyPtYcpZdO6TGvGyj8qlrnyJcgEwMr/CeR5JOEPI=;
        fh=sQq4UwMItvi2zQkbQsQ7gG/lHqOQ30Mc0djsN0hkevw=;
        b=XAxciMSm5qjxbOoEVplFVkPZqxI4C0KZa+V6o4wdHOoyvaejsbQE8X11uTaVbNeymt
         HC6a1FF6M+LC4AsRijrZEWFVO9lstloxwUpVtBqyVrY1UXfPE+d63lwBzUpZMvLCrUG0
         U7ijfZy/zsMVNwrDA1/2wZrrtX9O00+kanISGzuNWMPjpksS4DbfQw15sC46a1opIWVl
         EmHmmDy3yw6ULwEJDMCi33f0qEtituGi1vi6N+9bYPP+JknW8VsGZoAyRieUwY2gmW9h
         fjQJTbjrZmL0OqeLzfcoCpR9GlDRslnUAFVhT4+4BtM28eNdjclbLja2wUlXLUHIxU61
         7QnA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181739; x=1796786539; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XUTFyPtYcpZdO6TGvGyj8qlrnyJcgEwMr/CeR5JOEPI=;
        b=04hw+9ztCEJSVOXlR+D8Es8J9403hXaZU8VVI3Suc0bdK9eUUj+WdkZZi+5d5SUCaX
         dqLCvaiYmxZDttlzRmfzztPuDDrOLZF3Opa4tZaLfZn7Ts5ZE2zMSED8uQZwsbyoDbOG
         Et2Y3r8WKHoDP/9WeHnZ0LDrjjrMVq39hLx4OXRX0bfrR3MpDhAfzvXRvtH5Klom/GrU
         GKudHHlUAYRrAV5lO9ksMGWtSzIu7RebhiK5tkyysHeDvXNfoxBOuIWpEtkdhk3b5pIK
         J6Fwh+1CoviumfPbcxQZQYJV8xE9R6zJsQLyIa+bCJb/QL2oOPoGvyRxL4/I8JvMu8G8
         00Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181739; x=1796786539;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XUTFyPtYcpZdO6TGvGyj8qlrnyJcgEwMr/CeR5JOEPI=;
        b=Ae4dl6/UW6LsjnIAsmXvt/cEj8SjHSh5OVYNY1CX4Dvh37e5Xoyap6EVBPipTk8wGJ
         LoQ6VKSCPOK2wA2yrZXePecnIGIGS5fhEOb5Nvk0eEQCy5nnPOEEGdMc/W3nTcAP6IZo
         uw7FnBIWBxkgX4bQkWq2myM4vXBbZnF3XVRx23FcKApIKIo/AfG2Kre7x3sO3ROpdZz8
         m6DBJ7tZbQh845OmwoRGBph8jrrFWN0lnFNQDQDhYHi2ALxQCnhPguFxtOVWGQ8XR4Ff
         g/QJN9JSwVrAeQSXlUKbsENXJv9tmR5Jiy+pBOGjisI5BM54kRG8P5skM0/1iEQm1p3k
         zybQ==
X-Gm-Message-State: APuU4Z/Lo6hno6HSOnjQDWJp7WsQElLB87ISRp0UJ46ap1PUOzGaPgZ7
	b5P76tRiBXFGTVvHu+XOr4xSfAm4XTMrZS5kulr04rDxEJvOL5Je2jnFqCVs3oWqL3lYHexqPl8
	+JsFPa9aDHHKd+DsKzwuQhrGfL8GsNPM=
X-Gm-Gg: AZFdTZebF3f1s4xxAl9WDuJaWslk9VdEdb5vfbEeRnmaE8+EqhVOS9ITTDAk7ST5TLG
	dV9P/1+O6tvvVEJOgNjbS4yokovlmmoeDZxLFcvGpTU7LyypUK7aJSMUW0sQZ+QfYZqvVgIXJlN
	w9xhXHazpHLrVizDHu9oc0Ts3CQcZnxocSonHhABoax1RMbCd4l+blTdj6RS5sfqiqxJl+sFRG4
	i1BQHLqFCHDgvAVHGACxv2xbBqAk5cDumqp5b8AZsN/JBm9gtrn5hSMglRuP9jiS0N9fAThL/xS
	PBOaG4brsteCsenpBBoah7I6GJUawVHl0mdatzclXvaM2K6/7DSkHLtanysiBYdfecSPeZuPRsM
	i7xTcXb8VjyDNeLbCcKfJtsVc542a8MbWSdP4al67+q3jbNOyceMMdlI2EkuuS/xKKhUKwwYwZ7
	lRZIyBctHNFfxCZqGzRZlf7jcvdtaYp001pf084XyHvgMnabwpIsKVPCmKRwZiUdBP3aBhTVlFT
	FqXCwQj/L+ypKNJDvXs7Laj48MkQKeBDQwjCCNV/qDoFTDNuD9Hi76b9BLW4Y0Z2h32sKiTw13q
	2lHWNckKPkdWlbTRkvGo8tXd6mjzIRBgN/4r0siQR3HJUMsbhUZ96n3mogIVq/oBShuhZhlIIzS
	xXk2O7YWquGg=
X-Received: by 2002:a05:690e:b85:b0:67d:b34c:9f08 with SMTP id
 956f58d0204a3-67df44160f2mr17491591d50.50.1796181738832; Tue, 01 Dec 2026
 19:22:18 -0800 (PST)
MIME-Version: 1.0
References: <cover.1796132396.git.anuj.mittal@oss.qualcomm.com>
In-Reply-To: <cover.1796132396.git.anuj.mittal@oss.qualcomm.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Tue, 1 Dec 2026 19:21:51 -0800
X-Gm-Features: Aa3M54qwQtheKB0X5dMCb5NRmhykt3TrvElGMajL_7DR1iVizWyxbFtBdDT9Qmc
Message-ID: <CAMKF1sqLmDh8GQLodqaLbXfxuMA6B_+3TrrYqKugBsepWG_Qrg@mail.gmail.com>
Subject: Re: [oe] [PATCH 000/108] Wrynose pull request
To: anuj.mittal@oss.qualcomm.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000007ec92406619e2605"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 03:22:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133800

--0000000000007ec92406619e2605
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

LGTM. Installed, Thanks Anuj

On Tue, Dec 1, 2026 at 7:05=E2=80=AFPM Anuj Mittal via openembedded-devel
<anuj.mittal=3Doss.qualcomm.com@lists.openembedded.org> wrote:

> Please merge these changes in wrynose. Tested locally and on autobuilder.
>
> https://autobuilder.yoctoproject.org/valkyrie/#/builders/81/builds/2029
>
> The following changes since commit
> c0fcd7cca3760ef24e087ac4a31b8f357cb204da:
>
>   pgpool2: 4.6.4 -> 4.6.6 (2026-11-09 11:17:15 +0530)
>
> are available in the Git repository at:
>
>   https://git.openembedded.org/meta-openembedded-contrib anujm/wrynose
>
> https://git.openembedded.org/meta-openembedded-contrib/log/?h=3Danujm/wry=
nose
>
> for you to fetch changes up to e720cf76b3437f106682805e21e9dfcd0558d6ea:
>
>   vboxguestdrivers: fix vboxvideo build on kernels with restore force
> parameter (2026-12-01 10:37:42 +0530)
>
> ----------------------------------------------------------------
>
> Ankur Tyagi (6):
>   proftpd: upgrade 1.3.9d -> 1.3.9e
>   brotli: set CVE_PRODUCT to "google:brotli"
>   tinyproxy: patch CVE-2026-125371
>   imapfilter: upgrade 2.8.5 -> 2.8.6
>   thin-provisioning-tools: upgrade 1.3.3 -> 1.3.4
>   apache2: upgrade 2.4.69 -> 2.4.70
>
> Anuj Mittal (1):
>   vboxguestdrivers: fix vboxvideo build on kernels with restore force
>     parameter
>
> Ashishkumar Parmar (18):
>   python3-msgpack: fix CVE-2026-57585
>   python3-h2: fix CVE-2026-71554
>   cups-filters: Ignore CVE-2024-47850
>   python3-socketio: Fix CVE-2026-48804
>   rsyslog: Fix CVE-2026-55556
>   rsyslog: Fix CVE-2026-61548
>   openldap: mark CVE-2020-15719 as disputed
>   python3-aiohttp: fix CVE-2026-123817
>   python3-aiohttp: fix CVE-2026-128124
>   python3-aiohttp: fix CVE-2026-128125
>   python3-aiohttp: fix CVE-2026-128126
>   python3-aiohttp: fix CVE-2026-128127
>   python3-aiohttp: fix CVE-2026-128128
>   python3-aiohttp: fix CVE-2026-128129
>   python3-aiohttp: ignore CVE-2026-128131
>   python3-aiohttp: fix CVE-2026-128132
>   python3-aiohttp: mark CVE-2026-128130 patched
>   python3-scapy: fix CVE-2026-128237 and CVE-2026-128238
>
> Awais Belal (2):
>   mongodb: fix build with python 3.12
>   mongodb: update to 4.4.29
>
> Darsh Kelaiya (5):
>   libdbi-perl: fix CVE-2026-78030
>   libdbi-perl: fix CVE-2026-111879
>   libdbi-perl: fix CVE-2026-88815
>   libdbi-perl: fix CVE-2026-88816
>   libdbi-perl: fix CVE-2026-108518
>
> Devansh Patel (3):
>   jq: fix CVE-2026-40164
>   open-vm-tools: Ignore CVE-2026-123894
>   tnftp: mark CVE-2004-1294 as fixed
>
> Gyorgy Sarvari (2):
>   mongodb: upgrade 4.4.29 -> 4.4.30
>   mongodb: ignore CVE-2025-14911
>
> Hetvi Thakar (14):
>   python3-oauthlib: fix CVE-2026-49265
>   python3-oauthlib: fix CVE-2026-49264
>   python3-oauthlib: fix CVE-2026-118669
>   python3-oauthlib: fix CVE-2026-49272
>   nginx: fix CVE-2026-97205
>   nginx: fix CVE-2026-123633
>   nginx: fix CVE-2026-123640
>   nginx: fix CVE-2026-120967
>   nginx: fix CVE-2026-118899
>   nginx: fix CVE-2026-123634
>   nginx: fix CVE-2026-123007
>   nginx: fix CVE-2026-113425
>   nginx: fix CVE-2026-121810
>   nginx: fix CVE-2026-125283
>
> Jason Schonberg (5):
>   nodejs: upgrade 22.23.4 -> 22.23.5
>   php: upgrade 8.5.12 -> 8.5.13
>   apache2: upgrade 2.4.70 -> 2.4.71
>   libmozilla-ca-perl: upgrade 20250602 -> 20260813
>   libmozilla-ca-perl: upgrade 20260813 -> 20261020
>
> Khem Raj (35):
>   tiobench: Allow large file support with musl
>   mongodb: Fix build with current python, SCons, clang and OpenSSL
>   mongodb: Backport fix for SERVER-49099
>   mongodb: Keep build paths out of buildInfo
>   frr: Fix build with bison rejecting paths in output directives
>   wireshark: upgrade 4.6.9 -> 4.6.10
>   power-profiles-daemon: Fix configure without systemd
>   python3-execnet: Fix test_remote_exec_module_is_removed ptest
>   bpftool-native: Fix build on arm64 hosts with linux-libc-dev 7.3
>   wvstreams, wvdial: Build with gcc
>   caps: Build with gcc
>   python3-zstandard: Fix RDEPENDS override syntax
>   khronos-cts: Add leading space to SRC_URI appends
>   ttf-sazanami: Set RPROVIDES on the font packages
>   owfs: Register systemd services on the server packages
>   python3-freezegun: Add missing zoneinfo ptest dependency
>   libcdio-paranoia: Enable linker version script explicitly
>   musl-nscd: Fix parallel build race on generated sources
>   libsmi: Fix a parallel build race between bison and flex
>   cjson: Install CMake package files with relative paths
>   libsdl3-image: upgrade 3.4.4 -> 3.4.8
>   libgtop: upgrade 2.41.3 -> 2.41.4
>   proftpd: upgrade 1.3.9e -> 1.3.9f
>   imapfilter: upgrade 2.8.6 -> 2.8.7
>   opengl-es-cts: upgrade 3.2.14.0 -> 3.2.14.1
>   arno-iptables-firewall: upgrade 2.1.2a -> 2.1.3
>   mosquitto: upgrade 2.1.2 -> 2.1.4
>   libstatgrab: upgrade 0.92.1 -> 0.92.2
>   libmozilla-ca-perl: upgrade 20261020 -> 20261105
>   libuser: Fetch from codeberg.org/libuser/libuser
>   mailcap: Fetch from github.com/InfrastructureServices/mailcap
>   phoronix-test-suite: Fetch from GitHub releases
>   relayd: Fetch over https
>   libubox: Fetch over https
>   libchamplain: Fetch from gitlab.gnome.org
>
> Leon Anavi (4):
>   python3-httplib2: Upgrade 0.32.0 -> 0.32.1
>   usb-modeswitch: Upgrade 2.6.2 -> 2.6.3
>   python3-cloudpickle: Upgrade 3.1.2 -> 3.1.3
>   python3-reedsolo: Upgrade 2.1.0b1 -> 2.1.1b1
>
> Marek Vasut (1):
>   overlayfs-tools: Inhibit tests on configure
>
> Peter Suti (1):
>   conserver: only inherit useradd with systemd
>
> Vaibhav Jindal (1):
>   tiobench: update to latest upstream version
>
> Wang Mingyu (1):
>   7zip: upgrade 26.00 -> 26.01
>
> Wolfgang Meyer (1):
>   fbida: opengl is not required in DISTRO_FEATURES
>
> Yogita Urade (8):
>   python3-twisted: Fix CVE-2026-83813
>   python3-twisted: Fix CVE-2026-115877
>   python3-twisted: Fix CVE-2026-115774
>   python3-twisted: Fix CVE-2026-115776
>   python3-twisted: Fix CVE-2026-115778
>   python3-tornado: Fix CVE-2026-123535
>   python3-tornado: Fix CVE-2026-123534
>   python3-tornado: Fix CVE-2026-126347
>
>  .../recipes-filesystems/owfs/owfs_3.2p4.bb    |    8 +-
>  .../overlayfs/overlayfs-tools_v2025.01.bb     |    4 +
>  .../libchamplain/libchamplain_0.12.21.bb      |    4 +-
>  .../{libgtop_2.41.3.bb =3D> libgtop_2.41.4.bb}  |    2 +-
>  .../recipes-support/libuser/libuser_0.64.bb   |   10 +-
>  .../recipes-multimedia/caps/caps_0.9.26.bb    |    3 +
>  ...{mosquitto_2.1.2.bb =3D> mosquitto_2.1.4.bb} |    5 +-
>  .../recipes-connectivity/relayd/relayd_git.bb |    2 +-
>  .../{proftpd_1.3.9d.bb =3D> proftpd_1.3.9f.bb}  |    2 +-
>  .../CVE-2026-128237_CVE-2026-128238.patch     |  269 ++
>  .../python/python3-scapy_2.6.1.bb             |    1 +
>  ....2a.bb =3D> arno-iptables-firewall_2.1.3.bb} |    2 +-
>  ...ths-in-bison-output-defines-directiv.patch |   54 +
>  .../recipes-protocols/frr/frr_10.6.1.bb       |    1 +
>  .../open-vm-tools/open-vm-tools_13.0.10.bb    |    4 +
>  .../tinyproxy/tinyproxy/CVE-2026-125371.patch |   70 +
>  .../tinyproxy/tinyproxy_1.11.3.bb             |    1 +
>  .../recipes-support/tnftp/tnftp_20260211.bb   |    3 +
>  ...wireshark_4.6.9.bb =3D> wireshark_4.6.10.bb} |    2 +-
>  ...stead-of-pkg_resources-for-version-p.patch |   51 +
>  ...001-free_mon-Include-missing-cstdint.patch |   28 -
>  ...econfig.py-python-3.12-compatibility.patch |   57 +
>  ...call-to-CheckLibWithHeader-as-a-keyw.patch |   56 +
>  .../0003-boost-Fix-build-with-clang-23.patch  |  176 +
>  .../0004-ssl-Fix-build-with-OpenSSL-4.patch   |  117 +
>  ...ove-the-Node-swap-function-in-Biggie.patch |   58 +
>  .../mongodb/mongodb/oe-buildinfo.vars         |   11 +
>  .../recipes-dbs/mongodb/mongodb_git.bb        |   20 +-
>  .../phoronix-test-suite_10.8.4.bb             |    2 +-
>  ...rc32-function-to-fix-build-using-GCC.patch |   30 -
>  .../0001-Specify-printf-formats.patch         |   49 -
>  .../tiobench-0.3.3/avoid-glibc-clashes.patch  |   57 -
>  .../tiobench-0.3.3/tiobench-makefile.patch    |   49 -
>  ...1-Allow-large-file-support-with-musl.patch |   90 +
>  .../tiobench/tiobench_0.3.3.bb                |   28 -
>  .../tiobench/tiobench_0.4.2+git.bb            |   25 +
>  .../conserver/conserver_8.3.0.bb              |    7 +-
>  .../wvdial/wvdial_1.61.bb                     |    3 +
>  .../wvdial/wvstreams_4.6.1.bb                 |    3 +
>  ...ake-Install-to-relative-destinations.patch |  122 +
>  .../recipes-devtools/cjson/cjson_1.7.19.bb    |    1 +
>  .../jq/jq/CVE-2026-40164-follow-up.patch      |   61 +
>  .../jq/jq/CVE-2026-40164.patch                |   91 +
>  meta-oe/recipes-devtools/jq/jq_1.8.1.bb       |    2 +
>  .../recipes-devtools/libubox/libubox_git.bb   |    2 +-
>  ...object-directories-before-generating.patch |   34 +
>  .../recipes-devtools/musl/musl-nscd_git.bb    |    1 +
>  .../{nodejs_22.23.4.bb =3D> nodejs_22.23.5.bb}  |    2 +-
>  .../perl/libdbi-perl/CVE-2026-108518.patch    |   72 +
>  .../perl/libdbi-perl/CVE-2026-111879.patch    |  195 ++
>  .../perl/libdbi-perl/CVE-2026-78030.patch     |  268 ++
>  .../perl/libdbi-perl/CVE-2026-88815_p1.patch  |   85 +
>  .../perl/libdbi-perl/CVE-2026-88815_p2.patch  |   40 +
>  .../perl/libdbi-perl/CVE-2026-88816.patch     |   69 +
>  .../perl/libdbi-perl_1.647.bb                 |    6 +
>  ...re.ac-don-t-include-build-libtool.m4.patch |    9 +-
>  ...har-Makefile.frag-Fix-phar-packaging.patch |    9 +-
>  .../php/php/0003-iconv-fix-detection.patch    |    6 +-
>  ...004-pear-fix-Makefile.frag-for-Yocto.patch |   13 +-
>  ...enerate-phar.php-during-cross-compil.patch |    5 +-
>  .../php/{php_8.5.12.bb =3D> php_8.5.13.bb}      |    2 +-
>  .../7zip/{7zip_26.00.bb =3D> 7zip_26.01.bb}     |    2 +-
>  .../recipes-extended/brotli/brotli_1.2.1.bb   |    2 +
>  ...atgrab_0.92.1.bb =3D> libstatgrab_0.92.2.bb} |    8 +-
>  .../rsyslog/rsyslog/CVE-2026-55556.patch      |   72 +
>  .../rsyslog/rsyslog/CVE-2026-61548.patch      |  101 +
>  .../rsyslog/rsyslog_8.2512.0.bb               |    2 +
>  meta-oe/recipes-graphics/fbida/fbida_2.15.bb  |    9 +-
>  ...-image_3.4.4.bb =3D> libsdl3-image_3.4.8.bb} |    2 +-
>  .../ttf-fonts/ttf-sazanami_20040629.bb        |    3 +-
>  .../vk-gl-cts/khronos-cts.inc                 |    4 +-
>  .../vk-gl-cts/opengl-es-cts-sources.inc       |    2 +-
>  ..._3.2.14.0.bb =3D> opengl-es-cts_3.2.14.1.bb} |    2 +-
>  .../bpftool/bpftool-native_6.16.bb            |    1 +
>  ...s.h-Add-128-bit-integer-types-for-ar.patch |   47 +
>  .../libcdio/libcdio-paranoia_10.2+2.0.2.bb    |    2 +
>  .../cups/cups-filters_2.0.1.bb                |    2 +
>  ...mapfilter_2.8.5.bb =3D> imapfilter_2.8.7.bb} |    3 +-
>  ...the-scanners-after-the-bison-headers.patch |   41 +
>  .../recipes-support/libsmi/libsmi_0.5.0.bb    |    1 +
>  .../recipes-support/mailcap/mailcap_2.1.54.bb |    8 +-
>  .../openldap/openldap_2.6.13.bb               |    4 +
>  .../thin-provisioning-tools-crates.inc        |  446 +--
>  ....3.bb =3D> thin-provisioning-tools_1.3.4.bb} |    2 +-
>  .../upower/power-profiles-daemon_0.30.bb      |    2 +-
>  ...witch_2.6.2.bb =3D> usb-modeswitch_2.6.3.bb} |    2 +-
>  ...-build-decide-if-drm_fb_helper_alloc.patch |   27 +-
>  .../vboxguestdrivers_7.2.8.bb                 |   11 +-
>  ...0602.bb =3D> libmozilla-ca-perl_20261105.bb} |    2 +-
>  .../python-h2/python3-h2/CVE-2026-71554.patch |   37 +
>  .../python-h2/python3-h2_4.3.0.bb             |    1 +
>  .../python3-aiohttp/CVE-2026-123817_p1.patch  |  120 +
>  .../python3-aiohttp/CVE-2026-123817_p2.patch  |  317 ++
>  .../python3-aiohttp/CVE-2026-128124.patch     |  118 +
>  .../python3-aiohttp/CVE-2026-128125.patch     | 3115 +++++++++++++++++
>  .../python3-aiohttp/CVE-2026-128126.patch     |  599 ++++
>  .../python3-aiohttp/CVE-2026-128127.patch     |  291 ++
>  .../python3-aiohttp/CVE-2026-128128.patch     |  206 ++
>  .../python3-aiohttp/CVE-2026-128129.patch     |  677 ++++
>  .../python3-aiohttp/CVE-2026-128132.patch     | 1242 +++++++
>  .../python3-aiohttp/CVE-2026-54273_p2.patch   |    2 +-
>  .../python/python3-aiohttp_3.13.5.bb          |   17 +
>  ..._3.1.2.bb =3D> python3-cloudpickle_3.1.3.bb} |    2 +-
>  ...hed-remote-module-in-test_remote_exe.patch |   38 +
>  .../python/python3-execnet_2.1.2.bb           |    2 +
>  .../python/python3-freezegun_1.5.5.bb         |    1 +
>  ...2_0.32.0.bb =3D> python3-httplib2_0.32.1.bb} |    2 +-
>  .../python3-msgpack/CVE-2026-57585.patch      |  267 ++
>  .../python/python3-msgpack_1.1.2.bb           |    9 +-
>  .../CVE-2026-118669-dependent.patch           |  237 ++
>  .../python3-oauthlib/CVE-2026-118669.patch    |  602 ++++
>  .../python3-oauthlib/CVE-2026-49264_p1.patch  |  200 ++
>  .../python3-oauthlib/CVE-2026-49264_p2.patch  |   50 +
>  .../python3-oauthlib/CVE-2026-49265_p1.patch  |   51 +
>  .../python3-oauthlib/CVE-2026-49265_p2.patch  |  129 +
>  .../python3-oauthlib/CVE-2026-49272_p1.patch  |  817 +++++
>  .../python3-oauthlib/CVE-2026-49272_p2.patch  |  263 ++
>  .../python/python3-oauthlib_3.3.1.bb          |   11 +
>  .../python3-socketio/CVE-2026-48804.patch     |  117 +
>  .../python/python3-socketio_5.16.3.bb         |    2 +
>  .../python3-tornado/CVE-2026-123534_p1.patch  |  268 ++
>  .../python3-tornado/CVE-2026-123534_p2.patch  |  425 +++
>  .../python3-tornado/CVE-2026-123534_p3.patch  |   59 +
>  .../python3-tornado/CVE-2026-123535_p1.patch  |   83 +
>  .../python3-tornado/CVE-2026-123535_p2.patch  |   30 +
>  .../python3-tornado/CVE-2026-123535_p3.patch  |   31 +
>  .../python3-tornado/CVE-2026-126347.patch     |  220 ++
>  .../python/python3-tornado_6.5.7.bb           |    7 +
>  .../python3-twisted/CVE-2026-115774_p1.patch  |   55 +
>  .../python3-twisted/CVE-2026-115774_p2.patch  |   26 +
>  .../python3-twisted/CVE-2026-115776_p1.patch  |  111 +
>  .../python3-twisted/CVE-2026-115776_p2.patch  |   79 +
>  .../python3-twisted/CVE-2026-115778_p1.patch  |  105 +
>  .../python3-twisted/CVE-2026-115778_p2.patch  |  286 ++
>  .../python3-twisted/CVE-2026-115778_p3.patch  |  108 +
>  .../python3-twisted/CVE-2026-115778_p4.patch  |   36 +
>  .../python3-twisted/CVE-2026-115877_p1.patch  |   71 +
>  .../python3-twisted/CVE-2026-115877_p2.patch  |   30 +
>  .../python3-twisted/CVE-2026-115877_p3.patch  |   78 +
>  .../CVE-2026-83813-regression.patch           |   62 +
>  .../python3-twisted/CVE-2026-83813_p1.patch   |   62 +
>  .../python3-twisted/CVE-2026-83813_p2.patch   |   36 +
>  .../python3-twisted/CVE-2026-83813_p3.patch   |   35 +
>  .../python3-twisted/CVE-2026-83813_p4.patch   |   28 +
>  .../python/python3-twisted_25.5.0.bb          |   16 +
>  ...2.1.0b1.bb =3D> python3-reedsolo_2.1.1b1.bb} |    2 +-
>  .../python3-zstandard_0.25.0.bb               |    2 +-
>  .../{apache2_2.4.69.bb =3D> apache2_2.4.71.bb}  |    3 +-
>  .../files/CVE-2026-113425-dependent.patch     |   88 +
>  .../nginx/files/CVE-2026-113425_p1.patch      |   40 +
>  .../nginx/files/CVE-2026-113425_p2.patch      |   83 +
>  .../nginx/files/CVE-2026-113425_p3.patch      |   67 +
>  .../nginx/files/CVE-2026-113425_p4.patch      |  112 +
>  .../nginx/files/CVE-2026-118899_p1.patch      |   43 +
>  .../nginx/files/CVE-2026-118899_p2.patch      |   37 +
>  .../nginx/files/CVE-2026-120967.patch         |   42 +
>  .../nginx/files/CVE-2026-121810.patch         |   64 +
>  .../nginx/files/CVE-2026-123007.patch         |   90 +
>  .../nginx/files/CVE-2026-123633.patch         |   49 +
>  .../files/CVE-2026-123634-dependent.patch     |   71 +
>  .../nginx/files/CVE-2026-123634.patch         |  135 +
>  .../nginx/files/CVE-2026-123640_p1.patch      |  121 +
>  .../nginx/files/CVE-2026-123640_p2.patch      |   61 +
>  .../nginx/files/CVE-2026-125283.patch         |   35 +
>  .../nginx/files/CVE-2026-97205.patch          |  153 +
>  .../recipes-httpd/nginx/nginx_1.28.3.bb       |   17 +
>  .../recipes-httpd/nginx/nginx_1.29.7.bb       |   17 +
>  167 files changed, 15932 insertions(+), 558 deletions(-)
>  rename meta-gnome/recipes-gnome/libgtop/{libgtop_2.41.3.bb =3D>
> libgtop_2.41.4.bb} (85%)
>  rename meta-networking/recipes-connectivity/mosquitto/{mosquitto_2.1.2.b=
b
> =3D> mosquitto_2.1.4.bb} (94%)
>  rename meta-networking/recipes-daemons/proftpd/{proftpd_1.3.9d.bb =3D>
> proftpd_1.3.9f.bb} (99%)
>  create mode 100644
> meta-networking/recipes-devtools/python/python3-scapy/CVE-2026-128237_CVE=
-2026-128238.patch
>  rename meta-networking/recipes-filter/arno-iptables-firewall/{
> arno-iptables-firewall_2.1.2a.bb =3D> arno-iptables-firewall_2.1.3.bb} (9=
7%)
>  create mode 100644
> meta-networking/recipes-protocols/frr/frr/0001-lib-Don-t-use-paths-in-bis=
on-output-defines-directiv.patch
>  create mode 100644
> meta-networking/recipes-support/tinyproxy/tinyproxy/CVE-2026-125371.patch
>  rename meta-networking/recipes-support/wireshark/{wireshark_4.6.9.bb =3D=
>
> wireshark_4.6.10.bb} (97%)
>  create mode 100644
> meta-oe/dynamic-layers/meta-python/recipes-dbs/mongodb/mongodb/0001-Use-p=
ackaging-instead-of-pkg_resources-for-version-p.patch
>  delete mode 100644
> meta-oe/dynamic-layers/meta-python/recipes-dbs/mongodb/mongodb/0001-free_=
mon-Include-missing-cstdint.patch
>  create mode 100644
> meta-oe/dynamic-layers/meta-python/recipes-dbs/mongodb/mongodb/0001-modul=
econfig.py-python-3.12-compatibility.patch
>  create mode 100644
> meta-oe/dynamic-layers/meta-python/recipes-dbs/mongodb/mongodb/0002-SCons=
truct-Pass-call-to-CheckLibWithHeader-as-a-keyw.patch
>  create mode 100644
> meta-oe/dynamic-layers/meta-python/recipes-dbs/mongodb/mongodb/0003-boost=
-Fix-build-with-clang-23.patch
>  create mode 100644
> meta-oe/dynamic-layers/meta-python/recipes-dbs/mongodb/mongodb/0004-ssl-F=
ix-build-with-OpenSSL-4.patch
>  create mode 100644
> meta-oe/dynamic-layers/meta-python/recipes-dbs/mongodb/mongodb/0005-SERVE=
R-49099-Remove-the-Node-swap-function-in-Biggie.patch
>  create mode 100644
> meta-oe/dynamic-layers/meta-python/recipes-dbs/mongodb/mongodb/oe-buildin=
fo.vars
>  delete mode 100644
> meta-oe/recipes-benchmark/tiobench/tiobench-0.3.3/0001-Drop-inline-of-crc=
32-function-to-fix-build-using-GCC.patch
>  delete mode 100644
> meta-oe/recipes-benchmark/tiobench/tiobench-0.3.3/0001-Specify-printf-for=
mats.patch
>  delete mode 100644
> meta-oe/recipes-benchmark/tiobench/tiobench-0.3.3/avoid-glibc-clashes.pat=
ch
>  delete mode 100644
> meta-oe/recipes-benchmark/tiobench/tiobench-0.3.3/tiobench-makefile.patch
>  create mode 100644
> meta-oe/recipes-benchmark/tiobench/tiobench/0001-Allow-large-file-support=
-with-musl.patch
>  delete mode 100644 meta-oe/recipes-benchmark/tiobench/tiobench_0.3.3.bb
>  create mode 100644 meta-oe/recipes-benchmark/tiobench/tiobench_0.4.2+
> git.bb
>  create mode 100644
> meta-oe/recipes-devtools/cjson/cjson/0001-CMake-Install-to-relative-desti=
nations.patch
>  create mode 100644
> meta-oe/recipes-devtools/jq/jq/CVE-2026-40164-follow-up.patch
>  create mode 100644 meta-oe/recipes-devtools/jq/jq/CVE-2026-40164.patch
>  create mode 100644
> meta-oe/recipes-devtools/musl/musl-nscd/0001-Makefile-Create-object-direc=
tories-before-generating.patch
>  rename meta-oe/recipes-devtools/nodejs/{nodejs_22.23.4.bb =3D>
> nodejs_22.23.5.bb} (99%)
>  create mode 100644
> meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026-108518.patch
>  create mode 100644
> meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026-111879.patch
>  create mode 100644
> meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026-78030.patch
>  create mode 100644
> meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026-88815_p1.patch
>  create mode 100644
> meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026-88815_p2.patch
>  create mode 100644
> meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026-88816.patch
>  rename meta-oe/recipes-devtools/php/{php_8.5.12.bb =3D> php_8.5.13.bb}
> (99%)
>  rename meta-oe/recipes-extended/7zip/{7zip_26.00.bb =3D> 7zip_26.01.bb}
> (98%)
>  rename meta-oe/recipes-extended/libstatgrab/{libstatgrab_0.92.1.bb =3D>
> libstatgrab_0.92.2.bb} (77%)
>  create mode 100644
> meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-55556.patch
>  create mode 100644
> meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-61548.patch
>  rename meta-oe/recipes-graphics/libsdl3/{libsdl3-image_3.4.4.bb =3D>
> libsdl3-image_3.4.8.bb} (90%)
>  rename meta-oe/recipes-graphics/vk-gl-cts/{opengl-es-cts_3.2.14.0.bb =3D=
>
> opengl-es-cts_3.2.14.1.bb} (94%)
>  create mode 100644
> meta-oe/recipes-kernel/bpftool/bpftool/0002-tools-linux-types.h-Add-128-b=
it-integer-types-for-ar.patch
>  rename meta-oe/recipes-support/imapfilter/{imapfilter_2.8.5.bb =3D>
> imapfilter_2.8.7.bb} (90%)
>  create mode 100644
> meta-oe/recipes-support/libsmi/libsmi/0001-lib-Makefile.am-order-the-scan=
ners-after-the-bison-headers.patch
>  rename meta-oe/recipes-support/thin-provisioning-tools/{
> thin-provisioning-tools_1.3.3.bb =3D> thin-provisioning-tools_1.3.4.bb}
> (97%)
>  rename meta-oe/recipes-support/usb-modeswitch/{usb-modeswitch_2.6.2.bb
> =3D> usb-modeswitch_2.6.3.bb} (91%)
>  rename meta-perl/recipes-perl/libmozilla/{libmozilla-ca-perl_20250602.bb
> =3D> libmozilla-ca-perl_20261105.bb} (88%)
>  create mode 100644
> meta-python/recipes-connectivity/python-h2/python3-h2/CVE-2026-71554.patc=
h
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-123817_p1.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-123817_p2.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128124.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128125.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128126.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128127.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128128.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128129.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128132.patch
>  rename meta-python/recipes-devtools/python/{python3-cloudpickle_3.1.2.bb
> =3D> python3-cloudpickle_3.1.3.bb} (86%)
>  create mode 100644
> meta-python/recipes-devtools/python/python3-execnet/0001-testing-Drop-cac=
hed-remote-module-in-test_remote_exe.patch
>  rename meta-python/recipes-devtools/python/{python3-httplib2_0.32.0.bb
> =3D> python3-httplib2_0.32.1.bb} (84%)
>  create mode 100644
> meta-python/recipes-devtools/python/python3-msgpack/CVE-2026-57585.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-oauthlib/CVE-2026-118669-depe=
ndent.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-oauthlib/CVE-2026-118669.patc=
h
>  create mode 100644
> meta-python/recipes-devtools/python/python3-oauthlib/CVE-2026-49264_p1.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-oauthlib/CVE-2026-49264_p2.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-oauthlib/CVE-2026-49265_p1.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-oauthlib/CVE-2026-49265_p2.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-oauthlib/CVE-2026-49272_p1.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-oauthlib/CVE-2026-49272_p2.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-socketio/CVE-2026-48804.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-tornado/CVE-2026-123534_p1.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-tornado/CVE-2026-123534_p2.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-tornado/CVE-2026-123534_p3.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-tornado/CVE-2026-123535_p1.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-tornado/CVE-2026-123535_p2.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-tornado/CVE-2026-123535_p3.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-tornado/CVE-2026-126347.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-twisted/CVE-2026-115774_p1.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-twisted/CVE-2026-115774_p2.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-twisted/CVE-2026-115776_p1.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-twisted/CVE-2026-115776_p2.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-twisted/CVE-2026-115778_p1.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-twisted/CVE-2026-115778_p2.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-twisted/CVE-2026-115778_p3.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-twisted/CVE-2026-115778_p4.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-twisted/CVE-2026-115877_p1.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-twisted/CVE-2026-115877_p2.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-twisted/CVE-2026-115877_p3.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-twisted/CVE-2026-83813-regres=
sion.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-twisted/CVE-2026-83813_p1.pat=
ch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-twisted/CVE-2026-83813_p2.pat=
ch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-twisted/CVE-2026-83813_p3.pat=
ch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-twisted/CVE-2026-83813_p4.pat=
ch
>  rename meta-python/recipes-devtools/python3-reedsolo/{
> python3-reedsolo_2.1.0b1.bb =3D> python3-reedsolo_2.1.1b1.bb} (77%)
>  rename meta-webserver/recipes-httpd/apache2/{apache2_2.4.69.bb =3D>
> apache2_2.4.71.bb} (99%)
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/files/CVE-2026-113425-dependent.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/files/CVE-2026-113425_p1.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/files/CVE-2026-113425_p2.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/files/CVE-2026-113425_p3.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/files/CVE-2026-113425_p4.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/files/CVE-2026-118899_p1.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/files/CVE-2026-118899_p2.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/files/CVE-2026-120967.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/files/CVE-2026-121810.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/files/CVE-2026-123007.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/files/CVE-2026-123633.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/files/CVE-2026-123634-dependent.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/files/CVE-2026-123634.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/files/CVE-2026-123640_p1.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/files/CVE-2026-123640_p2.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/files/CVE-2026-125283.patch
>  create mode 100644
> meta-webserver/recipes-httpd/nginx/files/CVE-2026-97205.patch
>
> --
> 2.55.0
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#133799):
> https://lists.openembedded.org/g/openembedded-devel/message/133799
> Mute This Topic: https://lists.openembedded.org/mt/122549483/1997914
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [
> raj.khem@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--0000000000007ec92406619e2605
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">LGTM. Installed, Thanks Anuj</div><br><div class=3D"gmail_=
quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, =
Dec 1, 2026 at 7:05=E2=80=AFPM Anuj Mittal via openembedded-devel &lt;anuj.=
mittal=3D<a href=3D"mailto:oss.qualcomm.com@lists.openembedded.org">oss.qua=
lcomm.com@lists.openembedded.org</a>&gt; wrote:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rg=
b(204,204,204);padding-left:1ex">Please merge these changes in wrynose. Tes=
ted locally and on autobuilder.<br>
<br>
<a href=3D"https://autobuilder.yoctoproject.org/valkyrie/#/builders/81/buil=
ds/2029" rel=3D"noreferrer" target=3D"_blank">https://autobuilder.yoctoproj=
ect.org/valkyrie/#/builders/81/builds/2029</a><br>
<br>
The following changes since commit c0fcd7cca3760ef24e087ac4a31b8f357cb204da=
:<br>
<br>
=C2=A0 pgpool2: 4.6.4 -&gt; 4.6.6 (2026-11-09 11:17:15 +0530)<br>
<br>
are available in the Git repository at:<br>
<br>
=C2=A0 <a href=3D"https://git.openembedded.org/meta-openembedded-contrib" r=
el=3D"noreferrer" target=3D"_blank">https://git.openembedded.org/meta-opene=
mbedded-contrib</a> anujm/wrynose<br>
=C2=A0 <a href=3D"https://git.openembedded.org/meta-openembedded-contrib/lo=
g/?h=3Danujm/wrynose" rel=3D"noreferrer" target=3D"_blank">https://git.open=
embedded.org/meta-openembedded-contrib/log/?h=3Danujm/wrynose</a><br>
<br>
for you to fetch changes up to e720cf76b3437f106682805e21e9dfcd0558d6ea:<br=
>
<br>
=C2=A0 vboxguestdrivers: fix vboxvideo build on kernels with restore force =
parameter (2026-12-01 10:37:42 +0530)<br>
<br>
----------------------------------------------------------------<br>
<br>
Ankur Tyagi (6):<br>
=C2=A0 proftpd: upgrade 1.3.9d -&gt; 1.3.9e<br>
=C2=A0 brotli: set CVE_PRODUCT to &quot;google:brotli&quot;<br>
=C2=A0 tinyproxy: patch CVE-2026-125371<br>
=C2=A0 imapfilter: upgrade 2.8.5 -&gt; 2.8.6<br>
=C2=A0 thin-provisioning-tools: upgrade 1.3.3 -&gt; 1.3.4<br>
=C2=A0 apache2: upgrade 2.4.69 -&gt; 2.4.70<br>
<br>
Anuj Mittal (1):<br>
=C2=A0 vboxguestdrivers: fix vboxvideo build on kernels with restore force<=
br>
=C2=A0 =C2=A0 parameter<br>
<br>
Ashishkumar Parmar (18):<br>
=C2=A0 python3-msgpack: fix CVE-2026-57585<br>
=C2=A0 python3-h2: fix CVE-2026-71554<br>
=C2=A0 cups-filters: Ignore CVE-2024-47850<br>
=C2=A0 python3-socketio: Fix CVE-2026-48804<br>
=C2=A0 rsyslog: Fix CVE-2026-55556<br>
=C2=A0 rsyslog: Fix CVE-2026-61548<br>
=C2=A0 openldap: mark CVE-2020-15719 as disputed<br>
=C2=A0 python3-aiohttp: fix CVE-2026-123817<br>
=C2=A0 python3-aiohttp: fix CVE-2026-128124<br>
=C2=A0 python3-aiohttp: fix CVE-2026-128125<br>
=C2=A0 python3-aiohttp: fix CVE-2026-128126<br>
=C2=A0 python3-aiohttp: fix CVE-2026-128127<br>
=C2=A0 python3-aiohttp: fix CVE-2026-128128<br>
=C2=A0 python3-aiohttp: fix CVE-2026-128129<br>
=C2=A0 python3-aiohttp: ignore CVE-2026-128131<br>
=C2=A0 python3-aiohttp: fix CVE-2026-128132<br>
=C2=A0 python3-aiohttp: mark CVE-2026-128130 patched<br>
=C2=A0 python3-scapy: fix CVE-2026-128237 and CVE-2026-128238<br>
<br>
Awais Belal (2):<br>
=C2=A0 mongodb: fix build with python 3.12<br>
=C2=A0 mongodb: update to 4.4.29<br>
<br>
Darsh Kelaiya (5):<br>
=C2=A0 libdbi-perl: fix CVE-2026-78030<br>
=C2=A0 libdbi-perl: fix CVE-2026-111879<br>
=C2=A0 libdbi-perl: fix CVE-2026-88815<br>
=C2=A0 libdbi-perl: fix CVE-2026-88816<br>
=C2=A0 libdbi-perl: fix CVE-2026-108518<br>
<br>
Devansh Patel (3):<br>
=C2=A0 jq: fix CVE-2026-40164<br>
=C2=A0 open-vm-tools: Ignore CVE-2026-123894<br>
=C2=A0 tnftp: mark CVE-2004-1294 as fixed<br>
<br>
Gyorgy Sarvari (2):<br>
=C2=A0 mongodb: upgrade 4.4.29 -&gt; 4.4.30<br>
=C2=A0 mongodb: ignore CVE-2025-14911<br>
<br>
Hetvi Thakar (14):<br>
=C2=A0 python3-oauthlib: fix CVE-2026-49265<br>
=C2=A0 python3-oauthlib: fix CVE-2026-49264<br>
=C2=A0 python3-oauthlib: fix CVE-2026-118669<br>
=C2=A0 python3-oauthlib: fix CVE-2026-49272<br>
=C2=A0 nginx: fix CVE-2026-97205<br>
=C2=A0 nginx: fix CVE-2026-123633<br>
=C2=A0 nginx: fix CVE-2026-123640<br>
=C2=A0 nginx: fix CVE-2026-120967<br>
=C2=A0 nginx: fix CVE-2026-118899<br>
=C2=A0 nginx: fix CVE-2026-123634<br>
=C2=A0 nginx: fix CVE-2026-123007<br>
=C2=A0 nginx: fix CVE-2026-113425<br>
=C2=A0 nginx: fix CVE-2026-121810<br>
=C2=A0 nginx: fix CVE-2026-125283<br>
<br>
Jason Schonberg (5):<br>
=C2=A0 nodejs: upgrade 22.23.4 -&gt; 22.23.5<br>
=C2=A0 php: upgrade 8.5.12 -&gt; 8.5.13<br>
=C2=A0 apache2: upgrade 2.4.70 -&gt; 2.4.71<br>
=C2=A0 libmozilla-ca-perl: upgrade 20250602 -&gt; 20260813<br>
=C2=A0 libmozilla-ca-perl: upgrade 20260813 -&gt; 20261020<br>
<br>
Khem Raj (35):<br>
=C2=A0 tiobench: Allow large file support with musl<br>
=C2=A0 mongodb: Fix build with current python, SCons, clang and OpenSSL<br>
=C2=A0 mongodb: Backport fix for SERVER-49099<br>
=C2=A0 mongodb: Keep build paths out of buildInfo<br>
=C2=A0 frr: Fix build with bison rejecting paths in output directives<br>
=C2=A0 wireshark: upgrade 4.6.9 -&gt; 4.6.10<br>
=C2=A0 power-profiles-daemon: Fix configure without systemd<br>
=C2=A0 python3-execnet: Fix test_remote_exec_module_is_removed ptest<br>
=C2=A0 bpftool-native: Fix build on arm64 hosts with linux-libc-dev 7.3<br>
=C2=A0 wvstreams, wvdial: Build with gcc<br>
=C2=A0 caps: Build with gcc<br>
=C2=A0 python3-zstandard: Fix RDEPENDS override syntax<br>
=C2=A0 khronos-cts: Add leading space to SRC_URI appends<br>
=C2=A0 ttf-sazanami: Set RPROVIDES on the font packages<br>
=C2=A0 owfs: Register systemd services on the server packages<br>
=C2=A0 python3-freezegun: Add missing zoneinfo ptest dependency<br>
=C2=A0 libcdio-paranoia: Enable linker version script explicitly<br>
=C2=A0 musl-nscd: Fix parallel build race on generated sources<br>
=C2=A0 libsmi: Fix a parallel build race between bison and flex<br>
=C2=A0 cjson: Install CMake package files with relative paths<br>
=C2=A0 libsdl3-image: upgrade 3.4.4 -&gt; 3.4.8<br>
=C2=A0 libgtop: upgrade 2.41.3 -&gt; 2.41.4<br>
=C2=A0 proftpd: upgrade 1.3.9e -&gt; 1.3.9f<br>
=C2=A0 imapfilter: upgrade 2.8.6 -&gt; 2.8.7<br>
=C2=A0 opengl-es-cts: upgrade 3.2.14.0 -&gt; 3.2.14.1<br>
=C2=A0 arno-iptables-firewall: upgrade 2.1.2a -&gt; 2.1.3<br>
=C2=A0 mosquitto: upgrade 2.1.2 -&gt; 2.1.4<br>
=C2=A0 libstatgrab: upgrade 0.92.1 -&gt; 0.92.2<br>
=C2=A0 libmozilla-ca-perl: upgrade 20261020 -&gt; 20261105<br>
=C2=A0 libuser: Fetch from <a href=3D"http://codeberg.org/libuser/libuser" =
rel=3D"noreferrer" target=3D"_blank">codeberg.org/libuser/libuser</a><br>
=C2=A0 mailcap: Fetch from <a href=3D"http://github.com/InfrastructureServi=
ces/mailcap" rel=3D"noreferrer" target=3D"_blank">github.com/Infrastructure=
Services/mailcap</a><br>
=C2=A0 phoronix-test-suite: Fetch from GitHub releases<br>
=C2=A0 relayd: Fetch over https<br>
=C2=A0 libubox: Fetch over https<br>
=C2=A0 libchamplain: Fetch from <a href=3D"http://gitlab.gnome.org" rel=3D"=
noreferrer" target=3D"_blank">gitlab.gnome.org</a><br>
<br>
Leon Anavi (4):<br>
=C2=A0 python3-httplib2: Upgrade 0.32.0 -&gt; 0.32.1<br>
=C2=A0 usb-modeswitch: Upgrade 2.6.2 -&gt; 2.6.3<br>
=C2=A0 python3-cloudpickle: Upgrade 3.1.2 -&gt; 3.1.3<br>
=C2=A0 python3-reedsolo: Upgrade 2.1.0b1 -&gt; 2.1.1b1<br>
<br>
Marek Vasut (1):<br>
=C2=A0 overlayfs-tools: Inhibit tests on configure<br>
<br>
Peter Suti (1):<br>
=C2=A0 conserver: only inherit useradd with systemd<br>
<br>
Vaibhav Jindal (1):<br>
=C2=A0 tiobench: update to latest upstream version<br>
<br>
Wang Mingyu (1):<br>
=C2=A0 7zip: upgrade 26.00 -&gt; 26.01<br>
<br>
Wolfgang Meyer (1):<br>
=C2=A0 fbida: opengl is not required in DISTRO_FEATURES<br>
<br>
Yogita Urade (8):<br>
=C2=A0 python3-twisted: Fix CVE-2026-83813<br>
=C2=A0 python3-twisted: Fix CVE-2026-115877<br>
=C2=A0 python3-twisted: Fix CVE-2026-115774<br>
=C2=A0 python3-twisted: Fix CVE-2026-115776<br>
=C2=A0 python3-twisted: Fix CVE-2026-115778<br>
=C2=A0 python3-tornado: Fix CVE-2026-123535<br>
=C2=A0 python3-tornado: Fix CVE-2026-123534<br>
=C2=A0 python3-tornado: Fix CVE-2026-126347<br>
<br>
=C2=A0.../recipes-filesystems/owfs/<a href=3D"http://owfs_3.2p4.bb" rel=3D"=
noreferrer" target=3D"_blank">owfs_3.2p4.bb</a>=C2=A0 =C2=A0 |=C2=A0 =C2=A0=
 8 +-<br>
=C2=A0.../overlayfs/<a href=3D"http://overlayfs-tools_v2025.01.bb" rel=3D"n=
oreferrer" target=3D"_blank">overlayfs-tools_v2025.01.bb</a>=C2=A0 =C2=A0 =
=C2=A0|=C2=A0 =C2=A0 4 +<br>
=C2=A0.../libchamplain/<a href=3D"http://libchamplain_0.12.21.bb" rel=3D"no=
referrer" target=3D"_blank">libchamplain_0.12.21.bb</a>=C2=A0 =C2=A0 =C2=A0=
 |=C2=A0 =C2=A0 4 +-<br>
=C2=A0.../{<a href=3D"http://libgtop_2.41.3.bb" rel=3D"noreferrer" target=
=3D"_blank">libgtop_2.41.3.bb</a> =3D&gt; <a href=3D"http://libgtop_2.41.4.=
bb" rel=3D"noreferrer" target=3D"_blank">libgtop_2.41.4.bb</a>}=C2=A0 |=C2=
=A0 =C2=A0 2 +-<br>
=C2=A0.../recipes-support/libuser/<a href=3D"http://libuser_0.64.bb" rel=3D=
"noreferrer" target=3D"_blank">libuser_0.64.bb</a>=C2=A0 =C2=A0|=C2=A0 =C2=
=A010 +-<br>
=C2=A0.../recipes-multimedia/caps/<a href=3D"http://caps_0.9.26.bb" rel=3D"=
noreferrer" target=3D"_blank">caps_0.9.26.bb</a>=C2=A0 =C2=A0 |=C2=A0 =C2=
=A0 3 +<br>
=C2=A0...{<a href=3D"http://mosquitto_2.1.2.bb" rel=3D"noreferrer" target=
=3D"_blank">mosquitto_2.1.2.bb</a> =3D&gt; <a href=3D"http://mosquitto_2.1.=
4.bb" rel=3D"noreferrer" target=3D"_blank">mosquitto_2.1.4.bb</a>} |=C2=A0 =
=C2=A0 5 +-<br>
=C2=A0.../recipes-connectivity/relayd/<a href=3D"http://relayd_git.bb" rel=
=3D"noreferrer" target=3D"_blank">relayd_git.bb</a> |=C2=A0 =C2=A0 2 +-<br>
=C2=A0.../{<a href=3D"http://proftpd_1.3.9d.bb" rel=3D"noreferrer" target=
=3D"_blank">proftpd_1.3.9d.bb</a> =3D&gt; <a href=3D"http://proftpd_1.3.9f.=
bb" rel=3D"noreferrer" target=3D"_blank">proftpd_1.3.9f.bb</a>}=C2=A0 |=C2=
=A0 =C2=A0 2 +-<br>
=C2=A0.../CVE-2026-128237_CVE-2026-128238.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
269 ++<br>
=C2=A0.../python/<a href=3D"http://python3-scapy_2.6.1.bb" rel=3D"noreferre=
r" target=3D"_blank">python3-scapy_2.6.1.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 1 +<br>
=C2=A0....<a href=3D"http://2a.bb" rel=3D"noreferrer" target=3D"_blank">2a.=
bb</a> =3D&gt; <a href=3D"http://arno-iptables-firewall_2.1.3.bb" rel=3D"no=
referrer" target=3D"_blank">arno-iptables-firewall_2.1.3.bb</a>} |=C2=A0 =
=C2=A0 2 +-<br>
=C2=A0...ths-in-bison-output-defines-directiv.patch |=C2=A0 =C2=A054 +<br>
=C2=A0.../recipes-protocols/frr/<a href=3D"http://frr_10.6.1.bb" rel=3D"nor=
eferrer" target=3D"_blank">frr_10.6.1.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=
=A0 =C2=A0 1 +<br>
=C2=A0.../open-vm-tools/<a href=3D"http://open-vm-tools_13.0.10.bb" rel=3D"=
noreferrer" target=3D"_blank">open-vm-tools_13.0.10.bb</a>=C2=A0 =C2=A0 |=
=C2=A0 =C2=A0 4 +<br>
=C2=A0.../tinyproxy/tinyproxy/CVE-2026-125371.patch |=C2=A0 =C2=A070 +<br>
=C2=A0.../tinyproxy/<a href=3D"http://tinyproxy_1.11.3.bb" rel=3D"noreferre=
r" target=3D"_blank">tinyproxy_1.11.3.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 1 +<br>
=C2=A0.../recipes-support/tnftp/<a href=3D"http://tnftp_20260211.bb" rel=3D=
"noreferrer" target=3D"_blank">tnftp_20260211.bb</a>=C2=A0 =C2=A0|=C2=A0 =
=C2=A0 3 +<br>
=C2=A0...<a href=3D"http://wireshark_4.6.9.bb" rel=3D"noreferrer" target=3D=
"_blank">wireshark_4.6.9.bb</a> =3D&gt; <a href=3D"http://wireshark_4.6.10.=
bb" rel=3D"noreferrer" target=3D"_blank">wireshark_4.6.10.bb</a>} |=C2=A0 =
=C2=A0 2 +-<br>
=C2=A0...stead-of-pkg_resources-for-version-p.patch |=C2=A0 =C2=A051 +<br>
=C2=A0...001-free_mon-Include-missing-cstdint.patch |=C2=A0 =C2=A028 -<br>
=C2=A0...econfig.py-python-3.12-compatibility.patch |=C2=A0 =C2=A057 +<br>
=C2=A0...call-to-CheckLibWithHeader-as-a-keyw.patch |=C2=A0 =C2=A056 +<br>
=C2=A0.../0003-boost-Fix-build-with-clang-23.patch=C2=A0 |=C2=A0 176 +<br>
=C2=A0.../0004-ssl-Fix-build-with-OpenSSL-4.patch=C2=A0 =C2=A0|=C2=A0 117 +=
<br>
=C2=A0...ove-the-Node-swap-function-in-Biggie.patch |=C2=A0 =C2=A058 +<br>
=C2=A0.../mongodb/mongodb/oe-buildinfo.vars=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0|=C2=A0 =C2=A011 +<br>
=C2=A0.../recipes-dbs/mongodb/<a href=3D"http://mongodb_git.bb" rel=3D"nore=
ferrer" target=3D"_blank">mongodb_git.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=
=C2=A0 =C2=A020 +-<br>
=C2=A0.../<a href=3D"http://phoronix-test-suite_10.8.4.bb" rel=3D"noreferre=
r" target=3D"_blank">phoronix-test-suite_10.8.4.bb</a>=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 2 +-<br>
=C2=A0...rc32-function-to-fix-build-using-GCC.patch |=C2=A0 =C2=A030 -<br>
=C2=A0.../0001-Specify-printf-formats.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0|=C2=A0 =C2=A049 -<br>
=C2=A0.../tiobench-0.3.3/avoid-glibc-clashes.patch=C2=A0 |=C2=A0 =C2=A057 -=
<br>
=C2=A0.../tiobench-0.3.3/tiobench-makefile.patch=C2=A0 =C2=A0 |=C2=A0 =C2=
=A049 -<br>
=C2=A0...1-Allow-large-file-support-with-musl.patch |=C2=A0 =C2=A090 +<br>
=C2=A0.../tiobench/<a href=3D"http://tiobench_0.3.3.bb" rel=3D"noreferrer" =
target=3D"_blank">tiobench_0.3.3.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A028 -<br>
=C2=A0.../tiobench/tiobench_0.4.2+<a href=3D"http://git.bb" rel=3D"noreferr=
er" target=3D"_blank">git.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=
=C2=A0 =C2=A025 +<br>
=C2=A0.../conserver/<a href=3D"http://conserver_8.3.0.bb" rel=3D"noreferrer=
" target=3D"_blank">conserver_8.3.0.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A0 7 +-<br>
=C2=A0.../wvdial/<a href=3D"http://wvdial_1.61.bb" rel=3D"noreferrer" targe=
t=3D"_blank">wvdial_1.61.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 3 +<br>
=C2=A0.../wvdial/<a href=3D"http://wvstreams_4.6.1.bb" rel=3D"noreferrer" t=
arget=3D"_blank">wvstreams_4.6.1.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 3 +<br>
=C2=A0...ake-Install-to-relative-destinations.patch |=C2=A0 122 +<br>
=C2=A0.../recipes-devtools/cjson/<a href=3D"http://cjson_1.7.19.bb" rel=3D"=
noreferrer" target=3D"_blank">cjson_1.7.19.bb</a>=C2=A0 =C2=A0 |=C2=A0 =C2=
=A0 1 +<br>
=C2=A0.../jq/jq/CVE-2026-40164-follow-up.patch=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
=C2=A061 +<br>
=C2=A0.../jq/jq/CVE-2026-40164.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A091 +<br>
=C2=A0meta-oe/recipes-devtools/jq/<a href=3D"http://jq_1.8.1.bb" rel=3D"nor=
eferrer" target=3D"_blank">jq_1.8.1.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=
=A0 =C2=A0 2 +<br>
=C2=A0.../recipes-devtools/libubox/<a href=3D"http://libubox_git.bb" rel=3D=
"noreferrer" target=3D"_blank">libubox_git.bb</a>=C2=A0 =C2=A0|=C2=A0 =C2=
=A0 2 +-<br>
=C2=A0...object-directories-before-generating.patch |=C2=A0 =C2=A034 +<br>
=C2=A0.../recipes-devtools/musl/<a href=3D"http://musl-nscd_git.bb" rel=3D"=
noreferrer" target=3D"_blank">musl-nscd_git.bb</a>=C2=A0 =C2=A0 |=C2=A0 =C2=
=A0 1 +<br>
=C2=A0.../{<a href=3D"http://nodejs_22.23.4.bb" rel=3D"noreferrer" target=
=3D"_blank">nodejs_22.23.4.bb</a> =3D&gt; <a href=3D"http://nodejs_22.23.5.=
bb" rel=3D"noreferrer" target=3D"_blank">nodejs_22.23.5.bb</a>}=C2=A0 |=C2=
=A0 =C2=A0 2 +-<br>
=C2=A0.../perl/libdbi-perl/CVE-2026-108518.patch=C2=A0 =C2=A0 |=C2=A0 =C2=
=A072 +<br>
=C2=A0.../perl/libdbi-perl/CVE-2026-111879.patch=C2=A0 =C2=A0 |=C2=A0 195 +=
+<br>
=C2=A0.../perl/libdbi-perl/CVE-2026-78030.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
268 ++<br>
=C2=A0.../perl/libdbi-perl/CVE-2026-88815_p1.patch=C2=A0 |=C2=A0 =C2=A085 +=
<br>
=C2=A0.../perl/libdbi-perl/CVE-2026-88815_p2.patch=C2=A0 |=C2=A0 =C2=A040 +=
<br>
=C2=A0.../perl/libdbi-perl/CVE-2026-88816.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
=C2=A069 +<br>
=C2=A0.../perl/<a href=3D"http://libdbi-perl_1.647.bb" rel=3D"noreferrer" t=
arget=3D"_blank">libdbi-perl_1.647.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 6 +<br>
=C2=A0...re.ac-don-t-include-build-libtool.m4.patch |=C2=A0 =C2=A0 9 +-<br>
=C2=A0...har-Makefile.frag-Fix-phar-packaging.patch |=C2=A0 =C2=A0 9 +-<br>
=C2=A0.../php/php/0003-iconv-fix-detection.patch=C2=A0 =C2=A0 |=C2=A0 =C2=
=A0 6 +-<br>
=C2=A0...004-pear-fix-Makefile.frag-for-Yocto.patch |=C2=A0 =C2=A013 +-<br>
=C2=A0...enerate-phar.php-during-cross-compil.patch |=C2=A0 =C2=A0 5 +-<br>
=C2=A0.../php/{<a href=3D"http://php_8.5.12.bb" rel=3D"noreferrer" target=
=3D"_blank">php_8.5.12.bb</a> =3D&gt; <a href=3D"http://php_8.5.13.bb" rel=
=3D"noreferrer" target=3D"_blank">php_8.5.13.bb</a>}=C2=A0 =C2=A0 =C2=A0 |=
=C2=A0 =C2=A0 2 +-<br>
=C2=A0.../7zip/{<a href=3D"http://7zip_26.00.bb" rel=3D"noreferrer" target=
=3D"_blank">7zip_26.00.bb</a> =3D&gt; <a href=3D"http://7zip_26.01.bb" rel=
=3D"noreferrer" target=3D"_blank">7zip_26.01.bb</a>}=C2=A0 =C2=A0 =C2=A0|=
=C2=A0 =C2=A0 2 +-<br>
=C2=A0.../recipes-extended/brotli/<a href=3D"http://brotli_1.2.1.bb" rel=3D=
"noreferrer" target=3D"_blank">brotli_1.2.1.bb</a>=C2=A0 =C2=A0|=C2=A0 =C2=
=A0 2 +<br>
=C2=A0...<a href=3D"http://atgrab_0.92.1.bb" rel=3D"noreferrer" target=3D"_=
blank">atgrab_0.92.1.bb</a> =3D&gt; <a href=3D"http://libstatgrab_0.92.2.bb=
" rel=3D"noreferrer" target=3D"_blank">libstatgrab_0.92.2.bb</a>} |=C2=A0 =
=C2=A0 8 +-<br>
=C2=A0.../rsyslog/rsyslog/CVE-2026-55556.patch=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
=C2=A072 +<br>
=C2=A0.../rsyslog/rsyslog/CVE-2026-61548.patch=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
101 +<br>
=C2=A0.../rsyslog/<a href=3D"http://rsyslog_8.2512.0.bb" rel=3D"noreferrer"=
 target=3D"_blank">rsyslog_8.2512.0.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 2 +<br>
=C2=A0meta-oe/recipes-graphics/fbida/<a href=3D"http://fbida_2.15.bb" rel=
=3D"noreferrer" target=3D"_blank">fbida_2.15.bb</a>=C2=A0 |=C2=A0 =C2=A0 9 =
+-<br>
=C2=A0...-<a href=3D"http://image_3.4.4.bb" rel=3D"noreferrer" target=3D"_b=
lank">image_3.4.4.bb</a> =3D&gt; <a href=3D"http://libsdl3-image_3.4.8.bb" =
rel=3D"noreferrer" target=3D"_blank">libsdl3-image_3.4.8.bb</a>} |=C2=A0 =
=C2=A0 2 +-<br>
=C2=A0.../ttf-fonts/<a href=3D"http://ttf-sazanami_20040629.bb" rel=3D"nore=
ferrer" target=3D"_blank">ttf-sazanami_20040629.bb</a>=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 |=C2=A0 =C2=A0 3 +-<br>
=C2=A0.../vk-gl-cts/khronos-cts.inc=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 4 +-<br>
=C2=A0.../vk-gl-cts/opengl-es-cts-sources.inc=C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 =C2=A0 2 +-<br>
=C2=A0..._<a href=3D"http://3.2.14.0.bb" rel=3D"noreferrer" target=3D"_blan=
k">3.2.14.0.bb</a> =3D&gt; <a href=3D"http://opengl-es-cts_3.2.14.1.bb" rel=
=3D"noreferrer" target=3D"_blank">opengl-es-cts_3.2.14.1.bb</a>} |=C2=A0 =
=C2=A0 2 +-<br>
=C2=A0.../bpftool/<a href=3D"http://bpftool-native_6.16.bb" rel=3D"noreferr=
er" target=3D"_blank">bpftool-native_6.16.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 |=C2=A0 =C2=A0 1 +<br>
=C2=A0...s.h-Add-128-bit-integer-types-for-ar.patch |=C2=A0 =C2=A047 +<br>
=C2=A0.../libcdio/libcdio-paranoia_10.2+<a href=3D"http://2.0.2.bb" rel=3D"=
noreferrer" target=3D"_blank">2.0.2.bb</a>=C2=A0 =C2=A0 |=C2=A0 =C2=A0 2 +<=
br>
=C2=A0.../cups/<a href=3D"http://cups-filters_2.0.1.bb" rel=3D"noreferrer" =
target=3D"_blank">cups-filters_2.0.1.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A0 2 +<br>
=C2=A0...<a href=3D"http://mapfilter_2.8.5.bb" rel=3D"noreferrer" target=3D=
"_blank">mapfilter_2.8.5.bb</a> =3D&gt; <a href=3D"http://imapfilter_2.8.7.=
bb" rel=3D"noreferrer" target=3D"_blank">imapfilter_2.8.7.bb</a>} |=C2=A0 =
=C2=A0 3 +-<br>
=C2=A0...the-scanners-after-the-bison-headers.patch |=C2=A0 =C2=A041 +<br>
=C2=A0.../recipes-support/libsmi/<a href=3D"http://libsmi_0.5.0.bb" rel=3D"=
noreferrer" target=3D"_blank">libsmi_0.5.0.bb</a>=C2=A0 =C2=A0 |=C2=A0 =C2=
=A0 1 +<br>
=C2=A0.../recipes-support/mailcap/<a href=3D"http://mailcap_2.1.54.bb" rel=
=3D"noreferrer" target=3D"_blank">mailcap_2.1.54.bb</a> |=C2=A0 =C2=A0 8 +-=
<br>
=C2=A0.../openldap/<a href=3D"http://openldap_2.6.13.bb" rel=3D"noreferrer"=
 target=3D"_blank">openldap_2.6.13.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 4 +<br>
=C2=A0.../thin-provisioning-tools-crates.inc=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=
=C2=A0 446 +--<br>
=C2=A0....<a href=3D"http://3.bb" rel=3D"noreferrer" target=3D"_blank">3.bb=
</a> =3D&gt; <a href=3D"http://thin-provisioning-tools_1.3.4.bb" rel=3D"nor=
eferrer" target=3D"_blank">thin-provisioning-tools_1.3.4.bb</a>} |=C2=A0 =
=C2=A0 2 +-<br>
=C2=A0.../upower/<a href=3D"http://power-profiles-daemon_0.30.bb" rel=3D"no=
referrer" target=3D"_blank">power-profiles-daemon_0.30.bb</a>=C2=A0 =C2=A0 =
=C2=A0 |=C2=A0 =C2=A0 2 +-<br>
=C2=A0...<a href=3D"http://witch_2.6.2.bb" rel=3D"noreferrer" target=3D"_bl=
ank">witch_2.6.2.bb</a> =3D&gt; <a href=3D"http://usb-modeswitch_2.6.3.bb" =
rel=3D"noreferrer" target=3D"_blank">usb-modeswitch_2.6.3.bb</a>} |=C2=A0 =
=C2=A0 2 +-<br>
=C2=A0...-build-decide-if-drm_fb_helper_alloc.patch |=C2=A0 =C2=A027 +-<br>
=C2=A0.../<a href=3D"http://vboxguestdrivers_7.2.8.bb" rel=3D"noreferrer" t=
arget=3D"_blank">vboxguestdrivers_7.2.8.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A011 +-<br>
=C2=A0...<a href=3D"http://0602.bb" rel=3D"noreferrer" target=3D"_blank">06=
02.bb</a> =3D&gt; <a href=3D"http://libmozilla-ca-perl_20261105.bb" rel=3D"=
noreferrer" target=3D"_blank">libmozilla-ca-perl_20261105.bb</a>} |=C2=A0 =
=C2=A0 2 +-<br>
=C2=A0.../python-h2/python3-h2/CVE-2026-71554.patch |=C2=A0 =C2=A037 +<br>
=C2=A0.../python-h2/<a href=3D"http://python3-h2_4.3.0.bb" rel=3D"noreferre=
r" target=3D"_blank">python3-h2_4.3.0.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 1 +<br>
=C2=A0.../python3-aiohttp/CVE-2026-123817_p1.patch=C2=A0 |=C2=A0 120 +<br>
=C2=A0.../python3-aiohttp/CVE-2026-123817_p2.patch=C2=A0 |=C2=A0 317 ++<br>
=C2=A0.../python3-aiohttp/CVE-2026-128124.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
118 +<br>
=C2=A0.../python3-aiohttp/CVE-2026-128125.patch=C2=A0 =C2=A0 =C2=A0| 3115 +=
++++++++++++++++<br>
=C2=A0.../python3-aiohttp/CVE-2026-128126.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
599 ++++<br>
=C2=A0.../python3-aiohttp/CVE-2026-128127.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
291 ++<br>
=C2=A0.../python3-aiohttp/CVE-2026-128128.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
206 ++<br>
=C2=A0.../python3-aiohttp/CVE-2026-128129.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
677 ++++<br>
=C2=A0.../python3-aiohttp/CVE-2026-128132.patch=C2=A0 =C2=A0 =C2=A0| 1242 +=
++++++<br>
=C2=A0.../python3-aiohttp/CVE-2026-54273_p2.patch=C2=A0 =C2=A0|=C2=A0 =C2=
=A0 2 +-<br>
=C2=A0.../python/<a href=3D"http://python3-aiohttp_3.13.5.bb" rel=3D"norefe=
rrer" target=3D"_blank">python3-aiohttp_3.13.5.bb</a>=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 |=C2=A0 =C2=A017 +<br>
=C2=A0..._<a href=3D"http://3.1.2.bb" rel=3D"noreferrer" target=3D"_blank">=
3.1.2.bb</a> =3D&gt; <a href=3D"http://python3-cloudpickle_3.1.3.bb" rel=3D=
"noreferrer" target=3D"_blank">python3-cloudpickle_3.1.3.bb</a>} |=C2=A0 =
=C2=A0 2 +-<br>
=C2=A0...hed-remote-module-in-test_remote_exe.patch |=C2=A0 =C2=A038 +<br>
=C2=A0.../python/<a href=3D"http://python3-execnet_2.1.2.bb" rel=3D"norefer=
rer" target=3D"_blank">python3-execnet_2.1.2.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 2 +<br>
=C2=A0.../python/<a href=3D"http://python3-freezegun_1.5.5.bb" rel=3D"noref=
errer" target=3D"_blank">python3-freezegun_1.5.5.bb</a>=C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0|=C2=A0 =C2=A0 1 +<br>
=C2=A0...<a href=3D"http://2_0.32.0.bb" rel=3D"noreferrer" target=3D"_blank=
">2_0.32.0.bb</a> =3D&gt; <a href=3D"http://python3-httplib2_0.32.1.bb" rel=
=3D"noreferrer" target=3D"_blank">python3-httplib2_0.32.1.bb</a>} |=C2=A0 =
=C2=A0 2 +-<br>
=C2=A0.../python3-msgpack/CVE-2026-57585.patch=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
267 ++<br>
=C2=A0.../python/<a href=3D"http://python3-msgpack_1.1.2.bb" rel=3D"norefer=
rer" target=3D"_blank">python3-msgpack_1.1.2.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 9 +-<br>
=C2=A0.../CVE-2026-118669-dependent.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0|=C2=A0 237 ++<br>
=C2=A0.../python3-oauthlib/CVE-2026-118669.patch=C2=A0 =C2=A0 |=C2=A0 602 +=
+++<br>
=C2=A0.../python3-oauthlib/CVE-2026-49264_p1.patch=C2=A0 |=C2=A0 200 ++<br>
=C2=A0.../python3-oauthlib/CVE-2026-49264_p2.patch=C2=A0 |=C2=A0 =C2=A050 +=
<br>
=C2=A0.../python3-oauthlib/CVE-2026-49265_p1.patch=C2=A0 |=C2=A0 =C2=A051 +=
<br>
=C2=A0.../python3-oauthlib/CVE-2026-49265_p2.patch=C2=A0 |=C2=A0 129 +<br>
=C2=A0.../python3-oauthlib/CVE-2026-49272_p1.patch=C2=A0 |=C2=A0 817 +++++<=
br>
=C2=A0.../python3-oauthlib/CVE-2026-49272_p2.patch=C2=A0 |=C2=A0 263 ++<br>
=C2=A0.../python/<a href=3D"http://python3-oauthlib_3.3.1.bb" rel=3D"norefe=
rrer" target=3D"_blank">python3-oauthlib_3.3.1.bb</a>=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 |=C2=A0 =C2=A011 +<br>
=C2=A0.../python3-socketio/CVE-2026-48804.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
117 +<br>
=C2=A0.../python/<a href=3D"http://python3-socketio_5.16.3.bb" rel=3D"noref=
errer" target=3D"_blank">python3-socketio_5.16.3.bb</a>=C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0|=C2=A0 =C2=A0 2 +<br>
=C2=A0.../python3-tornado/CVE-2026-123534_p1.patch=C2=A0 |=C2=A0 268 ++<br>
=C2=A0.../python3-tornado/CVE-2026-123534_p2.patch=C2=A0 |=C2=A0 425 +++<br=
>
=C2=A0.../python3-tornado/CVE-2026-123534_p3.patch=C2=A0 |=C2=A0 =C2=A059 +=
<br>
=C2=A0.../python3-tornado/CVE-2026-123535_p1.patch=C2=A0 |=C2=A0 =C2=A083 +=
<br>
=C2=A0.../python3-tornado/CVE-2026-123535_p2.patch=C2=A0 |=C2=A0 =C2=A030 +=
<br>
=C2=A0.../python3-tornado/CVE-2026-123535_p3.patch=C2=A0 |=C2=A0 =C2=A031 +=
<br>
=C2=A0.../python3-tornado/CVE-2026-126347.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
220 ++<br>
=C2=A0.../python/<a href=3D"http://python3-tornado_6.5.7.bb" rel=3D"norefer=
rer" target=3D"_blank">python3-tornado_6.5.7.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 7 +<br>
=C2=A0.../python3-twisted/CVE-2026-115774_p1.patch=C2=A0 |=C2=A0 =C2=A055 +=
<br>
=C2=A0.../python3-twisted/CVE-2026-115774_p2.patch=C2=A0 |=C2=A0 =C2=A026 +=
<br>
=C2=A0.../python3-twisted/CVE-2026-115776_p1.patch=C2=A0 |=C2=A0 111 +<br>
=C2=A0.../python3-twisted/CVE-2026-115776_p2.patch=C2=A0 |=C2=A0 =C2=A079 +=
<br>
=C2=A0.../python3-twisted/CVE-2026-115778_p1.patch=C2=A0 |=C2=A0 105 +<br>
=C2=A0.../python3-twisted/CVE-2026-115778_p2.patch=C2=A0 |=C2=A0 286 ++<br>
=C2=A0.../python3-twisted/CVE-2026-115778_p3.patch=C2=A0 |=C2=A0 108 +<br>
=C2=A0.../python3-twisted/CVE-2026-115778_p4.patch=C2=A0 |=C2=A0 =C2=A036 +=
<br>
=C2=A0.../python3-twisted/CVE-2026-115877_p1.patch=C2=A0 |=C2=A0 =C2=A071 +=
<br>
=C2=A0.../python3-twisted/CVE-2026-115877_p2.patch=C2=A0 |=C2=A0 =C2=A030 +=
<br>
=C2=A0.../python3-twisted/CVE-2026-115877_p3.patch=C2=A0 |=C2=A0 =C2=A078 +=
<br>
=C2=A0.../CVE-2026-83813-regression.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0|=C2=A0 =C2=A062 +<br>
=C2=A0.../python3-twisted/CVE-2026-83813_p1.patch=C2=A0 =C2=A0|=C2=A0 =C2=
=A062 +<br>
=C2=A0.../python3-twisted/CVE-2026-83813_p2.patch=C2=A0 =C2=A0|=C2=A0 =C2=
=A036 +<br>
=C2=A0.../python3-twisted/CVE-2026-83813_p3.patch=C2=A0 =C2=A0|=C2=A0 =C2=
=A035 +<br>
=C2=A0.../python3-twisted/CVE-2026-83813_p4.patch=C2=A0 =C2=A0|=C2=A0 =C2=
=A028 +<br>
=C2=A0.../python/<a href=3D"http://python3-twisted_25.5.0.bb" rel=3D"norefe=
rrer" target=3D"_blank">python3-twisted_25.5.0.bb</a>=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 |=C2=A0 =C2=A016 +<br>
=C2=A0...<a href=3D"http://2.1.0b1.bb" rel=3D"noreferrer" target=3D"_blank"=
>2.1.0b1.bb</a> =3D&gt; <a href=3D"http://python3-reedsolo_2.1.1b1.bb" rel=
=3D"noreferrer" target=3D"_blank">python3-reedsolo_2.1.1b1.bb</a>} |=C2=A0 =
=C2=A0 2 +-<br>
=C2=A0.../<a href=3D"http://python3-zstandard_0.25.0.bb" rel=3D"noreferrer"=
 target=3D"_blank">python3-zstandard_0.25.0.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 2 +-<br>
=C2=A0.../{<a href=3D"http://apache2_2.4.69.bb" rel=3D"noreferrer" target=
=3D"_blank">apache2_2.4.69.bb</a> =3D&gt; <a href=3D"http://apache2_2.4.71.=
bb" rel=3D"noreferrer" target=3D"_blank">apache2_2.4.71.bb</a>}=C2=A0 |=C2=
=A0 =C2=A0 3 +-<br>
=C2=A0.../files/CVE-2026-113425-dependent.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
=C2=A088 +<br>
=C2=A0.../nginx/files/CVE-2026-113425_p1.patch=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
=C2=A040 +<br>
=C2=A0.../nginx/files/CVE-2026-113425_p2.patch=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
=C2=A083 +<br>
=C2=A0.../nginx/files/CVE-2026-113425_p3.patch=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
=C2=A067 +<br>
=C2=A0.../nginx/files/CVE-2026-113425_p4.patch=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
112 +<br>
=C2=A0.../nginx/files/CVE-2026-118899_p1.patch=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
=C2=A043 +<br>
=C2=A0.../nginx/files/CVE-2026-118899_p2.patch=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
=C2=A037 +<br>
=C2=A0.../nginx/files/CVE-2026-120967.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0|=C2=A0 =C2=A042 +<br>
=C2=A0.../nginx/files/CVE-2026-121810.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0|=C2=A0 =C2=A064 +<br>
=C2=A0.../nginx/files/CVE-2026-123007.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0|=C2=A0 =C2=A090 +<br>
=C2=A0.../nginx/files/CVE-2026-123633.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0|=C2=A0 =C2=A049 +<br>
=C2=A0.../files/CVE-2026-123634-dependent.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
=C2=A071 +<br>
=C2=A0.../nginx/files/CVE-2026-123634.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0|=C2=A0 135 +<br>
=C2=A0.../nginx/files/CVE-2026-123640_p1.patch=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
121 +<br>
=C2=A0.../nginx/files/CVE-2026-123640_p2.patch=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
=C2=A061 +<br>
=C2=A0.../nginx/files/CVE-2026-125283.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0|=C2=A0 =C2=A035 +<br>
=C2=A0.../nginx/files/CVE-2026-97205.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 |=C2=A0 153 +<br>
=C2=A0.../recipes-httpd/nginx/<a href=3D"http://nginx_1.28.3.bb" rel=3D"nor=
eferrer" target=3D"_blank">nginx_1.28.3.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 =C2=A017 +<br>
=C2=A0.../recipes-httpd/nginx/<a href=3D"http://nginx_1.29.7.bb" rel=3D"nor=
eferrer" target=3D"_blank">nginx_1.29.7.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 =C2=A017 +<br>
=C2=A0167 files changed, 15932 insertions(+), 558 deletions(-)<br>
=C2=A0rename meta-gnome/recipes-gnome/libgtop/{<a href=3D"http://libgtop_2.=
41.3.bb" rel=3D"noreferrer" target=3D"_blank">libgtop_2.41.3.bb</a> =3D&gt;=
 <a href=3D"http://libgtop_2.41.4.bb" rel=3D"noreferrer" target=3D"_blank">=
libgtop_2.41.4.bb</a>} (85%)<br>
=C2=A0rename meta-networking/recipes-connectivity/mosquitto/{<a href=3D"htt=
p://mosquitto_2.1.2.bb" rel=3D"noreferrer" target=3D"_blank">mosquitto_2.1.=
2.bb</a> =3D&gt; <a href=3D"http://mosquitto_2.1.4.bb" rel=3D"noreferrer" t=
arget=3D"_blank">mosquitto_2.1.4.bb</a>} (94%)<br>
=C2=A0rename meta-networking/recipes-daemons/proftpd/{<a href=3D"http://pro=
ftpd_1.3.9d.bb" rel=3D"noreferrer" target=3D"_blank">proftpd_1.3.9d.bb</a> =
=3D&gt; <a href=3D"http://proftpd_1.3.9f.bb" rel=3D"noreferrer" target=3D"_=
blank">proftpd_1.3.9f.bb</a>} (99%)<br>
=C2=A0create mode 100644 meta-networking/recipes-devtools/python/python3-sc=
apy/CVE-2026-128237_CVE-2026-128238.patch<br>
=C2=A0rename meta-networking/recipes-filter/arno-iptables-firewall/{<a href=
=3D"http://arno-iptables-firewall_2.1.2a.bb" rel=3D"noreferrer" target=3D"_=
blank">arno-iptables-firewall_2.1.2a.bb</a> =3D&gt; <a href=3D"http://arno-=
iptables-firewall_2.1.3.bb" rel=3D"noreferrer" target=3D"_blank">arno-iptab=
les-firewall_2.1.3.bb</a>} (97%)<br>
=C2=A0create mode 100644 meta-networking/recipes-protocols/frr/frr/0001-lib=
-Don-t-use-paths-in-bison-output-defines-directiv.patch<br>
=C2=A0create mode 100644 meta-networking/recipes-support/tinyproxy/tinyprox=
y/CVE-2026-125371.patch<br>
=C2=A0rename meta-networking/recipes-support/wireshark/{<a href=3D"http://w=
ireshark_4.6.9.bb" rel=3D"noreferrer" target=3D"_blank">wireshark_4.6.9.bb<=
/a> =3D&gt; <a href=3D"http://wireshark_4.6.10.bb" rel=3D"noreferrer" targe=
t=3D"_blank">wireshark_4.6.10.bb</a>} (97%)<br>
=C2=A0create mode 100644 meta-oe/dynamic-layers/meta-python/recipes-dbs/mon=
godb/mongodb/0001-Use-packaging-instead-of-pkg_resources-for-version-p.patc=
h<br>
=C2=A0delete mode 100644 meta-oe/dynamic-layers/meta-python/recipes-dbs/mon=
godb/mongodb/0001-free_mon-Include-missing-cstdint.patch<br>
=C2=A0create mode 100644 meta-oe/dynamic-layers/meta-python/recipes-dbs/mon=
godb/mongodb/0001-moduleconfig.py-python-3.12-compatibility.patch<br>
=C2=A0create mode 100644 meta-oe/dynamic-layers/meta-python/recipes-dbs/mon=
godb/mongodb/0002-SConstruct-Pass-call-to-CheckLibWithHeader-as-a-keyw.patc=
h<br>
=C2=A0create mode 100644 meta-oe/dynamic-layers/meta-python/recipes-dbs/mon=
godb/mongodb/0003-boost-Fix-build-with-clang-23.patch<br>
=C2=A0create mode 100644 meta-oe/dynamic-layers/meta-python/recipes-dbs/mon=
godb/mongodb/0004-ssl-Fix-build-with-OpenSSL-4.patch<br>
=C2=A0create mode 100644 meta-oe/dynamic-layers/meta-python/recipes-dbs/mon=
godb/mongodb/0005-SERVER-49099-Remove-the-Node-swap-function-in-Biggie.patc=
h<br>
=C2=A0create mode 100644 meta-oe/dynamic-layers/meta-python/recipes-dbs/mon=
godb/mongodb/oe-buildinfo.vars<br>
=C2=A0delete mode 100644 meta-oe/recipes-benchmark/tiobench/tiobench-0.3.3/=
0001-Drop-inline-of-crc32-function-to-fix-build-using-GCC.patch<br>
=C2=A0delete mode 100644 meta-oe/recipes-benchmark/tiobench/tiobench-0.3.3/=
0001-Specify-printf-formats.patch<br>
=C2=A0delete mode 100644 meta-oe/recipes-benchmark/tiobench/tiobench-0.3.3/=
avoid-glibc-clashes.patch<br>
=C2=A0delete mode 100644 meta-oe/recipes-benchmark/tiobench/tiobench-0.3.3/=
tiobench-makefile.patch<br>
=C2=A0create mode 100644 meta-oe/recipes-benchmark/tiobench/tiobench/0001-A=
llow-large-file-support-with-musl.patch<br>
=C2=A0delete mode 100644 meta-oe/recipes-benchmark/tiobench/<a href=3D"http=
://tiobench_0.3.3.bb" rel=3D"noreferrer" target=3D"_blank">tiobench_0.3.3.b=
b</a><br>
=C2=A0create mode 100644 meta-oe/recipes-benchmark/tiobench/tiobench_0.4.2+=
<a href=3D"http://git.bb" rel=3D"noreferrer" target=3D"_blank">git.bb</a><b=
r>
=C2=A0create mode 100644 meta-oe/recipes-devtools/cjson/cjson/0001-CMake-In=
stall-to-relative-destinations.patch<br>
=C2=A0create mode 100644 meta-oe/recipes-devtools/jq/jq/CVE-2026-40164-foll=
ow-up.patch<br>
=C2=A0create mode 100644 meta-oe/recipes-devtools/jq/jq/CVE-2026-40164.patc=
h<br>
=C2=A0create mode 100644 meta-oe/recipes-devtools/musl/musl-nscd/0001-Makef=
ile-Create-object-directories-before-generating.patch<br>
=C2=A0rename meta-oe/recipes-devtools/nodejs/{<a href=3D"http://nodejs_22.2=
3.4.bb" rel=3D"noreferrer" target=3D"_blank">nodejs_22.23.4.bb</a> =3D&gt; =
<a href=3D"http://nodejs_22.23.5.bb" rel=3D"noreferrer" target=3D"_blank">n=
odejs_22.23.5.bb</a>} (99%)<br>
=C2=A0create mode 100644 meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026=
-108518.patch<br>
=C2=A0create mode 100644 meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026=
-111879.patch<br>
=C2=A0create mode 100644 meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026=
-78030.patch<br>
=C2=A0create mode 100644 meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026=
-88815_p1.patch<br>
=C2=A0create mode 100644 meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026=
-88815_p2.patch<br>
=C2=A0create mode 100644 meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026=
-88816.patch<br>
=C2=A0rename meta-oe/recipes-devtools/php/{<a href=3D"http://php_8.5.12.bb"=
 rel=3D"noreferrer" target=3D"_blank">php_8.5.12.bb</a> =3D&gt; <a href=3D"=
http://php_8.5.13.bb" rel=3D"noreferrer" target=3D"_blank">php_8.5.13.bb</a=
>} (99%)<br>
=C2=A0rename meta-oe/recipes-extended/7zip/{<a href=3D"http://7zip_26.00.bb=
" rel=3D"noreferrer" target=3D"_blank">7zip_26.00.bb</a> =3D&gt; <a href=3D=
"http://7zip_26.01.bb" rel=3D"noreferrer" target=3D"_blank">7zip_26.01.bb</=
a>} (98%)<br>
=C2=A0rename meta-oe/recipes-extended/libstatgrab/{<a href=3D"http://libsta=
tgrab_0.92.1.bb" rel=3D"noreferrer" target=3D"_blank">libstatgrab_0.92.1.bb=
</a> =3D&gt; <a href=3D"http://libstatgrab_0.92.2.bb" rel=3D"noreferrer" ta=
rget=3D"_blank">libstatgrab_0.92.2.bb</a>} (77%)<br>
=C2=A0create mode 100644 meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-=
55556.patch<br>
=C2=A0create mode 100644 meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-=
61548.patch<br>
=C2=A0rename meta-oe/recipes-graphics/libsdl3/{<a href=3D"http://libsdl3-im=
age_3.4.4.bb" rel=3D"noreferrer" target=3D"_blank">libsdl3-image_3.4.4.bb</=
a> =3D&gt; <a href=3D"http://libsdl3-image_3.4.8.bb" rel=3D"noreferrer" tar=
get=3D"_blank">libsdl3-image_3.4.8.bb</a>} (90%)<br>
=C2=A0rename meta-oe/recipes-graphics/vk-gl-cts/{<a href=3D"http://opengl-e=
s-cts_3.2.14.0.bb" rel=3D"noreferrer" target=3D"_blank">opengl-es-cts_3.2.1=
4.0.bb</a> =3D&gt; <a href=3D"http://opengl-es-cts_3.2.14.1.bb" rel=3D"nore=
ferrer" target=3D"_blank">opengl-es-cts_3.2.14.1.bb</a>} (94%)<br>
=C2=A0create mode 100644 meta-oe/recipes-kernel/bpftool/bpftool/0002-tools-=
linux-types.h-Add-128-bit-integer-types-for-ar.patch<br>
=C2=A0rename meta-oe/recipes-support/imapfilter/{<a href=3D"http://imapfilt=
er_2.8.5.bb" rel=3D"noreferrer" target=3D"_blank">imapfilter_2.8.5.bb</a> =
=3D&gt; <a href=3D"http://imapfilter_2.8.7.bb" rel=3D"noreferrer" target=3D=
"_blank">imapfilter_2.8.7.bb</a>} (90%)<br>
=C2=A0create mode 100644 meta-oe/recipes-support/libsmi/libsmi/0001-lib-Mak=
efile.am-order-the-scanners-after-the-bison-headers.patch<br>
=C2=A0rename meta-oe/recipes-support/thin-provisioning-tools/{<a href=3D"ht=
tp://thin-provisioning-tools_1.3.3.bb" rel=3D"noreferrer" target=3D"_blank"=
>thin-provisioning-tools_1.3.3.bb</a> =3D&gt; <a href=3D"http://thin-provis=
ioning-tools_1.3.4.bb" rel=3D"noreferrer" target=3D"_blank">thin-provisioni=
ng-tools_1.3.4.bb</a>} (97%)<br>
=C2=A0rename meta-oe/recipes-support/usb-modeswitch/{<a href=3D"http://usb-=
modeswitch_2.6.2.bb" rel=3D"noreferrer" target=3D"_blank">usb-modeswitch_2.=
6.2.bb</a> =3D&gt; <a href=3D"http://usb-modeswitch_2.6.3.bb" rel=3D"norefe=
rrer" target=3D"_blank">usb-modeswitch_2.6.3.bb</a>} (91%)<br>
=C2=A0rename meta-perl/recipes-perl/libmozilla/{<a href=3D"http://libmozill=
a-ca-perl_20250602.bb" rel=3D"noreferrer" target=3D"_blank">libmozilla-ca-p=
erl_20250602.bb</a> =3D&gt; <a href=3D"http://libmozilla-ca-perl_20261105.b=
b" rel=3D"noreferrer" target=3D"_blank">libmozilla-ca-perl_20261105.bb</a>}=
 (88%)<br>
=C2=A0create mode 100644 meta-python/recipes-connectivity/python-h2/python3=
-h2/CVE-2026-71554.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-123817_p1.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-123817_p2.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-128124.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-128125.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-128126.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-128127.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-128128.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-128129.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-aiohtt=
p/CVE-2026-128132.patch<br>
=C2=A0rename meta-python/recipes-devtools/python/{<a href=3D"http://python3=
-cloudpickle_3.1.2.bb" rel=3D"noreferrer" target=3D"_blank">python3-cloudpi=
ckle_3.1.2.bb</a> =3D&gt; <a href=3D"http://python3-cloudpickle_3.1.3.bb" r=
el=3D"noreferrer" target=3D"_blank">python3-cloudpickle_3.1.3.bb</a>} (86%)=
<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-execne=
t/0001-testing-Drop-cached-remote-module-in-test_remote_exe.patch<br>
=C2=A0rename meta-python/recipes-devtools/python/{<a href=3D"http://python3=
-httplib2_0.32.0.bb" rel=3D"noreferrer" target=3D"_blank">python3-httplib2_=
0.32.0.bb</a> =3D&gt; <a href=3D"http://python3-httplib2_0.32.1.bb" rel=3D"=
noreferrer" target=3D"_blank">python3-httplib2_0.32.1.bb</a>} (84%)<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-msgpac=
k/CVE-2026-57585.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-oauthl=
ib/CVE-2026-118669-dependent.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-oauthl=
ib/CVE-2026-118669.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-oauthl=
ib/CVE-2026-49264_p1.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-oauthl=
ib/CVE-2026-49264_p2.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-oauthl=
ib/CVE-2026-49265_p1.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-oauthl=
ib/CVE-2026-49265_p2.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-oauthl=
ib/CVE-2026-49272_p1.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-oauthl=
ib/CVE-2026-49272_p2.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-socket=
io/CVE-2026-48804.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-tornad=
o/CVE-2026-123534_p1.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-tornad=
o/CVE-2026-123534_p2.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-tornad=
o/CVE-2026-123534_p3.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-tornad=
o/CVE-2026-123535_p1.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-tornad=
o/CVE-2026-123535_p2.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-tornad=
o/CVE-2026-123535_p3.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-tornad=
o/CVE-2026-126347.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-twiste=
d/CVE-2026-115774_p1.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-twiste=
d/CVE-2026-115774_p2.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-twiste=
d/CVE-2026-115776_p1.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-twiste=
d/CVE-2026-115776_p2.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-twiste=
d/CVE-2026-115778_p1.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-twiste=
d/CVE-2026-115778_p2.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-twiste=
d/CVE-2026-115778_p3.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-twiste=
d/CVE-2026-115778_p4.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-twiste=
d/CVE-2026-115877_p1.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-twiste=
d/CVE-2026-115877_p2.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-twiste=
d/CVE-2026-115877_p3.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-twiste=
d/CVE-2026-83813-regression.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-twiste=
d/CVE-2026-83813_p1.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-twiste=
d/CVE-2026-83813_p2.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-twiste=
d/CVE-2026-83813_p3.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-twiste=
d/CVE-2026-83813_p4.patch<br>
=C2=A0rename meta-python/recipes-devtools/python3-reedsolo/{<a href=3D"http=
://python3-reedsolo_2.1.0b1.bb" rel=3D"noreferrer" target=3D"_blank">python=
3-reedsolo_2.1.0b1.bb</a> =3D&gt; <a href=3D"http://python3-reedsolo_2.1.1b=
1.bb" rel=3D"noreferrer" target=3D"_blank">python3-reedsolo_2.1.1b1.bb</a>}=
 (77%)<br>
=C2=A0rename meta-webserver/recipes-httpd/apache2/{<a href=3D"http://apache=
2_2.4.69.bb" rel=3D"noreferrer" target=3D"_blank">apache2_2.4.69.bb</a> =3D=
&gt; <a href=3D"http://apache2_2.4.71.bb" rel=3D"noreferrer" target=3D"_bla=
nk">apache2_2.4.71.bb</a>} (99%)<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
113425-dependent.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
113425_p1.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
113425_p2.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
113425_p3.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
113425_p4.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
118899_p1.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
118899_p2.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
120967.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
121810.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
123007.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
123633.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
123634-dependent.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
123634.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
123640_p1.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
123640_p2.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
125283.patch<br>
=C2=A0create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-=
97205.patch<br>
<br>
-- <br>
2.55.0<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#133799): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-devel/message/133799" rel=3D"noreferrer" target=3D"_blank">https=
://lists.openembedded.org/g/openembedded-devel/message/133799</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122549483/199=
7914" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122549483/1997914</a><br>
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

--0000000000007ec92406619e2605--
