Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710223;
	b=gtAuBg3AVe55olveIZMdGq5mcyKf1EThbW7hy4qteet+07iZN1GFUwxKIGgyzRh46xCq
	 r9fPNFJmos22XXRpfDUb/ki/5DPMXdKvZ/LwntYatjDsvZoTujygDCRNb/JL6mwhebO5G
	 catasm4rKlgzpvFk6n44q/Yr781J7rIkw27e/4ViJSLiinaDiCHCHboIynQUa1lECoCyg
	 dRHXrEYgTPqACn9p/WK1NpH5AkyTtDGml6hNLAZRUfj4ah/vHLX54j0g4NB85RqxZP7Tw
	 zeWFFwuyCLj6gYFi74UnaH/62TBFktm0FyYjR9gHImiSFHcUEBdIgb2mY2CC9/AieQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710223;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=hjIbe/IJBTDdllFkLAuq4Twn1wzUpNQlpheTW/AMTaY=;
	b=r6c8/MHRj/zCIrRmahLRGiMSX/pGwneUTENBhTI6UJVd57zfKFaJfkWr4ILipOMC/GeX
	 Vzy7OU6DwHSZqAUQsy1GVakcBVG47+0F7PwvxU8x49N8050YvUmekcWk7WnjfTLAx6UYL
	 2gnSemYpk3Gl/ByofXs6sZH0+/16Y54wQvgjz+4PFD0B0FX3lqzLdNaKS4MZaC+9eBCsj
	 C3KricukXCs+ZQjqsqT+UM3uG0tmqoopOrm5baGEI3XXYlHUclErFeI3UP2Ycs10CFz1j
	 NOF3Uuikj9fC8InhzqvtS+BvrtMqxrZe8bCN8sysD9HHYnztMCwHMF3Z7z8uRFdeN/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CSPsMmXW;
	arc=none smtp.remote-ip=95.215.58.207
Received: from mta1.migadu.com (out-207.mta1.migadu.com [95.215.58.207])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F753606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 06:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F753606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CSPsMmXW
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Qa/55PsUxB1Jg35zrocwbvkbxvLRPr5kO8INFdjGCN4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796710221; v=1; x=1797315021;
 b=CSPsMmXWpZ/rbAzmV3aIJ/5m5NnUBDOmIfhpv4wJqf/pmGzPsZszGkuAkE8AU7U8jfdJCP8P
 MgNLDlPDYqHwfbk/oJuAb/lDN28hZgwfkQgJ1U+tl6taAN59pj5EMDrIfFeiklme5/pRRHy1x9r
 mHCou2gr9S2m3hlEq5eefgnw=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6fa1d2b0d674cab1;
	Tue, 08 Dec 2026 06:10:19 +0000
X-Mizu-Trace-ID: 6fa1d2b0d674cab1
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
Subject: Re: [PATCH] hugetlbfs: don't update i_size and ctime when fallocate()
 is interrupted
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261208-for-fallocate-v1-1-171b44e94598@kylinos.cn>
Date: Tue, 8 Dec 2026 14:10:03 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Mike Kravetz <mike.kravetz@oracle.com>,
 Hillf Danton <hillf.zj@alibaba-inc.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 linux-mm@kvack.org,
 Hongfu Li <lihongfu@kylinos.cn>,
 stable@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <36BEBEA8-284C-47FF-B7F8-25856CE74395@linux.dev>
References: <20261208-for-fallocate-v1-1-171b44e94598@kylinos.cn>
To: Hongfu Li <hongfu.li@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 8, 2026, at 12:43, Hongfu Li <hongfu.li@linux.dev> wrote:
> 
> From: Hongfu Li <lihongfu@kylinos.cn>
> 
> hugetlbfs_fallocate() returns -EINTR when a signal arrives, but it only
> breaks out of the allocation loop: the post-loop metadata update still
> runs, so i_size is grown to offset + len and ctime is bumped even though
> that part of the range was never allocated. Faulting in the unbacked
> range afterwards can fail with SIGBUS under memory pressure while the
> file claims to be allocated.
> 
> Take the error path instead, leaving the metadata update to the case
> where the loop ran to completion.
> 
> Fixes: 70c3547e36f5 ("hugetlbfs: add hugetlbfs_fallocate()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

