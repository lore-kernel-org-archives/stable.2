Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=96.67.55.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678923;
	b=smB3HLLfnU1kxFPicHl7o7EMUawM7fh61IEVJqFq6xCC6/MWFXhtzbP9In7v/KmsAhFB
	 Ie3Thi8Lyo2598e4cGsz470ziYti6jdRYX2my5hNkghq6OImG+AvnzUm5eW4jZqeZrPZg
	 TYOrUzZP/YAplisBpZWrBnRxa4XTRQFMMykWWcSjsmv3t+Tomdzf/EsNBX4+zFc6KsSrv
	 9iNZJJR9KI6UUNSq7cS3BROgjhAZwx0XNCv5iZEDuf1+cIunteo3KhQ1mPhTUwk8uCT83
	 D5A5qUkn6bWQcd7SlTHTOqGHSSobjdJtw6LKLMy862xtVWQbKAGJHF3jiaHtSLOQtGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678923;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=dJarFmKXpdkDw7KOkMkCNvKQUNQrzzdrmEJo7XfAI7Y=;
	b=m1u1nyNCBF5pWAVhSW/roFxcnV767bHSCi1eZjpgV0148k4ARhKT6HWfk2gCdz4R95X6
	 p5xADT0AtuIugMGP13BnGQaJ/QuckgMzRAzlmE0UKufk4sovPCnyTVZjgrLpqhnjWsf9y
	 uhzXfWLVF1eM6noLNLmCu3Vuq+MbfL64yoTu18jAVO9PgtzTluQigH14Ai6RuoFmfvWoO
	 wXto50R67Z1+6eoo9ARv6ZuRZ4vGzDBTgLpgEZCt6X63X5K2//pIfgIiBOGBntDCEGRzQ
	 C9uZxdvHTfDUtCr37yqiLLzwvGcPua7ErmLoQR88gPiY5fcK+TopO1QCgHgjTjLbVhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=surriel.com;
	spf=pass smtp.mailfrom=surriel.com;
	dkim=pass header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=fGMTb6VN;
	arc=none smtp.remote-ip=96.67.55.147
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA395606A338
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 21:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA395606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=surriel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=surriel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=fGMTb6VN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=dJarFmKXpdkDw7KOkMkCNvKQUNQrzzdrmEJo7XfAI7Y=; b=fGMTb6
	VNT6YR19zI0Lts5C4dhDvZEihW+ieabIHDzud/kMbY3y6V0z2OeIOFxNKkKSaJtVdfrRp6+9iAdge
	pT1fJ6Os6Dbcp0s+++w0oL0ERPykSYiBoIzukTIzFfQjfS5TH6q/NPa5uIOMPdqaFa2ij8gpPaZ3i
	LOJjvm71JHkUrr0aplEw86Zi0aZnIY/RklJCBPlFvAqB8Xmx3jK7X1xls/M2lI62/He32o8LZcg5P
	U0PT3dYQkP0+2iD7RElcKSdu9i1NULNVj96XUYSuw2aKCTd99PGg4TK1NGbpxjc3pqxtGMo01T8LM
	y3rEVbpJxbLcpLplHiUeQYl6umQA==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xagFS-00000003D9d-2Ov7;
	Mon, 07 Dec 2026 21:27:50 +0000
Message-ID: <ef05f74cbd98a30415b939d9d7e60c33be291f16.camel@surriel.com>
Subject: Re: [PATCH] mm/mincore: use correct swap entry for large swapped
 out shmem folios
From: Rik van Riel <riel@surriel.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Hugh Dickins
 <hughd@google.com>,  David Hildenbrand	 <david@kernel.org>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>,
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka	
 <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato	
 <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Andrew Morton	
 <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, Hang Zhengyang <hang.zhengyang1010@gmail.com>, 
	stable@vger.kernel.org
Date: Mon, 07 Dec 2026 16:27:50 -0500
In-Reply-To: <20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org>
References: 
	<20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org>
Autocrypt: addr=riel@surriel.com; prefer-encrypt=mutual;
 keydata=mQENBFIt3aUBCADCK0LicyCYyMa0E1lodCDUBf6G+6C5UXKG1jEYwQu49cc/gUBTTk33A
 eo2hjn4JinVaPF3zfZprnKMEGGv4dHvEOCPWiNhlz5RtqH3SKJllq2dpeMS9RqbMvDA36rlJIIo47
 Z/nl6IA8MDhSqyqdnTY8z7LnQHqq16jAqwo7Ll9qALXz4yG1ZdSCmo80VPetBZZPw7WMjo+1hByv/
 lvdFnLfiQ52tayuuC1r9x2qZ/SYWd2M4p/f5CLmvG9UcnkbYFsKWz8bwOBWKg1PQcaYHLx06sHGdY
 dIDaeVvkIfMFwAprSo5EFU+aes2VB2ZjugOTbkkW2aPSWTRsBhPHhV6dABEBAAG0HlJpayB2YW4gU
 mllbCA8cmllbEByZWRoYXQuY29tPokBHwQwAQIACQUCW5LcVgIdIAAKCRDOed6ShMTeg05SB/986o
 gEgdq4byrtaBQKFg5LWfd8e+h+QzLOg/T8mSS3dJzFXe5JBOfvYg7Bj47xXi9I5sM+I9Lu9+1XVb/
 r2rGJrU1DwA09TnmyFtK76bgMF0sBEh1ECILYNQTEIemzNFwOWLZZlEhZFRJsZyX+mtEp/WQIygHV
 WjwuP69VJw+fPQvLOGn4j8W9QXuvhha7u1QJ7mYx4dLGHrZlHdwDsqpvWsW+3rsIqs1BBe5/Itz9o
 6y9gLNtQzwmSDioV8KhF85VmYInslhv5tUtMEppfdTLyX4SUKh8ftNIVmH9mXyRCZclSoa6IMd635
 Jq1Pj2/Lp64tOzSvN5Y9zaiCc5FucXtB9SaWsgdmFuIFJpZWwgPHJpZWxAc3VycmllbC5jb20+iQE
 +BBMBAgAoBQJSLd2lAhsjBQkSzAMABgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRDOed6ShMTe
 g4PpB/0ZivKYFt0LaB22ssWUrBoeNWCP1NY/lkq2QbPhR3agLB7ZXI97PF2z/5QD9Fuy/FD/jddPx
 KRTvFCtHcEzTOcFjBmf52uqgt3U40H9GM++0IM0yHusd9EzlaWsbp09vsAV2DwdqS69x9RPbvE/Ne
 fO5subhocH76okcF/aQiQ+oj2j6LJZGBJBVigOHg+4zyzdDgKM+jp0bvDI51KQ4XfxV593OhvkS3z
 3FPx0CE7l62WhWrieHyBblqvkTYgJ6dq4bsYpqxxGJOkQ47WpEUx6onH+rImWmPJbSYGhwBzTo0Mm
 G1Nb1qGPG+mTrSmJjDRxrwf1zjmYqQreWVSFEt26tBpSaWsgdmFuIFJpZWwgPHJpZWxAZmIuY29tP
 okBPgQTAQIAKAUCW5LbiAIbIwUJEswDAAYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQznneko
 TE3oOUEQgAsrGxjTC1bGtZyuvyQPcXclap11Ogib6rQywGYu6/Mnkbd6hbyY3wpdyQii/cas2S44N
 cQj8HkGv91JLVE24/Wt0gITPCH3rLVJJDGQxprHTVDs1t1RAbsbp0XTksZPCNWDGYIBo2aHDwErhI
 omYQ0Xluo1WBtH/UmHgirHvclsou1Ks9jyTxiPyUKRfae7GNOFiX99+ZlB27P3t8CjtSO831Ij0Ip
 QrfooZ21YVlUKw0Wy6Ll8EyefyrEYSh8KTm8dQj4O7xxvdg865TLeLpho5PwDRF+/mR3qi8CdGbkE
 c4pYZQO8UDXUN4S+pe0aTeTqlYw8rRHWF9TnvtpcNzZw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-07 at 20:16 +0000, Lorenzo Stoakes (ARM) wrote:
> A swapped out large shmem folio is stored in the page cache as a
> single
> multi-index entry, which however contains the swap entry of its first
> page
> only.
>=20
> mincore_page() as a result incorrectly looks up this entry for every
> page
> in the folio's range and checks the swap cache for the first entry
> only,
> thus misreporting residency.
>=20
> This is an issue as the swap cache may contain only some of the
> folio's
> pages if it is partially swapped in.
>=20
> For instance, madvise(..., MADV_WILLNEED) could read in only the
> first page
> of a folio, after which mincore() reports the entire range as
> resident.
>=20
> Fix this by introducing shmem_swap_entry() and using it in
> mincore_page().
>=20
> This function looks up the entry and its order under the i_pages lock
> and
> offsets the swap entry to that of the page at the specified index.
>=20
> Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
> Reported-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
> Closes:
> https://lore.kernel.org/all/20261206042154.2023282-1-hang.zhengyang1010@g=
mail.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>=20

Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.
