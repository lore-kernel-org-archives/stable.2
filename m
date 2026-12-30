Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594565;
	b=sTiTFihamDMnzVMgxxNL/WLoCjQG0u0AaXqmNrbRdZmrwmJ8qhYCIwlLeQ3WsvA4tsSq
	 Z6KV0FMGfinBIwe/6CgVtLF5mflJScT0Uoz6kudybYSZ4qT9+/K42Grxgj6FklZQXLEug
	 /MUnMDLbIo0QedT7bIwo55MbT4OtOm/Z2R0SMNXABzaD8IZ3DzFtV1y/4vNxPZ4GA8Weo
	 xNP95XrBpIF2FtEIWjBtL86upui13RtHIGVBN+EJwCJB15pHoHauK2MRwGbXYzjag9WMO
	 FMOKxngNySdGo3qqqmwN9YqrvIxEOq7WAzZswTY+3iz4OqPvDX/l8slJWICkW4jB0Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594565;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ICd27oemImcwTOrYf9MLKnIjhRyPvShf7PZP0PBZ+T4=;
	b=qS6dcYL/Itc9ivtk+YW6TpdoRZ8ZcgFll3/sfKoUSx7eMgaeAhlZftP4Aq8YSrT1Tj5v
	 p42Hczm++MAEVkhlu+5i10zEInPMYwAKb/fqNRwbJdKyRoHMvsuQObT7ugYWwcBKUhAUY
	 4FRQ8Qm7rZLipHxxriyYpoGhWP63w0RxSDIqhoAHZT4qEAHh7bvkTt1ipImCaIkCJ2w1f
	 DVCU+3P8b45Ckbp9SIQ7VVeHFntM++SFZNo3kGMiTEhLzW+BDq2bws5aWYmrHQJ3zV7Tb
	 YCxo50m24VVoe0dWNYTj1O10cuu/UpkpBqKubdcl7N00qojmJh3q5x8i2mX31od0YQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cCCwgzXZ;
	arc=none smtp.remote-ip=91.218.175.135
Received: from out-135.mta0.migadu.com (out-135.mta0.migadu.com [91.218.175.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F89B606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 01:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F89B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cCCwgzXZ
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DXjzLkBVpQDAlu92OYqWwd3uRa+EYgEdi0BSz+ICUkc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798594561; v=1; x=1799199361;
 b=cCCwgzXZpeCBro3x1c2yVVW4EGRHH7BGFcIVTUsDQ9oWyEEW5GS+ct2bx5c2iqcz5VhRrlK/
 MmbSxZ9UNpmahDaYmX6g/lAbMQWT+JSmdDDSbxJoMlrZ4hb+sOX3Z2BPJtBVKBZio4CDj9UD6N0
 vpcpRoAZjYEeHheQlDe0S4Gw=
X-Envelope-To: stable@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 6e247155b8d527df;
	Wed, 30 Dec 2026 01:36:01 +0000
X-Mizu-Trace-ID: 6e247155b8d527df
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 09:35:50 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Federico Parola <fparola@amazon.de>
Cc: rppt@kernel.org, akpm@linux-foundation.org, alex@ghiti.fr,
	aou@eecs.berkeley.edu, bradley.morgan@linux.dev,
	kexec@lists.infradead.org, linux-riscv@lists.infradead.org,
	nh-open-source@amazon.com, palmer@dabbelt.com,
	pasha.tatashin@soleen.com, pjw@kernel.org, pratyush@kernel.org,
	stable@vger.kernel.org, thunder.leizhen@huawei.com
Subject: Re: [PATCH] crash: Fix crash memory reserve dead loop when low and
 high limits match
Message-ID: <azRf9lx50qNroJDo@fedora>
References: <awMYl7QyfPtbM-PC@kernel.org>
 <20261229111153.56105-1-fparola@amazon.de>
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
In-Reply-To: <20261229111153.56105-1-fparola@amazon.de>

On 12/29/26 at 11:11am, Federico Parola wrote:
> Hello, apologies for the late reply,
> 
> On Sun, 22 Nov 2026 18:30:15 +0200 Mike Rapoport <rppt@kernel.org> wrote:
> > On Thu, Nov 19, 2026 at 04:07:41PM +0000, Bradley Morgan wrote:
> > > On 19 November 2026 09:37:27 GMT, Federico Parola <fparola@amazon.de>
> > > wrote:
> > > >On arm64 with neither CONFIG_ZONE_DMA nor CONFIG_ZONE_DMA32,
> > > >arm64_dma_phys_limit is PHYS_MASK + 1, so CRASH_ADDR_LOW_MAX equals
> > > >CRASH_ADDR_HIGH_MAX. If the first crashkernel=size[KMG] attempt fails,
> > > >reserve_crashkernel_generic() falls back to [CRASH_ADDR_LOW_MAX,
> > > >CRASH_ADDR_HIGH_MAX), which is empty. That attempt fails too, and since
> > > >search_end still equals CRASH_ADDR_LOW_MAX the fallback is taken again,
> > > >forever. Boot stalls after the "Initmem setup" messages.
> >
> > This is really hard to read :/
> 
> I agree, here's an alternative version that should be easier to read. If
> you like it I'll use it in rev 2:
> 
>   When booting with crashkernel=size[KMG], the kernel first tries to
>   reserve the memory below CRASH_ADDR_LOW_MAX. If that fails, it retries
>   between CRASH_ADDR_LOW_MAX and CRASH_ADDR_HIGH_MAX.
> 
>   On arm64 without CONFIG_ZONE_DMA and CONFIG_ZONE_DMA32, both limits
>   have the same value, so the retry searches an empty range and fails.
>   The code detects a failed low memory attempt by checking
>   search_end == CRASH_ADDR_LOW_MAX. This is still true after the retry,
>   so it falls back to high memory again. The kernel retries forever and
>   boot hangs.
> 
>   I hit this on a kexec handover (KHO) boot, where early allocations are
>   limited to the KHO scratch areas and the first attempt can fail.

So, on arm64 w/o CONFIG_ZONE_DMA and CONFIG_ZONE_DMA32, there's only one
searching area and there should be one attempt to search and allocate.
If it failed, just failed and print the failure message, no need to try
2nd again. If you limit the system RAM to a smaller value, and try to
reserve a big crashkernel region, say setting mem=512M in kernel
cmdline, then crashkernel=512M, you should see the same error happening.

Then it's a bug of corner case, and worth a fix. Usually we describe the
problem encountered firstly, then why it happened, then how it's fixed:
1, what
2, why
3, how
This is how I usually organize the patch log. Hope it helps.

Thanks
Baoquan

> 
>   Only retry in high memory when CRASH_ADDR_HIGH_MAX is above
>   CRASH_ADDR_LOW_MAX. Otherwise print "cannot allocate crashkernel" and
>   continue booting without a crash kernel reservation.
> 
> > > >The first attempt can fail on a kexec handover (KHO) boot, where early
> > > >allocations are confined to the KHO scratch areas.
> > > >
> > > >Commit edb907a61333 ("crash: fix riscv64 crash memory reserve dead
> > > >loop") fixed the same loop for crashkernel=size[KMG],high. Skip the
> >
> > How is this related?
> 
> It fixed the same endless retry in the opposite direction:
> crashkernel=size,high falling back from high to low memory when
> CRASH_ADDR_LOW_MAX == CRASH_ADDR_HIGH_MAX. The low to high fallback was
> left as is. I'll drop it from the message if it doesn't help
> understanding the fix.
> 
> > > >fallback to high memory when there is none, so the reservation fails
> > > >with "cannot allocate crashkernel" and boot continues.
> > > >
> > > >Fixes: 0ab97169aa05 ("crash_core: add generic function to do reservation")
> > > >CC: stable@vger.kernel.org
> >
> > Do you see this in field or it's what some sort of analysis shows?
> 
> Yes, I hit this hang booting an arm64 kernel without the two config
> options above, using KHO with limited scratch memory.
> 
> Thanks,
> Federico
