Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797299871;
	b=vXUA8D/2umPPOxq3jM2PGvFMdy13bKbnvw4t5HC52o9np1lCTJXU9+PeTy9K8By9gtkx
	 tlIhA32Wi6IMkcl0rCRkfS0z57LBrB92cJjMaSkNJim/s/NyrEekfyR4GdGuTQqbXglZU
	 mK8rKbIgC0BChYPLgfA17R+0lhBgmfQE34SpkB79lu80lc/iqDhkIR/DuixYnV4MUHcCP
	 r4N5id7//dreTmMW3ZNnCQK0iwTmCeEPdRYzBa4w9o5L8Es0KolsqkffDUYRA1tpv5Rr1
	 zYQH9N14Vh8aHHvxG8bVT80GQFvHgnQE8+0iARMjJCxmnhdX8+5JequGbzwg6/4No+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797299871;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B7YuvH9wgNtfbkJDj8VN1W4/b/vcoaI16wHYYh3R44g=;
	b=NqjjvDHKLrFyHJsCnBz/CilVpSmpaDLjnL4xKb6cNHlw1Rgf0YH8CXMCdmZVvrlV/mty
	 1aQ4MZYG8RZRuBAK2D7j6ikwmUZ8y+dl8iXM7NRWScJEIXDd08HsOgZhX+cThP9UDWTaO
	 d4YNRQHgtm18HiWbnAzyGrXt68hiObnyIBzLxwVZ2987rI4OE6GvHS5m94AjsylNrv+LL
	 8pD8X4cOMWzAlTNnA77tiLlxocYTncJ96MYkgfoPx079HeeUedmFLNh+HsZ4faDSb8FJ+
	 1O0Ac20h1zVFX7XzIBo2jEXxWTbuVcusCM7U8FwKN+ktXrCLr9fBZrgYd9tajno9lzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=lSfXLrnj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF000606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 01:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=lSfXLrnj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14C881F00936;
	Tue, 15 Dec 2026 01:57:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797299870;
	bh=B7YuvH9wgNtfbkJDj8VN1W4/b/vcoaI16wHYYh3R44g=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lSfXLrnj/Opg+8k+odhfnoU5KoYnflR1LYGzEG5kHxVaCtrV/Axb8FZH+9DPFHe80
	 KFxfkSde+CLISHZUtp2rjgFOznK802zDcE2xKLhiXzk3EeolLxxjIj/sKnloggxDq0
	 u41vJTMcS+1eHVaL1b7b3teZ3HV/MjxYwcRRd7vo=
Date: Mon, 14 Dec 2026 17:57:49 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Barry Song <baohua@kernel.org>
Cc: Baoquan He <baoquan.he@linux.dev>, Thadeu Lima de Souza Cascardo
 <cascardo@igalia.com>, Chris Li <chrisl@kernel.org>, Kairui Song
 <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, Youngjun Park
 <youngjun.park@lge.com>, David Hildenbrand <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko
 <mhocko@suse.com>, linux-mm@kvack.org, Usama Arif <usama.arif@linux.dev>,
 Alexandre Ghiti <alex@ghiti.fr>, kernel-dev@igalia.com,
 stable@vger.kernel.org
Subject: Re: [PATCH v2] mm: swap: do not try to swapin large folios on
 non-THP_SWAP configs
Message-Id: <20261214175749.ebc6f1c6d22949abf97855f8@linux-foundation.org>
In-Reply-To: <CAGsJ_4w+TXgTksqQsfLb9U8eGiE9FAC-vbLMcm8gJT9cMuCmPg@mail.gmail.com>
References: <20261214-mthp_orders_below_swapfile_cluster-v2-1-185b55654ae7@igalia.com>
	<ayCZHK6C5jnW9yf9@fedora>
	<CAGsJ_4w+TXgTksqQsfLb9U8eGiE9FAC-vbLMcm8gJT9cMuCmPg@mail.gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 15 Dec 2026 09:38:21 +0800 Barry Song <baohua@kernel.org> wrote:

> On Tue, Dec 15, 2026 at 9:34 AM Baoquan He <baoquan.he@linux.dev> wrote:
> [...]
> > >
> > > As large folio swapout on such systems will be split into 0-order
> > > folios, and those will rarely lead to aligned contiguous slots being
> > > used, such mTHP swapins will rarely happen. That means that checks for
> > > such alignments will also waste CPU time, so just not try to attempt
> > > such large swapins in those systems.
> > >
> > > Running thp_swap_allocater_test shows no such large swapins happen. That
> >            ~~~~~~~~~~~~~~~~~~~~~ typo?
> >
> > [~]git grep thp_swap_allocator_test
> > tools/mm/.gitignore:thp_swap_allocator_test
> > tools/mm/Makefile:BUILD_TARGETS += thp_swap_allocator_test gup_bench
> > tools/mm/Makefile:      $(RM) page-types slabinfo page_owner_sort page_owner_filter thp_swap_allocator_test gup_bench
> > tools/mm/thp_swap_allocator_test.c: * thp_swap_allocator_test
> >
> 
> Good catch! I guess Andrew could update the changelog accordingly?

done.

--- a/patches/mm-swap-do-not-try-to-swapin-large-folios-on-non-thp_swap-configs.patch
+++ b/patches/mm-swap-do-not-try-to-swapin-large-folios-on-non-thp_swap-configs.patch
@@ -49,7 +49,7 @@ mTHP swapins will rarely happen.  That means that checks for such
 alignments will also waste CPU time, so just not try to attempt such large
 swapins in those systems.
 
-Running thp_swap_allocater_test shows no such large swapins happen.  That
+Running thp_swap_allocator_test shows no such large swapins happen.  That
 is due to the splitting of folios leading to a reverse order swapout of
 the 0-order folios.  But even with that fixed, large order swapins rarely
 happen.

