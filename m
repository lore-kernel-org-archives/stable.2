Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651106;
	b=3qFOkYafu9NJbtNcqmdf2foOFDfO6s1uwispzJWpCd6pTkmch30bPkwbjwTXZ/dObd7p
	 bD/IuytaU5Qyyh891B43JSGpoYfE77ZpUCU6STS4d58gJWvjMgle2+6I9tajhe5qhDj6U
	 MwdHpSBVS2mN8wl5kBCGGcZkREUJq1jrJlz6leaAoN77I14e/PztKfae0naKIh4HmkL9l
	 FEX9Zl4Ziv5DQ8g8TpEYGD+RcDgTnZNurjkfdVVl0+6zQg25WbC4JZYRPbnR+y7GRhmTm
	 H8AbbUV7jVsRwIeWPFeoLtoAc22ouKKkSbWulXKG8RyKA6Du1ycL6FU3efFkDmVaVPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651106;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7Wp2jb+8gruoF0hKN407lDz3KxRzoZDwi+CITSfPCBM=;
	b=Rd0PI7MrSxH1lGSdTm8XW34nKoo8OyGhlwZnZuz1pYcjegD1GTAqK+qpYFzJPHbaHaMu
	 FUy0A+BDF6IkLR1to0p4oIOqDFMy740ym5He2oC3x2AumOeUYIk5Rezn9SlXLMYbiGVnx
	 21zUqNUCDfdZlN9DoPEfOEQgppKerlzvWRLW8nn75SEC++YRmz4UVvn/Tp/RhbIkGS+J+
	 R0sPyVL3hVp9aTKO909xKPqw1I7oal6ITxv6/Lasqc3MXk5VjlfYUX7OMTQid3jpUVdvS
	 Z3flDwCa9NjLiMj4gWmcGbojPX+gwoXRgouUAP6lvO/w2b6C5z34KY96EWnqTJNnFAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNmv78ZK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BABF3606A334;
	Mon,  7 Dec 2026 13:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNmv78ZK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99F641F00A12;
	Mon,  7 Dec 2026 13:45:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651106;
	bh=7Wp2jb+8gruoF0hKN407lDz3KxRzoZDwi+CITSfPCBM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NNmv78ZKfG+++M+gOLYawiaTkwoO7Jkj4CyYPSHjIJbWYjqqUOCruF6qXhC98DD5b
	 PI3pb4x0+AfB5/GTTrm5oaVbFG63OjBXF5Rvel6a0q0Lo4zsg2fiwOsopiaZIX4eB+
	 1OLEntO4W9PeyFum305ItorHawzps498/bWxXl+49b79uQL0JBtxpfYSIwuahLrs3g
	 cDI0Lbav2qeLaCiLeoR6xldvYx0V2Y+13kWtjsRyM30a43bdJbN6COMmZ4W9jrLMHI
	 3rKkURR8q6+sBOqeF5+Q9s4GG4R8cgzhHWMQtAcQdVPMlNCtKoahxZYPXPICdBFt9/
	 ws9cXiYTduVNQ==
Date: Mon, 7 Dec 2026 13:44:59 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, 
	Jann Horn <jannh@google.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kairui Song <kasong@tencent.com>, 
	Kefeng Wang <wangkefeng.wang@huawei.com>, Usama Arif <usama.arif@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mm/mincore: check each page's own swap slot in a large
 shmem entry
Message-ID: <axa36Dv1duMN1rOH@gremlin>
References: <20261206042154.2023282-1-hang.zhengyang1010@gmail.com>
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
In-Reply-To: <20261206042154.2023282-1-hang.zhengyang1010@gmail.com>

On Sun, Dec 06, 2026 at 04:21:54AM +0000, Hang Zhengyang wrote:
> When a large shmem folio is swapped out, the page cache holds one
> multi-index swap entry with the swap slot of the first index.
> mincore_page() gets this entry for every index the entry covers and
> looks up that first slot in the swap cache, so every page of the entry
> gets the answer for the first page.
>
> The swap cache can hold some slots of a large entry but not others.
> MADV_WILLNEED on shmem reads in only the first slot of a large entry:
> once a 2M tmpfs huge folio has been swapped out and has left the swap
> cache, MADV_WILLNEED on its range makes mincore() report all 512 pages
> resident, but touching page 255 or page 510 still takes a major fault.
>
> Add the page's offset in the entry to the swap slot, as
> shmem_swapin_folio() does, after checking that the entry is still
> there.
>
> Found, fixed and tested by Claude Code, I handled the review process.

Thanks for acking that. But...

>
> Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>

...You are flooding the kernel with patches, 11 series across 4
subsystems over 23 hrs:

https://lore.kernel.org/all/?q=f%3Ahang.zhengyang1010%40gmail.com

Don't do this thanks.

I'll take over the patch.

Will give Reported-by/Closes credit.

--
Cheers, Lorenzo
