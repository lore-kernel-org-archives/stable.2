Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559954;
	b=XC7Oztb5OWgYyltwd/cD6m9fQQAY/lgg8bqC+wxEniiaAnqMPVYR/UKfFcG4UBioZEBE
	 Bm1Qxceu9A1tyw/P2DDh5ZeVlpSo9azdDmW6osMgo+qUmLG4dqo7GvNj9EvMncpulM32U
	 UZ82InUWoZyokU6OIy+8itjdR+QgoegeakXMjh9gq6DhUDD7kV1VkEzJfOl+4uKJ74yTm
	 Ml8GrlvmNheSJ3QR7vG3QRgLGZPfvq32tBVPXin0ZegL6w1NdacmHy5R8fXLC2QHcJkHi
	 ReQYgQNSsxkcIidPmSyjGffpzGOptGcHZTMVivt5qN7dhQUJUzNRj1253+L0FhsBwCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559954;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=K+gkVikgk+NjAqrDN8R2Lem2gbjD3znSqCp4XTBi8k4=;
	b=wkR3k3cOm2GTHDTtCfBL1BgZJ1s1KefUca+BRSqy7ZxkPE/cAsjiK4DOtisG1mXUmKgH
	 9zj7aFMg+VmxHkAwGybvDXPgr4SLFpZOIIzfryLXWMleO44DYyZNnsWm9TP6rSfMV7b32
	 R6eMLmpa4knFIt8IoRQUyuWXEini0qNHJKveynStSpn369ud3MbTHo5CobX1O8LEirdAg
	 phjiHp3NF9N8F/b58XuG2K8SW1Sf83mcsjl8+jtOp9PEiqJbxcHsdLfspPUYjPFQM7/Uq
	 pJz/HkCFHS+OylEgRaWByzeevFOf6AW1ZfB5Ms9YQg0Gr0G1HMZF0SrEcj7+8MrIN+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzIMNqSF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CDE606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 15:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzIMNqSF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A2461F000D9;
	Tue, 29 Dec 2026 15:59:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798559953;
	bh=K+gkVikgk+NjAqrDN8R2Lem2gbjD3znSqCp4XTBi8k4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kzIMNqSFBTcoMWDkbCbTSdE9c2vqTJw2+Sxdgf2Z+lY+JRVL33slMfstSyH34xLrF
	 D489pXsTXO0TFUADsoZ3zQ0eykcJcnZvsntYziLg9je0WvkjRVCgFosTZ2w/15YsGF
	 EZCyO8ZsQxJfilw5nF5sbcQIhWVBT9OrFS2LCHFRg1964lxL4pOaaFcaRcUG5b95/N
	 E3x/VUVmCd0KSAXGUnW/DvjewSGNiEleCDCIZ9yapclnYjw79qGA0JUWUNZVL7afbh
	 j/RIwAgFUqpL8cPynsWZu031Hir41clVqtL+/T2WN055D0gx93w4PyPoZ3t6NAao+t
	 nG3aTD+wGOUuQ==
Date: Tue, 29 Dec 2026 15:59:11 +0000
From: Harry Yoo <harry@kernel.org>
To: Kalesh Singh <kaleshsingh@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	stable@vger.kernel.org, Vlastimil Babka <vbabka@kernel.org>, 
	Sasha Levin <sashal@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, android-mm@google.com, 
	android-kernel-team@google.com, Willy Huang <willyhuang@google.com>, 
	Martin Liu <liumartin@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Mike Rapoport <rppt@kernel.org>, Will Deacon <will@kernel.org>, 
	Quentin Perret <qperret@google.com>, Oreoluwa Babatunde <oreoluwa.babatunde@oss.qualcomm.com>
Subject: Re: [PATCH 6.18.y] mm/slub: tolerate faults when reading a stale
 free pointer
Message-ID: <azPFlPIhgugZa8jH@kernel.org>
References: <20261222083919.1847464-1-kaleshsingh@google.com>
 <2026122213-energy-unlovable-adf6@gregkh>
 <CAC_TJve+KiWeu7XeXM95ww9f-vnXeyeCJPU7E0EmD0o7JCckHQ@mail.gmail.com>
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
In-Reply-To: <CAC_TJve+KiWeu7XeXM95ww9f-vnXeyeCJPU7E0EmD0o7JCckHQ@mail.gmail.com>

On Tue, Dec 22, 2026 at 07:21:13PM +0000, Kalesh Singh wrote:
> On Tue, Dec 22, 2026 at 6:13 PM Greg Kroah-Hartman
> <gregkh@linuxfoundation.org> wrote:
> >
> > On Tue, Dec 22, 2026 at 08:39:19AM +0000, Kalesh Singh wrote:
> > > [ Stable-only: commit 17c38c88294d ("slab: remove cpu (partial) slabs
> > >   usage from allocation paths") removed this code in v7.0 and cannot be
> > >   backported on its own. ]
> >
> > Why can't the whole series be backported?  Why this one-off?  It will
> > cause problems in the future for other fixes and backports as well, so
> > we almost never want to do this.
> 
> Hi Greg,
> 
> Thanks for the quick look.
> 
> 17c38c88294d is part of a 19-patch series [1] that replaces SLUB's
> per-cpu slabs with sheaves, and it depends on sheaves support added in
> v6.18. Backporting the entire series to the LTS trees seems riskier
> than this small fix.

Agreed. Sheaves fixed it accidentally by replacing the existing
implementation but it is too intrusive to backport and would cause more
headache.

> The fix stays inside get_freepointer_safe(). Mainline no longer has
> that function or the cpu slab code around it, so backports into this
> area already need manual work, and I don't think this change makes
> that any harder.

Uh, unmapping the linear map appears to be way more common than enabling
debug_pagealloc.

I hope we don't have to introduce additional overhead in the SLUB
fastpath tho... Hmm.

-- 
Cheers,
Harry / Hyeonggon
