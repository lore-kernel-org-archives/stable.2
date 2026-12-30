Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642934;
	b=R3kYNpfWlJUBKd9hJ2P5mk2qNvoLB+/iyar0pB5kDd0D9zQP3IcWDYDOmB0QME110fFZ
	 MgjjDmHSlcbmxOBMB6jOGOVQG+EmEhRTQXiPvzbbBWuk/5DhfetTMz8LdbTUMUkuSlFjD
	 gQzqULEOvSeYDiIOLA8AWeJQRBOTihbLtst0ldTGdI/w9wnagjdyb8xpu8ukKENsHkVfT
	 HovKYzG9f2iRpqQ3QfjU8t7XgDHjzCjazXic45LQgWQmayiuuEst85KBDFoQe9flgJtRO
	 bE3tmXtmUtpaBkAjZUKJnR+lk96xQAUTBajPrgjX7wtSjoeC1vdmwuEnUo3JXjOhnkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6IlJzQmao8EkDBJDZQak4kTz5T6LecA4+EAFRVu7Nmw=;
	b=eMmgeGjnAUr1mDnB6nhLcLIlQmi1WDBw2GnUF2jPW7fuCpeH6up0/LI186PaQDXQM0Ux
	 uMYzLOOxmi8RJYWl+MvjLTYCRasK9e5ulhsN79wvIa3QkrUiBZnuABFN3i8fjLdEFA+w9
	 4z5AuP2gfAJRilkLRAPzdRDl1DfZJQHeg3vQ7yF6uiGIyEusb/6lf9xUdK5zagfWuA8aH
	 kY4ScF/EaDeiIy0AjelIE1wCi4Fmr55QC+CYhfr20gbNTV1h59V6uviIXGaOtr+asMsxZ
	 sObJmsTdQ1O2vulR4Q2JZ20lT1PwCUz6iDq85Ynyy3qbAs1wAla8VNPU2hyraz9EFuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="jyay/zgK";
	arc=none smtp.remote-ip=209.85.222.70
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F47606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 15:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jyay/zgK
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a370e77cebso2166744241.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798642933; x=1799247733; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6IlJzQmao8EkDBJDZQak4kTz5T6LecA4+EAFRVu7Nmw=;
        b=jyay/zgK3WL14d9XPSlB3VazdV1CgxRk/mWW0oEV0isqg9NvEngvM9eoljj6NqpNDC
         0YC8ZLoNnIRzA4zXHoKgvbeMzc4GTeAcokVup1q//b1DCEpEPznZpS0BDVPMmF/u29Iy
         uM4Z+bmxLqGsClq9P3Wy/a5Yq0cX0CFqRKMix7BI1IsZNSvsiIYDWxjykt285w/tD8w0
         4Yaa+QtyK2wIKFqFwv7RxbDvt+uWTSun8mRY1RXXYtxR3Od8ct2jUaeuvlXn1qo91so4
         kNFYgYFV/06iGaESMlmSmof5v4hP+6KYoCkIfBHWG+yRB6+TNVrrAeTqebkfgSZ+hEI9
         zVUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798642933; x=1799247733;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6IlJzQmao8EkDBJDZQak4kTz5T6LecA4+EAFRVu7Nmw=;
        b=Rv+WVPwjPM1I9wQCJW1U1d35+iTq3dF5P/JDz+P0HBqdb9B5hA3juWELZktddxwDCb
         csTmjiDsW22w+L9kkcKp/cmzkY1jyHU4n0BM3kKjFGdOVV0osqOL1jc0nX2VKQxCFCl5
         9JDSZ7dnABsc+MijBxcGtoZgwwdhHYfboQ3hVpa4NEfVg9jeHjeVD51CsuQmfwf2KkwX
         mSO2s5gD7OrVvkoV4dfQLevI+b49cDMQZQ0emeglOKIJi8AFuuSykE+1tFo+8mTXDXOA
         YkZpS6PhDZnKhUcntVkO+3OwRXgZ4GFm5EWAHgUMxV1qZX1JWIL8N778o+Zs3LYYfdXu
         yLtw==
X-Forwarded-Encrypted: i=1; AL+hErGqih0GMzKCPd23m7A6U61PMGUoyTZepH2i6yoUhiDBXJssvOaRTChXAVGjm9g7DGINDY+y9d0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMNpQfPQ3v0oqm8mH4G4wYPmdThtcqYlAn/P2Y5+rKhqir2dXl
	T0WHO+T5LTtBvXjw0FSS9SU6574UjqQ4hizVU+jFfZZxjG7QYzqZ4bBQZyMg6NSHKRq28FLar9X
	5ibM/Pj61jQ==
X-Received: from qvbbu15.prod.google.com ([2002:ad4:55ef:0:b0:926:4f13:d8e8])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6102:2914:b0:7db:27aa:d702
 with SMTP id ada2fe7eead31-7ddbffe6206mr8684974137.8.1798642932687; Wed, 30
 Dec 2026 07:02:12 -0800 (PST)
Date: Wed, 30 Dec 2026 10:02:12 -0500
In-Reply-To: <CAMr8NgqbkRi==fiVqz2FpvO=uxvcyRhBHNu1k=0fjuYCwztUnA@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CAMr8NgqbkRi==fiVqz2FpvO=uxvcyRhBHNu1k=0fjuYCwztUnA@mail.gmail.com>
Message-ID: <willemb.37829786257@google.com>
Subject: Re: [PATCH net v3] net/sched: em_meta: reject out-of-range INT shift values
From: Willem de Bruijn <willemb@google.com>
To: Azan ali <azaalijani06@gmail.com>, jiri@resnulli.us, jhs@mojatatu.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, Willem de Bruijn <willemb@google.com>, horms@kernel.org, 
	stable@vger.kernel.org, syzbot+7721fa414292e0f5af61@syzkaller.appspotmail.com
Content-Type: text/plain; charset="utf-8"

Azan ali wrote:
> The meta ematch stores the shift values from the userspace-supplied
> header without any validation. When a packet is classified,
> meta_int_apply_extras() shifts an unsigned long by that value, so a
> shift of 64 or more is undefined behaviour and triggers a UBSAN
> shift-out-of-bounds splat.
> 
> Reject such configurations in em_meta_change(): if either value is
> of INT type and its shift is >= BITS_PER_LONG, fail with -EINVAL so
> the invalid filter is never created. Reproduced with the syzbot C
> reproducer: UBSAN splat before this change, clean run after.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Reported-by: syzbot+7721fa414292e0f5af61@syzkaller.appspotmail.com
> Cc: stable@vger.kernel.org
> Signed-off-by: yealux <azaalijani06@gmail.com>
> ---
> Resend in plain text only: the first v3 copy was rejected by the
> netdev and stable lists for containing an HTML part. No code change.
> 
> v3:
> - Rebase onto latest net as requested. No code change.
> 
> v2:
> - Resend with [PATCH net v2] tag so CI runs. No code change.
> 
>  net/sched/em_meta.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/net/sched/em_meta.c b/net/sched/em_meta.c
> index 48bdd77df..608b78c9a 100644
> --- a/net/sched/em_meta.c
> +++ b/net/sched/em_meta.c
> @@ -936,6 +936,11 @@ static int em_meta_change(struct net *net, void
> *data, int len,
>   memcpy(&meta->lvalue.hdr, &hdr->left, sizeof(hdr->left));
>   memcpy(&meta->rvalue.hdr, &hdr->right, sizeof(hdr->right));
> 
> + if (meta_type(&meta->lvalue) == TCF_META_TYPE_INT &&
> +    (meta->lvalue.hdr.shift >= BITS_PER_LONG ||
> +     meta->rvalue.hdr.shift >= BITS_PER_LONG))
> + goto errout;
> +
>   if (!meta_is_supported(&meta->lvalue) ||
>      !meta_is_supported(&meta->rvalue)) {
>   err = -EOPNOTSUPP;
> -- 
> 2.56.0

The patch still does not apply:

Applying: net/sched: em_meta: reject out-of-range INT shift values
error: corrupt patch at /usr/local/google/home/willemb/src/kernel/netdev/.git/worktrees/del.11/rebase-apply/patch:21
error: could not build fake ancestor

pw-bot: cr

