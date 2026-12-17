Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471594;
	b=yXqW52Bh1D9fYrzztMb9jYk++3vZ5I3rf8d/nySNqUCx/mxpYTkd/bTdkgtCirhDxmFT
	 1kGBBUv9mSXE/ieRO87DPUka6xesWHKCHV0SxQRQnTKulD9aD/bp4kRcBz/XOFKyl+kyD
	 Okdix1+v7WyHdXVlkfKAICIUxZ1eiSP/p7/XlzpWVxX+F9NfVmzO+kMMZp2KX5IwbrSzM
	 3A4KJLm9isNEXRkvSvql7jfTv/54msYncIWylPPjuyMGzXPobaCQa54eFWp3z0VsnKkkY
	 g1M99gZlf666gSpkxUboxyVATXwt9EbzhV/KRnaXwEGytmWNyKQq1I6NGIkr4iXOFcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oeiIb8LZfAHPmjk9M1eLOODUDgrj+2Hx1kTlafh0vfo=;
	b=YcBBha1/RwgdWyrm/vERHwMNHMKohB+FUdjOr4ukvQhe/H9FKdPrcWyLKxjUOb5M2sIj
	 pDX7F1x6S+wjudd/7aMvTmJCwNVn+dKMXFjqthThJtGkXs7yeJRmv4HOH0hmZ4xlPFMzK
	 0HnFkJ49Ljbrlcm/ljOxREkmM8W0r9/hXl/fTN50B2XL+At43WHX0TkJ4hj0ItTyt65go
	 USOwpLF0wq6w4+6koxurMcTVbeHw7t0ndussOH1Zc2CAU6/ypGHMT4F2frABIOBrDRRIV
	 cf8wXFrmXyX7eXpZCjoOhdxCvXQeR+qW55wvMxdFtDr6YQbSocXWMT/gwqFQfOP8c3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CoGEA2pe;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3727B606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3727B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CoGEA2pe
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844e383so55062685a.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797471592; x=1798076392; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oeiIb8LZfAHPmjk9M1eLOODUDgrj+2Hx1kTlafh0vfo=;
        b=CoGEA2peOoZd0lTlYRlFF9/OTnaEyNbBm4zvQ5ZsxNOmWlktneGKRQURwsWTSWQOX/
         /1LJUwkKtYJao5EsJxdzcECqqDGsm0Aqd8gaM4hf59f96NpoLVlX/yRkFKCVi61tlwy9
         huUAuq1MsLRfTYicxx7cDhQd/XB86vr36pdmMlLxurAw/Ww2YfcBvoVVuYbOHfORi17t
         3g4x6mv3MZ+vaV7K5YJ2XYghjYoRr6wcLAydZfQaqX411AkybJTClwPaeeBOyohf0JM2
         kyd49ARUEWufhJnihv1HsxSAjxagw3K7srRkKVavuni4Yp9jJ7RK3mttYg5t7cp0Tbr+
         wE6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471592; x=1798076392;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oeiIb8LZfAHPmjk9M1eLOODUDgrj+2Hx1kTlafh0vfo=;
        b=uNrTQjYX8fiq0YTc9MElh5VdoSWJeeqjMvjpHP967WKx0ORFwOayr72PzKPqM35sCc
         c0M0VOxO+5LFcIlAdfwlJGVwpPI/BU9n56VfLjuu3z8Yx/9hpI1G628WwaXOk1URQBrL
         vkJqMkLVslhbbUUb08a0Qx3RU8j+zysi0jA8CR5uDn9r9Dy2Y3tkrcy856PLjkpDL3hl
         bIU0Af5cqP3FXMmv8EpRstkb50LbD0tMQoxFwwtr82K07JNASsH3O1gAKUNdgsfJkE4J
         hhuSKR5FxFaefC/iBdgY7s2m6NKuRkjRfGXkcprIHoBz52puA7f6W/y0TUPXV0EchC1u
         hdOA==
X-Forwarded-Encrypted: i=1; AL+hErFLioGJcBZjH+m044AGKlgc/+hh4mU8TvLWC1NNdCbZxW6DBb7PrMfmheqKGE1+KpJ+CumcfaE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxgCyPT79B+Aj+cdHNUJRwF9fyv3kWwtsVz4b9LA/nbR/pqzkK
	iKY9OkgkCHpzeZ4Ec/AXNUac6L3brhJkZtMcuPrck83Zk/Ieh+vLKKnGu0Pm4Aqm9vVUg1GJqZS
	sfVcLuN2xYw==
X-Received: from qknoq16.prod.google.com ([2002:a05:620a:6110:b0:94c:6592:233f])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a99a:20b0:94e:31fc:28d9
 with SMTP id af79cd13be357-94f125d1f70mr25045585a.53.1797471591951; Wed, 16
 Dec 2026 17:39:51 -0800 (PST)
Date: Wed, 16 Dec 2026 20:39:48 -0500
In-Reply-To: <CAMr8NgqzxwjCOwhphuW9D=4mn38oeYB6jmdLL-x=DaVuseuvCQ@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CAMr8NgqzxwjCOwhphuW9D=4mn38oeYB6jmdLL-x=DaVuseuvCQ@mail.gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217013948.627421-1-willemb@google.com>
Subject: Re: [PATCH net v2] net/sched: em_meta: reject out-of-range INT shift values
From: Willem de Bruijn <willemb@google.com>
To: azaalijani06@gmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, netdev@vger.kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, stable@vger.kernel.org, 
	syzbot+7721fa414292e0f5af61@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Sun, 13 Dec 2026 09:23:38 -0600, azaalijani06@gmail.com wrote:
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

This patch does not apply cleanly to the current net tree. As a result,
the NIPA checks could not run. Please rebase onto the latest net and
resend as v3.

-- 
pw-bot: cr
