Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938489;
	b=MEqaU5WZDfCrOV4EnAmGXRLgJzsdsWdSQlJTwE8b8/Hs6toJTrGERSxb7Oilb9zZqQF3
	 TssEiJwDUiNDizhbrEjUohQtcpbDe2hpJRP72JgD42KNdcHQRcKa+lThJSIjRO2ExksQA
	 WzTdN8SJnNAFc9FhLtr36s6ec+lFFZNFWHcD+oYLsZk0WMB/xT8I/gTzjNScFT8kSOk/r
	 /n6Lhx2LxFJO11JXo0lDIKl/3HJ1ZqzzwRY0beN6gzy2MzNEJQ9SW1yidLvzo3OX+rIml
	 sEdCR6RfxVlyNoG5C7xr/VqsIBiownbgv7vkd8CYIWOyYbp6CIR9S9O+o80RXFuuxBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=G+XUdA+1lzdns03XZ2y3m76IFinvjGPeEcl6FTnxLLU=;
	b=0zrqYGLydSBrYYZy9ExduVBwdu+gw5lCB8kiYnY46GdM6wWv2QxfSWmNOaVTQrVfvxJR
	 OuBq6rMtbzj66gJCyLjFz9aqz504wy0mcK+KUCCvAdwMFOcNopSGYH2tz1GJOOWr1RI7M
	 1dP0M0e0+ulnE9uXjTyr0nsaxGa71M6wpJhoOvDnbqOD/fvRUGXGGTpsOhhZl0iOz0B9w
	 iGjuKjSE8xYJFWCIsNqMOT/rnMGGIyQuYiAfYbFmxLyoPobBBIp0b2Y+nDqjfbHjsLjyA
	 hkFW+wLDPuinI77J0/vpNrqEWxlmRPXZ/U04aYFZetrVU+Fc73jZgvCK/5Z/f4x8vYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BD4yMBYQ;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96C5606A327
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 21:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96C5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BD4yMBYQ
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f146d5607aso18125ad.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:34:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796938488; x=1797543288; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G+XUdA+1lzdns03XZ2y3m76IFinvjGPeEcl6FTnxLLU=;
        b=BD4yMBYQ+8XlzeVoFHAY3odRdNyhS5SRZV87DlvccafZ6Y5WNBh5JKhbhfR3MYoon4
         bK2H6irXZ+uYmKDmd3vFR/bUi5b2CIu+sBqM5/G6UbwUc9UctY0BJvCK1/TC/Cz71b3m
         eiGpQZK6LWKQVyAF4HG14GaDVu+67/tRzRCeC9oub95m8ZFBIqSktJj4sL753LOmpt9r
         itxZRyu/MAPn4sUs/G7XGnD1tzV/+GiCStRyIQUSfrlUeCJupvoRZKT9S0FJJjUnuhXc
         I5I1pfSawP7EsqdAYa6++pLZWL1MIrsM18c4Q/UfVmM1VqPtCbuh8ZEhgqgzraxwCpbk
         ULrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938488; x=1797543288;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G+XUdA+1lzdns03XZ2y3m76IFinvjGPeEcl6FTnxLLU=;
        b=Yc9OC3J1HJgx4BM6WyPMwso57rjEn6uaA0iSGgpjpCtdPzr7yy817/j5RlXFskq05e
         MxnvkHR3hmhj6UjjnDhw4TvlDTyPJTHd1Uam2rvELK/4aWukgEhWtklxQ+AgsN2a6vZE
         t8ZuUwjPQDS5H+UBT2nKz1qnuAcziDoQW12Xi9e6RvEz0JvkemgivLAD+H3sa1q7i2+F
         fM2/Xd6wAC/WPTCnfsNQ4jjiUB7CISBKeTfm4En9cU73GDbVt7IkVLsoirlyHHoHhVCG
         QXJdw0C2Qkxg57aoYI3PmK9Jkv8+96BCAg1zC3KgIZHgG+kdHJFutBOUQy9WF3aYEyNT
         hV1w==
X-Forwarded-Encrypted: i=1; AL+hErEBZDsSvo7bRg9OFtB/QEFsh+LrUVKZBOfh/Wsp0DW4W+neoqxu7JnDIiLEX5GuDg2/qpPX90s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtIiVuLBC8D+upiTr5cLAzhZ0ckZ3xMm6o7KMmM+fVeod5mEts
	4zUEmmCUPOY6KQxfWXXwce0taScpTsMO4jZ1xzYQSlJ289jBfikMvIsaNQXAC6wz6Q==
X-Gm-Gg: AZFdTZfAWvrpx24tHhz1WyUAkPUHZxyuKAXAXn8aR2zCme8ZZBxWn72Qi4qdb8p0ZtQ
	rR4DJOJk8GCegJmF110msg2AggTguXvYWgD6sPRNJPhduLt93pSXTXTD0PKb9fyFZucqrbH6G/M
	G/OcxfZ+/HeJ5zKoEpi8sITyyvdsZzOniX0EUKvuw7tjvFGVs4nwaDU14CyZlncYFNmEV2/aZag
	JvTVPKxLVbRAe6mhxwVQAq8SsC5KBbhOsasjx1N1iay++jVrTH+WoSQX5sqWuSnppu3At0dnyXw
	f3POfyAscNF+db8QNGmFpf+QSQdxBAbV1tibHDmeF7jJPH5UXTFKqn3YIyIRZpZFCPDW1U/pmXl
	srcZVSHAV4Azf1e5Fw6SiYSgGP5nVbsYklsMlqEX0zrLZ+4bJVG6t+tKMjEVJSHZz0K5xtIFCVR
	ODuDm7gy+SUidnGW+QZhoDBu9Cx/O+2QAe1GyX5SBkq60QMHAtpx3vuTieMH7sBbKZqnsdbGwOi
	1yRikpV3x+n5wA6Yiid5nyo6AUZOvy0txxlianeEqxdtLHCbWo1v5oOlav3EzPjkruWWa3x58r6
	mPT8q+2JUdBQPV9V90rwLClMgaA7yI2fvldDNvyA48iATsVef12npxHEh5+l6aFzV6rZiaZNMqC
	6tdPB++mapuW1M+3z+OsWf+IxjnLGNJs9gc8Nyc/CcLyKIWIWOau/FFAVF4h985L+PDB6bpyHBt
	b7LNW5rxCcd5j5aWoSPuSIvW9uMH+yTx3IasGBwZlZzkXeHXVVxKOjCmSGKt8NLE+5k43k02Vp6
	ENOOl9ng4ZHhkVsvxuIEToLG0kkW0jrNjpQqBI=
X-Received: by 2002:a17:903:2443:b0:2f2:1120:ffbf with SMTP id d9443c01a7336-2f47ce3deefmr854915ad.2.1796938487822;
        Thu, 10 Dec 2026 13:34:47 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc207f8asm323043a91.11.2026.12.10.13.34.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:34:47 -0800 (PST)
Date: Thu, 10 Dec 2026 21:34:43 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	FUJITA Tomonori <tomo@flapping.org>,
	Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] rust_binder: check VMA bounds before calling
 zap_vma_range()
Message-ID: <axsa8zKq1Ic_uGUm@google.com>
References: <20261201-binder-vma-lookup-v1-1-5e8b1150975b@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-binder-vma-lookup-v1-1-5e8b1150975b@google.com>

On Tue, Dec 01, 2026 at 10:19:27AM +0000, Alice Ryhl wrote:
> If userspace partially unmaps the tail of a binder VMA, the shrinker
> still finds the shortened VMA at `vma_addr` and passes an out-of-bounds
> `user_page_addr` to zap_vma_range().
> 
> Currently this out-of-bounds operation leads to zap_vma_range() printing
> a warning and doing nothing. However, this warning has a TODO to replace
> it with a WARN_ONCE(), which must not be reachable from userspace.
> Another patch series has been posted [1] to fix this TODO, thus, check
> that the page falls within the vma before calling zap_vma_range().
> 
> Note that Binder doesn't really support remapping or punching holes in
> its VMA, so we accept that pages in the VMA aren't reachable for removal
> by the shrinker when this occurs. But we must still ensure that it
> cannot be used to trigger a WARN_ON() or other bad behavior.
> 
> Reported-by: FUJITA Tomonori <tomo@flapping.org>
> Closes: https://lore.kernel.org/r/20261201.110643.1613182710699989646.tomo@flapping.org
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/rust-for-linux/20261130230914.739923-1-tomo@flapping.org/ [1]
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> ---

LGTM,

Acked-by: Carlos Llamas <cmllamas@google.com>
