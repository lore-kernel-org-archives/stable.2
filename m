Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.139.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410744;
	b=Xgv97crktzbwdPB7epHFP4MJio+0Zi5s8iBmnZYNWIUUPw12EkqR+6BwRe7KfcijuH3C
	 J9tvxfFr1v+7f2levxJwTLexlrmiIsYyzbUD+zdkDI8I7FnecYiyTx32yWqZTFhhLP/LQ
	 d/wi/oAVSUTA3glBV8CwVxAOnk1iF+sswOvQSicsAfm/noPDREcZxbOxcdzcPH0pfqOlx
	 YejsMpH44xySFTCVW3BZPbGOXCQG96erBiW/PwZ9XeU6//jGe8SSVQsQ+eq6q0zKMFR12
	 tUOcJ+20X8BQO0dCOP9h6VEPT/KMksEJ6laDV9QZaBILUpAQgL4FOV+56gP5SmFdhjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410744;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=pQDgujTcaEC0qWeOtMeQXSYxMNllqvTE0F9kHLz4Onk=;
	b=NkeImVuNphEggyzuJ5mKvWvjzFebK0gmx7SDzG0Lt2w7ZAyCHFFJPuZ5VKvnoBtJRDv6
	 drqCGQ4VG/dM5vqv66KmAlTPNBuH+gv2yHxSoJTOgoK5TgWECZZyzgGpYc45lltjXv3EZ
	 e29T7riMFUIQVKt1AAjjmTNK3qlcEZM9tL3QqPftWf8kFsRwKr7E+3+qLu6WzijHAvLru
	 fK8PM+stAfbioLvgmmfHy+KdDAeLzsed7g5JhxwmXQMl872ZW5jRlf57FLdd4K2+h8yoP
	 Wcg0Bk/Y8bSfZLjN7Gzf1Hmot3er9Gpbl8tzC0eytf6VR6KnD6vN/uTbsiSVDSuugmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=BsBIMIHS;
	arc=none smtp.remote-ip=68.232.139.117
Received: from esa4.hc1455-7.c3s2.iphmx.com (esa4.hc1455-7.c3s2.iphmx.com [68.232.139.117])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 976BB606A31F;
	Wed, 16 Dec 2026 08:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 976BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=BsBIMIHS
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797410743; x=1828946743;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=GJJ/rmpnfJ6qK4DxQCAsCYHm6uLRcHl5PcAFYkglWmc=;
  b=BsBIMIHSlkIWVc/BYtXxGXoAkkm606J5qYP7UNpB5EORIIukaIE6DC7c
   3ClZYMwA9w2T/6MGTHGcK0aZeEMJHK3Y9/0gK9m/xklgGfGzxJy8aq+cQ
   NVD9oc3JekN5vUNgXy1WqS4dXa2YjdB+a/8jVAPzvakEhIooeBpuvDDQd
   qDd+qfBQyY5dCQ0Ei5PNxjSyD7z22nbAVfUfhdhdlTHyVetCqoPI46JXq
   BC8hYuFFDDoMz13M71GTsTDE5O4on8F4MY1quRaDZN94PIJ55HOsYiVbn
   aKck+iwombRuNMGTbHQQ27SIy4ALPUPu7GrlZqyHIcTTCTXquA4+4h4jY
   Q==;
X-CSE-ConnectionGUID: ADbOqAw7SNC9BkUmkMH9sw==
X-CSE-MsgGUID: yiYoQdrcTHOa0iNuRCkL4g==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="265188058"
X-IronPort-AV: E=Sophos;i="6.29,106,1794841200"; 
   d="scan'208";a="265188058"
Received: from gmgwnl01.global.fujitsu.com ([52.143.17.124])
  by esa4.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 17:45:42 +0900
Received: from az2nlsmgm4.fujitsu.com (unknown [10.150.26.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id 036BF10000D4;
	Wed, 16 Dec 2026 08:45:42 +0000 (UTC)
Received: from az2uksmom3.o.css.fujitsu.com (unknown [10.151.22.205])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm4.fujitsu.com (Postfix) with ESMTPS id B07051000393;
	Wed, 16 Dec 2026 08:45:41 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.9.238.150])
	by az2uksmom3.o.css.fujitsu.com (Postfix) with SMTP id AEC3310005C6;
	Wed, 16 Dec 2026 08:45:37 +0000 (UTC)
Date: Wed, 16 Dec 2026 17:45:35 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Catalin Marinas <catalin.marinas@arm.com>, 
	Vladimir Murzin <vladimir.murzin@arm.com>
Cc: Yu Zhao <yuzhao@google.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Ard Biesheuvel <ardb@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, liulhong617 <liulhong617@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] arm64: mm: Reserve unmapped sub-page gaps in map_mem()
Message-ID: <ayJMRt_gwmNqAbVf@FCCLS0092175.localdomain>
References: <20261211011419.3785272-1-yuzhao@google.com>
 <7908eaf3-e0b9-465d-b0e0-7392c1c6acad@arm.com>
 <ayFnLzHvpB8I-nyc@arm.com>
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
In-Reply-To: <ayFnLzHvpB8I-nyc@arm.com>

On 12/15 16:13, Catalin Marinas wrote:
> On Mon, Dec 14, 2026 at 01:26:51PM +0000, Vladimir Murzin wrote:
> > On 12/11/26 01:14, Yu Zhao wrote:
> > > Commit 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-map
> > > reserved memory") rounds each memblock range inward to page boundaries
> > > in map_mem(), so that a no-map reserved-memory region that isn't page
> > > aligned doesn't end up in the linear map.
> > > 
> > > However, the sub-page fragments that this leaves unmapped at either end
> > > of a range are still free in memblock. An early memblock allocation can
> > > then return memory that isn't in the linear map, and the kernel faults
> > > on the first access to it. For example, a 128-byte no-map region at
> > > 0xffb87000 on a MediaTek MT8189 board leaves [0xffb87080, 0xffb88000)
> > > unmapped but free, and the kernel crashed early in boot when it zeroed
> > > memory that alloc_reserved_mem_array() got from there. The page
> > > allocator isn't affected, as memblock_free_all() only frees whole pages.
> > > 
> > > Reserve the unmapped fragments in map_mem(), so that memblock doesn't
> > > allocate from them.
> > > 
> > > Fixes: 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-map reserved memory")
> > > Cc: stable@vger.kernel.org # v7.3+
> > > Signed-off-by: Yu Zhao <yuzhao@google.com>
> > 
> > There is another issue with sub-page NOMAP still remains [1] open.
> > 
> > Ard, Mike,
> > 
> > It seems that conversation on [1] ended up without any conclusion, or I've
> > missed something?
> > 
> > [1] https://lore.kernel.org/linux-arm-kernel/20260908162033.74509-1-vladimir.murzin@arm.com/
> 
> I'd rather go with Ard's suggestion of rounding outwards in
> memblock_mark_nomap(). IIUC it fixes both this crash and the
> pfn_is_map_memory() problem. With the rounding in place, I think we
> could also revert 7ace06a01efa.

Hi all,

I ran into the same underlying issue in arm64_rsi_setup_memory(). In my
case, a sub-page no-map region caused
rsi_set_memory_range_protected_safe() to fail, and the kernel panicked.

This is another reason to round no-map ranges outwards to page
boundaries in memblock_mark_nomap(), as Ard suggested, rather than
handling these cases individually.

Is anyone already working on a patch for this?

Thanks,
Kohei
