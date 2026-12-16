Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444226;
	b=u3jhca0kpOXzOeIMT6Gnw/FhEyjggvtXm+rE+lPMoLUztl8Zfweaq4O6G/met6zzT0rm
	 AB4YAvVGOcW2O+UNxNtlB1Wfq56QVWu6GJiGFn7B1srEJYSYR7SEZubYYvkShk2OAcBN8
	 l8e9PQhks+VxbBeBoVC7PQnLMtDdzLfU2QHHWpCTUyty007ShnVuo9gUNDGdS0vq35bc+
	 ZYLIET3j2+u/gNRS0blo7hlkyvuhjvG7t5OvHv6v7XYA43/4XXL9EXWDSqg96UGF+XLYM
	 D9ZuwWdLkljT+OjQl/ZWoPlXpPSsXw5qluwAvifesmKzQvwx5gG9uhC4a28GLncZZnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=DI3B3gIJV0MP8j5n/8GiNtfvmUPhTJANi1BfKIsfC54=;
	b=g9P2ujgGAMU99bX8y7HLef/N64/UeA9aYn880F4NQl+18IP4pMMUFnamZZT/HSOC5TBa
	 lf/9fQ2lyW2WwIXtyZkOGxtTeU6ZaZ4Rk97nY6rDeVOvj9I2S2LB5Lyp+c6e14+IzxaaT
	 F0aap9HthT7vdvM+YfXmtkqecWuQK+5Yw4N+zqReHKCpAOff0NkdY8Vk6MWuftGDFYJ1U
	 MNeV3sQp0mO7UEVqGDXkYfV88N5ZjcLB11SKDQW0kAw6g3luFzNGjBa9hhZduDVKvXGFa
	 EYNwSXRiFxsHO5MEne3qKfyhGLFLHYB0uU/H3Hgj9K0RlFXmWecpsCwdPvRw5gB++8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n8rTerMV;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3505C60A3813
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3505C60A3813
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n8rTerMV
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f146d5607aso11775ad.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797444225; x=1798049025; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DI3B3gIJV0MP8j5n/8GiNtfvmUPhTJANi1BfKIsfC54=;
        b=n8rTerMVKpBfiXmW8Gnt6EfVFAk2ow+nO89re3nu05Yu7oElQoaJWPITeY3lYRK53g
         bSbN5nY9MIICBzYnBjKnYak6dX/EE5gtdf67fbSNeoZhBkTzEVW6vZZtGeVhdzmANHGe
         ZZgotQiyvTq/QcZMWGndchwU/dn5U0ugEOR6xi96xAdzsrWc6PE3nPAqVCUIPQuPUMBV
         h1bfEoKvFJ9lhQDi1g3xMWYahnnVRzc2T3eL/fs1801B/Kf60Dh/4kAzZHU0CWV3Aip4
         Mmqr4mT58/x0z5txKi5qN0Wak/l0h/JiTQJV2mItsitTaYfkIOJSeOlEqhsVtxGE7c1S
         jr3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444225; x=1798049025;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DI3B3gIJV0MP8j5n/8GiNtfvmUPhTJANi1BfKIsfC54=;
        b=KvqE2kv8UkQ9GW9Rv4m89khFOXUcwqMf6TPWit6LIMcIotrEJHHGQyRJlwVFz4KVc9
         5gJsB8u17EXKw4nTcIHDrcoDTsipIBLXuCtwU3eiew9HKdMk+rGAOW1MH45bqaYEOXkl
         Nn3d7tGnkYq7Kutssxwlb1JIuVymkIfmuMido5ybZTDmGWugEyk6kgpOsYseR1h4IegD
         U3iypylcwB+MjZlKL/rI506xMfnMJ1xivoWKvQvdSRg+jE6cnMJC+YwoojqE4FLdZPbC
         RfW8u5yTJ9u1RLCg3t4RrV2KLydH5CNYslQxsRT0dHopx/1F5Zu/D8npdxYEY+YvWUo2
         OxXg==
X-Forwarded-Encrypted: i=1; AL+hErEehpiwcxSvb70BKTZBIVnrPvuoHFFnt2LtoLoi99HzeyEIbMLRl4zk2MyitHe4rWbrpeDtEH0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJd2VwzrHdaVBG3xNd9OrfE7U0m0BkXPpqeySzVPfjvXf5L8JJ
	drUNKIiJTZOLPcap7Jp4Svqfpe71/3DR8/7ZkxgPD5zwJ1h6oNYSoMBN3H/jAQ9U/A==
X-Gm-Gg: AZFdTZd/+ad2SyAQZUsgPQIRapyuRpEtxpN0v99dZmol5x92taAY1i5OXZVkCd9afK+
	z9fa1dsVSW5Oemw7yS+z+tfqbiGuAC4IxkmoVSWBgI2wbZgfywqfuvyMyASH3ocsWoFl9k4jrnK
	+P156fWJo/4XK1RatmNNL5pN9In2afyBtIaTeQQCDdO2ArCx4JeUEE0PgZ71me664Ah2ej2rSc2
	bWcnNgqnWW4nbQepgxg8k4BYA+0Pml5qSp/jMwty2KFke52FAM7r3xqhppvkTqtSbaKfCD4Bxpm
	jgqbmW0sdMvvM+yPlb9KxRLS8Qjojtyebk1AzSc3MilRkZ/Yhh0smWNf1Ul8uidoOc+Y0kEozXr
	tmrt1+DfwqAGwL1x6tmLm05CMxQXKlyK/Akmdk0P6NT/OY5Rg5XWP3M2klzJQDOj2XmZdQuy2sw
	KJE8uqeYEFgyNESuDYnz3Y1LOzQeeGJxxya4vEdkAESCVndaEH6swjBWZKnA3bg6SB3zLfL7WTW
	EnXwoTKJLP59RgeeQwcxKAirCuBtuLepSfNkgOKpehFQozTFBDzqmxORCyk6aPfXVl8uatsccDM
	iobSYZtGKGN8H1nudaubQqIT/V4QPL3xrpMFCfyPuVRT8+im6pDCWy38wMe+xDri4wlF6CG0Mad
	lp4HypB5IeEzxVfQ1QujbzFSwMhWatDv9juZd+ShC3cNtWldRkEQXEZRTLJ/cmTcv4zARqIGavE
	cpal3zpNQtswENuRVdUtz1oNiHVP2uKIoJrQGCfeguWsWtVrK/DbTOFRc/7bRnKfnn/floJwxJX
	tcUufTfgHPpft1BOHs=
X-Received: by 2002:a17:902:f549:b0:2d0:1aaf:daec with SMTP id d9443c01a7336-2f53decb28cmr308665ad.9.1797444225028;
        Wed, 16 Dec 2026 10:03:45 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b957a58032sm3285318a91.14.2026.12.16.10.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:03:44 -0800 (PST)
Date: Wed, 16 Dec 2026 18:03:40 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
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
Subject: Re: [PATCH 3/3] rust_binder: use KVVec for procs in ioctl_freeze()
Message-ID: <ayLSfC5BV-9iKOVk@google.com>
References: <20261215-binder-kvvec-v1-0-ff0fc90293bc@google.com>
 <20261215-binder-kvvec-v1-3-ff0fc90293bc@google.com>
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
In-Reply-To: <20261215-binder-kvvec-v1-3-ff0fc90293bc@google.com>

On Tue, Dec 15, 2026 at 02:32:26PM +0000, Alice Ryhl wrote:
> `ioctl_freeze()` currently collects all matching `Process` objects for
> the target PID into a `KVec`, but a process can open binder arbitrarily
> many times (up to `RLIMIT_NOFILE` / `fs.file-max`), allowing `procs` to
> exceed `KMALLOC_MAX_SIZE` (4 MiB) and trigger `WARN_ON_ONCE` in
> `___kmalloc_large_node()`. Thus, switch to kvmalloc().
> 
> Even with `KVVec`, a machine with sufficient RAM and fd limits could
> technically allow a process to hold over 268M open binder fds and grow
> `procs` past `kvmalloc()`'s `INT_MAX` (2 GiB) limit. Thus, switch
> `procs` to `KVVec` with `__GFP_NOWARN` so both warnings are avoided and
> the allocation fails cleanly with `ENOMEM`.
> 
> Cc: stable@vger.kernel.org
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> ---

LGTM,

Acked-by: Carlos Llamas <cmllamas@google.com>
