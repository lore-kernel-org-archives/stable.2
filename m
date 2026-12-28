Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798487163;
	b=jg6NC3SvFduMiaT0oPPRr+gPrq2o1WMVIXTHd9Nal1I8IzXZX0AVQq6wWSMtGY/ajBgy
	 8f2FuLrF1QASsL41twr611UVfuGb1UBC8HU3pFz6NfRNdMXGj9R50gepiI5dwHcWvk8BG
	 L1fFscwwxd2xeidt1PDE+cc1MGYT1qWCUnlMhGrloXBqXW43uUuxXSTxW+mxhBmimUZgQ
	 rCvSE32RLdpCbsycxBBRHpBfjmSEv6BCX6f2mcaNyh2kGLFO0i7d4jPD9CMw5PiWSKvCp
	 YOqAhREoE3KT/hJlvd5ks6h+joQSMbPulSgyHjZVVrEM6BFV0+48fqe30PEn28Ac3dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OIwi18XHp+frt3d739Q3b3Mtow9OpEvuF3/RBlOPg64=;
	b=RQV3RAhj2ydtbj+l2EOW/J/IYuFt0HBsJGsAxM3Q/RBVpUwbtPyJsbfHRwQjJB73uJDB
	 IP3f6ASsEStviR7K7Sy4VtIHG0NUWjVaOWSV8VTiq6KUK1QyTfpyLi9r2mwxKq6GT33e8
	 aUat7YAuFozEsk4hA8hbxo2rEiPUl4SBMZZmTkcXD9guXuy+kLsHfdVardS+phn29+ElK
	 kvxWfV1oy02Yml/ffhAAk7r/Jzm8cVCLoMEk9ZPR7+Opc2A4ZHxU8Hj2Cd0jyocKg6quc
	 daL+QHfYAROi83W72tSK8q6vXFGxnDEJgtsxP/a5IHIxqtbF/aWYHQzDz5ORLohUpjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BncpAxKc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED13D606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 19:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED13D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BncpAxKc
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-866146dc791so4384087a34.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 11:46:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798487162; cv=none;
        d=google.com; s=arc-20260327;
        b=Ql2Bpclo5p2TOG2Kf0UxvHISHKGpv0G0o2HaeIHofB1BUhLn57Ap6WxVbu45WoCm9l
         WWlAtrUWgVHeydZwKEjF8vRXLHLvEnBmlMBg4EqtpFDaXf8e6CDiJSf+Lnw1PASURxQa
         5Sqaywt3XCYGv8c9PhzPPPDyvQa6eeDwP+VZz7t+JVsaq66WEOWYhEDHAW3hSEQJS0K2
         Vd5RA+mrASkfTSj0kGgjSsnl5lLwAmkkYGh6Duu3GJV/szlGtD5u9UruMQYN/zrIxtBF
         sgvWpTklUFnfZTtTvA3+VLrFMT9B4MRjSxdoU2ApRBMdIOj8JjWi/3anCwi0Do0vB7wl
         8Ikg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OIwi18XHp+frt3d739Q3b3Mtow9OpEvuF3/RBlOPg64=;
        fh=NNMJEAj4U4eLjQPF6RR59GHgvOPCgGIVqI3Sf+0v6O0=;
        b=jpLS08AzKRbzlKRgZiISmVDcpGS+ofbMwN7/WXbuIzKVkex+D+MfJ8ybe01UPem++P
         m/BHNK7e/93GKIm0LyFGKOOTfXrC21vaMfCkmJLo7gep4isG1XUXVV3qf89nlNJBpWo/
         bIMh5ibTL06BwJewU0deuqSEex+u0NzhhGoBCyevPk5ZvN7lvGulksV4QQzaktePvUZ+
         9/j4tL1X8oGVhHNNkQNiyVYV5ZYEZyuuYVeoVHQUmWoKrcOdYnXEKZuboMbcPGJ1MmT2
         c7rHRFznYfpzivqG/C+jcv3+YgZTIR+wsn4sJvK9FR6I5nQ+3BneSuav/PWY9yHY4NL/
         B/Tw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798487162; x=1799091962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OIwi18XHp+frt3d739Q3b3Mtow9OpEvuF3/RBlOPg64=;
        b=BncpAxKcEgojJ1smy2f/l1j/1FC5tryRVWe7B9utx2sA/Ra5wF650goqRohx3VS9cv
         mUO0VxII+wvufLbEVaqT9SXm4EljBWmYFzC1kmoL1c2Be/Vc7m00RQxhOA4odtLcVWAA
         FEfIm7w0B0r5pWlpkkW5/ebvK/ApSIOleh07RHVfHTEh1ehFWR672jAbjVcO5Vz0gktA
         n4bQXV1+BvysPTh6HN31VWYlk49qW2YJsa9cefdVC+S3FkH3WfZkfGQPQ2TfDDDpT250
         VJGOoQdyskf1jvBV21MEUFtW+t9XyWPHfBHOwvXCc8etGtzxNt9dbwFtQc8FNzui1YIX
         Ow8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798487162; x=1799091962;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OIwi18XHp+frt3d739Q3b3Mtow9OpEvuF3/RBlOPg64=;
        b=qDxW73vcMrbtJJXSLv8F56JmuyT0v/XHajAVp6JJQJkeOywza5AK3cTXuggIHZ8lZN
         ms2+tO2nP+nZJ0bS/URoB/KbyPYtIn2UL7VfwhX35YlXxTuyzLk5RDMDg2jVhkIQsAXc
         qqw9y8SlUST3rbo11fNo22GMbTszMH1thG5lH5Q1EeX3ti7Kmj/qwLINaClOVR1A05s/
         u55RCCUz08RARwdj2VYoTfKOyhYM7CuxEMRQL5z3s5Z+I7Kz6HMPmWpnBKSRkd0ePawN
         z6TNN5G8Z4T8OgTnMSmLoed8bqE9kIFLh+uoBunExnn2ASbPMAAYf6mNWuKSy3runX6e
         hBXA==
X-Forwarded-Encrypted: i=1; AL+hErHM9cBgaa0CuZD2lR16ctkMDOMfm/FOjmjHYnZv+eWvvw3Wrau2jbQatVm2y8+y/YUvHwv+Ig0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5hOxFV102+S87YTG+SElPPaMJUy662BU7a+DCwMgeDEc1sPtl
	QKB1MCxRSvXgbWnszwn1c068LcH3KRclbqXJBz62eqIFZPtjk1xFeOR4WcCdaZVN4qd5AlwR/Nv
	fAwltIIobIkx4yK9yCAgwO02sr2NtaUsqH0zvGwrQ
X-Gm-Gg: AZFdTZfBpGEFNFsUyOW+69gvFEqLlX0paoEPqZm94lOOhZwLcmXeYe8mByYwXnP9dWf
	5E8Yk63uIseltgfVnSTfNYGHKeV7YJDjeuz4If1JtYUtKLNCiBP0XoEEzOsxLglQmD5WZq5IA1Q
	mL1SUaaYSbA/pOXdd01FyxJEuJf2eh0r0P2Z75ZXUnGz2TryNK2HCG3imTCMtLvnP/OpzubosdW
	Bn5SqzDifsIk3z5D+fatgzwa2Bj/Xzf3bJyxEt5DU7vXIg+jqstnFUkITgfqvGBl5BrhObtqHAJ
	exSpfnwtLWEhqkUTTMC2h2J41GN0EGcvECXrBJElSnSMyf6HSStVxaHmJmK1mJHiaJ3DEVEXIT9
	hxuX4T4XtN2YsdFdban0fyqOXx02qNCvvL8eSqGv79FHmmMdEInX8ygDWCJmUDssJVAt4cJlkYZ
	BCUjRqL3melbpD
X-Received: by 2002:a05:6808:1246:b0:4f1:5068:b93b with SMTP id
 5614622812f47-5892cc7a78dmr14261086b6e.14.1798487161273; Mon, 28 Dec 2026
 11:46:01 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALzBnUGvtb=xTSPQAvQzaNgct0YnTxuU60w2ETpgVq_TbrSY1w@mail.gmail.com>
 <tencent_77B3291DAE3F6DA12F73315C53EC01514E0A@qq.com>
In-Reply-To: <tencent_77B3291DAE3F6DA12F73315C53EC01514E0A@qq.com>
From: RD Babiera <rdbabiera@google.com>
Date: Mon, 28 Dec 2026 11:45:50 -0800
X-Gm-Features: Aa3M54odZGh-mPTdD74kUV3zenHnkeEDPSgBpvJ5r7_KoE1llX4rzsjrSHsIJvs
Message-ID: <CALzBnUHJ4Wa0_09F7BeuW4E8GA-1-N-PszSn9sU2Pa5x_fExUQ@mail.gmail.com>
Subject: Re: [PATCH v2] usb: typec: tcpm: fix the SVID used to resume Discover Modes
To: Zhang Hewei <memoriaru@foxmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, linux-usb@vger.kernel.org, 
	badhri@google.com, gregkh@linuxfoundation.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 6:27=E2=80=AFAM Zhang Hewei <memoriaru@foxmail.com>=
 wrote:
>
> tcpm_vdm_discovery_work() repeats the step of the Alt Mode discovery
> which was interrupted when the port enters a ready state again. Two of
> its steps build the Discover Modes Message with the SVID list of one
> entity and the index into the list of the other:
>
> - In VDM_DISCOVERY_PARTNER_MODES the Message goes to the port partner
>   over SOP, but the SVID is taken from modep_prime->svids[] (the list
>   reported by the cable plug) with the partner's svid_index.
> - In VDM_DISCOVERY_CABLE_MODES the Message goes to the cable plug over
>   SOP', but the index into the plug's list is the partner's svid_index.
>
> The SVIDs of the cable plug are only discovered once all modes of the
> partner have been enumerated, so the plug's list is still empty when
> the first case runs: the partner is asked for the modes of SVID 0x0000,
> which it did not report. The partner answers with NAK, and the NAK
> handler moves on to the next SVID, so the modes of the partner SVID
> whose discovery was interrupted are lost. In the second case, unless
> the two indexes happen to be equal, the plug is asked for a SVID other
> than the one whose discovery was interrupted. If that SVID is in the
> plug's list, the modes it returns are stored under the interrupted
> SVID, as svdm_consume_modes() takes the SVID from the local list;
> otherwise the SVID sent is one the plug did not report, and the modes
> of the interrupted SVID are lost. If the partner reported the maximum
> number of SVIDs, the index also points past the end of the svids[]
> array.
>
> Both cases are reached when the port returns to a ready state with
> mode discovery in progress at that step, for example after a Soft
> Reset from the partner or from the plug, or after tcpm_ams_start()
> refused to start the DISCOVER_MODES AMS because a non-interruptible
> AMS was in progress and the Message was dropped, which is the
> situation the discovery work was added for. The first attempt of each
> step is built by tcpm_pd_svdm() and tcpm_handle_discover_mode(), which
> use the list and the index of the same entity. Do the same here.
>
> Found by code inspection.
>
> Fixes: 205dc9cb39f5 ("usb: typec: tcpm: implement retry mechanism for Dis=
cover Identity VDMs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhang Hewei <memoriaru@foxmail.com>

Reviewed-by: RD Babiera <rdbabiera@google.com>

> ---
> Changes in v2:
> - Keep the assignment to msg[0] on one line in both cases, as
>   suggested by RD Babiera.
>  drivers/usb/typec/tcpm/tcpm.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.=
c
> index bf7fd63..a7703e4 100644
> --- a/drivers/usb/typec/tcpm/tcpm.c
> +++ b/drivers/usb/typec/tcpm/tcpm.c
> @@ -7401,8 +7401,9 @@ static void tcpm_vdm_discovery_work(struct kthread_=
work *work)
>         case VDM_DISCOVERY_PARTNER_MODES:
>                 /* Not all modes have been discovered yet */
>                 if (modep->svid_index < modep->nsvids) {
> -                       msg[0] =3D VDO(modep_prime->svids[modep->svid_ind=
ex], 1, svdm_version,
> -                                    CMD_DISCOVER_MODES);
> +                       u16 svid =3D modep->svids[modep->svid_index];
> +
> +                       msg[0] =3D VDO(svid, 1, svdm_version, CMD_DISCOVE=
R_MODES);
>                 } else if (tcpm_can_communicate_sop_prime(port) && tcpm_c=
able_vdm_supported(port)) {
>                         tx_sop_type =3D TCPC_TX_SOP_PRIME;
>                         svdm_version =3D typec_get_cable_svdm_version(typ=
ec);
> @@ -7434,10 +7435,11 @@ static void tcpm_vdm_discovery_work(struct kthrea=
d_work *work)
>          */
>         case VDM_DISCOVERY_CABLE_MODES:
>                 if (modep_prime->svid_index < modep_prime->nsvids) {
> +                       u16 svid =3D modep_prime->svids[modep_prime->svid=
_index];
> +
>                         tx_sop_type =3D TCPC_TX_SOP_PRIME;
>                         svdm_version =3D typec_get_cable_svdm_version(typ=
ec);
> -                       msg[0] =3D VDO(modep_prime->svids[modep->svid_ind=
ex], 1, svdm_version,
> -                                    CMD_DISCOVER_MODES);
> +                       msg[0] =3D VDO(svid, 1, svdm_version, CMD_DISCOVE=
R_MODES);
>                 } else {
>                         goto unlock;
>                 }
> --
> 2.39.5 (Apple Git-154)
>
