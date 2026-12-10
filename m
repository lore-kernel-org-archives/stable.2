Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902270;
	b=H/vALUd3DVrn+lO0dPl/Qgi+kBH1xaceo2lN0er55aQ6LyFmOmBmWkeE4vldKNpwUdHF
	 LItBS2wcGhlp2jCwcyCzPoEIfaM4eoYwzsogy3HjppOrvGRVgPcuZUCSq/ZUOvXrUcHLC
	 +Tk0nNyBv2a/T61JdikDBP1c6JqUFJCSyLy38xGIJUlgo9RdNZFB4qklKrQ/rBMvx0Chz
	 SFm8anv22LVkhQyaeycjlrmwefdnwFW2gd9rKHWwR4/u42RWS+xbXb3baRnCfyWe25hlg
	 OlmMIpC9g4iCLO38FDoD03Hph+WZyjSIqu4gNjKsrPX9TWzpzmJ1C6X8UJgeQT1g4hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902270;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=9M7q/EZo8EN5iNp80e3ytJyscAdrSdsFhXfkVz5ZDY0=;
	b=Kyb++ZLKokAHAjw9h9SjR1h4AVnXuA5XXeI0V9uCg4i2K4GXYI1DWSCL1wJe0nvq9Wvr
	 qPHjhrh2Ups3dc7Sntzejq0s+UK2n7lBuF5+innhH9IaS23m3zgbp1RrY62OT30Ir1tvL
	 Y27Mwtn+ffiSThd0mGVJZ2GAyDte1b6oAQlhOtxtb9qYuYzsexR9dPpYLNafBdU0tfDkc
	 K2cSckgCchGWDeVShMCy5x2XrjRpgGKZsvtWMiupynz+c1qIED8faSKemhVqD0rMhKVPW
	 tN3TsCCiPJXLRNdLHYePCn25IH/zfX7POi5euVsIUdEQppVEo0zTTEyj2Qbgp1zKQ1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ipx4ce/d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5AC7606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ipx4ce/d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31A4C1F00A04;
	Thu, 10 Dec 2026 11:31:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902270;
	bh=9M7q/EZo8EN5iNp80e3ytJyscAdrSdsFhXfkVz5ZDY0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Ipx4ce/dRnnns/piLKEi8BpLleciKpAjETIH4zWHHDqAzzp4AXLEYZCNtb+W9hhTi
	 yVdsNu2OVBFPuTBJa15FYIBY7Xu5t4CiIVefBtjV3h6rEVYJqV+RCDYsJ/ZSzx8XFE
	 huteO8Opbk/TfP4j+OgIrGZapXqDMOmPOtJPbxDcRtaM/fQJFtAIqneNVUkIbcKlTk
	 gPbSRMWea7z/4RhCM5FKwBb+E3VGUOEGFP/UhnVaivn+y4dKEqD64LEjb2KJs++XRV
	 0CmpjkPrGjshpgUE4qRJkBW4mtqgAyUB7tUg9PQ9/QrW6G9zIzgUhLHXJp4N0yWTmq
	 icHtAuhovcd7w==
Message-ID: <744a9f75-bbe9-4daf-92a6-354e910f9ea4@kernel.org>
Date: Thu, 10 Dec 2026 12:31:05 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hugetlbfs: fix stale i_mode in hugetlbfs_destroy_inode
 tracepoint
To: Jin Huang <studyjinhuang@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>
Cc: Hongbo Li <lihongbo22@huawei.com>, Christian Brauner
 <brauner@kernel.org>, linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org
References: <20261210111950.852198-1-studyjinhuang@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261210111950.852198-1-studyjinhuang@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 12:19, Jin Huang wrote:
> If security_inode_alloc() fails in inode_init_always(), e.g. because
> the LSM inode blob cannot be allocated, alloc_inode() passes the inode
> straight to ->destroy_inode().  hugetlbfs_destroy_inode() then emits
> the hugetlbfs_destroy_inode event, which records i_mode, but nothing
> has set i_mode yet: hugetlbfs_get_inode() sets it only after
> new_inode() returns, and inode_init_always() does not reset it.  The
> event thus reports the mode of the hugetlbfs inode that last used the
> slab object, next to ino 0:
> 
>   hugetlbfs_destroy_inode: dev 0,62 ino 0 mode 0100751 size 0 nlink 1 ...
> 
> Zero i_mode in hugetlbfs_alloc_inode(), as xfs_inode_alloc() does.
> 
> Fixes: 014ad7c42a69 ("hugetlbfs: use tracepoints in hugetlbfs functions.")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-e475efcf-eddb-4811-8c0f-aa346aae02fc
> Cc: stable@vger.kernel.org

Why is this stable material?

-- 
Cheers,

David
