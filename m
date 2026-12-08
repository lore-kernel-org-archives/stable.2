Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696080;
	b=pZGjwhPvFtgIcCIdVnylDH64BwZwZL8hTa8kjOK90VYx+H4OUTw5xgT2cXrHkYJpBiNg
	 ShX6JanPSXt3k/SuyrU+8m1+JlqCG8825WG6P2NuWqIQsq86kNfdMzEYhIftoa7l3sfzx
	 8P2aq8qWG40m3hMTqollOQI2NiiU9q8Xh9n42oRrf7RenhdghmBko3wg+QPJvHNyRRtDx
	 dyLLfSYGiGAtpTgnlxxhLugWsdrkLVJPXLvB6SIKz6VStNlFYFeDo1UZ+O813EHD7KBoC
	 F3dM5bXoLmUEXKiCJkEyNieS+0x9eEZhhwCkktKhslRJaDkn4+1VRFsSpiUvbcby28g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XeDLPHrgXQeta2ubMXlO5JUCCTu/IZ71fKB9pXSNroA=;
	b=vhTreEv1zx7hQISayI74MaIPR4V74sJZpEKgPOr4J6laRnxPMkuDe2Lt4tQBdKgm5mSx
	 tf7X8eopUEkf7RHDsIDQnRQy51WgvNsjKarzuIwgVaK6mzwsRtgO+tBf4gzCXShqR/CFU
	 qthkQ+tkZUsPAEG+9BfmvcKeThKhvjATFbl2BvgU20qkbhxnbf/yKbrP/uKzYE1X9R8dp
	 OE05qegX2nSHsnRNrIgrPNiuiNj/WP7wVQH2sBneRHTmzFPeLKzDQpI3t27+N9ISVhvxv
	 ZlMxRKYtEpE3A3DYccNjgDxzF0mh14sRjKqs2KzceUzwzU1gdwTWLE6gjmXZsh/fZnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONgcQBdq;
	arc=none smtp.remote-ip=209.85.160.200
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E44606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 02:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9E44606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONgcQBdq
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-54af6c38092so50225711cf.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 18:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796696079; x=1797300879; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XeDLPHrgXQeta2ubMXlO5JUCCTu/IZ71fKB9pXSNroA=;
        b=ONgcQBdqEj0DHISGxXwSP53cAtBS+Iq+unzHKWrNubUdEDwKD9Rv2UZ82S3MkB1Fxp
         4lGLIxn3QR5iOdUF39vR/kS6cohaLg1OeHaDfKRuDyz/Wz/qNKvGyWidB9+zX1PdYveV
         tE72CN34bH01YfDxxTPYWZ6l+yUzQQlkJtGx20XEV8dA88bcJ0uAqQqfjfZwLfvCCgJK
         g0BQVl/+iAi2o7qxenbbwTeifneUjUfySdTuVINpkULgLRINXb4T1ubLqVZDBQjtZsBp
         FYqNXUklZfpLjfKcnQSPcEUbytPtBdV5qfYXGkeRagTp9SBNsU6gLz0o69sSB7LB1Fqf
         AxsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696079; x=1797300879;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XeDLPHrgXQeta2ubMXlO5JUCCTu/IZ71fKB9pXSNroA=;
        b=e0cS8R4aIYmCcr7wBa34GepbVIEV3E+a3j31I8Fc2udIa7QU90qsWuIZwlUUmbIvvP
         FlrX3pNpcsHwq01lxhCb95xzwSXIdo+yGRtZVq2y51SfBueELi/92c7wRkwvsHnmJa+R
         eKfhkhaeiVAOWfZgQV0jy671j2xLS+HatKR0BHBG4xNJ6gRp11srL1x/CbJWR/dHWSGP
         nRRO0CI8Rup6/ZFo4tKcHrZjTSfux2UBnLl2ZJfbTlQEGpLIFtkT42JDHRqj2yY+f0Xn
         Gsu/OFSIi7dzuO7NIm5J1p+F0CZ54CaL9dG5OGzGPXaComgbvO3ldKr6SEo4y+8pdzI4
         Jq1Q==
X-Forwarded-Encrypted: i=1; AL+hErHqHKV0tBijqq15Ka8pfVXK5tmkt3yIdHQsYkN1QxisdsxARl+2Gi4PR4cNzDloP6FquNBuJOg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/AfYTqDRnFITPoARpJQUYVy0okN6LqprKWs5NXnHe7wMmTsyP
	Aox7GHi5oia7rrcWHPhyMA48NJv+E+omgfi+jifN47X3SIsr3ZWDcjhW39O4aqzPvElMqdieMw+
	43pV7wvQ2Ug==
X-Received: from qtqv15.prod.google.com ([2002:ac8:748f:0:b0:55d:38be:35af])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1e92:b0:55d:36ca:3d59
 with SMTP id d75a77b69052e-55e3896b0cdmr181746541cf.12.1796696078533; Mon, 07
 Dec 2026 18:14:38 -0800 (PST)
Date: Mon, 07 Dec 2026 21:14:37 -0500
In-Reply-To: <20261129020508.70428-1-zhaogongyi@bytedance.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261129020508.70428-1-zhaogongyi@bytedance.com>
Message-ID: <willemb.30d4ad4cfe4a3@google.com>
Subject: Re: [PATCH net] tun: reject oversized skb head allocations
From: Willem de Bruijn <willemb@google.com>
To: Zhao Gongyi <zhaogongyi@bytedance.com>, netdev@vger.kernel.org
Cc: Zhao Gongyi <zhaogongyi@bytedance.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Jason Wang <jasowangio@gmail.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Haishuang Yan <yanhaishuang@cmss.chinamobile.com>, 
	Narcisa Vasile <narcisav.kernel@gmail.com>, stable@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Zhao Gongyi wrote:
> tun_alloc_skb() moves payload beyond the page-fragment capacity into
> the linear head without checking the resulting allocation size.
> If the head exceeds KMALLOC_MAX_SIZE, kmalloc_reserve() retries
> without __GFP_NOWARN for tasks eligible for pfmemalloc reserves. This
> can trigger a warning and panic when panic_on_warn is enabled:
> 
>   WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x111/0x140
>   Call Trace:
>    kmalloc_reserve
>    __alloc_skb
>    alloc_skb_with_frags
>    sock_alloc_send_pskb
>    tun_get_user
>    tun_chr_write_iter
> 
> Reject requests whose aligned head, including headroom and
> skb_shared_info, exceeds KMALLOC_MAX_SIZE with -EMSGSIZE before
> allocation.

Please also fix the same pattern in tap_alloc_skb() and
packet_alloc_skb(). Separate patches, but as one series.

> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")

This was introduced in commit ce7c7fef1473 ("net: tun: change
tun_alloc_skb() to allow bigger paged allocations") (ae6db08f8b56 for
af_packet and 37dfe5b8ddeb for tap).

pw-bot: cr
