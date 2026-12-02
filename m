Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205060;
	b=jSsJEFFXKR/tMXY2GIXQvvu+cBGhIkk9JkAVhjB6qz01IMDqxLI+e74+LlH18Rgnc5EB
	 kwKgWSkBiUsnzsgFGJdecVleU3rqfcwVtGaqnpnYtzJxh9rSMf014vl1l8sTINf2RsHAv
	 6o/9A7EG2+Dtk8LB46QopF10OpZSrF0L4EiM+BlygAX+x1P/wI724bi+Kz0/N99yPrhyt
	 ZdAlZWyUG+7IxLvyghzOXB4UVBpqiQhDDDOFGK+9XnNrvYYkIUD0E3ZZYHwpmSs4WRYDM
	 G2PNFT8XxfNAtJ5FL4n0oBnCnERCk9FO6C70JwMZDwKhL5Mr4w8owvqlHhWZOOf1gqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205060;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5du5erQRICA6SYB+gT5BM0A4n7uToWxKlXMp7KtaYC4=;
	b=ICGzmtgjurUfWdACL6r990wjNtko5xWxnU/aaiCTOrl6iTi+BB/RBspGMEzpFurUX+Ei
	 Bzo1/ZnNmL7lTp9E2Znyu6Lb/HPa9NqwY/osKyInwlHAqNPv+aslWNaG+jfE8bH+2bESL
	 fEiuIHYNIzQlA19hj7ai0xWShIKd3sZSOqRtC0sSOLUKvXbR38HOHoiblGjpbw1uYYqY4
	 aSxrXDB0IsCMfUVxXTs9NJ5eW7X4euj963ow6KL4qItzihj+YvNZWJK1Id3QGJenJXuRl
	 Li7BCeyFGEVBfUKyO5Yh0ykAtEEsupKQb0QPX2X4Qo+aejmjHWBMXCdGcu2ADBV+oQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjttC9SL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F14606A322;
	Wed,  2 Dec 2026 09:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjttC9SL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2195A1F00893;
	Wed,  2 Dec 2026 09:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205060;
	bh=5du5erQRICA6SYB+gT5BM0A4n7uToWxKlXMp7KtaYC4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EjttC9SLVHoA+X5y/vY1OgIJ4gySuEYoyY7CNL/aZgXcaeWEs4xkct8FYtWThU+gg
	 /NE4WiFbywJdwsCOfs5NwSj5nErqrMnCae6W5GHxM+cgHTf/nD76by7fzfEU1XB76j
	 HNXJHHL0uaG7sfesXqgPFW3CvJ69oYWMWYspJD3cojhfBU3t/DTUgWxPyvXShDFxb9
	 Ki7tt1BYvc8XI2rUke79aCCKSxI2hL+YUoFxfGvIRZftf9px3/u8yhna31rDo4/0Ex
	 MEzTNPoW9veOc3neAYrojgwRtq0+ARNLzk9St9y9rTmUQGSPQwk2vBaHH2HpbYLnHQ
	 6MXwo3cqfgEww==
Date: Wed, 2 Dec 2026 09:50:55 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	"Liam R. Howlett" <liam@infradead.org>, David Hildenbrand <david@kernel.org>, 
	Jann Horn <jannh@google.com>, Noah Weinberger <NoahWeinberger2003@proton.me>, 
	Pedro Falcato <pfalcato@suse.de>, Peter Xu <peterx@redhat.com>, 
	Vlastimil Babka <vbabka@kernel.org>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] mm/vma: undo userfaultfd unmap preparation when
 unmapping fails
Message-ID: <aw_peySwzE_Rixs7@gremlin>
References: <20261101-uffd-unmap-abort-v1-1-1588d7a7c61a@kernel.org>
 <aw7cP2X55GmrAO9U@gremlin>
 <aw_E0GrHvFiXj_by@kernel.org>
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
In-Reply-To: <aw_E0GrHvFiXj_by@kernel.org>

On Wed, Dec 02, 2026 at 09:12:16AM +0200, Mike Rapoport wrote:
> On Tue, Dec 01, 2026 at 02:56:49PM +0000, Lorenzo Stoakes (ARM) wrote:
> > Ahem. I see this got merged already without any input from VMA people :)
> >
> > The AI slop wave is making the workload nearly unmanageable, so it's easy
> > to miss stuff, you are welcome to nag though.
> >
> > This gets fixed next cycle when the VMA tree becomes independent, but let's
> > try to avoid this for the remainder of the cycle please!
> >
> > I wonder if we could have avoided propagating this terrible linked list
> > stuff here. But ah well, too late.
>
> Believe me, I tried :)

Yeah I'm sure, sorry this grumble wasn't aimed at you :) this llist stuff is
inherited crap and the AI fixes put pressure on getting known issues fixed.

>
> > Maybe not possible for a backport but would have been good to explore at
> > least!
>
> Maybe with vm_uffd_state in VMA, but that's a long shot.

Yeah, I maybe took some fields in vm_area_struct that impacted that haha ;)
sorry about that...

--
Cheers, Lorenzo
