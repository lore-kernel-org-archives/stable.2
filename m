Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210181;
	b=hkcCCV1IU4rl17IJaOs+XPvMFw5Iq7TD9HLzjeKQ7T8vLFst0eYkRip6c3cdRDpc7txR
	 hqpEUK6kBN+JtrCEQuT4hQC3OQDoVg5j6ItE7Ze4LqY+CyldxErb31t3sZ5OA2LjGCo1W
	 pXWlPuKaXCa23L77uGb7Plx3p12cVgtd0wLvcjke/9LFOFs1TpzCyJGodFunxNxg1sDbB
	 wI9vdLer6BUgLPHkeCbYh6hH9r+4G5/+N7shQZFmcP50EfgdL/1ph/PxmavHI5cv5wz2n
	 Bex7pBPfwYfFPZwEcy9lmv5XXYUqwuTs1VHSevRLT/FLUHAtbj9KGqWF4mk95wXyxNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210181;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6+gJNr9D9bemi4T8aduKkYs2E2llEWwwwx0lGUjagwQ=;
	b=T+Tlx8rnqr1Sszip7BPdmHH9lLXhFoT8GmNtqeq8ebBe6QF2ZOCmCyALW4ETd0N7e0Jh
	 4CnOjiEzwUiP7UhYJbNliLF8JAOeJK5JYjbsjHIZ6IdlE2DZ2d6Xi1/+EIHuATeaqJu9c
	 JDAS8eOEBdZ+7Rb03r0WZoIpuD0rtT4WwPuXOKTTrb+Ii8xD1seQ257Nb75WYn0/KDtPE
	 hD+hiCTbkt5JGfQYddyHKHldQfw8nKgxTs9LQ9eFtLS6C6EYjLFxhxRYD+t1Gzz67dClk
	 zKlRQXuFhj3lMVnDNdgTT3nCSLpEcOvo0nbR8Ee377NWpXWO2iVoiSS1j6Fo9vghT8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTQytvhM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7881606A31A;
	Wed,  2 Dec 2026 11:16:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTQytvhM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 217201F000C1;
	Wed,  2 Dec 2026 11:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796210180;
	bh=6+gJNr9D9bemi4T8aduKkYs2E2llEWwwwx0lGUjagwQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YTQytvhMvzJBM0yp8zT8P8OY/Iws70GZljRfAHR0CT1xwkhuTYXbMwmIoWAyKB9WK
	 ZsxNm53laJn4vXT17/324Og5GjaQU+6gbtvB9mVrWPmV3uW+rt4UBgwoqghpn5dtxg
	 FCUMa90CC+SXaFLyqgpFYmxVWpOcrfe+FpRFAccqS5a0i1QVeVazmLevKvwj3AVzSW
	 FT1Pxbqb1Ar3gDr8JzVo0jIoID2MXDSQ1iU864Ii0S76NDeKzhlkrkkyaoiLSiJzBV
	 78A02fTRqPFNH4fGDIdvZoBBRdMkrhi7TNfShncsw+HFaK0tFILibP2FkPkHIDJQ0a
	 Qc8yNctq7/B2A==
Date: Wed, 2 Dec 2026 13:16:14 +0200
From: Mike Rapoport <rppt@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>,
	Noah Weinberger <NoahWeinberger2003@proton.me>,
	Pedro Falcato <pfalcato@suse.de>, Peter Xu <peterx@redhat.com>,
	Vlastimil Babka <vbabka@kernel.org>, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, stable@vger.kernel.org
Subject: Re: [PATCH] mm/vma: undo userfaultfd unmap preparation when
 unmapping fails
Message-ID: <aw_9_olDK6cL7Ah1@kernel.org>
References: <20261101-uffd-unmap-abort-v1-1-1588d7a7c61a@kernel.org>
 <aw7cP2X55GmrAO9U@gremlin>
 <aw_E0GrHvFiXj_by@kernel.org>
 <aw_peySwzE_Rixs7@gremlin>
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
In-Reply-To: <aw_peySwzE_Rixs7@gremlin>

On Wed, Dec 02, 2026 at 09:50:55AM +0000, Lorenzo Stoakes (ARM) wrote:
> On Wed, Dec 02, 2026 at 09:12:16AM +0200, Mike Rapoport wrote:
> > On Tue, Dec 01, 2026 at 02:56:49PM +0000, Lorenzo Stoakes (ARM) wrote:
> > > Ahem. I see this got merged already without any input from VMA people :)
> > >
> > > The AI slop wave is making the workload nearly unmanageable, so it's easy
> > > to miss stuff, you are welcome to nag though.
> > >
> > > This gets fixed next cycle when the VMA tree becomes independent, but let's
> > > try to avoid this for the remainder of the cycle please!
> > >
> > > I wonder if we could have avoided propagating this terrible linked list
> > > stuff here. But ah well, too late.
> >
> > Believe me, I tried :)
> 
> Yeah I'm sure, sorry this grumble wasn't aimed at you :) this llist stuff is
> inherited crap and the AI fixes put pressure on getting known issues fixed.
> 
> >
> > > Maybe not possible for a backport but would have been good to explore at
> > > least!
> >
> > Maybe with vm_uffd_state in VMA, but that's a long shot.
> 
> Yeah, I maybe took some fields in vm_area_struct that impacted that haha ;)
> sorry about that...

I'll revisit this when AI fixes madness calms down.
 
> --
> Cheers, Lorenzo

-- 
Sincerely yours,
Mike.
