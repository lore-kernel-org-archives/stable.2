Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535051;
	b=oVJhmm6vtuycd+iqwHtE96mTNbzQ/THcmN269egtxXzAlL2iLHBS4uvBr6I1hWWHF+MC
	 xwAXALYYsPTod/LTuJ4OTpVb8CoeVM09F+GfocZcVQ3oAIO8rPKIuf2Z58kNU35Rbny0k
	 sP75bwWw7TVqFfXZ8hpKCMvVqRPygp9BC6PracQ/muHKP8iMUf7ImlxR6dCqr+MFLmod1
	 8FM0m3CmNsvCDIXiAwlaSxvvYCvU18LZX00BeWkExrgyV0afuXFygLt6bLlzBobCNOqtm
	 jsm/ojOedymhUOSuG7is2NtdULL1tRejls69mAFeuqNYL0p1muufl79+yryQzaFwiiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535051;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5z+UZKOCObiFjdz8vS5VTxG3iTqEqOjwwpTNos8Fgpc=;
	b=eaOBESxT53ndo6r1SE6ndwchPTxj89ymRLRpfq29Gqdf4jG2Nh4y2rMsYrsO3+nH9aFY
	 y/5ViSSfPLe7rm4rNkpN+ge4KHHKJRktXLmjpkYd/A+C0uHBLVsNsk0tatw9BY90Yd4iy
	 kc29i7aAwWwipjnPdH5trjuR3ifoN9P4PNpNiMki8LrIdq/UV2qJsdlqRaO2VM6A+7LCJ
	 Lf6cd64X8YWQv9IFiDi5XSB27ABwuy6iRnkLtwEWddLO95u7ff0swIg1FM7IbktmfEsKs
	 viUhT1vyTbMKknqZaVbzXT9kaZeVW5A6HYvKH+7Gzz05RllC2sF7mLjP6F0SavIiHuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6+QVK7j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C36D606A321;
	Sun,  6 Dec 2026 05:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6+QVK7j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77ABC1F0092B;
	Sun,  6 Dec 2026 05:30:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796535050;
	bh=5z+UZKOCObiFjdz8vS5VTxG3iTqEqOjwwpTNos8Fgpc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O6+QVK7jp29/c9oFk+WbavKIf+eNYiNSt63rgcUQTb4HolYwYkMbM1YtMNkTm2ylP
	 RINfqxkWp3izqglDjnPb6RFqBWlswTi3WRy+BorpINNC6NFGZq46ynTSdMXvS1yHwb
	 17ByPDebGqgWQwv1DGSNIGNeaFyyqJ4Ib/C+1JL6HjW70EwMPUg/TNcnQmq0LsXNMN
	 ZLPTTYRHREdlS2IfexWe1rVVrtnpmgPewcYCQJZ29yk3vhCNbZ+kWn+ZY28r9mdE2o
	 lIPeKg1fJKnIxhUk307N+StZIgJ79y2bIqv/H7ck1FHEVW2tDLrevTxcDgQ3xWsTnL
	 2Q/EqamFWTUPA==
Date: Sat, 5 Dec 2026 21:30:49 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Jiaming Zhang <r772577952@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	"Chang S. Bae" <chang.seok.bae@intel.com>,
	Andrei Vagin <avagin@google.com>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] x86/fpu: Disable shadow stack when xstate support is
 missing
Message-ID: <20261206053049.GB2051@sol>
References: <20261206045505.4051381-1-r772577952@gmail.com>
 <20261206052026.GA2051@sol>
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
In-Reply-To: <20261206052026.GA2051@sol>

On Sat, Dec 05, 2026 at 09:20:26PM -0800, Eric Biggers wrote:
> On Sun, Dec 06, 2026 at 12:55:05PM +0800, Jiaming Zhang wrote:
> > On x86-64, user shadow stacks keep their settings and stack pointer in
> > supervisor registers saved across context switches via XSAVES under the
> > XFEATURE_CET_USER xstate component.  Callers reading that state, such as
> > ssp_get() on core dump or ptrace(), expect XFEATURE_CET_USER to be
> > enabled whenever a task has shadow stacks on, and call get_xsave_addr():
> > 
> > 	if (WARN_ON_ONCE(!xfeature_enabled(xfeature_nr)))
> > 		return NULL;
> > 
> > During boot, however, identify_boot_cpu() runs before
> > fpu__init_system().  Since commit 0dc2a76092d9 ("x86/cpufeatures: Enable
> > CET CR4 bit for shadow stack"), setup_cet() sets X86_FEATURE_USER_SHSTK
> > from X86_FEATURE_SHSTK before fpu__init_system_xstate() reads the CPU's
> > XSAVE state mask from CPUID leaf 0xD.
> > 
> > When fpu__init_system_xstate() checks that mask, it disables AVX and
> > AVX-512 if their xstate bits are missing, but leaves X86_FEATURE_SHSTK
> > set when XSAVES or XFEATURE_MASK_CET_USER is absent.  Also, cpuid_deps[]
> > lacks a dependency from X86_FEATURE_USER_SHSTK to X86_FEATURE_SHSTK, so
> > clearing SHSTK or XSAVE later leaves X86_FEATURE_USER_SHSTK enabled.
> > 
> > On a CPU or VM guest advertising SHSTK without XFEATURE_MASK_CET_USER
> > or XSAVES, any unprivileged 64-bit task can turn on shadow stacks via
> > arch_prctl().  Context switches then neither save nor restore the
> > shadow-stack MSRs, leaking them to other tasks, while core dumps, thread
> > clones, or ptrace() hit the warning in get_xsave_addr().
> > 
> > Record X86_FEATURE_USER_SHSTK as depending on X86_FEATURE_SHSTK in
> > cpuid_deps[], and clear X86_FEATURE_SHSTK in fpu__init_system_xstate()
> > when XSAVES or XFEATURE_MASK_CET_USER is missing, matching the AVX and
> > AVX-512 checks.  Placing this check before the xsave_cpuid_features[]
> > loop also masks out XFEATURE_CET_KERNEL if present.
> > 
> > Fixes: 0dc2a76092d9 ("x86/cpufeatures: Enable CET CR4 bit for shadow stack")
> > Closes: https://lore.kernel.org/lkml/CANypQFbh+s+dORvfGnJ=Wp-2VDQPCJ7_wFWiVkVacdJA_U=6Ww@mail.gmail.com/
> > Cc: stable@vger.kernel.org
> > Assisted-by: Antigravity:Gemini
> > Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
> 
> I already had an almost identical diff in a stack of patches that I
> hadn't had a chance to send out yet.  I've gone ahead and done so:
> https://lore.kernel.org/all/20261206051225.298193-1-ebiggers@kernel.org/
> I updated the commit message of the first one to include your
> Reported-by and the scenario you mentioned, though I had written the
> diff earlier before seeing your report since it was needed anyway.
> 
> Fixes and Cc stable may be debatable, as this would be a hypervisor bug.

Note: I didn't check for the X86_FEATURE_XSAVES dependency not being met
in mine, since it's already listed as a dependency in cpuid_deps[].
Yes, cpuid_deps[] is non-enforcing, but that's the x86 kernel policy.

- Eric
