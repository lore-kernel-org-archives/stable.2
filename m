Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796066713;
	b=FetW6R/NRtdjhdG6Q3nmG9TE4ZchZjXBZjWvdPetd9PiXzmoxsfnB2BNF5La0+f+gwU9
	 I7vy6BOUQ8jIrtDMyDUcoO1a00b4qH3WrAfQdeQkSNwt+WTICzzetMK8Osv7X1t4usD0p
	 kKQ5+0P+NLm1VBeI6u/AZiPF+fnAm43MXNkPDXuTe/4NMwJ4saMv+Yi1zPrDFi2u613Mu
	 unxzpNPOtUZmdlKgXP6kGWwgJ7OTeMsS4QzEDd7JAzgc4W0S2J3Qk9QT9liuy7Qj6aUIy
	 cIhYlkIQw00bnysRHCP3R6VBKsEX5hsP1NAgu6MbCQ5F4Pyxn8FVrWosRmTZxS0CW7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gt9FAjNUeTNSrzbf3ngYD4eRcuiSpvIH6TJUnF34nYI=;
	b=eIJV+KoQvxMgVqYaIIX6K0KSAdSGXXkuSqGwnzIuWNRD9Ue0l8foQ2eFx243tUwC/Jib
	 38uUsuU6ty+ZCiMA8rfPUXAACFZtyr/VrhNV/Q7QuRYKmOkD9xiYWcO7wlNCZ6ZJKqRLL
	 8tJOx9WE5t0ArmhM64jgpszbU8TH6eq3S2Qu+nc1lAq2D9umwnum9FWNvTqba4/FQM6md
	 ZRSZQY04lBRV8rcFSBBTDoSg/2dnyn5Oqr8eylmIRpIhkSTCys/7dcxuVM1k6cGfkOhd1
	 11lfjdZgf92bJxF91JUy11B+V61gwRtcWZVir9syxdo5T/fCYQ5TlZY5YSzIZ2B0Cyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=LtFKL8oI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6C9606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 19:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A6C9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=LtFKL8oI
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8a05b210703so5095104b3a.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 11:25:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796066712; cv=none;
        d=google.com; s=arc-20260327;
        b=fHYFlovrWQoQ8RjIzZ965xgRs5M6jEHAef6uXHvFFgAlQu18pD081nBotNIvT8Wyub
         lu9txFCl2xtGTzU4ZwCdqJ6SUBUtGFpuPa+jzOzwhO9HlejnZfqRfPGI6LIx/hBZwlQj
         svo91E/UpwVStS5wm/3VlWqo1pusm1DM0Pqx6+ikD1bE9xZEbs6hwsxh/zEXvDNWXuNs
         WvZIa8LRzJUoyp/R3CWFnQg+kNwVxIHsEHv1kOMxRMcjf87NbZ5xtVhwGHGAjwymfqJ3
         tHOjFp5iAqqP8wK/HuO8lvmmShe64T/49N3FpqrFxpab0SRwR+2RQFE1I7ykJ2ngYGE4
         jUkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gt9FAjNUeTNSrzbf3ngYD4eRcuiSpvIH6TJUnF34nYI=;
        fh=P2Bsu1kDAtWDun9mF7+BpujELxL1vEIa3D6bW3WxHAU=;
        b=h1ZJfAX0RmaQkZ0ch3ViKJdh6qmgA4JSU5kevXGhumTZ271mAQB6Tsa5CQuywjWHSd
         nMFmYPdkIFFVVqRUPgTajdQ4TDsaQQH8jL0kZmhsitPDPwEhPEzTVAd/b2LivJ2Kzddo
         dR9frH2K3GLwxnrfPCqa1AnlYFLIE41q5WPxQaohjNQEenxkuYV+1raROayGIPdF6N9q
         BKDQWBuFOcV+G/IISyZ3a2YaxzPXo6cVu/Hc27I0PMxrOuwG+mGGfbrdpvIZkUyt52D4
         o+vnlHfYKpQfqsTf4XFg+Ln4k0mtMVuWH2IDrLWN2xxkRNE83fO2bt3owBUs3NYqBnMP
         eP5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796066712; x=1796671512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gt9FAjNUeTNSrzbf3ngYD4eRcuiSpvIH6TJUnF34nYI=;
        b=LtFKL8oIgY1qcjJgb4f881k6glVw+6+4K5SSST5d2bFdDEViky8T6bPCLx2tas1c5q
         421heohqeOvxwDIPRcWuxX3iWubEpbtZs8niZGIGbQkbys8K7xEYeC7RCrPp6CLib4rT
         1YKgJTXUhNNHCPrGmqJ4lKMPXi6Toqx8WDsSo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066712; x=1796671512;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gt9FAjNUeTNSrzbf3ngYD4eRcuiSpvIH6TJUnF34nYI=;
        b=V4koCiitUHP2/USJtz4qIHFTMdKajhPdGkkPskoUxwxQIJe75LtmiNR+0I5F90132g
         KHVtkXaZjUqt91spPGu861G2Nyl5Y32LvHbfG+AXQWJVrKGt1e3z8qzaxZIZFku683Dl
         nq77gpeWpHrjxQEbpgKN9FgHWgKHzIQKqCYJVdSLVmRKaVmWp+UgH8QIYhRUFDt3frX3
         We99gvbNeyTqORigDDF4DRgH6EIfNrPoYUUNt8bqxexKsUoUQQrs4/CaeJBqwHNV280e
         BjuhBCuAadpgF9mgiJ0ytOIGa05sKc6ZIgw/7hY/kGCgIT4sv+R/CYBo+RhP+7vmXLxj
         sbrQ==
X-Forwarded-Encrypted: i=1; AL+hErHT2RFtr5gJkFtA0iOBFqk3wMjB0yABVBbh6k5eRj7rZ7EQ1l5QS4ZKCXUtEafzogALubjzOnI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xk4emY5W8jS2A//fwixSrlJ/eaWwr+KzIb80c6XkQftLFB2Tj
	oFvLvBKclgD2LY4nsanP8UWy7FEc9GozG79XtdgoGYIzBMvtZ49fTIOuL4uxfdskOIS9k/yWOfA
	/ivIsy5ZC/xM6gUsUmj7Q4C1OtvgS7uUvU5eAO7/C
X-Gm-Gg: AZFdTZfT+b++RFemEvWR4maF3+2da1lhskktakhsWI4uCOqpS59be/ObhoC7VM5YMcy
	JKGGrpb81/X+8u0NwGJ0QGTwffmqpCMn3L/X6ZIamIwWZPtG91kQ6HAQtodD60ZPQAMOoseRUnS
	z1GnPW5Dt6Rxt8nmZaSfBos5byshi4WS1+9b4Bo5vsWXpyFzg5XNwvJrwV0oiaWlgcBIVvcSzlh
	F9PZCBuV+5Pk8q8fWz5KkWt2DfN3Q7rvICbjg3V8lR2hGXP1Pxfl6g/jd9X4E2urNOkQcHOelip
	hhg1NqL4JkEzbAqV+NPqZ07JuibnzIDErE9Wz2bQcTSChqhmD1C0P6dSrFD7DbAy9Ws+PW9UPTG
	dDDR0ioNLNo0EwFGeFmN+8BmDt3eKMOCXEk0mAB1ITghMV4VaI2FUtRmzG+Qb/7Q9bEizkXBzYa
	6wiPHg93owPL/bNtismhlezR+0DUaTd6dOyoLz/Fk/rzULOWNxV6m5AKWTFFA7dKLfHS+pvnMfE
	JGr2J1/SQ==
X-Received: by 2002:a05:6a00:2d96:b0:890:e6dd:52ca with SMTP id
 d2e1a72fcca58-8c87d228520mr31219851b3a.47.1796066711797; Mon, 30 Nov 2026
 11:25:11 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130123028.516696-1-jedrzej.jagielski@intel.com> <20261130123028.516696-5-jedrzej.jagielski@intel.com>
In-Reply-To: <20261130123028.516696-5-jedrzej.jagielski@intel.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Mon, 30 Nov 2026 14:25:00 -0500
X-Gm-Features: Aa3M54rPPy7eZXQ48xejtTK3D3cWXmoVjz90mOoK5RM-RU1ZqrhLQw-8ooFy2Ns
Message-ID: <CAM0EoMn0ypGEWHv0M9bMFxnZE30-qXNJ2fpo0SFwF9=ORb5kSg@mail.gmail.com>
Subject: Re: [PATCH net v3 4/5] net/sched: cls_u32: feed u32_replace_hw_knode()
 with correct set of flags
To: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com, kuba@kernel.org, 
	jiri@resnulli.us, edumazet@google.com, stable@vger.kernel.org, 
	Marcin Szycik <marcin.szycik@linux.intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 7:53=E2=80=AFAM Jedrzej Jagielski
<jedrzej.jagielski@intel.com> wrote:
>
> When trying to offload u32 cmd by adding skip_sw attributes it gets
> ignored and it cannot be correctly processed by HW and tc_cls_u32_offload
> struct which is then passed to driver lacks skip_sw var enabled.
>
> Encountered the issue while developing ixgbe.
>
> u32_replace_hw_knode is fed with the TCA_ACT_* flags (bits 16+)
> instead of TCA_CLS_* flags (bits 0-4) which actually stores the flags
> parsed by tc, so tc_skip_sw() always returns false. This leads to
> ignoring some of the attributes which meant to be configured on filter
> setup.
>
> None of the TCA_ACT_FLAGS_* is actually used within
> u32_replace_hw_knode(), so there's no point in passing them.
>
> Other classifiers do not put TCA_ACT_FLAGS_* during filter setup.
>
> Looks like commit 695176bfe5de ("net_sched: refactor TC action init API")
> shadowed the local flags variable which used to be set with
> nla_get_u32(tb[TCA_U32_FLAGS]) with the flags as the new function param
> while not replacing for none of the u32_replace_hw_knode() calls.
>
> Because skip_sw is now honored, "tc ... u32 ... skip_sw" add/replace
> commands that previously succeeded (and were silently skipped by the
> software path) will now return -EOPNOTSUPP/-EINVAL when the block or
> driver cannot offload the filter.
>
> Fixes: 695176bfe5de ("net_sched: refactor TC action init API")
> Cc: stable@vger.kernel.org
> Reviewed-by: Marcin Szycik <marcin.szycik@linux.intel.com>
> Reviewed-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
> Signed-off-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
> ---
>  net/sched/cls_u32.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/net/sched/cls_u32.c b/net/sched/cls_u32.c
> index bf4dc4244b84..48c581d6830c 100644
> --- a/net/sched/cls_u32.c
> +++ b/net/sched/cls_u32.c
> @@ -956,7 +956,7 @@ static int u32_change(struct net *net, struct sk_buff=
 *in_skb,
>
>                 u32_bind_filter(tp, new, base, tb);
>
> -               err =3D u32_replace_hw_knode(tp, new, flags, false, extac=
k);
> +               err =3D u32_replace_hw_knode(tp, new, userflags, false, e=
xtack);
>                 if (err) {
>                         u32_unbind_filter(tp, new, tb);
>                         __u32_destroy_key(new);
> @@ -1194,7 +1194,7 @@ static int u32_change(struct net *net, struct sk_bu=
ff *in_skb,
>                 struct tc_u_knode __rcu **ins;
>                 struct tc_u_knode *pins;
>
> -               err =3D u32_replace_hw_knode(tp, n, flags, true, extack);
> +               err =3D u32_replace_hw_knode(tp, n, userflags, true, exta=
ck);
>                 if (err)
>                         goto errunbind;

skip_hw is still not honoured.
u32_replace_hw_knode() and u32_replace_hw_hnode() only test
tc_skip_sw(); a skip_hw filter is still handed to the driver, can pick
up IN_HW/offloadcnt, and u32_reoffload() then skips its removal on
unbind so the block stays offload-in-use. Please check both on
!tc_skip_hw(flags) (cls_flower/cls_matchall do it themselves), or say
on-list that it's deferred to the existing follow-up)

cheers,
jamal

> --
> 2.31.1
>
