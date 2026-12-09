Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806787;
	b=ubpE8ZmqzxDnA/t+pl4mCWOwOLhYG1j7TdzHDmIfoXegiFjFsd5bOnWw16BEIrDhXhhZ
	 8BGwcU0mTm3rGNw5k58A+Ihj6bxUBA6gkX79aGtmiUZbD05Epj/aK0Z45pLa/FFLiASG9
	 2HFfsG+y/LWyLnhodWK94syJqdNSBCbQBAdavMN2NNFz4th71LniVasOqOdRkgYZ96Bx/
	 TJjYOQ6T3GzKuGVaLGKkzklxotBd3Kw81DifjY2Dei8Q/gCfZpqiS1/wbZS0Xt3mU6EWy
	 X7NtnyGldn2JETmg44T/rX946/Ghs4iMz96tAiQ8FZpBJX/7Xe61dhDCfkgFdkQv4jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806787;
	h=DMARC-Filter:DKIM-Signature:From:Date:X-Original-From:Message-Id:
	 User-Agent:To:Mime-Version:In-Reply-To:Content-Type:X-Lms-Return-Path:
	 Cc:Subject:References:Received:Content-Transfer-Encoding;
	bh=xG7sUUWYNVXyNj4nzB3wNqQq5WO5i6HR+xim1//XAJ4=;
	b=Jyqfa6B8f/+kObYvet3T7x0N3JNJ/REHMTMgUVX+/REuF/o52BCwGn++UgwzsjrezJLy
	 Ec8tgAJXx9y+l57+Je1Ppt54PI3l1alN13FSOodRFa6aMYeslIc7bwcCxajq+av8VgUZp
	 ORh8ATydLHZZFppzp4Qp1IxpKLQqKqW7z1upCRu8X7Zpp6sMvjjg/ik40D1pwVdjF+aJG
	 qYJbw368hU8kob02Q9/nh9CdZrcxpf+VdcALTkc6welRNIWYIglBTf28ThSCSG9Rw7c7o
	 l+kD2nCNyUP401IaithW0V75Vno2uMPEPhGWZ+KYtcDwfN4qi91kL+hOP7ANKliGVJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cipunited.com;
	spf=pass smtp.mailfrom=oss.cipunited.com;
	dkim=pass header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=7ID6eCIZ;
	arc=none smtp.remote-ip=209.127.231.59
Received: from va-2-59.ptr.blmpb.com (va-2-59.ptr.blmpb.com [209.127.231.59])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF21E606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 08:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF21E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=7ID6eCIZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2303200042; d=oss.cipunited.com; t=1796806780;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=xG7sUUWYNVXyNj4nzB3wNqQq5WO5i6HR+xim1//XAJ4=;
 b=7ID6eCIZUxI4Am3UbMZICCzmtVLiNbm1M9pEA8tF29bOGbgvfJ6FrRSkoJKsdskzDkRaU5
 nclpnuh/QoZGNpfogkuJ2g5pGscWAQKyF8wQuvbLZshT+MAmF7d668lzSs3PYoTehq7ftt
 I0wKz0vdrFvnTilXJfT8kNsvgiKIkCYziZqKXuYEtwUgsh5KGj0LvGwRyDjAVjuUO0bFfa
 wtOX3dHZ+LA61FfmedPK3N++CpJcjDCNMswCQoN8qgGlTVg4EoqBRbWww+wvuX9CMZcTbx
 gffrY4mf6uthQWWrvBLFCOlx/eFwr4gC8FuucJmqEN3NRiPDtSLcqqlluOs5Ig==
From: "Rong Zhang" <rongrong@oss.cipunited.com>
Date: Wed, 09 Dec 2026 16:54:35 +0800
X-Original-From: Rong Zhang <rongrong@oss.cipunited.com>
Message-Id: <f71233279e8938a453799b013cb283a520cefbd3.camel@oss.cipunited.com>
User-Agent: Evolution 3.62.2-1
To: "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>, 
	"David Daney" <ddaney@caviumnetworks.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261119-mips-kprobes-bp-v1-0-eff03ea13503@oss.cipunited.com>
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b19187a+90807a+vger.kernel.org+rongrong@oss.cipunited.com>
Cc: "Rong Zhang" <i@rong.moe>, "Yao Zi" <me@ziyao.cc>, 
	"Icenowy Zheng" <uwu@icenowy.me>, 
	"Jiaxun Yang" <jiaxun.yang@flygoat.com>, <linux-mips@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>, 
	"Mike Yang" <reimu@sudomaker.com>
Subject: Re: [PATCH 0/2] MIPS: kprobes fixes
References: <20261119-mips-kprobes-bp-v1-0-eff03ea13503@oss.cipunited.com>
Received: from [192.168.8.156] ([123.161.203.225]) by smtp.feishu.cn with ESMTPS; Wed, 09 Dec 2026 16:59:37 +0800
Content-Transfer-Encoding: 7bit

Hi All,

Gentle ping.

Thanks,
Rong

On Thu, 2026-11-19 at 18:38 +0800, Rong Zhang wrote:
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
> 
> Thanks,
> Rong
