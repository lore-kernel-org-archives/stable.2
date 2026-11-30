Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796065639;
	b=sQw0VyudhL+k/ZJooMynot6PeeuhGzE8kNuTDpGhglgD+Ew/ED66f5rJtFaymVPFbUBu
	 NTdI4icbdqzEQ67y05wEvsItB+HagKo1JiXquPxF+LoEG8jw8PgLv6x8YtCx7PAAmcH/B
	 PLrTDy75i2LPKCnUA08UT4ogTG8I2Q4SnVzx6KENUWKwc/+6Q7Y6ltwAR12WE0dpzYo4m
	 SC+m51OyyVSUM8tIe7JcVTd5O157uyP/9D6q2GP/tf5qjJC3eND2+wxCbZQFbACLMCWzQ
	 vRHASE/bbLcqcA/Ev8NLkqKiCsyncKRc0foizPy8Ys0uXgUjZREfBGllb87TzTiHiNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+POZLQT+SZF3oX6SU8kJ6GdynszoPZCiL8P9yZg8+I8=;
	b=qfWfPdKPjADo5tFcCcat6KKLwEdLWLxS88CeJiNU6tD/8y/ZTdaDjcLqtEy9Qp0U62ah
	 VWYaxTuvgEQ2S527ZypvOXaN7iYTjwtVdpeyJworepXqdgJQQb4W2+OB6mChrameHqyQs
	 wjAWGZnsqXWGcPxvWFuH1UNUbJ84NaaYGJyLtC8J1s63ueYnIoFoKXQJFP97eUc20JPxX
	 ZMMozJDpeodqdlXPjKGGyXmuLlu2vvxM6yKYgKNcru3hOKleGMakuMRr+HJn5ycOIhxES
	 j0zFdsjQnSfVHN5ELNt10Rj5x8uysG1BgOxNEjypczXx4EM6BWCfArOpYU1x86Bm2VQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ZQmZc2Ol;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA77B606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 19:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA77B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ZQmZc2Ol
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso5666407b3a.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 11:07:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796065638; cv=none;
        d=google.com; s=arc-20260327;
        b=jmD7D9tqRmebv5ZZtPeVcStwnbx+G1x9PdoCXRMlsST9bW8uPOLObJi3HJt/FLFi1t
         KYSPWIV1qmOQjxSPJo1ZTgjpNcuN2FjxFfIJ7jRnN7y89Gxpk3IiWh9nL8048SJtldEo
         htV2zfOV5ZRR9ae5+BaCUyrk1zEbm7/M0Sh7X2fZFkcpPTg7e2lgD8WZuWF6qCLfco+d
         MXVd1tKjOE7siF9A9Gr6pGQQsxxBMtV82ruD6gxAGyhXjFx9KSRfCxV2woSGTsaI4/ot
         MfY0dfRerVOwl9hynerpIBBOsAd+nD21xBhSCzuDu19e8Qu1yrPdH//EPhxh5470fLcj
         yRtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+POZLQT+SZF3oX6SU8kJ6GdynszoPZCiL8P9yZg8+I8=;
        fh=idWT2xO0oEDyAoyde6lx07nRbcOfXRmDamsIw02raEE=;
        b=PUQeiwT371WptE6NUnKIzhMxVER/wwfCCrVyP1lOOphj4ReP6/+uxGS62Ftc6e9zlu
         1WRi45ulztVnzZg578dXCy4RoUzJAdog/cjqyinE7WYiD+m6WLDJ+mgBPfewRitDnrBD
         w+5/Y6ScaGErBr8y18mMJcSjj/K2fQR1H0Ho+/loMM8uHeVlAdGKKHA2KJYiDX2qYbUA
         uuOYdd1uGRwrpediyjQoet4Ag8ePXcF6g1Hhl+el/HOom1PdEcPlJvl63kx0Q8WJBnhv
         s6QkPtxxAiewNyjQJzHKL6Os4011a3lyJ40XmuwSP7vzRQGuIhRADC/5Qll2gQaDLug+
         aU9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796065638; x=1796670438; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+POZLQT+SZF3oX6SU8kJ6GdynszoPZCiL8P9yZg8+I8=;
        b=ZQmZc2OlIvr25TDnQTfgr+RY2gfAnhPyMGXpDJd1QEq98g/UiyXEA1N31Whl12Vfdm
         WxJFbqfoMrKRLTtvJZgcUNvSSmBY6PLbVdjKADAqP7IQ7pg7/oih/E24Ni/U6CZ2suu8
         ULG9vhSS6OROaqigzMq4S0ceSHvSCnzCmEs1E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065638; x=1796670438;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+POZLQT+SZF3oX6SU8kJ6GdynszoPZCiL8P9yZg8+I8=;
        b=W2I4rvAd294xKgj9sd/wa7GSyFoMIDZT/3xhHm2jlJ5+Ib4RO6VornYDdc7WsGP0O0
         4++IWAt7MJyNR6i9QrNLGX1bigCAMCnxxrSRZT4u1AIoV1SLAKk9Xi5dBAbwe9p+jW+b
         bJmGgocIjbXk30a/zOYfOPg9Du5wXb6vdq3gacYMTn8S7ooyLnGAGtwn11HMP8U8xfpJ
         tWk4U3KF1WoYRQ1Tr9pitvTBYTA67+TZhk5FMf0RtJVqGOUSE2OC6cfiQV3mmBCKTyK8
         muB/FMadyNQ2QIpPH3cm7VEkqIfY3TA0BpBp9cBlqC+d3L3++mlVznvAT2wU3IA8Igmu
         F5kQ==
X-Forwarded-Encrypted: i=1; AL+hErHO9Hc29G5d4SJKpsi4xOEqvSrh8M/LgaQuQ8s6hKzEQVXEwxY6nYO/eiK/H7ckF0jzh9a5FkQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pBwvqNx8tCHIKlK53Fp4pPUyMFa0Pqhmp2xbLaj3hcRRPW0bU
	v480olVMKEeWtDNIgDJaLGutKcf1JOETppkOV0AKZk1eiMZ2MOVVQjeCjYpKOR+Q60zjlJUWXy5
	sJN9mNxH77twcW2Bc4gQ8bJ/iYAFS2EPBTkght3vI
X-Gm-Gg: AZFdTZdfMr+FP/m+ALBeA4VCcFO340cDsZ6yFdOAfmqnk6AjxE2w6VUeZzZCn3gYZz4
	uOBEa6CeJEooIVeoqQIUx+NOOnJ9E0K+ipsRN/234+/xcqg5P4WiMQ7EJwhaiY1xPSo3Rv/7cFH
	XSsdQdbOE4ZdmWUNO4Ag6qOLoSLlqs2LyXKjt5zfhjMHkPQYvHL6MrgvFfHSrXI7hDhgQPjnips
	w0CD4TBO47VlR7mLYa7pFK8JBQKxMu646g22xOrtBN00V9Y/gUxUBcOHYSifAgQBAjwy44xjTos
	5FJ39uIYKJKxsR/99V9DY32uMrK9YT3YM+WCG8Z9/uzWazvV+uf0yo4z2zPGQ6NH9SX/Gk2MzBc
	m6nH8mWncawQv/FZvl/fDeK8Gn1yhAPL6QXvcPUrxCmvA9Y9fPhWeU3ufPam/R8prKcFJfMazUl
	o8B1vRpnX9U+JhxXdV+9FUiN0I1OgrfL8eX+nfe+lOyChIkOA9jCvRwq6X5UysvtDuQDAQ+yELd
	REXehQJBg==
X-Received: by 2002:a05:6a21:4c0c:b0:3e1:4e53:4e7f with SMTP id
 adf61e73a8af0-4014dd5d533mr25474393637.27.1796065638122; Mon, 30 Nov 2026
 11:07:18 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130123028.516696-1-jedrzej.jagielski@intel.com> <20261130123028.516696-2-jedrzej.jagielski@intel.com>
In-Reply-To: <20261130123028.516696-2-jedrzej.jagielski@intel.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Mon, 30 Nov 2026 14:07:05 -0500
X-Gm-Features: Aa3M54rie3wamKf8ddRvxgNUtMtMJVhqqI-e-P1BrEBEWEiK6HEQwOo8Ce2R4Zo
Message-ID: <CAM0EoM=9R23KtjWKPjZ8Ynbo2q02ESwrseHGO82uWXgmCkuSFw@mail.gmail.com>
Subject: Re: [PATCH net v3 1/5] net/sched: cls_u32: fix linked hash table
 refcount leak
To: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com, kuba@kernel.org, 
	jiri@resnulli.us, edumazet@google.com, stable@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 7:52=E2=80=AFAM Jedrzej Jagielski
<jedrzej.jagielski@intel.com> wrote:
>
> When a new filter is created with TCA_U32_LINK, u32_set_parms() resolves
> the linked hash table and increments its reference count, storing it in
> n->ht_down.
>
> If u32_replace_hw_knode() subsequently fails, execution jumps to the
> errunbind label which frees the node with kfree(n) but never drops the
> reference on n->ht_down. This leaves the tc_u_hnode refcount permanently
> elevated, preventing it from being freed when the hash table is later
> deleted.
>
> Drop the ht_down reference at errunbind before freeing the node.
>
> This is a forward fix for currently dead code, which will be uncovered
> by the upcoming patch "net/sched: cls_u32: feed u32_replace_hw_knode()
> with correct set of flags".
>
> Fixes: d34e3e181395 ("net: cls_u32: Add support for skip-sw flag to tc u3=
2 classifier.")
> Cc: stable@vger.kernel.org
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/patchset/20260807100356.1083774-1-jedrzej.j=
agielski%40intel.com
> Signed-off-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>

Reviewed-by: Jamal Hadi Salim <jhs@mojatatu.com>

cheers,
jamal
> ---
>  net/sched/cls_u32.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/net/sched/cls_u32.c b/net/sched/cls_u32.c
> index 91f4e6458785..c544c8e4e876 100644
> --- a/net/sched/cls_u32.c
> +++ b/net/sched/cls_u32.c
> @@ -891,7 +891,7 @@ static int u32_change(struct net *net, struct sk_buff=
 *in_skb,
>                       struct netlink_ext_ack *extack)
>  {
>         struct tc_u_common *tp_c =3D tp->data;
> -       struct tc_u_hnode *ht;
> +       struct tc_u_hnode *ht, *ht_down;
>         struct tc_u_knode *n;
>         struct tc_u32_sel *s;
>         struct nlattr *opt =3D tca[TCA_OPTIONS];
> @@ -1221,6 +1221,9 @@ static int u32_change(struct net *net, struct sk_bu=
ff *in_skb,
>
>  errunbind:
>         u32_unbind_filter(tp, n, tb);
> +       ht_down =3D rtnl_dereference(n->ht_down);
> +       if (ht_down && refcount_dec_and_test(&ht_down->refcnt))
> +               kfree(ht_down);
>
>  #ifdef CONFIG_CLS_U32_MARK
>         free_percpu(n->pcpu_success);
> --
> 2.31.1
>
