Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491755;
	b=dNb7sZ+Qanx0m092AeCnkYwF+bVW9UlbGp30AmZ89wIn0mIallU0YQW35RMp3hVjhUuo
	 WTGVz3xAJxjFonn8qjkgzmTVum0+RQ59sEPcBSnNHicUYofHXnu3gagy1pgKe5T7oMFw8
	 KXd1MqrLniQcRZzg44F/iQ0FEmWB7pDblhppWY4hcNZk1q11ZKXCCfBSEV15MXzByqe1R
	 xINqgzFmvphQ10GUVrywMrCwSCEtsAIU/rcWfSefzNY7J+endrSqgzw9vaGCabUNCPalT
	 xBis6K8ALx+1p/pJNfkwJVK5IUqnhdiABENeFH50heQ5QqpiV2PapukJee648oJ33dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491755;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ANHDA2bkhqxQeeDpfjojw/r/N1/w/B+W2XYrak6QwDg=;
	b=FYE27c/Dbhfjw3GRbDZNBMdu05HlgYWyQ9aPF4bbSeoHckSdIML6Vyn6agdIavE8r5ce
	 vVYvbq0qYGptZgkmYCWEuHJxQ48qCDoTAEzNjWq6zqK9voeSRy8MDaQQ1VqkwKo+Br2RO
	 tyaypunm+M0GV6pqTdoxsCvu+ptkEljC767odnvsuUkusp3UGFws7jugai9+DtQodMg98
	 frROvDz3A7pvZ3PPXlpcwMAwaOYMkF2SinHCkQ1iDwPBMNif8VVu0Am9U0EU8UmBUFQkh
	 535Hli1h7/G4hFdZHe5H/G1ESGDiZIqcxzO+Hx5V2lng9uDT5Hvo39kxek/f8L96iHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbIeuiDC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18BD606A31D;
	Thu, 17 Dec 2026 07:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbIeuiDC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6BE31F01565;
	Thu, 17 Dec 2026 07:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491754;
	bh=ANHDA2bkhqxQeeDpfjojw/r/N1/w/B+W2XYrak6QwDg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dbIeuiDCYoWeW6GZ5oG81UlCYjYSdOReZH5kfRL7Xu/mS0ZDKPYLW/TVk7ZZlJm/k
	 9nxLuAJDxz0M1WhrLA6bGbIOnIYEnBEGEoLCFff8O85ldKml7ApDmre1YHpQEtVhje
	 T60dwWbvp+weZOzgKyI6a0pAV2DMcgDnY9NEXqkVpFaNeeBGpwrHoyuH2HqF0zptUs
	 U2oUDK/HrOckoMX4EXcDpIpGXr2lSWfCsYFliOPhGzIBoW3WnldIHro99WLkvzU7zk
	 RDapIDScQec+9nuapoxLgMq2UpnEhXRUzOeQS2psOkeI0LkCMAHiBpRED423u+dRyJ
	 HxSvuWxC9Qeyg==
Date: Thu, 17 Dec 2026 09:15:45 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Ryan Roberts <ryan.roberts@arm.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>, Dev Jain <dev.jain@arm.com>,
	Linu Cherian <linu.cherian@arm.com>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v1 02/14] mm/userfaultfd: flush pending reclaim batch
 before filling private shmem PTEs
Message-ID: <ayOMIVopPVCpY5jO@kernel.org>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-3-ryan.roberts@arm.com>
 <ec77db77-4f99-4565-9008-4ea7e1ad8a38@kernel.org>
 <64cfe338-9699-4900-9e12-99840fed2f5d@arm.com>
 <b1933fef-20ff-45da-bd64-469b4d8e8220@kernel.org>
 <6a2b28a1-3632-4b4e-a4c2-2ca180e00961@arm.com>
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
In-Reply-To: <6a2b28a1-3632-4b4e-a4c2-2ca180e00961@arm.com>

On Tue, Dec 15, 2026 at 08:25:37AM +0000, Ryan Roberts wrote:
> On 14/12/2026 19:51, David Hildenbrand (Arm) wrote:
> > On 12/14/26 18:25, Ryan Roberts wrote:
> >> On 14/12/2026 16:50, David Hildenbrand (Arm) wrote:
> >>> On 12/14/26 17:41, Ryan Roberts wrote:
> >>>> Reclaim can clear a read-only PTE mapping that maps a shmem folio and
> >>>> release the PTL while the TLB flush is still pending. For a MAP_PRIVATE
> >>>> mapping, UFFDIO_COPY can fill that empty PTE with an anonymous page
> >>>> containing data supplied by userspace. UFFDIO_ZEROPAGE can install the
> >>>> zero page. Neither operation needs the old shmem folio's lock, so either
> >>>> can complete before reclaim flushes the old translation.
> >>>>
> >>>> On x86 and arm64, a thread can therefore read the old shmem data even
> >>>> after the ioctl has returned and another thread sees the new contents.
> >>>> On arm64, installing the replacement PTE before the old translation has
> >>>> been invalidated can also violate break-before-make requirements.
> >>>>
> >>>> CPU 0 (reclaim)          CPU 1 (UFFD handler)     CPU 2 (reader)
> >>>> =======================  =======================  ======================
> >>>>                                                   Cache VA -> A (RO).
> >>>> Clear the PTE for A.
> >>>> Batch the TLB flush.
> >>>> Drop the PTL.
> >>>>                          UFFDIO_COPY takes PTL.
> >>>>                          Find the PTE empty.
> >>>>                          Install VA -> B.
> >>>>                          Drop PTL and return.
> >>>>                                                   Load VA through the
> >>>>                                                   cached mapping to A.
> >>>
> >>> I think I argued somewhere already why we don't really care about it, and why i
> >>> skipped this (and more similar things, like during UFFDIO_MOVE). In short:
> >>> that's not how UFFD is used. UFFD users either zap or never fault in in the
> >>> first place.
> >>>
> >>> Otherwise your UFFDIO_COPY / MOVE / ZEROPAGE will just fail unpredictably.
> >>>
> >>> So I don't think we have to worry about this in the context of this series.
> >>
> >> Hmm, I think you're saying that if user space does dumb stuff with the API, and
> >> end up losing coherence, when we don't care? Dev has a reproducer that shows the
> >> user definitely can do this.
> >>
> >> I guess on x86 the user is only hurting themself, but on arm64, this also
> > 
> > Ah, yes, that's what I meant. "nobody cares" but in fact "arm64 cares for
> > different reasons" :)
> > 
> >> violates BBM requirement, so left unfixed, a rogue user could theoretically
> >> force amalgamation in the TLB, which would be a security escape.
> >>
> >> I can look into fixing it only for arm64 if that's preferred?
> > 
> > I guess we can fix this here for all. I was just confused for a second why we
> > should care ...
> > 
> > Would it really hurt if we just unconditionally flush_tlb_batched_pending() and
> > get rid of mfill_sync_tlb?
> 
> I have no idea; I was trying to minimise the chances of actually flushing.
> 
> I'm using mfill_sync_tlb() in a later patch as a convenient place to put the
> sync_tlb_flush_for_bbm() call. But I guess we are going to try to figure out a
> cleaner way to do that.
> 
> If we don't care about performance here (or are convinced this won't hurt it),
> I'm happy to change this to unconditional flush_tlb_batched_pending().

Normally UFFDIO_COPY/ZEROPAGE are completion of a page fault reported to
the userspace, which is not exactly a fast path.

It's still worth benchmarking, but I believe there won't be measurable
difference in realistic scenarios.
 
> Thanks,
> Ryan
> 

-- 
Sincerely yours,
Mike.
