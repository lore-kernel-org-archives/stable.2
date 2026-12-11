Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012559;
	b=U824UkDk1HLiBYAqcADv/Za/cnNeydDmre2e057BznAqxmF5jFzzFk0LonpFI3RAGGOe
	 /Zbh5lRglrtg5XrHFdQMPBXNPnNn4mNY7Kv8pzPCYlKiGlGTqt+u2c+4UvE6KV561WYJS
	 zmReKXrWWm22apZUJQe1+dk3nWDrnZ7UGAECEdlNRuyUnfilJlMvE2hpUUoTNkvcPq4ks
	 ml88L/ttnS007mYD1h/j8Ul6P3KbCXwKFag1DMguvLHjsu7OfbNS/H5vao7Rc+6I94l2U
	 /sQpMjquWOvEECXWkhTYrINfYIQeXM8s7BAP4TGQXy3attLGMPQ1wsfFTz80Okn/JjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012559;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=WQad3TlVRh9n5k+iUers1HJmzGjgIII28WaBqtf66oI=;
	b=NZHMz7dJ1xdPjN8tV4Nx/pbrlIqv0WRsq/scpkUQo7tdKK1BhzJJ1obFNFNdg3JWHD/V
	 fftm+CdGt9lQ+smrGUWnzh6XDExAdnUb3wF6GjNiFEMqkOJbaYqQmwKfPsyPZ4qbBoF6L
	 46FGg8HZdEwh1JvUKlfmJV6R3H6x95TZ5bOyVAK9Mjh266sZb8RgL+4r3RsoV0PQa1Hnw
	 cuou7NPjTxYC+W4/X2VhfyRKpUoBj8XYtp/gMbeFHXGf/Vfb4ySYpGF2R1PO3aCvCKqtG
	 vcXWiJzPO7TR5jl+/oRQP2B3A85BgurTOSbtvJHNAMT/WcvOUTcRtV+4mB6B0GVsHYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NwfUFFy2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F4F606A325;
	Fri, 11 Dec 2026 18:09:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NwfUFFy2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FBCD1F01563;
	Fri, 11 Dec 2026 18:09:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012558;
	bh=WQad3TlVRh9n5k+iUers1HJmzGjgIII28WaBqtf66oI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NwfUFFy2jFC+ncBdZSj7wv6C/GynasAhsvt4KPx0EeMjOk5T1gm4Cr7QnoxHll1o5
	 HCT7YnQZ3Hb3xumO1P9kfTMmjRAb3F3+lTzR1TeG2F5i/2NOXeGpLRzkgEF2bGA0eX
	 KOt9r1zksfYvE++w6sooa02b5NJi5Ubju8dfHmct5FHWly6KktTmueqk8zn4QU2TRr
	 uIuU2tfMBinQ/jBm9rHhKpu1VO1K9GXjRw+FuGajJE18j/tEPZ1lfiUAZ7KrLu1pMb
	 vl35JmLmJ+oKombEwYgVe4gutN2pOyIBmffY6SBbuBbcqaKVPnr/EQg3tSctdB3x4H
	 vW2obdk/DO/vQ==
Message-ID: <f522d178-9d89-457c-961b-21c021c4e5bc@kernel.org>
Date: Fri, 11 Dec 2026 19:09:14 +0100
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
Subject: Re: [PATCH v2] mm/slub: copy only the requested size in kvrealloc()
Content-Language: en-US
To: "Harry Yoo (Meta)" <harry@kernel.org>, kernel-team@meta.com
Cc: Sang-Heon Jeon <ekffu200098@gmail.com>, stable@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Michal Hocko <mhocko@suse.com>,
 Danilo Krummrich <dakr@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 18:03, Harry Yoo (Meta) wrote:
> From: Sang-Heon Jeon <ekffu200098@gmail.com>
> 
> If SLAB_STORE_USER is enabled, the requested size is tracked and
> kzalloc() zeroes only the requested size.
> 
> But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
> the requested size up to ksize(p), which might be non-zero even if
> __GFP_ZERO is set.
> 
> So copy only the requested size instead, like krealloc() already does.
> 
> Cc: stable@vger.kernel.org
> Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
> Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
> [ harry: use page_size() instead of ksize() for large kmalloc. ]
> Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>

Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>

> ---
> Changes in v2:
> - use page_size() instead of ksize() for large kmalloc.
> - Link to v1: https://patch.msgid.link/20261201165256.1286791-4-ekffu200098@gmail.com
> 
> To: Vlastimil Babka <vbabka@kernel.org>
> To: Harry Yoo <harry@kernel.org>
> To: Sang-Heon Jeon <ekffu200098@gmail.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> To: Hao Li <hao.li@linux.dev>
> To: Christoph Lameter <cl@gentwo.org>
> To: David Rientjes <rientjes@google.com>
> To: Roman Gushchin <roman.gushchin@linux.dev>
> To: Michal Hocko <mhocko@suse.com>
> To: Danilo Krummrich <dakr@kernel.org>
> Cc: kernel-team@meta.com
> Cc: linux-mm@kvack.org
> Cc: linux-kernel@vger.kernel.org
> ---
>  mm/slub.c | 13 +++++++++++--
>  1 file changed, 11 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/slub.c b/mm/slub.c
> index d4a5985e8356..e27a3f00a295 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -7249,10 +7249,19 @@ void *kvrealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(size, token),
>  		if (!n)
>  			return NULL;
>  
> -		if (p) {
> +		if (!ZERO_OR_NULL_PTR(p)) {
> +			struct page *page = virt_to_page(p);
> +			struct slab *slab = virt_to_slab(p);
> +			size_t old_size;
> +
> +			if (!slab)
> +				old_size = page_size(page);
> +			else
> +				old_size = get_orig_size(slab->slab_cache, (void *)p);
> +
>  			/* We already know that `p` is not a vmalloc address. */
>  			kasan_disable_current();
> -			memcpy(n, kasan_reset_tag(p), min(size, ksize(p)));
> +			memcpy(n, kasan_reset_tag(p), min(size, old_size));
>  			kasan_enable_current();
>  
>  			kfree(p);
> 
> ---
> base-commit: 4eee01b1742414277e0b4ff1049f2402bdddfd54
> change-id: 20261211-krealloc-fix-f41f4f290c0f
> 
> Best regards,
> --  
> Cheers,
> Harry / Hyeonggon
> 

