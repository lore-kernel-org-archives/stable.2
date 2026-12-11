Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956524;
	b=ARxNd4o+OYjTwnE4x1B/7wtBYpkd/BBEyxRCZ8Rc1kLpq4RChnl8AicGTkkUAPaPFxaA
	 hquK+/9tTYUxGX6lCOYc5wpmYgS3hw5K5qAH3svO80qjKlaKDziHf4xlrAVTYAlUSAQmc
	 YFDOXh5IQtf0Neti4hkKVuVRZFnDqkgM1yhcZQD8yk/whX1QAA/79YeWOMIQKcZ9133dJ
	 AC86x5hs6qJ9bqkuTLTT3eJHkQ8FLtuTJ8vUZdZdTqrJTm2pwh3VKhI2yhkrdpNrEJaV0
	 g4Ea0LLI11vIVo/BGdC02NhAPIR8QMrRfiNN1WUELCjTtWv379geAcIPmdKZvtPUpjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956524;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=ucLnEQRPfddLJ2Trr/zL1xEbp8oXLeF9qX0EikNb9l4=;
	b=47OeR2MDi8Q2DSUAIL6RVlhIbg0fQg3ks4JRupTt+G0FcaF9icUEo36sc16KZm+zHeNZ
	 yZbiuXGtKC9xJgh/gduqsmd4cWFrIaDzX/aVVXSbgjT5PCuA8IF4RsQ860OJC5UXqoQAK
	 UJQ5SsxIsKtjmGjcxAx4ihdCYx7p2XcdNlqMhl0PUX9n/ygZqD+EO3iHEz9YqwGJX/UTH
	 p3ZBf/FoSHGyKutYaH7XXIKrARGf1Iw1GXv0u74nTdA7tlBbibzAFt8hdoaDJ9BclooTn
	 EKz2C19aenqTtt5sBV+S5y4ZfnS41h/roSBwmZpFy13MP+tBk4Wwn4W+7Axtz/8emGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=k17E+TSb;
	arc=none smtp.remote-ip=91.218.175.138
Received: from mta0.migadu.com (out-138.mta0.migadu.com [91.218.175.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F35BD606A327
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 02:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F35BD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=k17E+TSb
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=w/ryasNNOpfC6+nemAVYKlvoa/ERBGv2YBi8YnY3nFU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796956522; v=1; x=1797561322;
 b=k17E+TSbMvR4rYzBeyqac3BSspRuCeSzm3BnIXDmjqSVLdoYMWw8HsA7BYR1obXRzWzG23yC
 UgWrs49YO8HfNkpbYpGvzi0fiNN27PpER9GwsOuUaNyKR8idHzFdLqCCR+1eX/IQE1RxxiHwjR/
 +zitp9Sqbqlf04NnUiLaEW9M=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fd51420720467999;
	Fri, 11 Dec 2026 02:35:19 +0000
X-Mizu-Trace-ID: fd51420720467999
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3] mm/hugetlb: charge hugetlb cgroup and memcg in
 alloc_hugetlb_folio_reserve()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261112-for-alloc_hugetlb-1109-v3-1-7a144510a373@kylinos.cn>
Date: Fri, 11 Dec 2026 10:35:01 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Jason Gunthorpe <jgg@ziepe.ca>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Dave Airlie <airlied@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 Ackerley Tng <ackerleytng@google.com>,
 Gregory Price <gourry@gourry.net>,
 Daehyeon Ko <4ncienth@gmail.com>,
 Hongfu Li <lihongfu@kylinos.cn>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <D11A5477-E831-4119-AF24-C896BE3A3E3D@linux.dev>
References: <20261112-for-alloc_hugetlb-1109-v3-1-7a144510a373@kylinos.cn>
To: Hongfu Li <hongfu.li@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Nov 12, 2026, at 10:15, Hongfu Li <hongfu.li@linux.dev> wrote:
>=20
> From: Hongfu Li <lihongfu@kylinos.cn>
>=20
> alloc_hugetlb_folio_reserve() hands out a folio from the hugetlb pool =
and
> consumes a global reservation, but unlike the fault path it never =
charged
> the folio to the hugetlb cgroup or to the memcg.  Folios allocated for
> memfd_pin_folios() through memfd_alloc_folio() were therefore silently
> bypassing the accounting: they are never charged to the hugetlb cgroup
> usage counter (hugetlb.<size>.current or =
hugetlb.<size>.usage_in_bytes),
> so the limits (hugetlb.<size>.max or hugetlb.<size>.limit_in_bytes) =
are
> bypassed.  In cgroup v2, with memory_hugetlb_accounting enabled, these
> folios are also not accounted in memory.current and are not bounded by
> memory.max.
>=20
> Charge the folios to both the hugetlb cgroup and the memcg, just like
> hugetlb_alloc_folio() does.
>=20
> Test with a process that creates a hugetlb memfd and pins pages =
through
> UDMABUF_CREATE. The counters were read while the folio was still =
pinned:
>=20
> Before this patch:
> $ echo $$ > /sys/fs/cgroup/test/cgroup.procs
> $ ./memfd-alloc-folio 1 &
> $ cat /sys/fs/cgroup/test/hugetlb.2MB.current
> 0
> $ cat /sys/fs/cgroup/test/memory.current
> 1351680
> $
>=20
> After this patch:
> $ echo $$ > /sys/fs/cgroup/test/cgroup.procs
> $ ./memfd-alloc-folio 1 &
> $ cat /sys/fs/cgroup/test/hugetlb.2MB.current
> 2097152
> $ cat /sys/fs/cgroup/test/memory.current
> 3313664
> $
>=20
> memfd_pin_folios() can now fail because the memcg charge fails. Two
> tasks allocating concurrently against the same memory.max may see a
> spurious failure. That failure frees the folio, returns the global
> reservation, and undoes the hugetlb cgroup charge, so no accounting is
> left behind.
>=20
> Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning =
memfd folios")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

