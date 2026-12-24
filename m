Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1752.1798079170784075441
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 18:26:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xXKRhHqw;
 spf=pass (domain: gmail.com, ip: 209.85.160.43, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-483c607ccb4so1523805fac.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 18:26:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798079170; cv=none;
        d=google.com; s=arc-20260327;
        b=doV2aEyPXYmUNskkf/fNzujzymtsM1H/86sSaVdDk9rljz6IBwSxJP38l2iloOKILI
         qrky7ntFa5M+04XZZtM2pOSQip8DPGvQa9peCVBFLRaArfRVOubDLzhAKQNkwBO5vwNK
         U2Dvzz4ebQ8DGvXKjjnPP6rF37IbtbZ+ZsInJchhzTWGBjKn1PuPHYEBkU5NX/eNrqAr
         A6DfqWWM0oS+KCczkQsEtmvertCV9E3yJFdTIcQmM4nQm4Ih3o/hHsEzFNb6Uob5KAgZ
         LHM/E+wWahXqd4PFv/o5+RizHIbopu8nnjn6/wr7mMQiQnzXzjxqxnLCGm7GcnFIcuil
         2sNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3yjT+zpJ6YV/pnVyq/mn6hZZZHOL4sY5xat94o00h5Y=;
        fh=LV9nHKo3va+gY7dTE/smXBt15OtbL+Z2m4pkC6QM8Bo=;
        b=bX8l+dOKO0EHDtKbsDJYRuWwhxvbAViVXOnjsP9Y/GtH7OMqBOGrLT/g4JrDIBtzJI
         MwKgrEqZrCM36T7JaYh6idME59QX22Ktw3nW90l5OCV0PB3iTpZ09jKKGETv9mCRC5Vi
         nXztPxs15zcw7Q/g+DhbVgESvwgKMnhLccpaAWHTY4dDCJbtgUFy903qMLoh6d9W2wld
         BehOz0UBMHPhNubaJZQUKxrPpimtUcJ92u+v7jg2BbBxG22ycFAYZv+m+kpTiMcjEJkp
         ycAcL/u+Af4q6uy8tZFZ1g2WBpdf+aa+jFp41cucMjzORkkll8jc5yRQRsmRYtty1pKL
         Z/mg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798079170; x=1798683970; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3yjT+zpJ6YV/pnVyq/mn6hZZZHOL4sY5xat94o00h5Y=;
        b=xXKRhHqwQ/kI3ciGrZ3EID3saMBZfa3qEmY5kuoLHgIq+S0+nl/129beTdBM1iq1vP
         0t/yfYiR/7JUe/9PRm/wdVmOZ0B9mAEyArjZ7Xn/XfzUEMU9NT2IICgXDzedNt7CItAs
         49UD/ueC+/1nMdXs7QvEMbREBRDBJkG46eKTajZZ8cUZGQTe1CupWPCylKqYyXEdcj87
         2OWwajMBHVZ3fqr7ANQFp/Tq6CF1IDRYXisg1NdmT7X1Vi/PQtPWPOlBraMbdDIbVczG
         jDUvynR/uo58RkdUGmSKhIFJTopvsBnsHp9SuBmLtiJhqdS1SuCe40lxILi06zcmu1F9
         JXiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798079170; x=1798683970;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3yjT+zpJ6YV/pnVyq/mn6hZZZHOL4sY5xat94o00h5Y=;
        b=DRFVUY7HdnS32Yzua1nh+NXEvddEQIipJfkLho0inBCqI0uCWuTr3lf4MhcNriP0iv
         CMJSifQYOHZcJesU28YauFkIn7jq7Ln93pUV7g6JLchE0PyVEqX3Lm/W9xc2jQ17ssi7
         UGm3uwLRjo6t+12IkhAw/4J/hHupzmgjdfidcGn55iOPQHO9aiyhbMo8glwdfO5Ue4bm
         lX/LYrAHozTqF2FrovpuZ2aWdTKuMc+wdO+fbgJZ4ZN9mUXFPZgROUP9nY6W1Ro2GHOh
         H4b26yCqunw2OPIO2huw+GWcB2pcfvWMAH/itRpnQuOAc1pXTpWZmVoLmHkJNnTG8b9p
         okGg==
X-Gm-Message-State: AB4q+uHqKlhoU2PeyrPsMUBSlk6kDI98jIVU1R0m2rn9O+/lMWlL5H1M
	z3aacnxo9EqBqy2gFPKcz0s0N4ps6okoNv+4l9w7SrALVG9+Wdw8Veix+mWlij/h8/mOhRJnfrS
	upL+kjfEJS0X9YS/QSUmOOiljf4iq9os=
X-Gm-Gg: AZFdTZe9rxnaepL1UOrzjlm5FHhKAPMQIZRN7qqjHsL0poQN7QoukpnfDM1BLekkjKm
	AFGQaeQfPfvzhDa+okGSSgNERBLpHi3qKtYRMhtATyXCpI+wCvY8E7CxlE2o2xrU3AzB4J503UU
	V598QlCEH9jhV6Fq1OndRIkOQ6ArOrWy3CPvHjb6HqoFikCrSgLyrdN2DvkXYEE/xgKOQ48/y3j
	n29W0EB9P+x4iQv5QfDW3w+ttkt5GBmDTQj2TdgO/zh2rJiMntZhpE3TLTHSLBs5q/R4xiO1dFG
	HKSubZPRFQslscKhtacE50OaYiEc+2EUEd/3zVfhP2n5QOzGVvBYoFGieqkQyuMm1jnay8vCNbx
	PNCv6QsjJrQrIMWYhjQDHIochRcD32INBWg9ABRZcj3RC2F7m/mUs69vqUH4ClnM+2jm7KZii1h
	ZD2vtal5lmNd64x3JQRJig1DO2UGniZ6qUOiYwv96rLw==
X-Received: by 2002:a05:6870:c250:b0:49d:d3a5:984d with SMTP id
 586e51a60fabf-51a75c64095mr7034576fac.15.1798079169992; Wed, 23 Dec 2026
 18:26:09 -0800 (PST)
MIME-Version: 1.0
References: <20261217162216.1072363-1-egaspar.opensource@witekio.com> <20261217162216.1072363-2-egaspar.opensource@witekio.com>
In-Reply-To: <20261217162216.1072363-2-egaspar.opensource@witekio.com>
From: Ankur Tyagi <ankur.tyagi85@gmail.com>
Date: Thu, 24 Dec 2026 15:25:57 +1300
X-Gm-Features: Aa3M54qmcj9Evul0UJGWB2g_hzqJbCJTA1T89ys73DY29JRKiOZ0eVcHn4LdkGE
Message-ID: <CADySD0EiHrCEcuVrtr7iOu80iqGXaZCm=QnmSPjxr1AtOgbqGQ@mail.gmail.com>
Subject: =?UTF-8?B?UmU6IFtvZV0gW+KAnG1ldGEtb2VdW2JsYWNrc2FpbF1bUEFUQ0jigJ0gMi8yXSBsdmdsOg==?=
	=?UTF-8?B?IGx2LWNvbmYuaW5jOiBhZGFwdCB3YXlsYW5kIHBhY2thZ2Vjb25maWcgZm9yIExWR0wgdmVyc2lvbiA8?=
	=?UTF-8?B?IDkuNg==?=
To: egaspar.opensource@witekio.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 02:26:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134979

Thanks for your patch but it has 2 issues:
1) missing signed-off
2) lvgl-demo-fb is failing when wayland is added to the packageconfig

| DEBUG: Using /yocto/meta-openembedded/meta-oe/recipes-graphics/lvgl/files=
/wayland.cfg
for wayland.cfg
| DEBUG: Executing shell function do_configure
| Could not open output file: No such file or directory
| WARNING: exit code 1 from a shell command.

Can please send v2 with above fixes.

cheers
Ankur

On Fri, Dec 18, 2026 at 5:22=E2=80=AFAM egaspar.opensource via
openembedded-devel
<egaspar.opensource=3Dwitekio.com@lists.openembedded.org> wrote:
>
> From: Emilie GASPAR <egaspar.opensource@witekio.com>
>
> When LVGL version is < 9.6, the xdg-shell protocols are not generated by =
LVGL,
> so it is necessary to generate them: https://github.com/lvgl/lvgl/blob/re=
lease/v9.5/docs/src/integration/embedded_linux/drivers/wayland.rst#building=
-the-wayland-driver
> ---
>  meta-oe/recipes-graphics/lvgl/lv-conf.inc | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
>
> diff --git a/meta-oe/recipes-graphics/lvgl/lv-conf.inc b/meta-oe/recipes-=
graphics/lvgl/lv-conf.inc
> index 89a716b380..618611cbb6 100644
> --- a/meta-oe/recipes-graphics/lvgl/lv-conf.inc
> +++ b/meta-oe/recipes-graphics/lvgl/lv-conf.inc
> @@ -36,16 +36,19 @@ LVGL_FLAGS +=3D " \
>  CFLAGS +=3D "${LVGL_FLAGS}"
>  CXXFLAGS +=3D "${LVGL_FLAGS}"
>
> -# needed for finding wayland protocols
> -export SYSROOT
> -SYSROOT =3D "${RECIPE_SYSROOT}"
> -
>  KCONFIG_CONFIG_ROOTDIR ?=3D "${S}"
>  KCONFIG_FILE ?=3D "${KCONFIG_CONFIG_ROOTDIR}/Kconfig"
>  export KCONFIG_CONFIG ?=3D "${KCONFIG_CONFIG_ROOTDIR}/.config"
>  KCONFIG_CONFIG_COMMAND ?=3D "menuconfig ${KCONFIG_FILE}"
>
>  do_configure() {
> +    # Generate the xdg-shell protocol needed by the Wayland driver
> +    if ${@bb.utils.contains('PACKAGECONFIG','wayland','true','false',d)}=
; then
> +        xdg_shell_xml=3D"${STAGING_DATADIR}/wayland-protocols/stable/xdg=
-shell/xdg-shell.xml"
> +        wayland-scanner client-header "$xdg_shell_xml" ${S}/wayland_xdg_=
shell.h
> +        wayland-scanner private-code  "$xdg_shell_xml" ${S}/src/drivers/=
wayland/wayland_xdg_shell.c
> +    fi
> +
>      cat ${UNPACKDIR}/defconfig ${@" ".join(find_cfgs(d))} > ${B}/defconf=
ig
>      defconfig --kconfig ${KCONFIG_FILE} ${B}/defconfig
>
> --
> 2.56.1
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#134612): https://lists.openembedded.org/g/openembedde=
d-devel/message/134612
> Mute This Topic: https://lists.openembedded.org/mt/122810840/3619737
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [a=
nkur.tyagi85@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
