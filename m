Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336764;
	b=FRY3W9gX3KVqymwZvRDHcxIiykI488U7u0jvMX7q83DOKS2777snu7FCKxXusNJm7I0q
	 gf1bItdDj4DAMIf5iBxT4d0r61uVfdjsPYtFglJ7OcwJO7z8R9lJ6ErK23mTcAyABKZaE
	 uq/aOUyJ6zsmCrw0CC1YFaTlrlHcw8rBwxqxQW3ZTUaKERPrPEvvxpAY+SkdRlvKwh/Oq
	 iP8CU46OnPRNEfs/WaxGHdWsZcZB8C30NW7NphgtXST9zWqNJW+98aQ/slXkd6TzgOAaI
	 micwxTiT2i+TQqlCKL9BE1ruAaU7RpyUOYwr8Ge0WVmN3Sv9h5iAeLlrOM6brjkjKNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336764;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cqm6hgbwgEl9aXeUKFgPeiyR8HpMZZb0Kdc3ejcivbE=;
	b=eCCk6vFrQz79SginM1A0RfmNrKqbuGj6E2cBsiuhCJMzEZAinZfvOfD9zYAkVUWVzhMP
	 z9tuVQwmF+CbqrwzZgruaEWRO0lb0VsEnXQKTAXPPzP6zd88a3iS9VVCghipPL/JMUiBP
	 SjGXp+y2+sfo7MhaQWdQpbAZuwLzSdjL36eAOc1jzOLCLQdgKisSXjrDLiikmdQb6q5ba
	 AvuyhQugnb88unYzgdrYAixh1JgjLPpDgC/FGo3rVWzI0LR+gxyHtbRLM8WJgECR/3T21
	 9VXSPn6+pTGkavrI7S4sdPls9ZVJtobGW1kkmn5L7EOW8YJm1hYtevrxc2RlX/Ggk1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLXvz+u8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6B1606A322;
	Tue, 15 Dec 2026 12:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLXvz+u8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C1071F01565;
	Tue, 15 Dec 2026 12:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336763;
	bh=cqm6hgbwgEl9aXeUKFgPeiyR8HpMZZb0Kdc3ejcivbE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SLXvz+u8IEPMPZbeO63bu52OqMSIK4R0ZqujEmMCldwkyfu4nuyQBRDs3WpSNS1/q
	 6KGBh/2E7j3VmoW1kVN7mf3MMu+KnHY0OXcV0iTsnplpR3/42kCZjWQABclwb9gXs8
	 ZbTQzDfMXLWQdR0ct1OFPBgnln0E68L2QMrjOpjACs0H/WVgrBa81OEqTmmmeQ+ACh
	 yIqu/MTFOLwlvYTcWGZTtSiYeKTn0+OH5z1VGpTL2jwqoUKSpigYTLEyTl1NuKo+tP
	 YOTMZzLGEkFDYc7dNW7fRbh4S28cSWJJv8oPBl1/YzRKSffD2CtUBAwKrjmxnKjO2v
	 /pMrH2dteY50A==
Date: Tue, 15 Dec 2026 17:42:39 +0530
From: Vinod Koul <vkoul@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Frank Li <Frank.Li@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>,
	Maxime Ripard <mripard@kernel.org>,
	Jens Kuske <jenskuske@gmail.com>,
	Jean-Francois Moine <moinejf@free.fr>,
	Hongling Zeng <zenghongling@kylinos.cn>,
	Chengfeng Ye <cyeaa@connect.ust.hk>,
	Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, Frank Li <Frank.Li@nxp.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v4 0/9] dmaengine: sun6i: fix interrupt routing and
 channel lifetime
Message-ID: <ayEut-1VCGgsUazs@parshuram>
References: <20261115-submit-sun6i-dma-lifetime-next-v1-v4-0-043cd476a45f@gmail.com>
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
In-Reply-To: <20261115-submit-sun6i-dma-lifetime-next-v1-v4-0-043cd476a45f@gmail.com>

Hi James,

On 15-11-26, 02:32, James Hilliard wrote:
> Correct interrupt routing and serialize physical-channel ownership across
> allocation, completion, pause and termination. Keep paused virtual channels
> off the allocator, drain completion callbacks before releasing resources,
> and associate cyclic state with the descriptor that owns it.
> 
> The first patch carries Hongling Zeng's physical-channel indexing fix [0],
> adapted to the configurable interrupt-bank size introduced for A733. The
> second handles partially populated banks, including H3's twelve channels.
> The ownership work is split into lock ordering, physical-channel locking,
> completed-descriptor retirement and interrupt cleanup. Pause bookkeeping,
> callback synchronization and per-descriptor cyclic state follow separately.
> 
> Based on DMAengine next at 6628e7d4c6b, with the posted IRQ-safe locking
> fix [1], channel pause-bit fix [2], and shared virt-dma synchronization
> helper [3] applied first. The synchronization patch uses that helper for
> the sun6i device_synchronize callback.
> 
> [0] https://lore.kernel.org/r/20260706064123.66035-1-zenghongling@kylinos.cn
> [1] https://lore.kernel.org/r/20260926171049.841335-1-tien.nguyenminh@embeddedlinux.blog
> [2] https://lore.kernel.org/r/20261021-submit-sun6i-dma-pause-bit-v1-v1-1-38d286b69dab@gmail.com
> [3] https://lore.kernel.org/r/20261027-submit-mtk-uart-dma-synchronize-v1-v3-1-aad7a6b3c62e@gmail.com

Can you please collate all dependencies, rebase on next and post
together. some of them have missed and aren't applying

-- 
~Vinod
