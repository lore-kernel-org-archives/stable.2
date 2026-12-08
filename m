Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737420;
	b=FcQHWyfo78EZVWhrjX1eRfyhoNTUO+EzXHPzrVaC3Q1ZPWAyu01BIwZxhJSw3zgaExCz
	 2P4ShczHpxRu0zoeawTvD6V1IdvDEbvGzHPkfn296jpApmR+0gExC2K4RlFkLCf5EtEkD
	 tkWN3bSPrOYKQskDP0KdrTKn2lx24LBvGBrftMo4RQlprwTM8JQZvM59FYHjswRObCIwY
	 FhfrxGXHkblfKrx3D3jiyukMMDNdDXFNLN6dU5lbnwtjr5rV0QdAmkqw6Y0N2LfVpyXrg
	 mRQYk4dd+JuWLx2Z5ccR9SLs/cpKPSnlKCBj5css98SGx10xY/UmXCCmv7j7cW6jOlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737420;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Content-Transfer-Encoding:
	 From:Mime-Version:Subject:Date:Message-Id:References:Cc:In-Reply-To:
	 To:X-Mailer;
	bh=gfjqpcx538wn6Kx0elEkFLYsUsJH9mv/TE6UtumDRuk=;
	b=zDFNHI9ChUA1eu7P6RsMi/7GfSIbXlkSuTCbwyBRrgrNFD06AyrXme8UV45fUkgXPgPM
	 Iyhhb3VGmxG714cQw+xltMhXD2IHnd9mkw5uf/7uLYxWjT5fFSt6BBm/F6+FXz8wfb3OV
	 X9fRIkBx2vf+7ou72naXLWt4W7mS6URShmBHEsh+eh0MDgEc6SNwbY/e/ZIl6d13JwNGU
	 Hh2tulQsvFlYQvx40nDuIreDESwR1ATUu2JITz9XXYQwuhOl2MlqcbHQ1m6a/3wr5/tRm
	 sogUV3tKTX1Nq9krgqOYBQ1OTQM47CB7cfaSYpo9uU4oNciQVk21hJTCiMTIVO8pkZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QofhT2DB;
	arc=none smtp.remote-ip=95.215.58.23
Received: from mta1.migadu.com (out-23.mta1.migadu.com [95.215.58.23])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D88606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 13:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D88606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QofhT2DB
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gfjqpcx538wn6Kx0elEkFLYsUsJH9mv/TE6UtumDRuk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796737416; v=1; x=1797342216;
 b=QofhT2DBl0eSlFFoRr4VlMdRUZsUwVqZF8Pf29H8GShLWwwU5E8E9ZqDfCfgZorHBLRY7g3C
 kvX14d0eMnWkGeeH34AaDXlOvmGSsS9ZZqwDoAhC3OtryrxjI5Kj1tG+amTPBBNS3ixZ6lKNVQd
 RRYV3RdAZ3M0P9nNYSchDJrc=
X-Envelope-To: stable@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id d3391512f8eefd25;
	Tue, 08 Dec 2026 13:43:36 +0000
X-Mizu-Trace-ID: d3391512f8eefd25
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Muchun Song <muchun.song@linux.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH] mm/hugetlb: always wait for free_hpage_work in test_pages_isolated()
Date: Tue, 8 Dec 2026 21:43:07 +0800
Message-Id: <20585B06-00BE-4934-8711-085DE164FD82@linux.dev>
References: <20261208-for-hugetlb-patch2-v1-1-0ef4fe6c7bed@kylinos.cn>
Cc: Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Ge Yang <yangge1116@126.com>, hongfu.li@linux.dev, linux-mm@kvack.org,
 Hongfu Li <lihongfu@kylinos.cn>, stable@vger.kernel.org
In-Reply-To: <20261208-for-hugetlb-patch2-v1-1-0ef4fe6c7bed@kylinos.cn>
To: Hongfu Li <hongfu.li@linux.dev>
X-Mailer: iPad Mail (24B156)



> On Dec 8, 2026, at 21:15, Hongfu Li <hongfu.li@linux.dev> wrote:
>=20
> =EF=BB=BFFrom: Hongfu Li <lihongfu@kylinos.cn>
>=20
> wait_for_freed_hugetlb_folios() skips flush_work(&free_hpage_work)
> when hpage_freelist is empty, but free_hpage_workfn() calls
> llist_del_all() first, which leaves hpage_freelist empty, and only then
> walks the detached chain, restoring the vmemmap and freeing each folio

vmemmap restoring may take more time,

> with cond_resched() in between. The list gives no indication that the
> work is still in progress: while the worker is walking the detached
> chain, hpage_freelist stays empty and the folios are neither in the
> hugetlb pool nor in the buddy allocator.
>=20
> test_pages_isolated() can therefore run in that window, find

so the window maybe large.

> PageBuddy(page) =3D=3D false for the folios that are still being freed,
> and fail with a spurious -EBUSY. cma_alloc() then returns NULL although
> the memory is already free.
>=20
> Flush unconditionally; flush_work() returns immediately when the work
> is not queued or running.
>=20
> Fixes: 67bab13307c8 ("mm/hugetlb: wait for hugetlb folios to be freed")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks=
