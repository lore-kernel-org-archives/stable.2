Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305675;
	b=J2CgIaNLIRO28FlneDnpEfQ7Rsa6uIwT+A98lHzxyCFdrZyJbR4YOyyMb3/faFfNAYEh
	 nWDfAx0EkIvIDCzZh1R5OkP/EYUkxx0nDuDHjN/8MOBdxZgwugc3cP/JAVgsUYfEYpYIB
	 wvPUuKhLyC4C7XH60jhWR9qrp5lM4HlG9jzAY8CUn+Edp4LbkTGMBv3zs7jkhhenbIjOA
	 vKL8CqTrhVj0Z8UmF7MGrdpckLpTguXinLM0JseUk/1AVMP8UEWT4GGE4rxyJFLQ69p3W
	 vAempsVoLB8wbQCVt0DQZdR1WBbgYiN3HnquYmKcFta9ivvsmxdU1xvhcaLj7pBcbtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305675;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MrQgf9GeNMqkNOXrrRhmuum4+Cns7LznHnFPEGltUSc=;
	b=TkgcknbtqhTtJWOCLPcTwg6S9z+tK90ZYil2zxHmkygnqlIodxpA/cj67l38e5kztVxI
	 MyaDoVlgclyb9ZunrYM7F2S67DbtiRc0icr4jI79f3pU3HgimTrBK8G2swali2nxKk+Vx
	 3u+9vb15C43yzd0FxpyPqycdJb0guILe9qB8s94BVWy5Hsvl8Z2pKaoivfXsi0tnemkOJ
	 NZK9IVpL93DBUbSEj2wfSwNpSJwGQVLuiLUIK777zoLcKIecpODDgz6hSaBNgL1qrKBrz
	 Vpg5FX/LZZ2W6sQynrG2QyeSHDJCl2zl0eL6ORrFBXjjB3TRMEROsytCUKKdM28fS9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MyFXmUnb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26599606A322;
	Thu,  3 Dec 2026 13:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MyFXmUnb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48BA51F00896;
	Thu,  3 Dec 2026 13:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305674;
	bh=MrQgf9GeNMqkNOXrrRhmuum4+Cns7LznHnFPEGltUSc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MyFXmUnbyHd6V7JaX5otBIRcqe57bpiw1RqEOSKZZCJjC92/GUrEFapjvw32xDZbz
	 oo96MVGPxzweOulSGV11I/j4U81ugNI/lV90EWkLoHYKKviId+FOb9bzxNt3BHfybN
	 AQ0Ceg6qjzyr6zvIfhithMOrA3mMCHh8Z8QA/2jioC2yyX9ER2YkoQV2pnP8+iDMFp
	 LYLsCx/T5vS89Nem9CThMJsAoICXbgZqQvaHzxG36TtgQq0n0UHMCXiK2VRgD2NfPc
	 sDhZsu8w4ma/pHM9xGNxC8oUExeOk3v1uVIs3u2rJ5JRphK7tjOeygznErQUhYgSC2
	 x3Ud75BEa5yPA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	regressions@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Kiryl Shutsemau <kas@kernel.org>,
	Muchun Song <muchun.song@linux.dev>,
	Muchun Song <songmuchun@bytedance.com>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	Jason Baron <jbaron@akamai.com>
Subject: Re: [REGRESSION] 6.18.y: HugeTLB vmemmap restore leaves stale struct pages since v6.18.51
Date: Thu,  3 Dec 2026 08:47:29 -0500
Message-ID: <2026-12-03-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <fbf6a8b3-5e02-4661-93c7-eec45b243f16@akamai.com>
References: <fbf6a8b3-5e02-4661-93c7-eec45b243f16@akamai.com>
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

> I've tested v6.18.66 with only d73f79d1a2c2 reverted (git revert
> d73f79d1a2c2), x86-64, CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP=y with HVO
> enabled, booted with init_on_free=1 so the page sanity checks are on.
>
> The reproducer from my first mail now exits 0 and dmesg has no "Bad page
> state" reports. Unmodified v6.18.66 reports on the first run.

Thanks for testing, Jason. The revert is queued for the next 6.18 and 6.12
releases.

Muchun, given that the revert alone fixes this, do you still prefer
reverting the 6.18 and 6.12 backports of c0b495b91a47 ("mm/hugetlb:
refactor code around vmemmap_walk") as well? If so, could you send the
fix that b1b7c045e808 ("mm/hugetlb: initialize gigantic bootmem hugepage
struct pages earlier") then needs? Otherwise I'll queue your adapted
c7bde43f6daf ("mm/hugetlb_vmemmap: fix incorrect vmemmap restore in
rollback") on top of the revert.

-- 
Thanks,
Sasha
