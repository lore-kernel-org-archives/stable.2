Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542732;
	b=QqaC0j6GPYJBthRuE3ASZtpdcfIIP9DS7t7XpZKvgnGMlFHBk+8xazlZDbLStFr/Xob+
	 wACoMZJd9ZKOB/iY+TmE6IcgP3fYuf0ckNJsl5Y2lCdPCY5W7bih6pNiV7YMQP9onClwP
	 y2kG/K6ixxn2SYcigxTXWt31wstRdAkJIXGdEGsdhWhhyZk9x0pc0hwEdOIpoZYH5h4YS
	 hKQrdQoT7IvhMHJhqUY+lnIkM/rIyS7ebTFo3vJTtUY0DaVfD6pSi2178W8pm4PalbKaV
	 OVqRb1uOZ3vVuCoGoVRaZxQpL5sUm770LYX8JDS+K1Abnib/mKosCu223AFpm7dzjWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542732;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=IZKRufYu4OFNDMXq5KWuNhaaeTrcNtt+rSQdQX+TJ+s=;
	b=pi2re5Z0FMkas8GV96lgK9MzivhFWeRaFiEZCQLUYtJLdYKO7VFYqDXVB6Zc/RcfFYxL
	 h9WnjT91ZSNND16Y7NmobfU+LrKroi3fbsCfb7zshqW8YGndVBKbGLF+EMZHzrzEbMJdi
	 dHsdayovnTcdnMorNXn9hEm+rC5iwMqQ4729qiPerGGbVOi9hf1X1kxVdCi+NYpepR/Hw
	 GrLlsAwFUm+58pQdXP/ZJ/WqAiVxyX8i9bK13jo4NaLUldZ3ZWg4MEepF9SVkomnKb5QU
	 rm//dTtnqc4G+mxUHxQJSGHjqjE/OMcsHAfd5wemvT7w7EdBK2O/En8eeUk8FcwEzyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=eBlJ1SOi;
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C37A5606A330
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 11:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C37A5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=eBlJ1SOi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798542731; x=1830078731;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=IZKRufYu4OFNDMXq5KWuNhaaeTrcNtt+rSQdQX+TJ+s=;
  b=eBlJ1SOibc6YbrDkNWdZyzlOggkr0zfARHoxagj6AtHkFio/T9cUtj6e
   tmiKWrRN6ku53RZsl8bJ4f5RHO8c4yaTMPFSZX2EvfW7eyPFxw+nyM1Nu
   0Njm9/Qfh7qhYI9uDWTT5LmLmVvooFn+glxntnaVUugD0EhFaHgkouex6
   YuEX8WrKiuoiZT1zQoTicxqhjd36m5rvRttwoa0VC0p7ojGUYe4FfUfh+
   +nfQkCPaqlD8W/zLgLigfp2MogSJz/BpLAsuLtrvWthDPeuvrjZqJcCDd
   OA2eqs/Lv9FmnuMVB6/Q4m0H495LIj+WjAv/Q/StXlm6hlNvY7VthSy+S
   Q==;
X-CSE-ConnectionGUID: H1LadofbT8Ctk1dw+x0YBg==
X-CSE-MsgGUID: sxsLvqPdS9OU7wkAhTWnUw==
X-IronPort-AV: E=Sophos;i="6.29,133,1794873600"; 
   d="scan'208";a="38351634"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:12:08 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:18577]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.45.7:2525] with esmtp (Farcaster)
 id 073cdb7c-5b31-44df-8aaa-3613ab1e7d42; Tue, 29 Dec 2026 11:12:08 +0000 (UTC)
X-Farcaster-Flow-ID: 073cdb7c-5b31-44df-8aaa-3613ab1e7d42
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 11:12:08 +0000
Received: from dev-dsk-fparola-1b-85ea2014.eu-west-1.amazon.com
 (10.13.236.104) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Tue, 29 Dec 2026
 11:12:05 +0000
From: Federico Parola <fparola@amazon.de>
To: <rppt@kernel.org>
CC: <akpm@linux-foundation.org>, <alex@ghiti.fr>, <aou@eecs.berkeley.edu>,
	<baoquan.he@linux.dev>, <bradley.morgan@linux.dev>, <fparola@amazon.de>,
	<kexec@lists.infradead.org>, <linux-riscv@lists.infradead.org>,
	<nh-open-source@amazon.com>, <palmer@dabbelt.com>,
	<pasha.tatashin@soleen.com>, <pjw@kernel.org>, <pratyush@kernel.org>,
	<stable@vger.kernel.org>, <thunder.leizhen@huawei.com>
Subject: Re: [PATCH] crash: Fix crash memory reserve dead loop when low and high limits match
Date: Tue, 29 Dec 2026 11:11:53 +0000
Message-ID: <20261229111153.56105-1-fparola@amazon.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <awMYl7QyfPtbM-PC@kernel.org>
References: <awMYl7QyfPtbM-PC@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Hello, apologies for the late reply,

On Sun, 22 Nov 2026 18:30:15 +0200 Mike Rapoport <rppt@kernel.org> wrote:
> On Thu, Nov 19, 2026 at 04:07:41PM +0000, Bradley Morgan wrote:
> > On 19 November 2026 09:37:27 GMT, Federico Parola <fparola@amazon.de>
> > wrote:
> > >On arm64 with neither CONFIG_ZONE_DMA nor CONFIG_ZONE_DMA32,
> > >arm64_dma_phys_limit is PHYS_MASK + 1, so CRASH_ADDR_LOW_MAX equals
> > >CRASH_ADDR_HIGH_MAX. If the first crashkernel=size[KMG] attempt fails,
> > >reserve_crashkernel_generic() falls back to [CRASH_ADDR_LOW_MAX,
> > >CRASH_ADDR_HIGH_MAX), which is empty. That attempt fails too, and since
> > >search_end still equals CRASH_ADDR_LOW_MAX the fallback is taken again,
> > >forever. Boot stalls after the "Initmem setup" messages.
>
> This is really hard to read :/

I agree, here's an alternative version that should be easier to read. If
you like it I'll use it in rev 2:

  When booting with crashkernel=size[KMG], the kernel first tries to
  reserve the memory below CRASH_ADDR_LOW_MAX. If that fails, it retries
  between CRASH_ADDR_LOW_MAX and CRASH_ADDR_HIGH_MAX.

  On arm64 without CONFIG_ZONE_DMA and CONFIG_ZONE_DMA32, both limits
  have the same value, so the retry searches an empty range and fails.
  The code detects a failed low memory attempt by checking
  search_end == CRASH_ADDR_LOW_MAX. This is still true after the retry,
  so it falls back to high memory again. The kernel retries forever and
  boot hangs.

  I hit this on a kexec handover (KHO) boot, where early allocations are
  limited to the KHO scratch areas and the first attempt can fail.

  Only retry in high memory when CRASH_ADDR_HIGH_MAX is above
  CRASH_ADDR_LOW_MAX. Otherwise print "cannot allocate crashkernel" and
  continue booting without a crash kernel reservation.

> > >The first attempt can fail on a kexec handover (KHO) boot, where early
> > >allocations are confined to the KHO scratch areas.
> > >
> > >Commit edb907a61333 ("crash: fix riscv64 crash memory reserve dead
> > >loop") fixed the same loop for crashkernel=size[KMG],high. Skip the
>
> How is this related?

It fixed the same endless retry in the opposite direction:
crashkernel=size,high falling back from high to low memory when
CRASH_ADDR_LOW_MAX == CRASH_ADDR_HIGH_MAX. The low to high fallback was
left as is. I'll drop it from the message if it doesn't help
understanding the fix.

> > >fallback to high memory when there is none, so the reservation fails
> > >with "cannot allocate crashkernel" and boot continues.
> > >
> > >Fixes: 0ab97169aa05 ("crash_core: add generic function to do reservation")
> > >CC: stable@vger.kernel.org
>
> Do you see this in field or it's what some sort of analysis shows?

Yes, I hit this hang booting an arm64 kernel without the two config
options above, using KHO with limited scratch memory.

Thanks,
Federico
