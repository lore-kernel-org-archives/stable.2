Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741953;
	b=iMMCXN9OiB+vr/uiCPnUr3aw4+Id5IsFPavremCHHnpg7zZkU2HsrkZ36GTdZG4fsxQY
	 GvPLtUdXx2ynUygBaLjXm4rboojM3EgsNzlgH/BGY0mg0D8FssNpgcXQQf3do2JCbreFn
	 BMVOE2MICTEh+Es35JegqEZo63tXTli/FUe0OABBLKT0NIxpFeC2kIwiMbUxL76PxIoBB
	 n91VZSwl9VGAnAytpSityoUKiYb3AQ75QeMVhV3uh2vDrmEs+3M9E79y/jV9I+5quV5ax
	 3gUgRWZ2+qyGhFi4sZxdVU8tz1bTgHuPVKL2UdtD8NjSq1btN5DKiy8YKUYyF5JFeGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741953;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=vEeIuG/OP9MY6HlGaa0gjwi0RTcPQT67RjgihrlvWjM=;
	b=MRK4to0wZGloCRI5H9AUMS/E5T+3Ri1L1TrG3WJMvmdLBBzcaGcuGO1YCGHepcKAsOE/
	 NTiOEY+Ln8p6ATrKrS/ffWObnpfHM7aMvw6faUaqJnxrBMdbr6KdJOC1arcSoYjifq0NN
	 aLrWrMVXi5tIez5XpRg2zo0EuE6DbMSohvGaBHLIjAgy8oaRKv0hJ6t78U29/ptO3S33M
	 n99B66Nv4FY8RaVl48OvG5lMuclrOjVlbLnI/KNYNNQfRjJnHnSe33P2ceAztQMZyuotm
	 /0vwLFrxWsKCPy0FQyx4Cxi7fkDhH1tUYVkeIl4UQFVmYCGYW+BBOfSBosTmCpfuy2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDmZjWKX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C237606A32D;
	Tue,  8 Dec 2026 14:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDmZjWKX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADBDC1F00A04;
	Tue,  8 Dec 2026 14:59:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741952;
	bh=vEeIuG/OP9MY6HlGaa0gjwi0RTcPQT67RjgihrlvWjM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=MDmZjWKXkzvy2f2PA/klNyze2T/s1urFpcc9bs+KZBtuMniZMp4a7ejOCAotuhWx1
	 k9ysnfHTXME+/a2POPNaUXO/NFOSNJRJLsS1wGu8ngy+d79RRj6qA7nUTxQAs7YBLu
	 wglVsqYRbRbYjwhQ0BO/IoS/ItGYfpdJUSNrq+TN2/un873VtUriJ9nBIUN+TvfTlT
	 m8EhoUPHA6Qm3SkiXxWKDFL3tOUtLJL0VE5ZWhyHexrRsSoAGBTyB2gcFBfz6xjo9d
	 fzEcdo8FHgNGBMqx43+/OFPtAgGI5+wKXJyYWFAOUNgbDHduyr7aIeakTKENJYeQPZ
	 GX3k8i70XA7vg==
Message-ID: <abb8117d-a482-41f5-83a4-a2b54f1fd771@kernel.org>
Date: Tue, 8 Dec 2026 15:59:08 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] soc: fsl: qbman: flush the private memory before enabling
 QMan and BMan
To: Vladimir Oltean <vladimir.oltean@nxp.com>
Cc: Anthony Pighin <anthony.pighin@nokia.com>,
 Madalin Bucur <madalin.bucur@nxp.com>,
 Claudiu Manoil <claudiu.manoil@nxp.com>,
 Camelia Alexandra Groza <camelia.groza@nxp.com>,
 "linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>,
 lkml <linux-kernel@vger.kernel.org>
References: <20261203160158.766599-1-anthony.pighin@nokia.com>
 <AM0PR04MB119140B526AAAD4A5DC387C19EC4B2@AM0PR04MB11914.eurprd04.prod.outlook.com>
 <axGb8nky2QhSX8xx@lxl00025.wbi.nxp.com>
 <1e16caf1-c4ee-4af5-bcf6-5faacd987703@kernel.org>
 <axfUutZFkegEAACs@lxl00025.wbi.nxp.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <axfUutZFkegEAACs@lxl00025.wbi.nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Vladimir,

Le 08/12/2026 à 14:41, Vladimir Oltean a écrit :
> On Thu, Dec 03, 2026 at 08:14:07PM +0100, Christophe Leroy (CS GROUP) wrote:
>>>>> +/*
>>>>> + * QMan and BMan access their private memory without snooping the CPU
>>>>> + * caches, so no line of it may be held in a cache once the hardware is
>>>>> + * given the region.
>>>>> + */
>>>>> +static inline void dpaa_flush_private_mem(void *ptr, size_t size)
>>>>> +{
>>>>> +#if defined(CONFIG_PPC)
>>>>> +     flush_dcache_range((unsigned long)ptr, (unsigned long)ptr + size);
>>>>> +#elif defined(CONFIG_ARM64)
>>>>> +     dcache_clean_inval_poc((unsigned long)ptr, (unsigned long)ptr +
>>>
>>> Technically here, dcache_clean_poc() is sufficient, correct? Cache flush
>>> is what we need, not necessarily invalidate (there are no subsequent reads).
>>>
>>> Note that we already have this distinction in the existing dpaa_flush()
>>> and dpaa_invalidate() macros. These are only implemented for PPC, however.
>>> I am not requesting you to reuse these macros on arm64, because that
>>> would create a larger change than the minimal fix for the issue.
>>> But once cache maintenance operations are also implemented on arm64,
>>> dpaa_flush_private_mem() should be replaced by dpaa_flush(), not by
>>> dpaa_invalidate(). And while on PPC they map to the same primitives
>>> (hence the latter being mapped to the former), on arm64 they don't.
>>
>> On powerpc, shouldn't dpaa_invalidate() call invalidate_dcache_range()
>> instead ?
>>
>> Christophe
>>
> 
> Good question. You've made me open some PowerPC manuals and look this up :-/
> 
> On PPC we have:
> 
> Instruction  Function                   write dirty line to mem?                              invalidate line from cache?    supervisor privileged?
> dcbf         flush_dcache_range()       y                                                     y                              n
> dcbi         invalidate_dcache_range()  only if Memory Coherence Required (WIMGE = 0bx01xx)   y                              y
> dcbst        clean_dcache_range()       y                                                     implementation-defined         n
> 
> On e500v2, e500mc, e5500 and e6500, dcbst is implemented identically to dcbf.
> 
> On arm64 (A53, A72), we have:
> 
> instruction    function                   write dirty line to mem?             invalidate line from cache?    supervisor privileged?
> dc ivac        dcache_inval_poc()         just surrounding areas of range      y                              y (EL1)
> dc cvac        dcache_clean_poc()         y                                    n                              n if SCTLR_EL1.UCI=1
> dc civac       dcache_clean_inval_poc()   y                                    y                              n if SCTLR_EL1.UCI=1
> 
> The dpaa_invalidate() and dpaa_flush() helpers are there to help us
> annotate what kind of data cache maintenance operation is conceptually
> required (without a clear 1:1 mapping to assembly). In particular, we
> perform dpaa_invalidate() on those structures where HW is a producer
> and SW is a consumer, and dpaa_flush() where SW is a producer and HW a
> consumer:
> 
>                   CPU core
>              read  ^    | write
>                    |    v
>                    Cache
>   dpaa_invalidate()^    | dpaa_flush()
>                    |    v
>          QMan/BMan software portal
> 
> Note that the lines dpaa_invalidate() touches should by construction
> never be dirty.
> 
> In practice, on ppc, flush_dcache_range() maps to dcbf which already
> both flushes and invalidates, so it achieves both dpaa_invalidate() and
> dpaa_flush() behaviours simultaneously. So there's no correctness issue.


Thanks for the explanation.

By the way, looking at all the discussion around this patch I understand 
that it shall not be applied as is to soc/fsl tree, right ?

Summary I get from b4 adds a Signed-off-by yourself which I think is 
unrelated, and I also noted you rejected the Tested-by: from Anthony, 
which is also weird.

$ b4 shazam -l 20261203160158.766599-1-anthony.pighin@nokia.com
Grabbing thread from 
lore.kernel.org/all/20261203160158.766599-1-anthony.pighin@nokia.com/t.mbox.gz
Checking for newer revisions
Grabbing search results from lore.kernel.org
Analyzing 15 messages in the thread
Looking for additional code-review trailers on lore.kernel.org
Analyzing 0 code-review messages
Checking attestation on all messages, may take a moment...
---
   ✓ [PATCH] soc: fsl: qbman: flush the private memory before enabling 
QMan and BMan
     + Tested-by: Anthony Pighin <anthony.pighin@nokia.com> (✓ 
DKIM/nokia.com)
     + Fixes: 1f9c0a77278b ("soc/fsl: Introduce DPAA 1.x BMan device 
driver") (✓ DKIM/nxp.com)
     + Signed-off-by: Vladimir Oltean <vladimir.oltean@nxp.com> (✓ 
DKIM/nxp.com)
     + Link: 
https://lore.kernel.org/r/20261203160158.766599-1-anthony.pighin@nokia.com
   ---
   ✓ Signed: DKIM/nokia.com
---
Total patches: 1
---
  Base: base-commit 0df89587a56e0f0392a9d5380334fb87ec4f2690 not known, 
ignoring
Application de  soc: fsl: qbman: flush the private memory before 
enabling QMan and BMan

