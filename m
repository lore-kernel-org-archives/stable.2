Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453069;
	b=A2czLOzT6/seDFMQSS4SUqxuKW1x9GP/VkPiD8C1iH3HzNSPiVbbOC7+DzMnYyfJ4HDV
	 mnyewmbs9ZCbznGgKJYkMXKJVpXJ7sZTDCNxS8IUZv4JQQol5BRFxp0Y80j3fmkH2LEJL
	 77e1ZRNN+TJs9kegwvma7KkQJ1pjngDn4osmqtKPUAumLlqwBnOHc5u2+ouuA4nYlkbpX
	 VD0b/oLux6OCyArXyibtx241UhWpbrzvCEPxS0E4y/AoX1NNw2an1pg8c0vgsWyTjxRgx
	 hathLr3RnQRrZui6fgZgIgfEhoOoWMb4Oqn9U47GztJqBAVH71L5hPNqXzd5y2nk+YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453069;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=DQJmQAVtu23WCwopBu6ZbR4JXZluJ1FMK4yYAyMBEMQ=;
	b=GNd3J9IxZ3c6/3dW00475gJOlR+38Y3veV5MHr++WlI/ON3RSLDlZqQbhpTvgRzm27TI
	 p2M1b17LDTdgBFEIOggYV/Ha8lljvpACzaG31jcyB2upqemdzJwNKlOyEgJi1jw88CHgR
	 evFWsnSm9MTvaU2r1TbehTmy4cDPDRkewu00p7/xym4fQsm6rbVlO/40hbaobFyWx2nOB
	 IEnytEhU1jb22o9vmy5Efgs3DZXYHqkwKm4U0FpK+jeiGfD8DwqfxR3o3eRMXQjly7vXG
	 I7bvT+UgFQ/cgkLk+8x7t1hiOo/rV9Sqzej4hgRxiPeVwKKya1Bx36gpuSA0ecJTH6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyX6+Peg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC22F606A689
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 20:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyX6+Peg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13681F00936;
	Wed, 16 Dec 2026 20:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453069;
	bh=DQJmQAVtu23WCwopBu6ZbR4JXZluJ1FMK4yYAyMBEMQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=XyX6+PegTuwQg3bPJ9l4ZLXM1Lq3GIH25+jqScYcMhNPbO+rzpY6sCUaEtPXOq15R
	 8xgpuHuqgeBmBd+CFgi94Mc5vtv74ToMeMNTqtA2kLKgXYKa6rGToZOXzZ4F8cspeJ
	 R10OTApyaGBlTqvaYoe6V1+C3rieKYUT32MqouQYu5zqke8YMj4+syBB+0uXsZuEnf
	 5w1MOX0qM9nfvaeEuYTqUEOwc1p6wSsoZPqGtd03YSAFi/7NJeg4UPnLfDZI6xJIoj
	 rK6o7QD+Dp9x8P6lAPdGcVc9aYaqLikq81lKs+yGZwklfq2RrO8jwsVzIsB73h8bCm
	 Pt+6A97ZSWO7A==
Message-ID: <1e82acdf-63fc-43ce-b57e-ba9022a0b9a3@kernel.org>
Date: Wed, 16 Dec 2026 21:31:02 +0100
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
Subject: Re: [PATCH v2] mm/mincore: use correct swap entry for large swapped
 out shmem folios
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Hugh Dickins
 <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, Hang Zhengyang <hang.zhengyang1010@gmail.com>,
 stable@vger.kernel.org, Rik van Riel <riel@surriel.com>
References: <20261215-fix-mincore-large-shmem-swap-v2-1-c962f32550d3@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261215-fix-mincore-large-shmem-swap-v2-1-c962f32550d3@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 17:46, Lorenzo Stoakes (ARM) wrote:
> A swapped out large shmem folio is stored in the page cache as a single
> multi-index entry, which however contains the swap entry of its first page
> only.
> 
> mincore_page() as a result incorrectly looks up this entry for every page
> in the folio's range and checks the swap cache for the first entry only,
> thus misreporting residency.
> 
> This is an issue as the swap cache may contain only some of the folio's
> pages if it is partially swapped in.
> 
> For instance, madvise(..., MADV_WILLNEED) could read in only the first page
> of a folio, after which mincore() reports the entire range as resident.
> 
> Fix this by introducing shmem_swap_entry() and using it in mincore_page().
> 
> This function looks up the entry and its order under the i_pages lock and
> offsets the swap entry to that of the page at the specified index.
> 
> While here, de-duplicate shmem swap sub-entry lookup with
> shmem_swapin_folio() in shmem_swap_sub_entry().
> 
> Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
> Reported-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
> Closes: https://lore.kernel.org/all/20261206042154.2023282-1-hang.zhengyang1010@gmail.com/
> Cc: stable@vger.kernel.org
> Reviewed-by: Rik van Riel <riel@surriel.com>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
> v2:
> * Factored out a helper for offsetting into a large swap entry and used it in
>   shmem_swapin_folio(), as per Baolin.
> * Collected Rik's Reviewed-by, thanks.
> 
> v1:
> https://lore.kernel.org/r/20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org
> ---
>  include/linux/shmem_fs.h |  1 +
>  mm/mincore.c             |  5 +++-
>  mm/shmem.c               | 66 ++++++++++++++++++++++++++++++++++++++++++++----

This is ... mostly shmem.

So I will take this through core.git ... once we approach the new year :)

-- 
Cheers,

David
