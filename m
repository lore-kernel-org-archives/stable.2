Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134921;
	b=bPuGePnfT8qmM5BfYnhqcEv0Z/PqhjdiXMIgaRJdVFWQlJoiP3ZBx5gFJ6FEfXdnNC8V
	 sO7MVRyyGCz2sT8e9raQmM//8CRdrnH1ajNyqgCCwyf3H9YFdzxH3APAkCsSxzsp7T9G/
	 Tpx1UIez4d3ntr8YCEsldFW0IHaK+3asNhyOxrUhlctVn/WVnSVYxtbe86sgoWO83/q1o
	 IAXO8ldw5klAGnBOYzJeIWs3YFCL/+rQBLxBcxIWilSeWLq+VgnHSO/+kwfUa895jGwQX
	 SI+UHwAnFyCtj7hrX9SWYeaXe2d9moIMd3uAXGkmeRAUnorEld1D/16biWsIr6DDFHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=B9x573TBH05PrLLEdKZsYYoq3mb9atz16zgp3pZRFA8=;
	b=lAHFK4mVKK4wp1SSJTFIAC3gTWE2SxoykxnNfW9Vha7eUvRwNoxSR//hUX2FzsOOZ6Nj
	 eg3MMiaVMOqqGaXFn/SVdOpJCB0YXc3lIn2I8jTeZOOoiPmIlaQ6vpfTdmsxU9E4H+TMv
	 rGmOiG9g0jA9YEiAE1VVTymRco9iHl/puQP/XbXGBp62ZSbwu6iPkhi71CuzQVpWDE0k1
	 7svBL8NgnpmRyqaZsEA5RCgKzTxFdM9OTuhLJrxWXid4WYNi5FuF8YRjbNgmXllPeZ1yI
	 TfIg7vTk3zNGqGX747UkZ8FPKN+bm7e8j0mYCnEiYDkn4Z5Aj/DyIxXd3UBu3BwyrHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Wj/JWKG6";
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA73606A681
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 04:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA73606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wj/JWKG6
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37d7so101258585a.2
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 20:08:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797134920; x=1797739720; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B9x573TBH05PrLLEdKZsYYoq3mb9atz16zgp3pZRFA8=;
        b=Wj/JWKG69DsGPcqhU32KH5ngQVAxUl7wguaJkQfm1ffPLSIzWIloTVuZiWuZdCPDRw
         MQcOwgzVFIxbgA0C+rwu2LK+SDDKGvRpPQTu3wN66HCq7dVrxnbjlDq1Xw7tdB5fjKnp
         X9Njd4wrG5zpmUSYOBVmZMtLfcGVnwa989btzcOzeV6zxYUCQq3OZNE9rqB5zlh6nmon
         QY1rwO7AQiXklbcGNSgyYBWgIS8YuMgjadEdbxoqREn/z506Z3excbT0fy5EaL9koKdH
         W2UWVTUNm9miN2FnJBufK+jAOIV6e+P98YHMSboZwLB4HMv7dbhIXOEeyXFHp6iO9+wg
         WjQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797134920; x=1797739720;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B9x573TBH05PrLLEdKZsYYoq3mb9atz16zgp3pZRFA8=;
        b=T5LEjAcofK88UwNNhjg5DIaOqkLLiIs68sYbJ85a7qwupyMhIMP/Vlvgrt21Tue5Jl
         UA7Slv4+7aueI+I9Yg/yWkkGCCZcYZl4oU1wW5fOjTOkcpk2TgzPxg/kp1PC5E/8ZE0c
         p8fJuygOiK9f5dOHvei7IIKdTaeUHGoY+Ik8lydnyy3NWYQQ4z44KBf21e4MSFx5ofht
         B574XtyBAg+J8FG3rCvuIMTRRRguu6ZlLjaWdxAnYV6fpTBR3dOqXAySV5MokA1e+3Rl
         8DaWHlqGQt0rLkDitmuUfgLnoG5FTPQGoHr6/ee6CTXJRmpawvl55FhoM1nMytSNi4N6
         ahig==
X-Forwarded-Encrypted: i=1; AL+hErHlaT53qcPGSu6SpfaaaabPy9Ev5HKAtKK36Ib5GJvhKakQ75fLi6t6cw2gXrbljj2MPoCwEr4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ycnRIgifOmohk0+1dkUmvuDycWSf+6nLHedegZDuFyP+h2TYf
	BkYWpUuKaQn0naIaLTyPwa/9yb9iuaIbUtaoqdXZgMZI9fvV8FL6JwIP8W7JjuappMxfktcFthk
	pK56K/OAHZw==
X-Received: from qknpi35.prod.google.com ([2002:a05:620a:37a3:b0:94a:d13e:45c5])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4502:b0:944:a46:5c1f
 with SMTP id af79cd13be357-94b00276643mr470603785a.40.1797134919651; Sat, 12
 Dec 2026 20:08:39 -0800 (PST)
Date: Sat, 12 Dec 2026 23:08:39 -0500
In-Reply-To: <CAMr8Ngr05M4bD_PbgLRYBNAkS2VAK8uYv7J3VBXj+BEdyS99fw@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CAMr8Ngr05M4bD_PbgLRYBNAkS2VAK8uYv7J3VBXj+BEdyS99fw@mail.gmail.com>
Message-ID: <willemb.76fe6f67aae4@google.com>
Subject: Re: [PATCH] net/sched: em_meta: reject out-of-range INT shift values
From: Willem de Bruijn <willemb@google.com>
To: yealux <azaalijani06@gmail.com>, jhs@mojatatu.com, jiri@resnulli.us
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	stable@vger.kernel.org, syzbot+7721fa414292e0f5af61@syzkaller.appspotmail.com
Content-Type: text/plain; charset="utf-8"

yealux wrote:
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

Do you have a more traditional known identity, per

https://docs.kernel.org/process/submitting-patches.html#sign-your-work-the-developer-s-certificate-of-origin

Also, please resend using git send-email (to avoid line wrapping) with an
explicit [PATCH net] or [PATCH net-next] tag so CI runs.

pw-bot: cr

