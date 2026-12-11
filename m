Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987958;
	b=QuDFY2yoDHdASKt9uLgyPnhuS3CaGJQFrVJdcsMfkkY50HcmSCXhDDmPtdmLlDhd/0o6
	 tOeDk/uqg+yEYh1wyPihb03zoCH0bw6iLJEnqZHSPWcyF3x64GvDs0QQkYlC/nicZvWgu
	 7CwKp9BJW6z9loe3PZp8NM5JvgECBSV2DSsymd7UiwZJ1ukoLQZ28xaZ1SbY4wL8AlIl6
	 sxH+H9AqlUmmM+SFyeLlVvEhCpimGKsVG/iU0lrpgrwQc/MYTEHUWfMZWL0QgPsdHyAHJ
	 u3PT51Tz4XDLTvr6tMs1tJBFBKjKBYfE++fyMz0pCHFenimfsSem9SFBb422WB47egA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987958;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XWQ2/tOMnBFuFFwryGRA+BlNMoPgzgM63suNzdK7AvA=;
	b=ZtNsbZM/77O73W9UG9+HqG27GDm16Iml6OaQJbahUCIHRBOD/XKKtLAh919qM/5bqGwl
	 cId5h7vUijrskQY9ATlMwHJdO9O6Xy6aixGlr2rVl+rCU8ZSyFp8vU32ktJDO19e9NsTE
	 IaFYzYUteQxg8fQI6F29iLegfFcp/frrRJSgqwkZHhvtAfu41KGxZ/4dUycwT8L92wAl7
	 IaaBgfBfYl0v0tFcdYl9AKaMVVDw/UUF5LMfpXFZnbyLm9UdF3XNmLVWRjlgd8M2L6AUB
	 Ew7I0xIv4Y5JZyz8xXIEV/DS7SCweV4ihZPiyFTcSItHYfVeaqiDe/KFaWJSVbKmh9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E68EB606A699;
	Fri, 11 Dec 2026 11:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E68EB606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id CB32E100452; Fri, 11 Dec 2026 12:19:05 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id E9026C0E8F; Fri, 11 Dec 2026 11:49:02 +0100 (CET)
Date: Fri, 11 Dec 2026 11:49:02 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Rong Zhang <rongrong@oss.cipunited.com>
Cc: David Daney <ddaney@caviumnetworks.com>, Yao Zi <me@ziyao.cc>,
	Icenowy Zheng <uwu@icenowy.me>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>, Rong Zhang <i@rong.moe>,
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, Mike Yang <reimu@sudomaker.com>
Subject: Re: [PATCH 0/2] MIPS: kprobes fixes
Message-ID: <axvVHsFQCh9R5Fvm@alpha.franken.de>
References: <20261119-mips-kprobes-bp-v1-0-eff03ea13503@oss.cipunited.com>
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
In-Reply-To: <20261119-mips-kprobes-bp-v1-0-eff03ea13503@oss.cipunited.com>

On Thu, Nov 19, 2026 at 06:38:59PM +0800, Rong Zhang wrote:
> arch_prepare_kprobe() writes the copied instruction and a single-step
> completion breakpoint into an out-of-line instruction slot, but does not
> synchronize the instruction cache for it. Due to arch_arm_kprobe() only
> flushing the probed instruction by calling flush_insn_slot(), the
> executable slot may remain unflushed when the kprobe is hit. This
> becomes critical when get_insn_slot() reuses a just-freed slot.
> 
> Fix it by calling flush_icache_range() to really finish the preparation.
> 
> Additionally, the breakpoint exception handler executes STI, which
> enables interrupts even when the breakpoint is located in an
> interrupt-disabled critical section. Such situations usually correlate
> with kprobes, where breakpoints are used to trap into the handlers and
> single-step the original instruction.
> 
> Fix it by building the breakpoint handler with KMODE to enter kernel
> mode with interrupts left as they are.
> 
> Fixes: c1bf207d6ee1 ("MIPS: kprobe: Add support.")
> Co-developed-by: Mike Yang <reimu@sudomaker.com>
> Signed-off-by: Mike Yang <reimu@sudomaker.com>
> Signed-off-by: Rong Zhang <rongrong@oss.cipunited.com>
> ---
> Rong Zhang (2):
>       MIPS: kprobes: Flush out-of-line instruction slots before use
>       MIPS: Keep interrupts as they are in breakpoint handler
> 
>  arch/mips/kernel/genex.S   | 6 +++++-
>  arch/mips/kernel/kprobes.c | 9 +++++++++
>  2 files changed, 14 insertions(+), 1 deletion(-)
> ---
> base-commit: 20eef29b7c8465ac98d7dd6d6f2ac07a8d8056ca
> change-id: c0497927-mips-kprobes-bp-eb8d4af0a685

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
