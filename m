Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.37478.1796223321458703506
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 06:55:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ensi-uma-tn.20260707.gappssmtp.com header.s=20260707 header.b=ehSbx/xQ;
 spf=none, err=permanent DNS error (domain: ensi-uma.tn, ip: 209.85.167.181, mailfrom: ahmed.chrif@ensi-uma.tn)
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-55650fe1f0dso7325031b6e.2
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:55:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796223320; cv=none;
        d=google.com; s=arc-20260327;
        b=QBa04VFc0uvx89pDOR/NsWUUdqtvIw3MJmel1Kue2sUVS9mV38kCMFLrrSp0rP1gDP
         jvXMbLyKezek0SFFuNPC+rOdVEzIIfU3hVwuIk8mtJdB/qF2geHyIsAUyr6ouQ8zQNaF
         iNB9RTUJHtmxRBjj9uwaQgz9IYi26nlU9yXpWFWc7gt+l5JctCMcIWTCWtoEGDqTq2nJ
         tfLx+5LNrdSo0iXf0iRI836C40MRU+egk6oUdzVJ+2+diiXszP0b7VHJGnDNlnuEuPtO
         49f6JIzoI2aER3HQDj1DYZs7bIbiCIrlh1X1XeyarQToZotL730SAaSzTmheclvcqxwF
         ESZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vVXAsosfatR2136cFcrxkn0sFLvYobD01AeQ5MEZK6o=;
        fh=syPkJJmmz8cJgWPzW7bjXq5bbDY918XEQ/bqDoFsGTY=;
        b=ExhwRwxYpOld7S/KUz+a8kCNojC5BL8GYng01gHcehQHzC0FDkfBufcOcekFcGGyJy
         xWwiGstlnXS1Co2wysW5iLDfzJvaGCFYEjwnLbUzo4s5+As/0cIajYizzZ1fx4tQUpEM
         ItLscvwpGtvDYK9aEnUMSY3b9aXUUl0T/+eE5We3jUBM4z2Zi9hGELAvU95llmSxJnnX
         ex8rMNo4i2jlZmSYEl+RenM5Ud/Y1qchzMjmQIYNFp843ucq2kO53ViU+IcEReRgmgWo
         vyD+F9RNwkZ4lbdy4iLkltH+bPNjT+updmL7KwecB7mmCIgmqjLtMXfYSEgY+SVURJlc
         4w3Q==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ensi-uma-tn.20260707.gappssmtp.com; s=20260707; t=1796223320; x=1796828120; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVXAsosfatR2136cFcrxkn0sFLvYobD01AeQ5MEZK6o=;
        b=ehSbx/xQdNpByDFs26Ey3vaDYJlPchSGP1vPTYMBPcKu32yOCBz01bJhygGY7uabLX
         suwkqhatfRUOFuf73CVOd73+Ezu2nwlaR7PtZlF3poxl4Ptc1pU1Y3GSIi4TeJ1892b7
         bg32r41IkPRlVWPtNBLSPQW604aFlBhD/IJn3vwvc4D4xgP6/9Mwzz92sQR0exPFLDu4
         AMPDvPs3bslmWLjPUGLqad0LLhmwObHADVqGX3zCtx3BoFCRcjBqfkK8r6swLVZJPQvG
         hYs0Hkm57G7/l6p4cm9p+mxiAZstJOkceu8Pen9wYI5Io5Hz9ccVXQW/M4mF2Lprvrsr
         j25g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223320; x=1796828120;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vVXAsosfatR2136cFcrxkn0sFLvYobD01AeQ5MEZK6o=;
        b=Ws0fV+SPQ+f8eJuNpMynDenz6JmtPDj2txQmg6jC/RgeYAiy1otSxodINnfTP36zKS
         vTrpA9SKwlLnRMk+g0DQptPblM+21c6Wp6dngZf0dUztNo2789cgHRzOAYjBfTHENEPK
         SwcqGd2mQmVg545SDKAk0awRmgQRX3OgV88Gh7hxpO2mu0CEYEx1psIAlHIqfOM1krkg
         MkO0M/DRoByQFyl8wnRPzbLb+m2PJ7HhOQsNDP3IC40RnGF6PYM5ZXr6wkc6tYUn2Zsr
         qEkxBClEQ1mZ4BYwjCoSU/qQ5bdmsiAV5ZeK9V5GSgrx84z3vxNr4cQgtRD659EpYk5f
         yEQg==
X-Gm-Message-State: APuU4Z+tHOIVGBxtRYNKzyUYFhiLKREEqxvweQ6l+HHV7NMr6EAesCV+
	KizgdHpw0c3nXI9WgATCPVnr7EZEQ2QyPdJRbx2kubpL1+4OpnVCI23cKWgU/W0nCv3WxVwztiP
	dFj04KVG5+LcpJldQ8WgAG49Sk9BCKCJu7TG/9QdMpnghrUs6zMsIiZYVwQ==
X-Gm-Gg: AZFdTZcf6PHsYpAqyEiXYrZYw2SPhpU7+cihitlTVDL2GOTZ93nQ5rCkQfh2FoXDDKt
	OSpikp8ys31x7fRVs5SAWyiOQ/QZuFdzh1E3bCemqe/DWPzjPdpIa/4K5TSHpl6uCwy9FUair4S
	hjrVVGY98DVJ59NN39zNHeKdnJhTXrVNdq/x5FNFKmYtrRulzutf+sIrQEX2YVNhjwiPB1RSMBd
	Mx6En6vsLMTpQdghtex+hfYfnEo1ZYN+6sAkGe77Jl9/Oww6h+phWekC2//73+u2ukcHZPsuKEz
	+yQq4Go/oMbthgtN14e2CRKzLiPrTZMZx2twFJtXzdFv30G4Kh9boBoqhYO6OMWy6FKTUK3Ef26
	ixUpDES1b0PXXbnAAwSBbnVCNyTXvNDiP8voo6XYrmYW1iPnJJl1eW6gCkBCEHIJHnPSzQImo++
	u9xbGgT5KQVji5fEpeANn7FCRvwkkHYUaCjS+Q67wt97aVQ6ewHIpAkrMRVdYvgLL7pQ2W16dHc
	mGqh2/yvcnbueg=
X-Received: by 2002:a17:90a:d2c7:b0:3b4:1a5f:8664 with SMTP id
 98e67ed59e1d1-3b41c97aaa0mr37056358a91.65.1796222971525; Wed, 02 Dec 2026
 06:49:31 -0800 (PST)
MIME-Version: 1.0
References: <20261118225022.70660-1-ahmed.chrif@ensi-uma.tn>
In-Reply-To: <20261118225022.70660-1-ahmed.chrif@ensi-uma.tn>
From: Ahmed Chrif <ahmed.chrif@ensi-uma.tn>
Date: Wed, 2 Dec 2026 15:49:18 +0100
X-Gm-Features: Aa3M54rjVmSytZmDfHJW2EPb9refXDHfiKuT8amhyMdo-bS1652TZlVLGZHYEeE
Message-ID: <CA+HrRZdsfH+6uuUXKTpMDL7hcK6pUG=wC95vnqo4X0zTMQGHMQ@mail.gmail.com>
Subject: Re: [meta-oe][PATCH] classes: add a systemd-confext image class
To: openembedded-devel@lists.openembedded.org
Cc: khem.raj@oss.qualcomm.com, johannes.schneider@leica-geosystems.com
Content-Type: multipart/alternative; boundary="00000000000027cfdb0661a7c0d7"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 15:00:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133850

--00000000000027cfdb0661a7c0d7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Gentle ping on this patch. confext-image is the /etc counterpart of
sysext-image and works with the ddi class (REPART_DDI_TYPE =3D "confext").
I've tested it with squashfs images on a Jetson Orin Nano (systemd 258.1).

Any feedback is welcome, and I can send a v2 if changes are needed.

Thanks,
Ahmed chrif

On Wed, Nov 18, 2026 at 11:50=E2=80=AFPM Ahmed Chrif <ahmed.chrif@ensi-uma.=
tn>
wrote:

> Add a class to build systemd-confext images, the /etc counterpart of
> sysext-image. It installs /etc/extension-release.d/extension-release.<nam=
e>
> with the ID/VERSION_ID fields that systemd-confext matches against the ho=
st
> os-release, so the image can be merged over /etc at runtime. The image ty=
pe
> is left to IMAGE_FSTYPES (e.g. squashfs, erofs or ddi).
>
> This allows configuration to be shipped and updated independently of the =
OS
> and of sysext application images on systems with a read-only rootfs.
>
> Tested: squashfs confext images built with this logic and merged with
> systemd-confext on a Jetson Orin Nano (systemd 258.1) in a downstream
> Yocto distro.
>
> AI-Generated: Uses Claude
> Signed-off-by: Ahmed Chrif <ahmed.chrif@ensi-uma.tn>
> ---
>  meta-oe/classes/confext-image.bbclass | 92 +++++++++++++++++++++++++++
>  1 file changed, 92 insertions(+)
>  create mode 100644 meta-oe/classes/confext-image.bbclass
>
> diff --git a/meta-oe/classes/confext-image.bbclass
> b/meta-oe/classes/confext-image.bbclass
> new file mode 100644
> index 0000000000..c4b2622b9b
> --- /dev/null
> +++ b/meta-oe/classes/confext-image.bbclass
> @@ -0,0 +1,92 @@
> +#
> +# Copyright OpenEmbedded Contributors
> +#
> +# SPDX-License-Identifier: MIT
> +#
> +
> +# Configuration extension images may - dynamically at runtime - extend t=
he
> +# /etc/ directory hierarchy with additional files. This is particularly
> +# useful on immutable system images where /etc/ resides on a read-only
> +# file system, or is only writable via an overlay, and shall be extended
> +# at runtime without making any persistent modifications to the base OS.
> +# This is the /etc/ counterpart of the sysext-image class, which extends
> +# /usr/ and /opt/.
> +
> +## Example usage:
> +# confext-image-example.bb
> +#SUMMARY =3D "An example image to showcase a configuration extension ima=
ge."
> +#LICENSE =3D "MIT"
> +#inherit confext-image
> +#IMAGE_FSTYPES =3D "squashfs"
> +#IMAGE_FEATURES =3D ""
> +#IMAGE_LINGUAS =3D ""
> +#IMAGE_INSTALL =3D "my-config-package"
> +#
> +## After building, the resulting 'confext-image-example*.confext.squashf=
s'
> +# can be deployed to an embedded system and 'merged' into the OS by
> +# following steps:
> +## 1. place a symlink into the systemd-confext image search path:
> +# $> mkdir /run/confexts
> +# $> ln -s /tmp/confext-image-example.confext.squashfs
> /run/confexts/example.raw
> +## 2. list all available extensions:
> +# $> systemd-confext list
> +## 3. and enable the found extensions:
> +# $> SYSTEMD_LOG_LEVEL=3Ddebug systemd-confext merge
> +#
> +# Any image type usable by systemd-confext can be selected through
> +# IMAGE_FSTYPES, e.g. "erofs", or "ddi" with 'inherit
> discoverable-disk-image'
> +# and REPART_DDI_TYPE =3D "confext".
> +# Note: squashfs/erofs need xattr support in the kernel
> +# (CONFIG_SQUASHFS_XATTR / CONFIG_EROFS_FS_XATTR) for the
> +# 'user.extension-release.strict' attribute set below to be preserved.
> +
> +# Note: PACKAGECONFIG:pn-systemd needs to include 'sysext', which also
> +# provides systemd-confext.
> +
> +# systemd-confext [1] has a simple mechanism for version compatibility:
> +# the extension to be loaded has to contain a file named
> +# /etc/extension-release.d/extension-release.NAME
> +# with "NAME" part *exactly* matching the filename of the extensions
> +# raw-device filename.
> +#
> +# From the extension-release file the "ID" and "VERSION_ID" fields are
> +# matched against same fields present in `os-release` and the extension
> +# is "merged" only if values in both fields from both files are an
> +# exact match.
> +#
> +# Link:
> https://www.freedesktop.org/software/systemd/man/latest/systemd-confext.h=
tml
> +
> +inherit image
> +
> +# Include '.confext' in the deployed image filename and symlink
> +IMAGE_NAME =3D
> "${IMAGE_BASENAME}${IMAGE_MACHINE_SUFFIX}${IMAGE_VERSION_SUFFIX}.confext"
> +IMAGE_LINK_NAME =3D "${IMAGE_BASENAME}${IMAGE_MACHINE_SUFFIX}.confext"
> +EXTENSION_NAME =3D "${IMAGE_LINK_NAME}.${IMAGE_FSTYPES}"
> +
> +# Base extension identification fields
> +EXTENSION_ID_FIELD ?=3D "${DISTRO}"
> +EXTENSION_VERSION_FIELD ?=3D "${DISTRO_VERSION}"
> +
> +confext_image_add_version_identifier_file() {
> +    # Use matching based on Distro name and version
> +    echo 'ID=3D${EXTENSION_ID_FIELD}' > ${WORKDIR}/extension-release.bas=
e
> +    # os-release.bb does "sanitise_value(ver)", which needs to be done
> here too
> +    echo 'VERSION_ID=3D${EXTENSION_VERSION_FIELD}' \
> +        | sed 's,+,-,g;s, ,_,g' \
> +        >> ${WORKDIR}/extension-release.base
> +
> +    # Instruct `systemd-confext` to perform re-load once extension image
> is verified
> +    echo 'EXTENSION_RELOAD_MANAGER=3D1' >> ${WORKDIR}/extension-release.=
base
> +
> +    install -d ${IMAGE_ROOTFS}${sysconfdir}/extension-release.d
> +    install -m 0644 ${WORKDIR}/extension-release.base \
> +
> ${IMAGE_ROOTFS}${sysconfdir}/extension-release.d/extension-release.${EXTE=
NSION_NAME}
> +
> +    # systemd-confext expects an extension-release file of the exact sam=
e
> name as the image;
> +    # by setting a xattr we allow renaming of the extension image file.
> +    # (Kernel: this requires xattr support in the used filesystem)
> +    setfattr -n user.extension-release.strict -v false \
> +
> ${IMAGE_ROOTFS}${sysconfdir}/extension-release.d/extension-release.${EXTE=
NSION_NAME}
> +}
> +
> +ROOTFS_POSTPROCESS_COMMAND +=3D "confext_image_add_version_identifier_fi=
le"
> --
> 2.43.0
>
>

--00000000000027cfdb0661a7c0d7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><p dir=3D"ltr">Hi,</p>
<p dir=3D"ltr">Gentle ping on this patch. confext-image is the /etc counter=
part of sysext-image and works with the ddi class (REPART_DDI_TYPE =3D &quo=
t;confext&quot;). I&#39;ve tested it with squashfs images on a Jetson Orin =
Nano (systemd 258.1).</p>
<p dir=3D"ltr">Any feedback is welcome, and I can send a v2 if changes are =
needed.</p>
<p dir=3D"ltr">Thanks,<br>
Ahmed chrif</p></div><br><div class=3D"gmail_quote gmail_quote_container"><=
div dir=3D"ltr" class=3D"gmail_attr">On Wed, Nov 18, 2026 at 11:50=E2=80=AF=
PM Ahmed Chrif &lt;<a href=3D"mailto:ahmed.chrif@ensi-uma.tn">ahmed.chrif@e=
nsi-uma.tn</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding=
-left:1ex">Add a class to build systemd-confext images, the /etc counterpar=
t of<br>
sysext-image. It installs /etc/extension-release.d/extension-release.&lt;na=
me&gt;<br>
with the ID/VERSION_ID fields that systemd-confext matches against the host=
<br>
os-release, so the image can be merged over /etc at runtime. The image type=
<br>
is left to IMAGE_FSTYPES (e.g. squashfs, erofs or ddi).<br>
<br>
This allows configuration to be shipped and updated independently of the OS=
<br>
and of sysext application images on systems with a read-only rootfs.<br>
<br>
Tested: squashfs confext images built with this logic and merged with<br>
systemd-confext on a Jetson Orin Nano (systemd 258.1) in a downstream<br>
Yocto distro.<br>
<br>
AI-Generated: Uses Claude<br>
Signed-off-by: Ahmed Chrif &lt;<a href=3D"mailto:ahmed.chrif@ensi-uma.tn" t=
arget=3D"_blank">ahmed.chrif@ensi-uma.tn</a>&gt;<br>
---<br>
=C2=A0meta-oe/classes/confext-image.bbclass | 92 ++++++++++++++++++++++++++=
+<br>
=C2=A01 file changed, 92 insertions(+)<br>
=C2=A0create mode 100644 meta-oe/classes/confext-image.bbclass<br>
<br>
diff --git a/meta-oe/classes/confext-image.bbclass b/meta-oe/classes/confex=
t-image.bbclass<br>
new file mode 100644<br>
index 0000000000..c4b2622b9b<br>
--- /dev/null<br>
+++ b/meta-oe/classes/confext-image.bbclass<br>
@@ -0,0 +1,92 @@<br>
+#<br>
+# Copyright OpenEmbedded Contributors<br>
+#<br>
+# SPDX-License-Identifier: MIT<br>
+#<br>
+<br>
+# Configuration extension images may - dynamically at runtime - extend the=
<br>
+# /etc/ directory hierarchy with additional files. This is particularly<br=
>
+# useful on immutable system images where /etc/ resides on a read-only<br>
+# file system, or is only writable via an overlay, and shall be extended<b=
r>
+# at runtime without making any persistent modifications to the base OS.<b=
r>
+# This is the /etc/ counterpart of the sysext-image class, which extends<b=
r>
+# /usr/ and /opt/.<br>
+<br>
+## Example usage:<br>
+# <a href=3D"http://confext-image-example.bb" rel=3D"noreferrer" target=3D=
"_blank">confext-image-example.bb</a><br>
+#SUMMARY =3D &quot;An example image to showcase a configuration extension =
image.&quot;<br>
+#LICENSE =3D &quot;MIT&quot;<br>
+#inherit confext-image<br>
+#IMAGE_FSTYPES =3D &quot;squashfs&quot;<br>
+#IMAGE_FEATURES =3D &quot;&quot;<br>
+#IMAGE_LINGUAS =3D &quot;&quot;<br>
+#IMAGE_INSTALL =3D &quot;my-config-package&quot;<br>
+#<br>
+## After building, the resulting &#39;confext-image-example*.confext.squas=
hfs&#39;<br>
+# can be deployed to an embedded system and &#39;merged&#39; into the OS b=
y<br>
+# following steps:<br>
+## 1. place a symlink into the systemd-confext image search path:<br>
+# $&gt; mkdir /run/confexts<br>
+# $&gt; ln -s /tmp/confext-image-example.confext.squashfs /run/confexts/ex=
ample.raw<br>
+## 2. list all available extensions:<br>
+# $&gt; systemd-confext list<br>
+## 3. and enable the found extensions:<br>
+# $&gt; SYSTEMD_LOG_LEVEL=3Ddebug systemd-confext merge<br>
+#<br>
+# Any image type usable by systemd-confext can be selected through<br>
+# IMAGE_FSTYPES, e.g. &quot;erofs&quot;, or &quot;ddi&quot; with &#39;inhe=
rit discoverable-disk-image&#39;<br>
+# and REPART_DDI_TYPE =3D &quot;confext&quot;.<br>
+# Note: squashfs/erofs need xattr support in the kernel<br>
+# (CONFIG_SQUASHFS_XATTR / CONFIG_EROFS_FS_XATTR) for the<br>
+# &#39;user.extension-release.strict&#39; attribute set below to be preser=
ved.<br>
+<br>
+# Note: PACKAGECONFIG:pn-systemd needs to include &#39;sysext&#39;, which =
also<br>
+# provides systemd-confext.<br>
+<br>
+# systemd-confext [1] has a simple mechanism for version compatibility:<br=
>
+# the extension to be loaded has to contain a file named<br>
+# /etc/extension-release.d/extension-release.NAME<br>
+# with &quot;NAME&quot; part *exactly* matching the filename of the extens=
ions<br>
+# raw-device filename.<br>
+#<br>
+# From the extension-release file the &quot;ID&quot; and &quot;VERSION_ID&=
quot; fields are<br>
+# matched against same fields present in `os-release` and the extension<br=
>
+# is &quot;merged&quot; only if values in both fields from both files are =
an<br>
+# exact match.<br>
+#<br>
+# Link: <a href=3D"https://www.freedesktop.org/software/systemd/man/latest=
/systemd-confext.html" rel=3D"noreferrer" target=3D"_blank">https://www.fre=
edesktop.org/software/systemd/man/latest/systemd-confext.html</a><br>
+<br>
+inherit image<br>
+<br>
+# Include &#39;.confext&#39; in the deployed image filename and symlink<br=
>
+IMAGE_NAME =3D &quot;${IMAGE_BASENAME}${IMAGE_MACHINE_SUFFIX}${IMAGE_VERSI=
ON_SUFFIX}.confext&quot;<br>
+IMAGE_LINK_NAME =3D &quot;${IMAGE_BASENAME}${IMAGE_MACHINE_SUFFIX}.confext=
&quot;<br>
+EXTENSION_NAME =3D &quot;${IMAGE_LINK_NAME}.${IMAGE_FSTYPES}&quot;<br>
+<br>
+# Base extension identification fields<br>
+EXTENSION_ID_FIELD ?=3D &quot;${DISTRO}&quot;<br>
+EXTENSION_VERSION_FIELD ?=3D &quot;${DISTRO_VERSION}&quot;<br>
+<br>
+confext_image_add_version_identifier_file() {<br>
+=C2=A0 =C2=A0 # Use matching based on Distro name and version<br>
+=C2=A0 =C2=A0 echo &#39;ID=3D${EXTENSION_ID_FIELD}&#39; &gt; ${WORKDIR}/ex=
tension-release.base<br>
+=C2=A0 =C2=A0 # <a href=3D"http://os-release.bb" rel=3D"noreferrer" target=
=3D"_blank">os-release.bb</a> does &quot;sanitise_value(ver)&quot;, which n=
eeds to be done here too<br>
+=C2=A0 =C2=A0 echo &#39;VERSION_ID=3D${EXTENSION_VERSION_FIELD}&#39; \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 | sed &#39;s,+,-,g;s, ,_,g&#39; \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt;&gt; ${WORKDIR}/extension-release.base<br>
+<br>
+=C2=A0 =C2=A0 # Instruct `systemd-confext` to perform re-load once extensi=
on image is verified<br>
+=C2=A0 =C2=A0 echo &#39;EXTENSION_RELOAD_MANAGER=3D1&#39; &gt;&gt; ${WORKD=
IR}/extension-release.base<br>
+<br>
+=C2=A0 =C2=A0 install -d ${IMAGE_ROOTFS}${sysconfdir}/extension-release.d<=
br>
+=C2=A0 =C2=A0 install -m 0644 ${WORKDIR}/extension-release.base \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ${IMAGE_ROOTFS}${sysconfdir}/extension-release=
.d/extension-release.${EXTENSION_NAME}<br>
+<br>
+=C2=A0 =C2=A0 # systemd-confext expects an extension-release file of the e=
xact same name as the image;<br>
+=C2=A0 =C2=A0 # by setting a xattr we allow renaming of the extension imag=
e file.<br>
+=C2=A0 =C2=A0 # (Kernel: this requires xattr support in the used filesyste=
m)<br>
+=C2=A0 =C2=A0 setfattr -n user.extension-release.strict -v false \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ${IMAGE_ROOTFS}${sysconfdir}/extension-release=
.d/extension-release.${EXTENSION_NAME}<br>
+}<br>
+<br>
+ROOTFS_POSTPROCESS_COMMAND +=3D &quot;confext_image_add_version_identifier=
_file&quot;<br>
-- <br>
2.43.0<br>
<br>
</blockquote></div>

--00000000000027cfdb0661a7c0d7--
