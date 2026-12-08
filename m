Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796699444;
	b=CvF/7Vxu7ehxMAqgnnKG/aMNwZsdIG2CyYESfYxk70cgjgB55jhI/oA/joMd1wWMPNc7
	 AcI1PbjSQJGa4xuN2AtnIPlYHjlJBzSz43sZIcFxHb7fgOBy2FnXsipMKq+aeIoDF5iUG
	 Ad+QL6wiz11xpLdcZTSODXcglTHVRvfqu284XNkYUtHdZOx5hNptmlAkIQ5w7e1YVaItn
	 hYPok/XGqgm8urPIHH9Cg12SvFWVWluPmpuR6SMoOobWW9OTCVe0yqhgqDjrvWoh11hfE
	 Wtbmiw7RDyzNBDJKkSxn6MDG/hXpZm14Vlr/BN90s6PU/HBQbi/nDp28OAEG6qdY3ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699444;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=s8PefN/o9/cuGrV2Os1+feUHQBtdsqgtKKIwVX4ZS/A=;
	b=eHLyy1rr38iXiiQkrpZ1bhAAsITNfkwtNsI4QhvM1EBln1b/O/EdXeXnq0CQL4cqvGmV
	 /QwSSEaTiUbuNwPmzQwVzhB8oZWdoS26o8Nus2kQBDrmL7PcUY64dZyQBRLXibckcBpeA
	 K62WhidcfygVkJxoTYSy6/1tD+l4ZiDLwnmHFPjNzWViWlEV8wZUgqlnYMKVdduZaa++b
	 j7l5FcTpiVaQmtGW2xd4ghPs0ditBvitRKxu+QnzKGyaB2zLasySI7FEbvZBqYNiCIdtu
	 fig+WYQRCELK+NoiDhbR/egXEESYelC9Drhq833Q8ir7/p3vgrt1zIa3UK+WDHNSCSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Tm8nHbUV;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30071606A31D;
	Tue,  8 Dec 2026 03:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30071606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Tm8nHbUV
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796699440; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=s8PefN/o9/cuGrV2Os1+feUHQBtdsqgtKKIwVX4ZS/A=;
	b=Tm8nHbUV34rnGxehYKPCGBjNTG6MxPgtqO2LxbR20B6ylCjHAvlQc9MkV+AAodO8h0ShoikCH7mPQVReASYJ14k7bIQsyhGejYk/oGh9czPtYrvPcg5poUOJByIxwMejSrYDaizmd+auyP8s9WRzhTrX4M7TvcsVA+XQoZ/bIcE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=11;SR=0;TI=SMTPD_---0XGex90B_1796699439;
Received: from 30.74.144.138(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGex90B_1796699439 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 11:10:40 +0800
Message-ID: <220040d8-642d-40e3-966b-a15875be1bde@linux.alibaba.com>
Date: Tue, 8 Dec 2026 11:10:38 +0800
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
Subject: Re: [PATCH] mm/shmem: skip fault-around during hole punch
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Matthew Wilcox <willy@infradead.org>, Chris Mason <mason@kernel.org>,
 Gregory Price <gourry@gourry.net>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, stable@vger.kernel.org
References: <20261207230805.3005925-1-kas@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261207230805.3005925-1-kas@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/8/26 7:08 AM, Kiryl Shutsemau (Meta) wrote:
> While punching a shmem/tmpfs hole, page faults in the range wait in
> shmem_fault() for the hole punch to finish. Read faults try fault-around
> first, though: filemap_map_pages() maps the faulting page and the pages
> around it while they are still in the page cache, and shmem_fault() is
> never called.
> 
> A reader that keeps faulting ahead of the hole punch remaps the pages
> before shmem_undo_range() gets to them. The hole punch must then walk the
> file's VMAs to unmap each of these pages, while holding i_rwsem.
> 
> Consequently, any user that can read the file can make a hole punch, and
> writers of the file, stall. Many mappings of the file make each walk
> slow: with 20000 of them and such a reader, punching a 64 MiB hole takes
> 16 seconds instead of 10 milliseconds.
> 
> Give shmem its own ->map_pages() that leaves the fault to shmem_fault()
> when the fault-around range overlaps the hole being punched. shmem_fault()
> then waits if the faulting page is in the hole, and maps only that page
> otherwise.
> 
> Like the check in shmem_fault(), the new one can race with a hole punch
> that is just starting. That is fine: racing faults only need to be rare.
> 
> Fixes: f00cdc6df7d7 ("shmem: fix faulting into a hole while it's punched")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> ---

Make sense to me.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
