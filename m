Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742942;
	b=nFcTCBBaVH6dNZkiqtBxyuHcwOQj4n76kY8ggEItTIEHCyJ49RA+4OWQA5zmS54hRp7G
	 vbIb8agCRDElYny+qGs8pl+W2YBhSXOv/W/hk9kC+IETz1GOzyr0AJ42yEIRRxdREzoN4
	 vwgggtKYMBIs4sxSm95MWXNUZ85V2zqvxlbv1okKPB6rJENBVuyrE7gh22NxEFsR5A7dL
	 qY+F46hqyzYFXjvpqPvc21BOVn1NlDETNEELledBBNwFKwWDruG3XaTA6p4spAWtU5zTi
	 1qT11tS664e2xNnnRmPjH56KAiW/SCYaP5s8BF9/9wWj+ZRPp0JVBqckbbtleYD3lDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742942;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=nF9Tj0uJ8nSszreyU1u91AicH5GSxFJvkZGZvbN6i0M=;
	b=zRXmqT6VMyaWgTD1SFjUgqk19iTZzFYCL/8lVbtXDLBofFciCy14Pi8HukVRB0P/2U6q
	 uBcKAsDWWrkZnVso6OtmpUuuIVsUbG4GFOdtrcijfBMqBlm63UNnSyKkwmCcLPY4ZEK0d
	 QoNG2bYORBgSO0Kvh9P+038nH4Wmpri8UsESKeTkbkD5EgKmlnoGRu8nmJ6FyDeUAH4Qx
	 d5xaIop6rGUNS/XxBm5wOKaywarsCcIsNnQhlpOD5ORL7oCY0ir9On3FnjJahf/i8V/Hx
	 RuN9wLRV6r//PPw/3nmyM6pS0MCOLBCnWLHlwpzS/4epVwshvbhpZCAXI/AyEfkz3Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwaJ0BbP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6720C606A31D;
	Tue,  8 Dec 2026 15:15:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwaJ0BbP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94A581F0092B;
	Tue,  8 Dec 2026 15:15:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742942;
	bh=nF9Tj0uJ8nSszreyU1u91AicH5GSxFJvkZGZvbN6i0M=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=dwaJ0BbPjLRTT4O+3p5Z7zw1+qBtpApYHyCe1UF5KQwp2Y0CaL8OxgPHmzi9+ewyo
	 BpB2nU59DPJJjEYZJVTowS8IizskiUZOx5ym91KmTGbyY3N5Z51xnB1yM0xAhgyrwk
	 zwMga8ccsQ5NE9SNNkC7PaBNlAeobUR1L8z0N++0zvJH0VAOhGokI1b/uETDtAyJ/5
	 oZkxHuA6lXv4YgEQipN88qqWfv6zO5drzjPwb5afO052OOoaCz0COVg2iILcssAYBs
	 8ns3sVWX71CyFQ+mLoKiHiQORoWzQ/0jovxM1dQcCXHIFmLV/vidUG0ObqhBXoavbt
	 quIrIoKpJUcqw==
From: David Hildenbrand <david@kernel.org>
To: David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Matthew Wilcox <willy@infradead.org>, Chris Mason <mason@kernel.org>, 
 Gregory Price <gourry@gourry.net>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, kernel-team@meta.com, stable@vger.kernel.org
In-Reply-To: <20261207230805.3005925-1-kas@kernel.org>
References: <20261207230805.3005925-1-kas@kernel.org>
Subject: Re: [PATCH] mm/shmem: skip fault-around during hole punch
Message-Id: <179674293823.4179.16777093799961741150.b4-ty@b4>
Date: Tue, 08 Dec 2026 16:15:38 +0100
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0

On Mon, 07 Dec 2026 15:08:03 -0800, Kiryl Shutsemau (Meta) wrote:
> While punching a shmem/tmpfs hole, page faults in the range wait in
> shmem_fault() for the hole punch to finish. Read faults try fault-around
> first, though: filemap_map_pages() maps the faulting page and the pages
> around it while they are still in the page cache, and shmem_fault() is
> never called.
> 
> A reader that keeps faulting ahead of the hole punch remaps the pages
> before shmem_undo_range() gets to them. The hole punch must then walk the
> file's VMAs to unmap each of these pages, while holding i_rwsem.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: shmem-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm/shmem: skip fault-around during hole punch
      https://git.kernel.org/mm/core/c/f44c0023

-- 
Cheers,

David

