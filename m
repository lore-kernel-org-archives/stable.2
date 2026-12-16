Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440644;
	b=eU/55Qkd1V6nA/PESQvDH/xlzA29dx3iuerQfj+Zbr4hSsDXySucuzF0vUrv1slS9dZl
	 UBOcF9Q0kb+9GVzXclAQNiQD67gi6NfdajZiglCxKn6JgAS/L+e1tU28GiN2/9zY8RBrB
	 aWL7tf4uOwWQw7xuA4L1LLJ36pqyMA8Gc8ejRNzxBf8vwow/A0/CQJbgt5JJ8Xrh4URli
	 aDlb9QbARIcMItY5WmF0oHshLB5t2kvnSd7XFM/pZusRaYy/QmBwL13KHk4vTE1ysDQZV
	 YZXq9lHHHYKg9LgmDIjgM8yw0dc4tzTDNCR4XynlvVMiZ4AlyDDX06s7Uho6ZF8rtvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440644;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=foBPgX3QkVX7EzLbKPPQuMmJ5GtKi6B9Tz/C0t3pwAc=;
	b=TefWXsqzvq2/PsavdrVYcRXt1RoIrUQ7mCYoobTvFVml0EAaWHvptS/LlpLW1ADLFcM0
	 MJkvfdYl9C5SVovLcU0kqYaDwvbhIGsLP50LUpd7T1ihBJE3T8RJI+mlgEgKUDO5cD/Wh
	 LqQ2oleLqiu9jTuf0V3PepUpMH7fW2W3eqIc2ma6bRxNGBqjxEKtOhaGCm9SHab45JLfv
	 ZmjHuUpUFLHQ63p+9Mkvz4ngIMkmcT/88kH8kAQgx59UHP51sfKq+1V9C86guHqohuuDR
	 AHedQj5DFFqpC28g3lpfawM5SyY/zNmOHznJsXElkS5BwzqxwsZkCyrGmiRDV0Cy4FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="NF/65EGF";
	arc=none smtp.remote-ip=95.215.58.195
Received: from mta1.migadu.com (out-195.mta1.migadu.com [95.215.58.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242B6606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 242B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NF/65EGF
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=x6MOwwerdHEBhMw9Ti2PiNtFvfmNv7u8SsCDwwEOKAk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797440642; v=1; x=1798045442;
 b=NF/65EGF9ok57zAZfDv3TXfzfTscxp1mMMO9mcL32tTohyVteOIwDrMnRPyVcPn/kDLLD/d4
 fU+zrHHnKp6VwLw+mFdTYAel89inVHaDviEce83v4v7pizNmypupbpW7w5lj1HOB+nin5dBa9Nb
 WYybtuRC72a7ZffJavWvZBBg=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 750eeaa1cd64d1db;
	Wed, 16 Dec 2026 17:04:01 +0000
X-Mizu-Trace-ID: 750eeaa1cd64d1db
X-Migadu-Flow: FLOW_OUT
Date: Wed, 16 Dec 2026 09:04:00 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Vlastimil Babka <vbabka@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Meta kernel team <kernel-team@meta.com>, syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
	Masaharu Noguchi <nogunix@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH] mm: don't disable IRQs for swap cache removal in
 __remove_mapping()
Message-ID: <ayLEDoS37zHr3qJ6@linux.dev>
References: <20261216154455.2928575-1-shakeel.butt@linux.dev>
 <CAO9r8zM2iA0x8yHbpW+3=6bO0=E0QQ_Ka2n+uDUU-w68db1hhw@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAO9r8zM2iA0x8yHbpW+3=6bO0=E0QQ_Ka2n+uDUU-w68db1hhw@mail.gmail.com>

On Wed, Dec 16, 2026 at 08:37:33AM -0800, Yosry Ahmed wrote:
> On Wed, Dec 16, 2026 at 7:45 AM Shakeel Butt <shakeel.butt@linux.dev> wrote:
> >
> > syzbot reported a lockdep warning in __zswap_pool_empty(). With IRQs
> > disabled, __remove_mapping() can free swap entries through
> > __swap_cache_do_del_folio() -> __swap_cluster_free_entries() ->
> > zswap_invalidate(). When that drops the last reference to an old zswap
> > pool, __zswap_pool_empty() calls xa_erase_bh(), and spin_unlock_bh()
> > warns because IRQs are disabled.
> >
> > __remove_mapping() takes the swap cluster lock with IRQs disabled when
> > it removes a swap cache folio. The lock itself doesn't need this, as it
> > is never taken from IRQ context. The only reason is __memcg1_swapout(),
> > which requires its caller to disable IRQs.
> >
> > Only one part of __memcg1_swapout() needs IRQs disabled: the update of
> > the cgroup v1 per-CPU event counters in memcg1_charge_statistics() and
> > memcg1_check_events(). They use non-atomic __this_cpu_*() operations,
> > and the uncharge path can update the same counters from IRQ context.
> > The rest of the function is safe with IRQs enabled.
> >
> > So disable IRQs around these updates inside __memcg1_swapout(), as
> > memcg1_commit_charge() and memcg1_uncharge_batch() already do. This
> > replaces preempt_disable_nested(), which was needed only on PREEMPT_RT
> > where spin_lock_irq() does not disable IRQs, and
> > VM_WARN_ON_IRQS_ENABLED(), which checked the caller.
> >
> > Then take the swap cluster lock in __remove_mapping() without disabling
> > IRQs, and drop the IRQ requirement from the comments of
> > __memcg1_swapout() and __swap_cache_del_folio(). Nothing else under the
> > lock needs IRQs disabled. workingset_eviction() only does atomic
> > updates, the swap cache stats use the IRQ-safe helpers, and
> > swap_cache_del_folio() already calls __swap_cache_del_folio() with IRQs
> > enabled. Reclaim now removes a swap cache folio with IRQs enabled,
> > apart from the cgroup v1 event counter update.
> >
> > VM_WARN_ON_IRQS_ENABLED() has no users left. Remove it, together with
> > CONFIG_DEBUG_VM_IRQSOFF, which only existed to enable it.
> >
> > Fixes: 2732acda82c9 ("mm, swap: use swap cache as the swap in synchronize layer")
> > Reported-by: syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com
> > Closes: https://syzkaller.appspot.com/bug?extid=8c0d16449ca24f4c9d82
> > Suggested-by: Yosry Ahmed <yosry@kernel.org>
> > Tested-by: Masaharu Noguchi <nogunix@gmail.com>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
> 
> LGTM, thanks:
> 
> Reviewed-by: Yosry Ahmed <yosry@kernel.org>

Thanks.

> 
> Aside: I also wonder if shmem_replace_folio() should be disabling IRQs
> while locking the swap cluster.

Yes, shmem_replace_folio don't need IRQ disabling and even
__folio_migrate_mapping can be converted to not need IRQ disabling. Let's do
this cleanup after 7.5-rc1.
