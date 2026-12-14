Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262708;
	b=VUNe9vmVasYJlMMl5GSPHQexgOSROZCS0o2uamo2wM0HIOO0Y6MH/kb+bTlc34eFV8Ja
	 iyfvsBMOb27sd8DRJKMbJPeruSB08uXSWCY080+O0GkoxFGCrpXmrWrqXLojqKs6pmL9s
	 G8W0wbrL0xNGeOlpqtVGOrkGC1cObVF0HmeXb5xuWHZTFNoRnWY0GOJ8UsxZhZTeoCEUo
	 ZFdukMThXwnFdlikGcrSIEUU2ZrdqFWHomZx1RTGm4be4sOOhXe66zYPmNfXCPpINlP8l
	 UPbg+mg1BdOKrY2Ee/1Ku++S7JV7oFMved7Z14p0uM1H7ssuJ8dMIovmHZa6SMy4GDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262708;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=vdTCPKdXzNAjY1ZQOM6k07StqYvkMe9WbZGMQtxcVH8=;
	b=MS1GEpA2S2oZeDsjDMbJPDX/glCDGtRgxBok023m88g7p1nT2O6qu0pWy39Cp4lCb1Xd
	 /jBY7TmAyifF76qwddm+93Mm+CoZjhJcalqbsSp/teFROPUzVz4lkr4g6ZCFDBR1AD8jv
	 oNxV9fTces2e8IqxyRg711hBMt1OdPjgJRzOvPRoxATRkYyY86VvlZXz1iB0c9oIa0Uvi
	 uYDWnp2FQCsgMGXmnfRbrTKk/CLvDYoAFCzvY7MEBEkCBBq91YYxPBzW9VdxUEmLSK3A1
	 ce5wOQuuGD4ybjAhd+QiIzrRPO4B9qQJhshkPb+yUlXeX0yxn4AAIo4j8LtTP83ljhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=O1Bf+Nao;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7E89606A327;
	Mon, 14 Dec 2026 15:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7E89606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=O1Bf+Nao
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 53C81143D;
	Mon, 14 Dec 2026 07:38:24 -0800 (PST)
Received: from J2N7QTR9R3.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EB5123F632;
	Mon, 14 Dec 2026 07:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797262707; bh=X7G9hnUlYfEHBN4EsnvveZyQm4i7mD3VGEzvCGIOgZY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=O1Bf+Naoe7t+f/8hHOl30jU44Xlg5pn3hdmHEYPEH2JEurknO86EgycSvEoI8cWnE
	 KBbXm8AZyEMBrDHZSGcwW91aL4wLrZeNdYke4DMFlzxcQ84RdcCoaLP8vK0hErPPsx
	 Z0y88Vb0wNE27wE2jS+M017rh8hXRdMdTqxR0Ufw=
Date: Mon, 14 Dec 2026 15:38:19 +0000
From: Mark Rutland <mark.rutland@arm.com>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Brown <broonie@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] arm64/fpsimd: signal: Require ZA context when
 restoring ZT context
Message-ID: <ayANa90hDjj1yJTa@J2N7QTR9R3.cambridge.arm.com>
References: <20261110221836.3265929-1-bradley.morgan@linux.dev>
 <20261110221836.3265929-2-bradley.morgan@linux.dev>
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
In-Reply-To: <20261110221836.3265929-2-bradley.morgan@linux.dev>

At a high-level, I don't think we should take this patch. Rationale
below.

On Tue, Nov 10, 2026 at 10:18:35PM +0000, Bradley Morgan wrote:
> When restoring the signal frame, restore_zt_context() checks whether ZA
> is enabled via thread_za_enabled(&current->thread). However, if user.za
> is omitted from the signal frame, restore_za_context() is skipped entirely.

That's a common pattern for signal frames.

Per restore_sigframe(), when resetoring signal frames, we don't mandate
the presence of:

* The GCS frame (GCS_MAGIC)
* The TPIDR2 sigframe (TPIDR2_MAGIC)
* The FPMR frame (FPMR_MAGIC)
* The ZA frame (ZA_MAGIC)
* The ZT frame (ZT_MAGIC)
* The POE frame (POE_MAGIC)

For all of those, if the signal frame doesn't exist, the current state
(before the sigreturn) will be inherited.

However, per setup_sigframe(), we create the following:

* FPSIMD_MAGIC, if system_supports_fpsimd()
* ESR_MAGIC, always
* GCS_MAGIC, if system_supports_gcs()
* SVE_MAGIC, if (system_supports_sve() || system_supports_sme())
* TPIDR2_MAGIC, if system_supports_tpidr2()
* FPMR_MAGIC, if system_supports_fpmr()
* POE_MAGIC, if system_supports_poe()
* ZA_MAGIC, if system_supports_sme()
* ZT_MAGIC, if system_supports_sme2()

In order to have a ZT_MAGIC frame without a ZA_MAGIC frame, userspace
would have to remove or corrupt the ZA_MAGIC frame, which it can equally
do for any of the other signal frames above.

Why do we care about that specifically, and not all the other cases
above?

> If the signal handler touched SME prior to rt_sigreturn(), ZA remains
> enabled in current->thread.svcr from the handler context, causing
> thread_za_enabled() to succeed and restore_zt_context() to write userspace
> ZT data without restoring ZA state.

For this to happen, userspace must have corrupted the signal frames. The
live ZA state will be inherited across the sigreturn, which can equally
happen *without* a ZT signal frame.

> Require user->za to be present in the signal frame before restoring ZT.
> 
> Fixes: ee072cf70804 ("arm64/sme: Implement signal handling for ZT")

What functional bug is this fixing?

AFAICT, the only potential concerns here are:

* When userspace corrupts the ZA signal frame, userspace will inherit
  its own live ZA state across a sigreturn. This is not a security
  concern.

* When userspace corrupts the ZA signal frame, the restore of the ZT
  signal frame might fail non-deterministically depending on whether the
  signal handler set PSTATE.ZA. Again, this is not a security concern.

Am I missing something?

While I'm not against being stricter on signal return generally, as-is
this is not a functional fix (and doesn't need to be CC'd to stable),
and I don't see a reason to do this specifically in isolation.

Mark.

> Cc: stable@vger.kernel.org
> Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
> ---
>  arch/arm64/kernel/signal.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/kernel/signal.c b/arch/arm64/kernel/signal.c
> index 6a06a4e352b1d..20d5f19921e0d 100644
> --- a/arch/arm64/kernel/signal.c
> +++ b/arch/arm64/kernel/signal.c
> @@ -678,7 +678,7 @@ static int restore_zt_context(struct user_ctxs *user)
>  	u16 nregs;
>  
>  	/* ZA must be restored first for this check to be valid */
> -	if (!thread_za_enabled(&current->thread))
> +	if (!user->za || !thread_za_enabled(&current->thread))
>  		return -EINVAL;
>  
>  	if (user->zt_size != ZT_SIG_CONTEXT_SIZE(1))
> -- 
> 2.53.0
> 
