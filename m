Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887101;
	b=jO7I28oIk94iWuG1rdpqpnYYhV54vKjcSj1cC5FGuYt1sbCDKr9aB4oG6J8LURYhnplL
	 4mYNNCcbu/nF1C/hLnMxiI3IG8Cd7c0jdJ3ZZHGVuL54gXByGy4MkUc+oxH+MbD50ALsR
	 14qwPD6t9ZKGUWLMXWoGJ9E8jGIhr8nHiqp3p8y291x6Xr6agxD7QNeoazcYjlhfSw6Ep
	 8II0dEQgntVOh7OCzZY9T9YaqW0XlwrF9QZqoQtn3UQVkst3AlJQAxS6KxR2oAkZLbOJv
	 Wcdr820Xa0lVXnIW5JpIwa4JIGF5JvaS/Ol+dsXyaTKyymTtKNKzIiGpVUq8S+azULQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887101;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=oGNEruStR4G3LX2VL4DkPS5XsS90NX5kS9UCmdj/rlo=;
	b=FHCZ8G6QAc2Ie5q8Ad3OGrruLfYdCKQtW7/kq4ZxbuSrlDostxxNKHWTbsUAeGl5af7J
	 us1/ByLqhg7Hvtq7mGRvFwWV/kS5f6txnrjqSEHt54trOEvbsqRS5yeIMXKpeySLLCv0A
	 n6IzR66fhSCSWwuCj62/mX4o2pGPdIHHY7gDNlK7WF2MBxdpWumkGm2+h0cKvwYM6BDKi
	 vOZykC+Lp72bgU0U+B940PQRdXlSBiy2Ksb/8hTz60Fw/m2v47mdDdFT8DF0+fNeA7XCz
	 r4uVG1Ox+mNRtCb9uUH9nw1zW0ex+URg16+xGs0lfJdNfe8smCuwstoZX9MF9fSb9YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ThU8H9FT;
	arc=none smtp.remote-ip=91.218.175.235
Received: from mta0.migadu.com (out-235.mta0.migadu.com [91.218.175.235])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB42D606A327
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 07:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB42D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ThU8H9FT
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PYmAyqyPRFQfrO/XAqV94Am8rNNzMmsomYG899b/n2w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796887098; v=1; x=1797491898;
 b=ThU8H9FTnUNqg4MnWrvPu60eQwi3lK9I8YPypOzelY0cbCwBjvbITbhhPfZi8ewH3PxEda0k
 S2cWZhA0lUIlSRZ0V61FrRzyU3BD+WqIpmhp8Yr2Ttz3I1/6tFkjiVu7muCPokk9ZqRjGs1U7K9
 M4q6RoWzn8qjIcnJzJif3Nug=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ba70d2869575fa7d;
	Thu, 10 Dec 2026 07:18:18 +0000
X-Mizu-Trace-ID: ba70d2869575fa7d
X-Migadu-Flow: FLOW_OUT
Message-ID: <405ea098-b9c7-4c8c-98c9-fd864c5398ca@linux.dev>
Date: Thu, 10 Dec 2026 15:18:13 +0800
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
Subject: Re: [PATCH v6 02/10] mm/kmsan: undo the shadow mapping when the
 origin mapping fails
To: Alexander Potapenko <glider@google.com>,
 Suren Baghdasaryan <surenb@google.com>
Cc: Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>,
 linuxppc-dev@lists.ozlabs.org, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, stable@vger.kernel.org
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-3-hao.ge@linux.dev>
 <CAG_fn=Xde25JscXTXTMjMAOKJySOtUFGYxeYJdhEtngq_Tax5g@mail.gmail.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <CAG_fn=Xde25JscXTXTMjMAOKJySOtUFGYxeYJdhEtngq_Tax5g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Alexander and Suren

Thanks a lot for both of your guidance. I've learned a lot.

On 2026/12/10 00:59, Alexander Potapenko wrote:
> On Thu, Dec 3, 2026 at 10:27 AM Hao Ge <hao.ge@linux.dev> wrote:
> 
> Hi Hao,
> 
> To confirm Suren's reply on the v5 thread, skipping the metadata TLB
> flush in kmsan_vunmap_range_noflush() on the lazy-purge path is
> intentional. Vmalloc shadow/origin pages are permanent per-page
> metadata (we do carve them out), and kmsan_vmap_pages_range_noflush()
> flushes both metadata ranges at map time.
> (FWIW, kmsan_ioremap_page_range() is missing a matching post-map TLB
> flush when ioremap reuses a lazily freed vmalloc VA after a small
> INVLPG purge; feel free to send a separate follow-up patch for that if
> you'd like, no need to add it to this series.)
>

Sorry Suren, my bad. I just realized I missed replying to your insightful mail.

I've done a walkthrough of the KMSAN code. I can confirm this is the
case. KMSAN reserves and binds shadow and origin pages for each page
once the buddy system takes over memory management. These pages are
not managed by the buddy allocator, so they are neither allocated
nor reclaimed. The allocator hooks just zero or poison their
contents in sync with allocation and freeing of the corresponding
page, and since the buddy allocator never hands these pages out, no
other code can ever own them.

Back to our vmalloc example, when we call vmalloc, we map the
underlying physical pages into the corresponding virtual address
range. Likewise, we also reserve shadow and origin address space
for the vmalloc region, and we use kmsan_vmap_pages_range_noflush()
to map the shadow and origin address ranges for the vmalloc virtual
range onto the shadow and origin physical pages of those underlying
pages.

I also tried to think of the worst case here. After vfree, the
underlying page goes back to the buddy allocator, somebody else
gets it and uses it through the linear map. We clear the metadata
PTEs together with the main ones, but we do not flush the metadata
TLB, so some CPU may still hold the old translations for the
shadow/origin VAs. Now if a driver has a use-after-free and reads
the freed vmalloc range on that CPU, its shadow lookup goes
through the old translation and lands on the metadata pages of
that page. Those pages are still the metadata of the same page,
they are just serving the new owner now, so the load is just a
misread. This does not affect subsequent UAF behaviour.

So for KMSAN, flushing the TLB at reuse time is acceptable and safe from my
perspective.

Thanks again to both of you for helping me sort this out.

Regarding the fix for kmsan_ioremap_page_range(), I'd be glad to
take it. It's a good chance to solidify what I've just learned,
but I'll get to it only after I wrap up my current patches.

>> kmsan_vmap_pages_range_noflush() first maps the shadow pages and then
>> the origin pages. If the second mapping fails, the first one is left
>> mapped, and the callers do not roll it back. The next vmap of the
>> same metadata range hits the stale PTEs again and fails with a
>> WARN_ON() and -EBUSY in vmap_pages_pte_range().
>>
>> Undo the shadow mapping on that error path and flush the cache and the
>> TLB for the shadow range.  The mapping may still be cached even though
>> nothing accessed it, and Documentation/core-api/cachetlb.rst requires
>> the cache flush to happen before the page table change and the TLB
>> flush after it.
>>
>> Fixes: 47ebd0310e89 ("mm: kmsan: handle alloc failures in kmsan_vmap_pages_range_noflush()")
>> Cc: stable@vger.kernel.org
> 
> We need to consistently CC stable on all the dependencies.
> I think it actually makes little sense for these patches, as KMSAN is
> a debugging tool, but feel free to keep the CC.

I will drop the Cc: stable tag in the next version.

> 
>> Suggested-by: Suren Baghdasaryan <surenb@google.com>
>> Signed-off-by: Hao Ge <hao.ge@linux.dev>
> With the stable tag sorted out:
> 
> Acked-by: Alexander Potapenko <glider@google.com>

Thanks.

Thanks to you and Suren for helping me work through the KMSAN logic.
I benefited a lot from this discussion.

Thanks
Best Regards
Hao

