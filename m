Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24574.1796006128385373487
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 18:35:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=C9OVefCu;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=X4B3yePN;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU0kJta726794
	for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 02:35:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IeBOKkMTnQtUvHtFIIdEtBngAvJHalWkyw5WOR6DgS4=; b=C9OVefCua2KxFQrx
	i8ts2wqUgPr/rgvTHpXhPYQj6SW5CG1Fp+UI9DmKls/2YfungdGqb5ZOPXoJOU1T
	tIrzxoBeX8sgOr8v6aYx6A9a0fZzEhGPSDH51p6jrZZ7ujTUc8pApRpaCNdcKKm2
	ND0dSN1LCwWK2jDSk9vnCX6nCEzyaHoirI1arcopFbkUgq/DfUKm24C5W1ceZTaH
	jBL3spfSeWLAMatrddvRHn99gWzktcGxOAzwNEXl4itZmlfymriUdUzW4XQYUa9s
	qz8zVHa04czLfo5Ok4zWWV+4lLwBBMxtY/9ZH+tteWWS6kvNnb6sXBkpPbFg0IYk
	fOVnhg==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7c96k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 02:35:26 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67994567a44so5091420d50.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 18:35:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796006126; cv=none;
        d=google.com; s=arc-20260327;
        b=YYxeEWWab9TEQnqOxu6GqntbdKX39EmgIdeekWCvSFIKPCTjdUeeUDody73y/N3hg/
         lQULNgAxh9QyOlqoUnLH8D3RaCEjvmhoT41nx9bk3UCXjrQCayg23YIePtR8eHCea3Nz
         Iq9txMnfb71aXhEk6dBmW0vn5S2vI9pDzOtrfC5ccIFKwK5yKGL25AR4/g3UkepMWR8B
         qV7Q9FetULxX5ZeX4Trla3+EE4VClO+ylqiAaSH6YW/C4Zkw1FF0sUbBnFmWFfTwlYkC
         fMx9wwpmThKeOrQSEir0hcA2SGH+4uDqJ9onfr/wS1A3LlOwO52HmUWSFO2jUE01L3R5
         nKsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IeBOKkMTnQtUvHtFIIdEtBngAvJHalWkyw5WOR6DgS4=;
        fh=SkxJ1XRvtluOXgNL9OGllppBM9ROr29fuO4UCdCTRwc=;
        b=Uj4uzozRQ5Aqz5YtD9NpYFT6lrLqmzlIXwpFU591pGufn/pwUdfSZHHoVpuRZ2+Nr4
         YRQCy7r1ZN4dK9JpZ3rcht5kfaZeBQXVyXKoKdZ8RcEkAW6EfW1o5hIXtpo7dPnXaI0P
         usfFibJX19p21aZclS5LEBLCEw5KDjPEvUcUPbaHlNAbuj47OFD+NNyn0Vx2tuGY1akv
         WcAwtsWqWiQW4JTRfzoLbKF3tR+Nyx7/kyLsKYFgzOSgZsiSrOoItVPoNskLEWdjs9a8
         K1X3gH/ujMrjZ65lh8l51lsfQiRaEISPin+h3vgR5+Hj7xqsfAkcK8+3KPTH1M48cj4v
         /24A==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796006126; x=1796610926; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IeBOKkMTnQtUvHtFIIdEtBngAvJHalWkyw5WOR6DgS4=;
        b=X4B3yePNG3FTp6i+v/R0MD+YUEJ6lO8K9GtMUzIdYNRggPXAzSRRFsC9OWgkZ17eX1
         CxnCTp15Nc69CW4/9l37H2tUmuFvFP02u5dXm/HOAqRY00IsMmPclH4nvwKpcAjgqEQC
         ZU6gPoqAPT8JHJHRoZ4/LdAiJ6/rY/Z8ulEZcl0X0CjtDhi/QofXCPUR4Xk6647nWHVv
         5qIIT40j/ES60E7ZnSn7euO8paxsqb7m4X2naIjaq6Ms/XLNWqh4KNCXxPES4rJmm+GZ
         sWVya1hhydqjDMe9uJfnCg+yZgFok7bBY9a/K0zZ0KZpAS+FUd0/APmkX623L5ZLEOJd
         Ouuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796006126; x=1796610926;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IeBOKkMTnQtUvHtFIIdEtBngAvJHalWkyw5WOR6DgS4=;
        b=tdYhDKvq0ieDNnmGobDe/N5THXNbdifXkkKryMoHMq0rhEt8oE4/Q2AVDcNnUQ7xcD
         ivOYK1U8R0rzGLp+u1TiONNgAm6KEnqoZ5zHjGxsjsEDsJYYiMD5wqwFrgfefbbUwSZO
         6KvJDrHzycomZPQWa+9b//LA1lXFLcnlvarNGRfsPTOmMd2alNtbFYkLlR5SzSJxeUaz
         md2o9AtntoCgcYWo9RZwuzBNzbNfmJ3vPh7jBCgGqT0NNPev5YeA6aaWNBD38bsQBlD7
         NCOoZXd1PeOob1wiw560tm8HlQuuMIzkMlmhtUN7J3NUZEyf06t4DPSgofkUvPrTNVA1
         +ujQ==
X-Gm-Message-State: APuU4Z9z7MXwoH8Kl8mxOoPmcWgGxdMclr33BjzNHzWzDo3iFOx4qRC+
	yyz8rhAbuo82gOiG9iLFMs5cOQETTpR+8cvNLTqcYVfJLGIp9eeuLZmHRRYxuLsqcHKGw3HPr99
	ZHMH1yNhSPNoZwKVJtRIRrgPWs0ZFMmNWwLc53GAQXB41ojQot+EeYzkZOgPueUYvzknKC4bqRL
	HrytH+f2f0rpzuPgfKvHn7idF1PJcc/2iVzGfEmAZYGZBCgYS3mK6JXcqr03o=
X-Gm-Gg: AZFdTZdPMuSl7KAY84KxJpJzK0VTehOosSfT/zn6RuAx+oRelUH+6hD5KzyYMPfk2jr
	xeVhxaAuqI6RJT1zyq/babbLA8xyQBQLBE9H5kxWjH5du5hTBUKsJ3Cu08NozD0fCHc8Gf+Ex1X
	4TiSxXmsJOalLUlJ1CoLH6QvfP7qUWBoR+rkCuRFIedYwJLa5giiVIAlOqKg==
X-Received: by 2002:a05:690e:13cb:b0:67c:175c:df7b with SMTP id 956f58d0204a3-67df43ce16fmr14000115d50.29.1796006126388;
        Sun, 29 Nov 2026 18:35:26 -0800 (PST)
X-Received: by 2002:a05:690e:13cb:b0:67c:175c:df7b with SMTP id
 956f58d0204a3-67df43ce16fmr14000101d50.29.1796006125468; Sun, 29 Nov 2026
 18:35:25 -0800 (PST)
MIME-Version: 1.0
References: <20261106195125.102739-1-saisireesha.t@windriver.com> <20261117213849.3471324-2-saisireesha.t@windriver.com>
In-Reply-To: <20261117213849.3471324-2-saisireesha.t@windriver.com>
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:35:14 +0800
X-Gm-Features: Aa3M54rmNsh4l0DK8W8wWOn74kZufjBJTUVJ28dzJmafvOVLdyed-eo2y8jk4bQ
Message-ID: <CA+s=J=zAc53_MYWBQDMCTb4wPpbhQ8cJHifWE_5g4H-z5v2Hag@mail.gmail.com>
Subject: Re: [oe] [meta-oe][wrynose][PATCH v2] soup-auth-ntlm: Reject
 excessively long passwords
To: SaiSireesha.T@windriver.com
Cc: openembedded-devel@lists.openembedded.org, Sumanth.Gavini@windriver.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: oq3_J_9n87rAegedsCNVzvhH7faGcm9D
X-Proofpoint-GUID: oq3_J_9n87rAegedsCNVzvhH7faGcm9D
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0ce0ee cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=NEAV23lmAAAA:8 a=Q4-j1AaZAAAA:8 a=t7CeM3EgAAAA:8
 a=EUspDBNiAAAA:8 a=OFErwS78zzr7nXF_cHIA:9 a=QEXdDO2ut3YA:10
 a=Epx66wHExT0cjJnnR-oj:22 a=9H3Qd4_ONW2Ztcrla5EB:22 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAwOSBTYWx0ZWRfX5OAr2w4M7haK
 IH9iJ8/0/WRc0ORVWLByx5Oa7XmjB22T+lOl5ools13JNR7BuzzoB5Ik0kXOwsQ34jkJRyiP3gm
 YGNVSm75bG2wdm/aYyxYOrO16WAUrv0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAwOSBTYWx0ZWRfX/NsPZuSPE86h
 X1RQ8Xp5YKA6srbNJxPff8UJefC/Ght+QRR7mYh7YDNCQjtbm+x2f1wajt+vLNqtd7TUCmvWCDY
 B8DpYgr+QbOyp16rB/tcevCVHgCoTOIi4PeSHNXKlpzGSjGtkooIa8aCKIfPGzLSAiEwq51eBL7
 nQAWv7HIIsAb9gCbnxaArl7heq2nqvVEQo5B7Zc3U9B5WnAXlB15N5f6jPjo7X/OCg1Eh6m34Ou
 312jnYPHi8MeA+GWbFykz2vUaE88xrGqBQj1BN9UCq5DqMKqEXXH6KSU/ci+4AVHs2FmakyXKIi
 oIoE68cl7L2ZYn0Jxcep9JEZd5aU+MJt/2ZMwWOtV8ZyPTRywl67iZ76iw+3PxlrHTfS2c1fFND
 wqsqFx+99/aEA84ls+R7PtaumwqymzJweg1FXwZ3AuBmY3sUdga1WRngNToNy2YKQQrO82hOl/3
 0HXRBVQZLCW0rzr/fag==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300009
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 02:35:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133429

On Wed, Nov 18, 2026 at 5:39=E2=80=AFAM T, Sai Sireesha via openembedded-de=
vel
<SaiSireesha.T=3Dwindriver.com@lists.openembedded.org> wrote:
>
> CVE: CVE-2026-0719
>
> Upstream-Status: Backport [https://github.com/GNOME/libsoup/commit/197263=
5264f1d9ab1823c8b6becf921b4125b513]
>
> Signed-off-by: SaiSireesha T <saisireesha.t@windriver.com>
> ---
>  libsoup/soup-auth-ntlm.c | 29 +++++++++++++++++++-------
>  tests/ntlm-test.c        | 44 ++++++++++++++++++++++++++++++++++++++++

This patch isn't getting applied to recipe.


>  2 files changed, 66 insertions(+), 7 deletions(-)
>
> diff --git a/libsoup/soup-auth-ntlm.c b/libsoup/soup-auth-ntlm.c
> index 2d078461..08eac15b 100644
> --- a/libsoup/soup-auth-ntlm.c
> +++ b/libsoup/soup-auth-ntlm.c
> @@ -349,6 +349,16 @@ soup_auth_ntlm_update_connection (SoupConnectionAuth=
 *auth, SoupMessage *msg,
>                 return FALSE;
>         }
>
> +       static const guchar zero_hash[21] =3D { 0 };
> +       if (priv->password_state =3D=3D SOUP_NTLM_PASSWORD_PROVIDED &&
> +           !memcmp (priv->nt_hash, zero_hash, sizeof (zero_hash))) {
> +               /* This can happen if an excessively long password was
> +                * provided, in which case we don't try to hash */
> +               conn->state =3D SOUP_NTLM_FAILED;
> +               priv->password_state =3D SOUP_NTLM_PASSWORD_REJECTED;
> +               return TRUE;
> +       }
> +
>         if (!soup_ntlm_parse_challenge (auth_header + 5, &conn->nonce,
>                                         priv->domain ? NULL : &priv->doma=
in,
>                                         &conn->ntlmv2_session, &conn->neg=
otiate_target,
> @@ -439,8 +449,10 @@ soup_auth_ntlm_authenticate (SoupAuth *auth, const c=
har *username,
>                 priv->username =3D g_strdup (username);
>         }
>
> -       soup_ntlm_nt_hash (password, priv->nt_hash);
> -       soup_ntlm_lanmanager_hash (password, priv->lm_hash);
> +       if (strlen (password) < 256) {
> +               soup_ntlm_nt_hash (password, priv->nt_hash);
> +               soup_ntlm_lanmanager_hash (password, priv->lm_hash);
> +       }
>
>         priv->password_state =3D SOUP_NTLM_PASSWORD_PROVIDED;
>  }
> @@ -594,7 +606,7 @@ soup_auth_ntlm_class_init (SoupAuthNTLMClass *auth_nt=
lm_class)
>  }
>
>  static void md4sum                (const unsigned char *in,
> -                                  int                  nbytes,
> +                                  size_t               nbytes,
>                                    unsigned char        digest[16]);
>
>  typedef guint32 DES_KS[16][2]; /* Single-key DES key schedule */
> @@ -640,7 +652,7 @@ soup_ntlm_nt_hash (const char *password, guchar hash[=
21])
>  {
>         unsigned char *buf, *p;
>
> -       p =3D buf =3D g_malloc (strlen (password) * 2);
> +       p =3D buf =3D g_malloc_n (strlen (password), 2);
>
>         while (*password) {
>                 *p++ =3D *password++;
> @@ -1079,15 +1091,16 @@ calc_response (const guchar *key, const guchar *p=
laintext, guchar *results)
>  #define ROT(val, n) ( ((val) << (n)) | ((val) >> (32 - (n))) )
>
>  static void
> -md4sum (const unsigned char *in, int nbytes, unsigned char digest[16])
> +md4sum (const unsigned char *in, size_t nbytes, unsigned char digest[16]=
)
>  {
>         unsigned char *M;
>         guint32 A, B, C, D, AA, BB, CC, DD, X[16];
> -       int pbytes, nbits =3D nbytes * 8, i, j;
> +       size_t pbytes, nbits =3D nbytes * 8;
> +       int i, j;
>
>         /* There is *always* padding of at least one bit. */
>         pbytes =3D ((119 - (nbytes % 64)) % 64) + 1;
> -       M =3D alloca (nbytes + pbytes + 8);
> +       M =3D g_malloc_n (nbytes + pbytes + 8, 1);
>         memcpy (M, in, nbytes);
>         memset (M + nbytes, 0, pbytes + 8);
>         M[nbytes] =3D 0x80;
> @@ -1187,6 +1200,8 @@ md4sum (const unsigned char *in, int nbytes, unsign=
ed char digest[16])
>         digest[13] =3D (D >>  8) & 0xFF;
>         digest[14] =3D (D >> 16) & 0xFF;
>         digest[15] =3D (D >> 24) & 0xFF;
> +
> +       g_free (M);
>  }
>
>
> diff --git a/tests/ntlm-test.c b/tests/ntlm-test.c
> index dcacd74e..a8b968a0 100644
> --- a/tests/ntlm-test.c
> +++ b/tests/ntlm-test.c
> @@ -685,6 +685,47 @@ do_retrying_test (TestServer *ts,
>         soup_test_session_abort_unref (session);
>  }
>
> +static void
> +long_password_test_authenticate (SoupSession *session, SoupMessage *msg,
> +                                 SoupAuth *auth, gboolean retrying,
> +                                 gpointer user_data)
> +{
> +       if (!retrying) {
> +               char *password =3D g_malloc (65536);
> +               memset (password, 'A', 65535);
> +               password[65535] =3D '\0';
> +               soup_auth_authenticate (auth, "alice", password);
> +               g_free (password);
> +       }
> +}
> +
> +static void
> +do_long_password_test (TestServer *ts, gconstpointer data)
> +{
> +       SoupSession *session;
> +       SoupMessage *msg;
> +       SoupURI *uri;
> +
> +       g_setenv ("SOUP_NTLM_AUTH_DEBUG", "", TRUE);
> +
> +       session =3D soup_test_session_new (SOUP_TYPE_SESSION,
> +                                        SOUP_SESSION_ADD_FEATURE_BY_TYPE=
, SOUP_TYPE_AUTH_NTLM,
> +                                        NULL);
> +       g_signal_connect (session, "authenticate",
> +                         G_CALLBACK (long_password_test_authenticate), N=
ULL);
> +
> +       uri =3D soup_uri_new_with_base (ts->uri, "/alice");
> +       msg =3D soup_message_new_from_uri ("GET", uri);
> +       soup_uri_free (uri);
> +
> +       soup_session_send_message (session, msg);
> +
> +       soup_test_assert_message_status (msg, SOUP_STATUS_UNAUTHORIZED);
> +
> +       g_object_unref (msg);
> +       soup_test_session_abort_unref (session);
> +}
> +
>  int
>  main (int argc, char **argv)
>  {
> @@ -708,6 +749,9 @@ main (int argc, char **argv)
>         g_test_add ("/ntlm/retry", TestServer, NULL,
>                     setup_server, do_retrying_test, teardown_server);
>
> +       g_test_add ("/ntlm/long-password", TestServer, NULL,
> +                   setup_server, do_long_password_test, teardown_server)=
;
> +
>         ret =3D g_test_run ();
>
>         test_cleanup ();
> --
> 2.54.0
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#132588): https://lists.openembedded.org/g/openembedde=
d-devel/message/132588
> Mute This Topic: https://lists.openembedded.org/mt/122322193/3616702
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [a=
nuj.mittal@oss.qualcomm.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
