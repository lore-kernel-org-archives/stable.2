Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733143;
	b=rxPeFsNQ3oO35FYjFphwSQPiw+Qqc776WDyo9ETRfJWI0D9q066YtjIt22COnhqqEQiv
	 BWFk3P44Fhc2Z3THI5DBnN197zz9wt+PiUpvCAhBYqawAxeairQ5gakMs4dlecgVamrKt
	 xuI7LeelDLeLOvmLSebxOyp+y0vU77spzme/VIwd/GwyMeSE0K6XxaS61lVaKpOVy9CUp
	 VflvBWWjP6ZHJ0mWnCOfp4ydCYZ/3CfMWOqZjpLW603QYCruqpmXX7/NOq94YLK83Uog+
	 qRX7eWif3n7jnX/dYh/hVujbOamJ9bm+GTAyuK0hwdrumnMXduP92mfwO2R4vTy6S+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733143;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IaSwlhOb60x4mnnhtF0lImF/MyabKmQBAVYKVAKNfZQ=;
	b=plHOQnwvUCqu1RF1zybXGocJY8hxoFLe6cPGdqe+/4Zk2occN44Vw/4JvhxujXPt+qBn
	 rCSoupCZNTuW1YhDRL2xFEzYtvu70RRmsqGLg+AxVUwv6KJhKolUbW/MKk3YGsGW/b69T
	 eO/eosqur0fW9O5EjTxHtew0Ds+19s1DviWdAPzn3veBbwwfKCnkwVMHRgiAvdzxE1zeM
	 8W1b6OTllPtpK9fY+BSMAxnbkeInI9xucsHkDATNB2NgEyDcWqUVr/tk/5UVIV/6thH+b
	 ZoFGK1Ei8bITlRhy43ADqKZdJDpVxEeQ6SP0r/OBSuOL0Sp/s8ro/CE900JGd9Gz4cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgqzOw6F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2227606A332
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 02:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgqzOw6F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E25381F000DA;
	Sun, 20 Dec 2026 02:19:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733143;
	bh=IaSwlhOb60x4mnnhtF0lImF/MyabKmQBAVYKVAKNfZQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NgqzOw6Fyb47ijlVPb2QC8VmncVY7yxGqdonVFexI+fYOvAQsOC73ktfSbHyAqFY1
	 2oOgTyGwcyWyS1EMXW2a4zcFUGxdHUQz7iVs5nKkWZLVRqlt8w3lEP/uDfhDVKHeFe
	 ujRzuS1wnWe22dVHpcy+4e5qIm1OgnHUqgne7+E8JocDRih8PbnZ63TQUS2ekmr8ZX
	 FYoe+rScia8ILgi31/EL/FRpcKp1LmiZteV5Zuc5h0fmCaiOeplJZBPxbPLWqcfcNJ
	 iohsfnGtrBfRCOxJ5z27FlaNySeNtzjdmHEjEUKIGHVwwDcQdSxiniXVkTBqG3OZiV
	 fHXHNBFrg30kg==
From: Sasha Levin <sashal@kernel.org>
To: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Cc: Sasha Levin <sashal@kernel.org>,
	arighi@nvidia.com,
	stable@vger.kernel.org,
	tj@kernel.org,
	jserv@ccns.ncku.edu.tw,
	chia7712@gmail.com
Subject: Re: [PATCH 7.3.y] sched_ext: Queue the kick_sync wait from set_next_task_scx()
Date: Sat, 19 Dec 2026 21:18:30 -0500
Message-ID: <2026-12-19-1-daily-reply-0017@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218160441.9197-1-cheng-yang.chou@linux.dev>
References: <20261218160441.9197-1-cheng-yang.chou@linux.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 04:04:40PM +0000, Cheng-Yang Chou wrote:
> commit e2859566ffbc3a9f33308255114ccf167124e048 upstream.
>
> The SCX_KICK_WAIT wait is deferred to rq->scx.kick_sync_bal_cb, which a
> final pick queues on the local rq.

Queued for 7.3, thanks.

-- 
Thanks,
Sasha
