Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617309;
	b=IuK95XKTofP6S9hQyY4krXrEQkfPA+2PbNicz9JQryK2y4WuXv1BCWX7AP9LVXicA/gL
	 G9XkEUpHPrkBuRBs7qr0FVsD3UkUj9p3BM9XAtpC1ftmhTjdbZ3jIxe2cWsk+8G9S5KhE
	 7dScSg4WO8V/CUcefZt+QV4tp6xwLwS2S+WTOX7/jUfdXseWJ37IQy5B6N+J7ihRiGkUV
	 1e73AuouN3UWzHx8wtuOqQe1VxsRKiDpv6/cCqaPzq9QTc26BcIid/2KIKCAuILKeHBQ/
	 Y6UwGf5anCvCEMBmkyqWqUMq42xN5qQAomS8dNwTyJKqRlX0p29ocot4jI8y+g1qpRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617309;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cP+ObODHSDJ//E5lkjJaWov+NB/g+GJUV41BhHFAHEo=;
	b=IsrqLnrSesHPZ1u+ZPSE45GO9MgWWkI8/X1xt25WGVIlovMGa1iKI/ZOjMYB+QGNPqQ/
	 fU6xuKL27LYPmLl8SGEz8pv4HERAfwe1rhL+R4pQ7YJGiZUHHQLoAYbItUEotFhlc3FL8
	 +58bAoqJaQQdyz7sI/GQTNhV+SREw5ZGints/1xsGZwM9gSfNi6YhTiH/L813itPDnqer
	 DpJ9tgy42LJeep00wBxI0l3h+z82XWZpjKowJU2Rmj0BM/iKoewqhvUhLz5kD2D8zHr7t
	 9uA6K5bKVi/a4UrR6+ucnu+1HiO8nP50WA80gTGsTL+YJBtVJ2lx2wP0DkttPv+qNbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="p/tr4iij";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B73606A31D;
	Mon,  7 Dec 2026 04:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=p/tr4iij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67D2A1F0093B;
	Mon,  7 Dec 2026 04:21:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796617309;
	bh=cP+ObODHSDJ//E5lkjJaWov+NB/g+GJUV41BhHFAHEo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=p/tr4iija68mMquFPzZZacRtesMeURhKa52a1tCIbU3ZuRL2GaYUbDvAvwXbri93/
	 yFiR8+qA9T3/xAc7h59zpXw0rKksbQDNX1HgHocqboKNK7NymRa/OCMcSPycPNg1dM
	 /9F+xneyWCdA8Tgj4G5tawsHCnmUYvqiGxIdLMrk=
Date: Sun, 6 Dec 2026 20:21:47 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Suren Baghdasaryan <surenb@google.com>, Vlastimil
 Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, Pedro
 Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, Jann Horn
 <jannh@google.com>, Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Kairui Song <kasong@tencent.com>, Kefeng
 Wang <wangkefeng.wang@huawei.com>, Usama Arif <usama.arif@linux.dev>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mm/mincore: check each page's own swap slot in a large
 shmem entry
Message-Id: <20261206202147.45452ba4fe03ab0cd5464718@linux-foundation.org>
In-Reply-To: <20261206042154.2023282-1-hang.zhengyang1010@gmail.com>
References: <20261206042154.2023282-1-hang.zhengyang1010@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun,  6 Dec 2026 04:21:54 +0000 Hang Zhengyang <hang.zhengyang1010@gmail.com> wrote:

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

So mincore has been busted for a couple of years and nobody noticed.

And our selftests never caught it.

And there's a somewhat similar issue in MADV_WILLNEED.  It's a
performance thing rather than a correctness thing, but it's arguably
more serious: MADV_WILLNEED only brings in first 4k page of a
swapped-out large shmem folio so the remainder will still get major
faults.  

Your fix lgtm, thanks.  I prepared and tested a 4-patch series:

1: add selftesting for 2
2: add selftesting for 4
3: your fix
4: fix MADV_WILLNEED

I like the selftest to precede the fix to make the fix more easily
demonstrable.  This does create a tiny bisection hole but nobody will
care.

The MADV_WILLNEED fix is somewhat partial - it brings in the memory as
order-0 folios, which is current behavior.  A later optimization could
make MADV_WILLNEED use larger folios.

I'll send those out now - please review.
