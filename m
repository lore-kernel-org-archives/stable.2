Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803377;
	b=joI2Dh982Re134wIFX/S3kkPdYVXJq7VknrBoN9Taw6DpJI453kBZ4TuEQP+vm6bqWcN
	 G9JwSa1xZQYIFI8JCqdObIsZzPeU03Y3cup+gHYs3UpEt827lSUu8VrnAX20ZE6sC29Kn
	 MWu0Pzo9rdSfx+Q7+9WAjy9ImR99Yb+Rpy0uvgKvDCss5n8mZ/Cayzgq9egN5ojrZ70fF
	 Kc7yN9NBonM+1fFeXUgj2pKj5MqsF4loU5LnSWbOXkyMELpTmHi1CrLmZnD7lCmfGHAJe
	 G18aB5WfNqLZMPS0Io+9iXRVa++wr75v5btTfJMS85DrNIPKquOGvpvG9yc3oNJirdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803377;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XG3SrYrmGJuEmrdNPbZ/Y7gUJEIMCYaear0HL2h4jIQ=;
	b=Y1Zi24DfJTtjDvOVlDsPXeYm8v7o4gnde6xhrictU9UHadKOj8S+hO5/k1PlsM+rJMos
	 +8DRXbmTnxuG1Ca/AOiIXRtmaJqbOyXf0cREdBc3vzSelLWsX94TyxIlK8TFcblsl0BPY
	 8orefng7T2p3twvJMf1gdOsYKi2ipTERuhaTqWw/cuG8ad8zbqn8NlEFjsX45vDFzu9y9
	 hSgA2g0UxFVE1zG3w+Ix/izqqw2NyZ0ef7xjKnXz6w9tvHlxXT8Nb0O6YhoapASj2Btxy
	 PqztYtmxxiOht0b3CD1PjdaHCopDJrSY69Ok77WwZRMmMTI8hquLGwYfJqjn2SljmQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6Mr6TWt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5BF606A31D;
	Wed,  9 Dec 2026 08:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6Mr6TWt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33DCB1F00936;
	Wed,  9 Dec 2026 08:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796803377;
	bh=XG3SrYrmGJuEmrdNPbZ/Y7gUJEIMCYaear0HL2h4jIQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a6Mr6TWt8yoxTaK2gYiMyT5rPUXoY9ql3CPhCW6U7SkBUbKEdKi65DPWuCa0R5l2Z
	 IC0u6ngShdEOjEnBgEDmeCmOad2csOQd4ChhP6+oJRcYFd2SDpi0Rz9Nk8iWdGNE4q
	 uAbDl8bmCuxMhkC1LmYDEYPhtvKwljRioPKtsrmhKLsUsjNaFJUy/k37fAA937MIUl
	 nOUsPTw71ipZwdGYF8VmWOZ6RDUnncdnljyhAkFeG61o5cZolxlvVEmADI/3L+XkA1
	 kEB440cgw2jxLzvnffHhClT2d1ErpQN/klTaqGKdJU/m5zpowwlvletbscj3RH3lR5
	 hiYZe47VFWSqw==
Date: Wed, 9 Dec 2026 08:02:55 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Alexander Lobakin <alobakin@pm.me>, 
	Mel Gorman <mgorman@techsingularity.net>, "David Hildenbrand (Red Hat)" <david@kernel.org>, 
	David Rientjes <rientjes@google.com>, Gregory Price <gourry@gourry.net>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Usama Arif <usamaarif642@gmail.com>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 3/4] mm, page_alloc: honour PF_MEMALLOC_PIN in
 alloc_contig_frozen_pages()
Message-ID: <axkKol7_i9faeAlj@thinkstation>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
 <20261208-page_alloc-sashiko-fixes-v1-3-ee7f3bb197d4@kernel.org>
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
In-Reply-To: <20261208-page_alloc-sashiko-fixes-v1-3-ee7f3bb197d4@kernel.org>

On Tue, Dec 08, 2026 at 07:12:03PM +0100, Vlastimil Babka (SUSE) wrote:
> With ZONE_MOVABLE, gigantic HugeTLB overcommit, and the
> vm.movable_gigantic_pages sysctl enabled,
> alloc_contig_frozen_pages_noprof() in mm/page_alloc.c ignores
> PF_MEMALLOC_PIN during zone selection when faulting in a gigantic HugeTLB
> mapping under FOLL_LONGTERM.
> 
> This can lead to allocation from ZONE_MOVABLE and later fail
> folio_is_longterm_pinnable(). GUP would then try to migrate the folio,
> but alloc_migrate_hugetlb_folio() does not support gigantic hstates, so
> the pin can fail with -ENOMEM, even if contiguous pinnable memory is
> available in ZONE_NORMAL.
> 
> Fix this by applying current_gfp_context() before gfp_zone().
> 
> Fixes: 9e80e66ddaf7 ("mm, hugetlb: implement movable_gigantic_pages sysctl")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-f06466c2-0ceb-47c6-8d67-87e94eb01b8b
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon
