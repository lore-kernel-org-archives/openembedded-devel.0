Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71279.1797931773853342534
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=NfQTJIjl;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=N2+KaNl+;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BK9b610053
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=d0jlOQeh77f
	rj2SxeODFLul3eWXUcmkXfE7/wIcuMJk=; b=NfQTJIjlcbMmq9s9kl9T/YoWw+g
	w+XkrPsf/jbmWgwvndlBJ9UMtmXWlVyRDoEKwym+BwGLH2vWWoF4o0IBw19gCBCM
	YTR3IQ7Mj6P5Fk4HiSDi0dbopDre/iNIBAPKFCkeG9oB9+TQIIQ3cMNRRBFJSDYz
	vJ5uvtjQ+26TQBUYiBuAHvoqN2y7u0HCiyyFCuhhvxxR/cL4izI4hMbFkQUk9kMn
	PU6vCEQFR8pLqH+gnG8f2D8p+oILGh4Me21H0pFl6KSPJUPoWff857OpdiBil1jq
	zKGm8Bcj7nhOxc+DKOk9jkuSGouL9Sl/BNyy2qJKgM9v0WnroJdaAo3AHxw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5t91gu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:32 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b587df8d13so106936c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931772; x=1798536572; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d0jlOQeh77frj2SxeODFLul3eWXUcmkXfE7/wIcuMJk=;
        b=N2+KaNl+t2NwHs1yp3a8DbuBzMewcT/0Ce+VhB5DLBtZ+kdta6fwYGnyd48gYrVZGg
         bQ51wE1BhBNGV2r3V0nr3/+u6JVPhlZxHCMFpsm2xZri8JS5wt/kGhkRnJHqsMFzkpvE
         U4w9dMsh6JHDrr+P5K7KpYL0w7QGDUQMP49IEk9IXp1KLy+2mcg3KGLHbhp9bmqwO+Wp
         iDIcntZh/9eHbRhK5VRZxUkMigm/CbTnXddbFhQuOa7AXYSQrgblqbNk4iwOQL9sCmzU
         2XAoyJ0zcbrHVvtO4dFKHJXNu1nx2pyw2mp2sO/zwAUJm0BzThkkkJI5Z+1VBcOKyDmp
         OHvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931772; x=1798536572;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=d0jlOQeh77frj2SxeODFLul3eWXUcmkXfE7/wIcuMJk=;
        b=w6anIELKfJXCc/fZTZtAMzHjOpzh6yIeVyMTPLWZa+SGjGSFf9aZlFwge6PyQXQwih
         QlKDsY1cs//c1RSN+636EtTRHrjWpRAnfIHC0kmksGgDyQ9neAZH7ZxgGc8YO1ioNNla
         YGu63hnYFGBFIn5XHCqVWzpaOjW5eWbCH7xWhVFJyRZWQKrRGN2gnUYtw93FrM0o+MXJ
         iuQp5/JnLoBmX5eenrh2VOg8ln1Ngt0S7N3rhDpVpi4dONmc4Zm9lOngTrEjUcpL4Z2p
         ys07IfcgUmYp+gBdoFkLsYMlzMQsi5YpAj/ESlRPkU5/4OsA6kVLd9gG6cWCOiFYogas
         tzgA==
X-Gm-Message-State: AB4q+uGQwkffDyKB8kJigJSh6Pgfjf+Co2rTjRaa0M7emyrp3ecPpgZV
	H9d90c83GH+HhHQUAX5EIvZGZjas4yxCk6c+KqrrdY5XLy/jHZa7yVm+LX0WZKz/dcZ//H4B+aY
	AhBABkZ7rTCIRv1H7ZTlJ9hNjoi3hNoy9aPMvyIQdcUCBOze2mTAaXKitCAjFtSg3ecnUMC4vK3
	f7kslCaIQBCv6MtwwlUQEhew==
X-Gm-Gg: AZFdTZfNP86DcTchBpeE+DRN1EJgzwhstBPC7k4/r3itF8HDZHdKxtzfcGSOCQ1mpoB
	Z7o7oe+rQL7cept9PAy29kZNIOhmGB+UtkoxC0q19Vc31guzx+JIKLqkSXowHydxt0fc0oeodx/
	o5+Kv0RT6jEcLZpIhSo7hW2tAA8swWDcMn55EaUba7buCmffDLuCz/uxeYSaWOTUCk5+9h4gWkL
	pERCCBx0/6yUN5Ozi7kbe8IkhY3k6egEmF5jTQbOXoWwdVpNB5k6N+Ga6Emd2FoDjCx9qYYHVsz
	nOS4niFKPD1wfthi/rXjkLdBNXEh2A1RvYglCl1vXhVZOC08jDOtbr4ixGKvcNhsER1yhpXoTI2
	b9Jv22oxQZ38+pJ4ckI1RXFbIZI8jpYRqiAT6WsvbEW3W2lxFqpsxG/JsnEePfmA/IsgIxGcQE4
	8OlJ9DphhxuFD9+6I=
X-Received: by 2002:a05:701b:4512:10b0:1b5:c305:2f72 with SMTP id a92af1059eb24-1c9aff44dfdmr1347797c88.0.1797931771818;
        Tue, 22 Dec 2026 01:29:31 -0800 (PST)
X-Received: by 2002:a05:701b:4512:10b0:1b5:c305:2f72 with SMTP id a92af1059eb24-1c9aff44dfdmr1347775c88.0.1797931771264;
        Tue, 22 Dec 2026 01:29:31 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.30
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:31 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 23/56] volume-key: Fetch the release tarball from Debian
Date: Tue, 22 Dec 2026 14:58:19 +0530
Message-ID: <20261222092853.1254691-23-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a42fc cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=lViJMyulAAAA:8
 a=XEQRnViFAAAA:8 a=EUspDBNiAAAA:8 a=Dlm_3KUceWO-LMpojhIA:9
 a=vr4QvYf-bLy2KjpDp97w:22 a=gb9IC-u5QvZuJU0a8fSk:22 a=1XHicvQM08eBGpD5cucn:22
X-Proofpoint-GUID: MrLaDOLUrDZM-hm1Y3Hz3xm1cUkmVPvY
X-Proofpoint-ORIG-GUID: MrLaDOLUrDZM-hm1Y3Hz3xm1cUkmVPvY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX3TyoTH2pLZYp
 MZE/GK1wMDiuAeJ0LNfJvngZ16gyhlD+xroJ94HB/42HPLa1cf4wUluolsv8zAL4+5QwADkdDAk
 xm5RtVyNGeIMs+DwGa1XiSTzRdgSsVs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXwuRUPTtAjNtd
 /Qwt8mbFHoDcuRZQpK9g17a8yXt1tIhts/jj9R1fbcwRH2M33tgpjT8utyOZAVWB3h8FpPwIP2j
 YGaYl2QdPKPr2BTUJiGBtl0Ch+ulqw5MLsmUQIE1Mh7xas8Bg6OLIEmJdQI5VnkszqpVwu1lbfH
 ZJQha7YVj+CjT/pSSqLfPMkZVJv/SAV+Xp2fpZbFnAKenoX+6vb9/D26vjEEdyWrC/33Xnj+ggC
 KLyi7c35KHu/bF+lQTFcv2E/2cPWNYpUqp3fT2ivLcN5DOhgqcT3xiiDdIFcio3jMuqO247UZsK
 Zr0yYpKGYeL5n/4q1EuL67HKKaLdUkUUEzcAag1+75t4yLdCJsqSIQblHeEfvTC518BT7Li+YHs
 DWCbMznAwWclHRrvUzXe+Tk80yoWygzAKq01XiF1KuSMEpya9TBlY8XVKgyW8x/+VR3pPbFOWBN
 k2Qzw4+UhWbztPoHyNA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134819
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

releases.pagure.org is gone and volume_key has no new home. Debian's
orig tarball is byte-identical to the upstream 0.3.12 release, so fetch
that, and check upstream versions against the Debian pool.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 5b3a54296eb58a79e236746650883809a261f451)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-extended/volume_key/volume-key_0.3.12.bb | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/meta-oe/recipes-extended/volume_key/volume-key_0.3.12.bb b/meta-oe/recipes-extended/volume_key/volume-key_0.3.12.bb
index 01215a4b25..1964ec9ae9 100644
--- a/meta-oe/recipes-extended/volume_key/volume-key_0.3.12.bb
+++ b/meta-oe/recipes-extended/volume_key/volume-key_0.3.12.bb
@@ -8,10 +8,13 @@ HOMEPAGE = "https://pagure.io/volume_key"
 
 LIC_FILES_CHKSUM = "file://COPYING;md5=b234ee4d69f5fce4486a80fdaf4a4263"
 
-SRC_URI = "https://releases.pagure.org/volume_key/volume_key-${PV}.tar.xz \
-"
+# releases.pagure.org is gone; Debian ships the unmodified release tarball
+SRC_URI = "${DEBIAN_MIRROR}/main/v/${BPN}/${BPN}_${PV}.orig.tar.xz"
 SRC_URI[sha256sum] = "6ca3748fc1dad22c450bbf6601d4e706cb11c5e662d11bb4aeb473a9cd77309b"
 
+UPSTREAM_CHECK_URI = "${DEBIAN_MIRROR}/main/v/${BPN}/"
+UPSTREAM_CHECK_REGEX = "${BPN}_(?P<pver>\d+(\.\d+)+)\.orig\.tar"
+
 SRCNAME = "volume_key"
 S = "${UNPACKDIR}/${SRCNAME}-${PV}"
 
-- 
2.55.0

