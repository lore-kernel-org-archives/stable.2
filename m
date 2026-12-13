Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182783;
	b=H31Gdns52601DXkwfwMLU6+xg6seO1TCuTaYT3g308f0Qnr0gFDjncOyCpYA0tDZav3M
	 9Qj/ZaO++wSounEr6rAtMzGEwlL6FMUD2o3uN/8DwDZBwUL3djZzGC04ZOGJeeB6iNtiN
	 9cTX/UuUc0oAsFpuQV911I81OvDp41Z8OkYkNai/2cQO77EPs6koolvjnbm5LfFfEyw3y
	 RLL/JOzBa1HwSCzDf4lDhoxJFuZ/xGnYI8IA5agByJJrHQASo5gO2iRrtm/zsON60K0Uf
	 gZWBrSu3Vpxk0AsHoGDn6Im1uKvioV91xfdsQxqS0tqMnrvFMloj9VahBypRld7Fngg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182783;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SP3xzq3tXLNDAlpwZSDTE1Fs2NhjjhLaY9DlJGtlv2A=;
	b=JAJcfNi5RuzVLrx5oRkVTmht2R01BhIr4AiEuWML2e+7rIgTuL/xuB/HekylnGUQOlJX
	 ep1JFaAfnnqemX3ojVg6jc718DSevrk9tHc8qrQmEppKecEp0EokXvjXbF4svjQF/JQjd
	 HJNJO3qSXtbTvMGSyZonionzB3uAxSj/dC93ykN2DvgcURxJqSFP13ADvTvvYLrZqJYeF
	 RW7Jx7lUxc5bpDTjjTblx72BkgwzClrJVmm/WO49JmFU+mRJLxVfhtpNZelW2jv0ipo80
	 1blrrS+VLZbsvc4NBRZp09IU2l3Xe6gmTNc7s662awGEsHIfZzSG09jdFk9WMM/Sjuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnNn1CGl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACFD606A329
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 17:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnNn1CGl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 795471F01562;
	Sun, 13 Dec 2026 17:26:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182782;
	bh=SP3xzq3tXLNDAlpwZSDTE1Fs2NhjjhLaY9DlJGtlv2A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jnNn1CGlzyogSoioYhndvN/t2FRlW1hGvbB+/sCsTLXAbO9UhokAReeiQ8nTQQWze
	 T+mQvKDRQzmaDzO5AjzPS+KxVVZZ30cjg+2KgyHiBlWhzwxfi4mepyXJxvC5zBtSOw
	 qXWdvtg1UG/YBgEtu6qVfm5p12G/9m6IUVUqiGatC8I+IWBSe7AoDF6Z9yO67PYGn4
	 KIBlCTB1YJQ+rIoI7HQoCg3MT79d751AXs/BguU4XFRIQ+ZXzewJHr4RjUyO4llrEu
	 lzxcBehCNHyZ8c9t5SqSmCAKV/i/gs0lnJL+dYdwpctuccoKWTiJYfqcTRRSRkuvzH
	 EDF613eTd1hQA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-mm@kvack.org,
	Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>,
	Jonathan Bastari Thamrin via B4 Relay <devnull+thamrinjonathan.gmail.com@kernel.org>
Subject: Re: [PATCH 6.12.y] mm/mmap: fix VMA iterator range after a failed retry merge in __mmap_region()
Date: Sun, 13 Dec 2026 12:25:57 -0500
Message-ID: <2026-12-13-1-daily-reply-0015@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213-m1-mmap-retry-v1-1-9ed164569106@gmail.com>
References: <20261213-m1-mmap-retry-v1-1-9ed164569106@gmail.com>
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

> This is a stable-only fix. The retry merge in __mmap_region() was
> reworked upstream after v6.12 and mainline no longer has it there;

Lorenzo, Liam, could one of you take a look at this one? It's a
stable-only change to core mm, so I'd like a review or an ack from one
of you before I queue it for 6.12.

-- 
Thanks,
Sasha
