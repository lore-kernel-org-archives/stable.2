Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795951270;
	b=pFpTWrURUef+TKD5nTQKz1I2OAwWywxhy58U8Us5lrPRpDT54gUvdGudPHnE2Tg7OYw6
	 mbCy0L399OI5enMHkH5AS6yh7V90P+9StqSZaMJX9oyhktRWF6KFVXuC1FeTTfjtFINpg
	 6jj2byIFONcyZmL2BpQ2lAcq9UencJVc6ezIWZZqiHqkKw42IYg1z+q7ujehpdAO24aub
	 kST2ya2tdmZ0etJVw6fMSTRHhw7ZnuZZgXVfDqRUgb0Qk5Ozm8YwqjroXE8gLag67Njk4
	 jJgxvoMy0mnHxoek1gP7rm9OFU1UvvE0lsYa6bLJyGHorPsVj1gvu2/nj7VK54dAKQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795951270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6rJGOtO2DiRVCVZajMikwxbr3wNBb+ema1W/MJyMpQM=;
	b=p7VCtSBzT+Y85emYUjoke87C3whtJNDjOFFNfF8SQXxakd4YW+zm5yaL4OuU26OYVvN4
	 JoLX8DQ5EPGXJo41vZ+x8uw4mupt45+Lbku/hzgAEu9niDgHP9Spht1Lbr8pKJAlq621X
	 Q72vt4VG9v/sY38pLPw9Hz9y9gy+pmRD5veYbF8EFZrIj4oDxn6vu4MMzF4FxiK/HkAHi
	 rL4Q6hgDlqz0l5VD94S4CqEOEAMqMxaaVaP7npc16MXeUYJSojEdzWD1K6LynXytODmzf
	 y+6rKwu/nxDCCwFydQqJbgjbbyIv+ei7s0OSUp+VGTR0kSHbCHSR+x+1EfVgwb6/HHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CeFQwAjD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECAFC606A323
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 11:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECAFC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CeFQwAjD
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c51373ae637so572130366b.3
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 03:21:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795951268; cv=none;
        d=google.com; s=arc-20260327;
        b=qzYbqdopX7wzycT1JPVo712HVZbFtRtMQYoyyR0CdZ+t0H3/GcAFBqMVdAijGMA6qX
         B0V2vgmY6ggz9W+gDNAUApanG/yYkxvRAqtA5xLW9srX9B22XJ3wVXZHnct6C2tLj0Vh
         U7O1Za5XZ///Io6u5o5M6jp8lmWrCnUNpRMvuHzYScVh0efffy6uuGLN1LuO2ZrRTwBp
         33M8RWuZhFgdNRAvwBWA9dbSYTHBisMDa13cb3QK2kJaGetRZrcT78uRD8WdK6QWBsXt
         Av6lZ6cLZX298cO8WuN0RDZfWr87C4+yLWAgAoRBQY6c1zlve1SPOw/EirvqK2aU73tl
         nFig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6rJGOtO2DiRVCVZajMikwxbr3wNBb+ema1W/MJyMpQM=;
        fh=uYD2erO3Uac7gTwsiP1Cj6WX2zf2ujWavxr92TZLVp8=;
        b=EBvpd5jrXE+xoUjAqGP2Je8PO6ERTPu3R7KnC8lv849BLOE/4ZcBwAfhPE175reKYA
         fCdO4iPfR2mk2Spsq8qsKmm9F4Fy1HBfy/vjmp7ejBmMvoeHhXBqtCSmH/0actlBxZEw
         ZyfBLUsjnWttuhjcOgsRO1IXsK0G77lLk+nPYOSDOomtugfHhhhmVWTv8qL/CGFNNYOd
         Dd+RxWjS0YdA9l1KH84BvZO7q/iPIRMpW1cDMDoYqoReelnXdteYnGog8AiS7EqKbIZu
         l9Us+kboINyUtRm+pHWRJntY1zyiEBldY713fWUmrZXijFmrLQrSgaReuBMGS/tsUqdk
         hjYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795951268; x=1796556068; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6rJGOtO2DiRVCVZajMikwxbr3wNBb+ema1W/MJyMpQM=;
        b=CeFQwAjDS3ENJ/aSNhmmVtCXfSLnGCiUyhlx4dhWpT+k3VK3iPuZ3vRrJYbwuJvjbK
         Q82qIKDWmSQRTz8ck+SzLDlxDJj0dz9iEpUgTrCliDjTgpyAVX9yCcccZgNPtIFlsMc/
         fjbI4XYshwNYiPmLUJxe2dCeUtOzuOLSuJXijnzLEJQdzfzlGI5Lck+K8W6n4HK9nZkU
         JwfQKwCjOvdW9yHtWIrp1y81sgPNlsZVfh1B/KF2EQLiqN+9lU++8Z+5FpknPeZCl/We
         7T+j/mS/4Eaov1IykNYwKYjd7htVT2JsJok5iGay4f1jo9Y6ATJnkKC3yPYNRwyzAMZo
         7htw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795951268; x=1796556068;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6rJGOtO2DiRVCVZajMikwxbr3wNBb+ema1W/MJyMpQM=;
        b=rp8xscl1KxpOEvU/4pvf4+y0/nb/nlDVcaHwG36WVXHFSK6pnVf8TmC+LVjivTadhi
         37bcLyqgc6qV1++GAl0iCy/FOMpcxGZp8FPRs3wRZQXwjDdAUYW54rURUZ9lrYN9J04M
         facA4xv2meEjwthT/gLQ8GZqYt3YT+VGOUJdLij2bIqalNgJ7qMgdF7mb2ToHJF4vmuC
         u5a/GGcY9/hVQyTilULjLUOnDNf7IDeAlfPXndX1JAWkBrnn+Qn3manOKT32YKV+knPW
         eWr/CVp/P6D690MFPf23UyObDr8VWzF3C+YRKdi+Uq1M9iridUB4zGGK+XhH9s0HxZyH
         a0vw==
X-Forwarded-Encrypted: i=1; AL+hErHdfXS1Lfv7wsEfOESLeTsp4WAPIi2509uBtxAfGuKGM698PzpFm8I9iF12Mmhute181bzlnXs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JPTBH0+hoEe8oRHAg8ffxf94+VdGvTShNGVMCgjFxBuoLbCM/
	ssUvwS2yb+b+1yOoPEzllvuWIBuveuK1Gmoom2i8gY9VeaaB2b5kdm0zs5i5dfRRF+5VJzwOW75
	TqtAsTK38lafGiJ8BgCOHqfI2+PoqqD0=
X-Gm-Gg: AZFdTZebALEkROIfVq9boY+A5tyJRW9INHkOXmSLh2Luzv3hpaONn81v47ua3Jcy76z
	YEj/5QOsMQpDIk5wEOSSBasHdLQAo2/tR4sghl78FpXSNHe5dESgUk5vB3/kS3HVrJ2mz9ixDtU
	sj3IWnyxgI2QD46uCAzdsaXbm1ZRR8SV+dE3U9CqxepF3h9qKFB/rRmfxPAoH9aFDIQsSe4SLYn
	Ad+vICDJV3oP1UWVhTkfZoS/8kqQLr1hzFTI8yvHp5gB/DhrN35H7JWvQ85pBuR7ZVtkSIXLKQZ
	54g5a686cvjrbEHknzVeeUcH9q143jX264ICb4CLWTgPm8tYRarDcxWyLOMYCC5R+Z5UV433Peh
	S/+4KerXe8QgIte5AMoRUuaRpIQIzXl9cYx4zX7xH1Wa2sWh2hu8dWcssz2TVZI8+AMg1iz4=
X-Received: by 2002:a17:907:7b92:b0:c51:df9b:8836 with SMTP id
 a640c23a62f3a-c51df9b8986mr536105166b.8.1795951268110; Sun, 29 Nov 2026
 03:21:08 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118-file_folio_flush-v1-0-e9e739ed14e0@kernel.org> <20261118-file_folio_flush-v1-4-e9e739ed14e0@kernel.org>
In-Reply-To: <20261118-file_folio_flush-v1-4-e9e739ed14e0@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Sun, 29 Nov 2026 19:20:31 +0800
X-Gm-Features: Aa3M54q8v7ICUJhCcRSKG6_3jMsRFeCif4JhCNwJEx3cOyCqTLNS0Fx9tF7H7sQ
Message-ID: <CAMgjq7DWWCF_iB+GmTciuXr=m=uk7mMmidvY=8yg6MH98X4oPg@mail.gmail.com>
Subject: Re: [PATCH 4/4] RFC: mm/vmscan: unlock unmapped folios only after the
 deferred TLB flush
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zhang Peng <zippermonkey@icloud.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, "Borislav Petkov (AMD)" <bp@alien8.de>, 
	=?UTF-8?B?Q2VuayBZxLFsbWF6?= <cenk@deepfinresearch.com>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Mel Gorman <mgorman@suse.de>, 
	Sasha Levin <sasha.levin@oracle.com>, Rik van Riel <riel@redhat.com>, Ingo Molnar <mingo@kernel.org>, 
	Peter Xu <peterx@redhat.com>, Hugh Dickins <hughd@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrea Arcangeli <aarcange@redhat.com>, 
	Thomas Gleixner <tglx@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Nov 18, 2026 at 5:22 PM David Hildenbrand (Arm)
<david@kernel.org> wrote:
> try_to_unmap() with TTU_BATCH_FLUSH zaps the PTEs, transfers the PTE
> dirty bit to the folio and defers the TLB flush. Until the TLB is
> flushed, other CPUs might still access the folio through stale TLB
> entries.

Thanks for taking care of this!

> Fix it by reclaiming folios in batches of up to 64 folios:
>
>  (a) Lock each folio, check whether we want to reclaim it, and unmap it.
>      Keep the folio locked if any deferred TLB flush is pending after
>      unmapping it, otherwise unlock it right away.

I'm not sure locking that many folios at once is safe under pressure.
Our first TLB batch flush series internally kept every folio locked,
but we found that unlock them improved performance further for
some workloads so we switched to the posted version from Peng.
But to fix the flush issue we do have to keep them locked though.

There is no deadlock, but seems fragile. e.g. shmem_get_folio_gfp()
takes a plain folio_lock(), so a thread faulting a parked folio waits for
the whole batch while holding mmap_lock, and the batch can be
blocked by any non-trylock part of rmap/splitting. The per-folio hold
time is much longer too. Maybe we can optimize other parts later
instead if there is any actual regression.

> Allocating swap space can otherwise only sleep when allocating memory
> for the swap table, which cannot enter direct reclaim or compaction,
> as reclaim runs with PF_MEMALLOC.

I'm trying to make the swap table allocation sleepless, so we no longer
need to worry about that :-D Lian and Chris are pushing on the swap
queue series and it should come after that.

> +               if (!may_sync_discard)
> +                       return -EBUSY;
>                 if (swap_sync_discard())
>                         goto again;

Hopefully the swap side can get rid of this too. The discard attempt is a
historical thing to avoid OOM on super slow discarding devices, reclaim
throttling (which is being unified for MGLRU) can handle that instead.

> +struct staged_folios {
> +       /* Locked folios, waiting for the TLB flush. */
> +       struct list_head unflushed;
> +       /* Unlocked folios, after the TLB flush (if required). */
> +       struct list_head flushed;
> +       /* Number of folios in the current batch. */
> +       unsigned int nr_folios;
> +};

Using a list is usually bad for performance IMO, Peng used a folio_batch,
which I'm also a bit concerned about stack usage-wise.. The overhead
could be trivial though, I tested this series and it's working

Ultimately I think we want just one or two unified batches for the whole
reclaim loop: from the very begiing of the call stack,
SWAP_CLUSTER_MAX is 32 which is the typical starting budget
under pressure, close to the folio_batch limit 31 already, and
we have a few of them already too.

> +       /* Collect more folios until we have enough or there are no more. */
> +       if (staged->nr_folios < MAX_STAGED_FOLIOS && !list_empty(folio_list))
> +               return NULL;
> +
> +       /* Flush the TLB and unlock the folios that waited for the flush. */
> +       staged_folios_flush(staged);

folio_list can get repopulated from shmem (pageout() passes it to
shmem_writeout()), so the loop can leave N already-flushed folios behind and
get NULL from it. Should be fine, but it blurs the two stages.

> +       while (!list_empty(folio_list) || !staged_folios_empty(&staged)) {
...
> +               folio = staged_folios_next(&staged, folio_list);
> +               if (folio) {
> +                       nr_pages = folio_nr_pages(folio);
> +                       goto reclaim_staged;
> +               }

This looks... really weird; it will be much cleaner with Peng's cleanup I
guess.

> +reclaim_staged:
> +               if (!folio_trylock(folio))
> +                       goto keep;
> +
> +               /*
> +                * We failed to unmap the folio, or it was mapped again while it
> +                * was unlocked.
> +                */
> +               if (folio_mapped(folio))
> +                       goto activate_locked;
> +               /*
> +                * While the folio was unlocked, writeback might have started, or
> +                * it might have been poisoned.
> +                */
> +               if (folio_test_writeback(folio) ||
> +                   folio_contain_hwpoisoned_page(folio))
> +                       goto keep_locked;

The writeback part may better at least have a folio_set_reclaim() so they
don't miss a rotation? Better if we can reuse the pre-stage checks by
splitting that part out properly.

I tested this on x86 under pressure (40 GiB in one process with
swap, 4 processes concurrently, and 4 memcg-limited cgroups reclaiming
concurrently): TLB shootdown IPIs dropped by 90%, wall time by 30%.
Clean page cache seems unchanged, and on arm64 nothing changes
either. Really nice result!

So it looks good to me, just a few nits and a lot of cleanup to be done.

Reviewed-by: Kairui Song <kasong@tencent.com>
