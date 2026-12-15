Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318319;
	b=qTnlBbpjkru2gEH/S9Qm7tR3rnYYnvrNaUICi/duKiKc7qYXFhFJVzn1aRw4Kg8FHXBo
	 Bb5NZIryD/kI1OXcJEmHBJ+D6U9O6llCM56enzgMWF+hjGK3jHApkOBOD2oybX+nNln1R
	 Urxia2N2NtQbNcEN8XGq/Rwp9QWJB2tyguHNy+eEKSLNwFfXy3ILT58CfgPjKUz/0D8og
	 CnLvmFgXgeTmHrKNuGxcYNJZ8OJr7hAjWj4x8+OXigJt31qKENZmQjTODWw7DEBvE+0l8
	 ejFQNZoDNdYuLB/aipQrBRMNghTstAcNlF1VeSwprGc0aB+zZiFfngtm9XyRH0E5QNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318319;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=UHQ7mbRwbvaFe8VBC+3Z/ZssQWS7tXz66Zyfz+v9WxE=;
	b=SrTxhBMeRt7ZnuFEazcs7Q0OFuYCvFwD6FkUzkpxznRBzOegHWqMSboP6PHLiVotomVl
	 CLl5gDwLkxYiXHqbidh4YdcrPgJ0HkgrPiWmiOBZE3msuYy1IaSkg99Gc7hZJOMSvy1CW
	 PgAKyFXeq61ZyJMHDcnKGRzca84ODKhPfLk8Cd2erhnNYoRLUpi5C6Flm2/pZrX5qmp39
	 JJ0Mu9PcQ6fZvectktz4tq1FZ6pJmtFCTPC4lEjEF05HhxUsxWeVUHHia2Sz3nn1FJeSs
	 y+ibx/eAWcsIgYTI0p9vtPs1oO2Pa81RxEbzKRYFXQPPJQJxjvZ1utMoahi4GbHZTgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="JUS/S3G0";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C72B9606A31D;
	Tue, 15 Dec 2026 07:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C72B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=JUS/S3G0
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 199B21477;
	Mon, 14 Dec 2026 23:05:15 -0800 (PST)
Received: from localhost (a085714.arm.com [10.164.19.28])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0D9033F632;
	Mon, 14 Dec 2026 23:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797318317; bh=7hXSKO2rfrD5puDAgg32ufcZSMP1smcMA7oAmo8q5Yo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=JUS/S3G0qgure8nyQP6gfxoT/eTcjHzOnD3YGoNZd8L7fVRT969KApAWbAq16KWG5
	 O7Nw4AqsgARtWN4AGZZwJ3OFlbZEm9qGOELOP595c+JKYOin9QJ4jxJvGJASAQta0Z
	 lcokEG/EdgOroswY74BAqWAyCxSWqFErkCkDfeZU=
Date: Tue, 15 Dec 2026 12:35:14 +0530
From: Anshuman Khandual <anshuman.khandual@arm.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Ryan Roberts <ryan.roberts@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Nick Piggin <npiggin@gmail.com>, 
	Peter Zijlstra <peterz@infradead.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Dev Jain <dev.jain@arm.com>, Linu Cherian <linu.cherian@arm.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v1 02/14] mm/userfaultfd: flush pending reclaim batch
 before filling private shmem PTEs
Message-ID: <rd6x7nxo354u24ztw7sv3xorbtttfyqnwatowstssvy3xzkle7@7anatdssmv3p>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-3-ryan.roberts@arm.com>
 <ec77db77-4f99-4565-9008-4ea7e1ad8a38@kernel.org>
 <64cfe338-9699-4900-9e12-99840fed2f5d@arm.com>
 <b1933fef-20ff-45da-bd64-469b4d8e8220@kernel.org>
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
In-Reply-To: <b1933fef-20ff-45da-bd64-469b4d8e8220@kernel.org>

On Mon, Dec 14, 2026 at 08:51:42PM +0100, David Hildenbrand (Arm) wrote:
> On 12/14/26 18:25, Ryan Roberts wrote:
> > On 14/12/2026 16:50, David Hildenbrand (Arm) wrote:
> >> On 12/14/26 17:41, Ryan Roberts wrote:
> >>> Reclaim can clear a read-only PTE mapping that maps a shmem folio and
> >>> release the PTL while the TLB flush is still pending. For a MAP_PRIVATE
> >>> mapping, UFFDIO_COPY can fill that empty PTE with an anonymous page
> >>> containing data supplied by userspace. UFFDIO_ZEROPAGE can install the
> >>> zero page. Neither operation needs the old shmem folio's lock, so either
> >>> can complete before reclaim flushes the old translation.
> >>>
> >>> On x86 and arm64, a thread can therefore read the old shmem data even
> >>> after the ioctl has returned and another thread sees the new contents.
> >>> On arm64, installing the replacement PTE before the old translation has
> >>> been invalidated can also violate break-before-make requirements.
> >>>
> >>> CPU 0 (reclaim)          CPU 1 (UFFD handler)     CPU 2 (reader)
> >>> =======================  =======================  ======================
> >>>                                                   Cache VA -> A (RO).
> >>> Clear the PTE for A.
> >>> Batch the TLB flush.
> >>> Drop the PTL.
> >>>                          UFFDIO_COPY takes PTL.
> >>>                          Find the PTE empty.
> >>>                          Install VA -> B.
> >>>                          Drop PTL and return.
> >>>                                                   Load VA through the
> >>>                                                   cached mapping to A.
> >>
> >> I think I argued somewhere already why we don't really care about it, and why i
> >> skipped this (and more similar things, like during UFFDIO_MOVE). In short:
> >> that's not how UFFD is used. UFFD users either zap or never fault in in the
> >> first place.
> >>
> >> Otherwise your UFFDIO_COPY / MOVE / ZEROPAGE will just fail unpredictably.
> >>
> >> So I don't think we have to worry about this in the context of this series.
> > 
> > Hmm, I think you're saying that if user space does dumb stuff with the API, and
> > end up losing coherence, when we don't care? Dev has a reproducer that shows the
> > user definitely can do this.
> > 
> > I guess on x86 the user is only hurting themself, but on arm64, this also
> 
> Ah, yes, that's what I meant. "nobody cares" but in fact "arm64 cares for
> different reasons" :)
> 
> > violates BBM requirement, so left unfixed, a rogue user could theoretically
> > force amalgamation in the TLB, which would be a security escape.
> > 
> > I can look into fixing it only for arm64 if that's preferred?
> 
> I guess we can fix this here for all. I was just confused for a second why we
> should care ...

Agreed, actually it makes sense to fix this in generic MM.

> 
> Would it really hurt if we just unconditionally flush_tlb_batched_pending() and
> get rid of mfill_sync_tlb?

But would not it increase the cost overhead on certain paths ?

> 
> -- 
> Cheers,
> 
> David
