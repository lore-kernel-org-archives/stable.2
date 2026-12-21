Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881559;
	b=rBbLBjhfuLg8GPay+2moBSnq7+eOPhdWY9AoWqJnKVurVlAOJIf/i5DlPwfOwRqckF2O
	 lzKv/154FniBGTusMAX7VVGrR48vPAm3jEVf0YgAV1NlJufkj8/KupKQ+okRhAlHCuceP
	 Si5LhIvtjTQyloMv+tTvd//l37vEhVMEOy+9Ko4+cNOXr6dHOA9xJWBqi+vxPSkns9Uvm
	 w2TnGWUsIkq+fLpNLLYP/nuvkEK6JO8sPLx2cUF04KFkDWc2H2J4D2UXvStDSZrQD71DW
	 G9drgUH22ob3eVW47+KJNUTs9JkOMoS/H+IWNizGtGbUTFSFk7YOPHjMhnn+/OnAbUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881559;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=u9xLvkcTlGYBpPnQOfKCGzlrWxiF5JWZuN41syEYhP4=;
	b=gNrWHa8L18So4CDA8T0VQ6Rw5ZpcrBPlGLZjNd0XQq0GCp86rFU1uH/lgISgSS2sV4v4
	 LuCVLisjTLmf3/JIU5OiLx2enYpPoEDHMY/HEtnC42Ikt69FF3IjGdmKGMe3l00TcFtog
	 BEvBb7tRQq2E3Z8vfWRfI9/fU/q1Q1BL2IF7rUpJmCw9ZJv9xlCrfBk7kFUGmecWrza3h
	 sl3ioRLC4Fs81muYrHNpLcyXZuMNhY6IUTPAqUZ964wYKSgQke4TStLZPztckadhhxoRp
	 ziTi1xX2e7IMT/WTGcxQP6Qo8gveFCcV+3zB6G7DcNKw7I6CcDipsQAiCFtEmWAOKNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X+r9C1u+;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704D8606A31A;
	Mon, 21 Dec 2026 19:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 704D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X+r9C1u+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=u9xLvkcTlGYBpPnQOfKCGzlrWxiF5JWZuN41syEYhP4=; b=X+r9C1u+R+qoJ3y4SVQEJlCxYO
	s1DaGGjFzWonqSiHAIKFpdNScr5QQ8AHGNc+oi+Q0G0Mevhp+UkZXp3hHJXC8nxPkJsBZDlIUhiWP
	SOORsMxokXSFIo84HM6AGvJX9lNTHgOcB2YcGsHh8wUHBxvNs0HBeaRUFjiwOVWTPQ3GsmiKP2TlU
	MKwt/oqOw02Z/BUYcWzWWfKiEtcy2kfksweBFRIG/ex8sewKc32K3IRDBAa1he33l05j8SldDfKRB
	MmzRSi4aAnxOw8QwZazgQYKSAuQOO+gc7mgX2RUxCC91TKv5Vn1gAjAj3HPsCLDNFv4qfUkxPuGn1
	A/sqzSKg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfj7c-0000000972F-3oCx;
	Mon, 21 Dec 2026 19:32:37 +0000
Date: Mon, 21 Dec 2026 14:32:30 -0500
From: "Liam R . Howlett" <liam@infradead.org>
To: Alexander Potapenko <glider@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Alice Ryhl <aliceryhl@google.com>, Andrew Ballance <andrewjballance@gmail.com>, 
	maple-tree@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] maple_tree: fix out-of-bounds read in node_finalise()
Message-ID: <oftmq5smv5qvrypgpuwquhlaatiomsl4qyhmfmsrimhqcvfphl@patxtuwrpep2>
References: <20261220134402.1021531-1-glider@google.com>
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
In-Reply-To: <20261220134402.1021531-1-glider@google.com>

On 26/12/20 01:44PM, Alexander Potapenko wrote:
> node_finalise(node, mt, end) treats end as a 1-based count of populated
> slots (in the range 1..mt_slots[mt]): it zeroes unused trailing slots
> starting at end, records end - 1 via ma_set_meta(), and its callers pass
> counts such as dst_offset in cp_data_write() and cp->end + 1 in
> cp_is_new_root().
> 
> However, the max-gap scan loop in node_finalise() uses an inclusive upper
> bound (i <= end), so it reads one element past the last populated slot
> (gaps[end]).
> 
> When an internal maple_arange_64 node is filled to capacity
> (end == MAPLE_ARANGE64_SLOTS, i.e. 10 on 64-bit or 21 on 32-bit),
> gaps[end] reads one unsigned long past
> `struct maple_arange_64::gap[MAPLE_ARANGE64_SLOTS]` into the immediately
> following struct maple_metadata meta (and tail padding).
> 
> This escaped KASAN and UBSAN because mas_pop_node() zeroes newly allocated
> nodes (so the out-of-bounds read observes 0), KASAN does not place
> intra-struct redzones between gap[] and meta, and UBSAN's array-bounds
> check loses the fixed array extent once ma_gaps() decays node->ma64.gap to
> unsigned long *. The out-of-bounds read was caught at boot time under
> Safe C (-fsafe-c) subobject bounds checking as part of the work-in-progress
> Safe C Linux port (https://github.com/ramosian-glider/safe-c-linux), and
> reproduced standalone with the userspace maple-tree test harness (72
> sequential mtree_insert_range() calls into an MT_FLAGS_ALLOC_RANGE tree
> reach node_finalise() with mt == maple_arange_64 and end == 10).
> 
> Change the loop condition to i < end so only the populated slots
> 0..end - 1 are scanned.
> 
> Fixes: a9c6716e088a ("maple_tree: start using maple copy node for destination")
> Link: https://github.com/ramosian-glider/safe-c-linux/issues/6
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Alexander Potapenko <glider@google.com>

I have the same fix in my branch.

This does not affect any user - it is benign, as you stated in your
description.  So we shouldn't be sending it to stable.

My patch also changes the kernel doc to make it clean what end
represents.

I've been holding off sending out unnecessary fixes until after the
holidays but this is the second one of my fixes that has been sent out
recently.

Thanks,
Liam

> 
> ---
> Note: An LLM helped verify the reproducer and draft the commit message.
> 
>  lib/maple_tree.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/lib/maple_tree.c b/lib/maple_tree.c
> index f7f51f1..2f7e4e3 100644
> --- a/lib/maple_tree.c
> +++ b/lib/maple_tree.c
> @@ -2024,7 +2024,7 @@ void node_finalise(struct maple_node *node, enum maple_type mt,
>  		unsigned long max_gap;
>  
>  		max_gap = 0;
> -		for (int i = 0; i <= end; i++)
> +		for (int i = 0; i < end; i++)
>  			if (gaps[i] > max_gap) {
>  				gap_slot = i;
>  				max_gap = gaps[i];
