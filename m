Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660107;
	b=oDtUf//2ZQOzOvM4Bsx65GaY+ae9GlueEBXpQdzR6SmuWGBRj1mFBPKrNniqz8mOixrC
	 1UxpaNibrskKc+RXNhyW3ZF8nRYWwfmYblnNXJRqdIcn8P/MOnVb7/+ppGIQL88zcGXYL
	 JBXJXTirgiHgy7NJiX0IDpeoLGdYo5KdadbNwS8IsXo6Ahrq99EXWKnwZFtAEQDoYC7Hc
	 wobRI05/cmVsrwA+YaD2vRfoTwFw8PSLM3XVUclXhbVdxexCPRyYlVuMbY/3/jEXLrSDR
	 S1rRyrzroKgpf8b2jgMgdUZWGGEOOBrS4YSg4decfFIyqs8AnQAUDPRY4+gTSsUdI5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660107;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AGWdt3nuqCIVBxgVlxJ4oDTWLc3FRMKffY+aoK0wuDU=;
	b=OaUq/0bFuhGU1txazHI4bDNdoG8N5LsnGGJV0Jpld0zQ70yDBMHWolcWTB65ur8EU0G5
	 5c+vR/kuqVIuOg1yndQ3KrL4U3hZnddK5d2rHPMBH+1efqHfF6V5wae/NTgpfNbaSU2gI
	 C71o6ZkeXXwhE2syUXDr1sYJKawpNUopyXD9JGCfbmsd1jH4b2k1bpKFojy4qw688L2IE
	 R6TZHfaGm+CRS+Ojn/SzifpAGvOc6fBH+mr09DHYhSLAhypjdfhes8ZSj7Yjh2Wm8Pz5D
	 W9CiuZFKi6wv6bxTS+G4VBA1/A27bnbf5qAVLwaTKBUz9vo+/x8ec3GxVawnWc7Shnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YAGgNTE7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2095606A337;
	Mon,  7 Dec 2026 16:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YAGgNTE7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3FF41F00936;
	Mon,  7 Dec 2026 16:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660107;
	bh=AGWdt3nuqCIVBxgVlxJ4oDTWLc3FRMKffY+aoK0wuDU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YAGgNTE7/XRQ0tgXldPg2FTaqiGMESz1iNG+tueNb/bu+Ecg0wCRoAfBILAKsgkAX
	 rvOOxG7yueh43dW86KhagMzLBLJh3DVfiiysBBl/wf5kG7JyWVRkXsLhhYezURupuE
	 DelriyJnuz+GQX/Ohj/S2/FSDRRyI0kgtAjLxwXxlYMvILL5wWK59WN75NIs3wW1rv
	 1DNGtjO482iva/CbYRSM0dq9MobBrj44gIy4sxg+Zm3YwGuywIc1/KhaLOCInEhRnq
	 2U2BU6YPfvobozNwUBwIm6sFN3B4dz0X5oL0z7Wks66TyQrVhyVTeR5fxNZvxuNwh9
	 /nfT81kjBl8bQ==
From: "Harry Yoo (Meta)" <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: kernel-team@meta.com,
	Hao Li <hao.li@linux.dev>,
	Kees Cook <kees@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Chris Down <chris@chrisdown.name>,
	Koichiro Den <koichiro.den@gmail.com>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] mm, slab: guarantee kmalloc alignment for kmem_buckets_alloc()
Date: Mon,  7 Dec 2026 16:14:59 +0000
Message-ID: <179666007836.2350166.17512974612604935081.b4-ty@b4>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204-buckets-align-fix-v1-1-1526f39fde03@kernel.org>
References: <20261204-buckets-align-fix-v1-1-1526f39fde03@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Fri, 04 Dec 2026 18:17:19 +0100, Vlastimil Babka (SUSE) wrote:
> Sashiko report for my patch suggested that it broke
> __assume_kmalloc_alignment for kmem_buckets_alloc_node_track_caller().
> However it seems to me that's already the case for kmem_buckets_alloc()
> which does have this annotation but indeed the buckets are created with
> no special alignment.
> 
> Since kmem_buckets work like a private kmalloc() array of caches, it
> makes sense that they provide the same alignment guarantees, which
> actually goes beyond ARCH_KMALLOC_MINALIGN guaranteed by
> __assume_kmalloc_alignment.
> 
> [...]

Applied to mm/slab.git slab/for-next, thanks!

[1/1] mm, slab: guarantee kmalloc alignment for kmem_buckets_alloc()
      commit: 36530e70a1fa3ef9858220d921e125e01b657788

-- 
Cheers,
Harry / Hyeonggon

