Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534428;
	b=TBd30tKmYQrEA1tQYfy0MNq6DiNyploBUoA/slizvpWCXr7uMpJifgM6z5eYMm29om/1
	 b3ojI9xZ9k31i7YHfUnRNz2GVPRL5qdXP2NRsQoWN2dvghJYE1v20HscrJAeKtfURA3md
	 MRmrhEDHJc+ljKu21Tj9fqaxFRchSoXB+9NU60ccQp/0R7klN8GE2hdSatITA8zUpbJnj
	 Y2QsiettWxqRPTXCm7R7n/eXFCdk/Nt8J/FNlflX6bX3Ia+nUnatJ4vgnfV6Fbxgp63Rv
	 7rPZ3yMwajnipJsWmTpltLUDdMXzJH1A1QtIQ420WQFt8jyXVaXOEixmgnzcUD8Y5tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534428;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=z61KKZIpKM82vY3Ln7U2F0/R7llA/Ws6vu3CMBZgivM=;
	b=TaX6lYqxp3uCVhpN6KH6ZNVhDt1dMMEP/DmPUpb6H78phn8I4r3Ac5xm/dUBPgbet7K/
	 DXCmHTMhVw+3f5XF8lnWe48ZzRBhGwT/c7pzsrb0Iy9gmFy+kVFlQ2m5nrayNrLqsIo5Y
	 mHyMyaU7rz28ytXBKpbKm7mdA6uJckqz+rnFVAF1eYg7PDsQrThCKvVpVkwDlaeDxIweI
	 /DHRks6SzYS2WuukgSOW5ksfFv5zXB03okd8LPn40mY9uUBiaFyzaVO80X4V30Wz+fDoF
	 Y5PgqA26kO4cr7WiNSkXlpWZdtRuSJWGBWPqpTenwf/spZxiCBBTYCGii53Qx6wl6pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8kBhnV9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A307606A31F;
	Sun,  6 Dec 2026 05:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8kBhnV9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D41D1F0092B;
	Sun,  6 Dec 2026 05:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796534427;
	bh=z61KKZIpKM82vY3Ln7U2F0/R7llA/Ws6vu3CMBZgivM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d8kBhnV9z14hsg4fA69uH54l65f7uHQg0REPs2SSwLiO/L2myKT1mu8tDPEKHcUOQ
	 lWryltqPZnDN8ylPlSyygJhCdd8SvYuM6/w75kdHT1nnLvqEgnhwNj2Qxck/aY9Osc
	 bv/W267/XvoYVQ/wV7tk+4JIAcG85Oq/qKzrrzi5zPCddaB4drqZ7Bet1gQJ65tLRd
	 lnOKW2W4MJwIR4u2SqIGSeXUJXlop5+1nom+H0fi9YCvu9cfqG0M4z/sp/aAdcYqFS
	 3Cb1RVpD4EvIbFfvVu6+WbgTPEB+3UOfGV9nZHlMohqsSGzDd0hb3OCQZbr5cH9tYh
	 E+owvz2eY0saQ==
Date: Sat, 5 Dec 2026 21:20:26 -0800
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
Message-ID: <20261206052026.GA2051@sol>
References: <20261206045505.4051381-1-r772577952@gmail.com>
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
In-Reply-To: <20261206045505.4051381-1-r772577952@gmail.com>

On Sun, Dec 06, 2026 at 12:55:05PM +0800, Jiaming Zhang wrote:
> On x86-64, user shadow stacks keep their settings and stack pointer in
> supervisor registers saved across context switches via XSAVES under the
> XFEATURE_CET_USER xstate component.  Callers reading that state, such as
> ssp_get() on core dump or ptrace(), expect XFEATURE_CET_USER to be
> enabled whenever a task has shadow stacks on, and call get_xsave_addr():
> 
> 	if (WARN_ON_ONCE(!xfeature_enabled(xfeature_nr)))
> 		return NULL;
> 
> During boot, however, identify_boot_cpu() runs before
> fpu__init_system().  Since commit 0dc2a76092d9 ("x86/cpufeatures: Enable
> CET CR4 bit for shadow stack"), setup_cet() sets X86_FEATURE_USER_SHSTK
> from X86_FEATURE_SHSTK before fpu__init_system_xstate() reads the CPU's
> XSAVE state mask from CPUID leaf 0xD.
> 
> When fpu__init_system_xstate() checks that mask, it disables AVX and
> AVX-512 if their xstate bits are missing, but leaves X86_FEATURE_SHSTK
> set when XSAVES or XFEATURE_MASK_CET_USER is absent.  Also, cpuid_deps[]
> lacks a dependency from X86_FEATURE_USER_SHSTK to X86_FEATURE_SHSTK, so
> clearing SHSTK or XSAVE later leaves X86_FEATURE_USER_SHSTK enabled.
> 
> On a CPU or VM guest advertising SHSTK without XFEATURE_MASK_CET_USER
> or XSAVES, any unprivileged 64-bit task can turn on shadow stacks via
> arch_prctl().  Context switches then neither save nor restore the
> shadow-stack MSRs, leaking them to other tasks, while core dumps, thread
> clones, or ptrace() hit the warning in get_xsave_addr().
> 
> Record X86_FEATURE_USER_SHSTK as depending on X86_FEATURE_SHSTK in
> cpuid_deps[], and clear X86_FEATURE_SHSTK in fpu__init_system_xstate()
> when XSAVES or XFEATURE_MASK_CET_USER is missing, matching the AVX and
> AVX-512 checks.  Placing this check before the xsave_cpuid_features[]
> loop also masks out XFEATURE_CET_KERNEL if present.
> 
> Fixes: 0dc2a76092d9 ("x86/cpufeatures: Enable CET CR4 bit for shadow stack")
> Closes: https://lore.kernel.org/lkml/CANypQFbh+s+dORvfGnJ=Wp-2VDQPCJ7_wFWiVkVacdJA_U=6Ww@mail.gmail.com/
> Cc: stable@vger.kernel.org
> Assisted-by: Antigravity:Gemini
> Signed-off-by: Jiaming Zhang <r772577952@gmail.com>

I already had an almost identical diff in a stack of patches that I
hadn't had a chance to send out yet.  I've gone ahead and done so:
https://lore.kernel.org/all/20261206051225.298193-1-ebiggers@kernel.org/
I updated the commit message of the first one to include your
Reported-by and the scenario you mentioned, though I had written the
diff earlier before seeing your report since it was needed anyway.

Fixes and Cc stable may be debatable, as this would be a hypervisor bug.

- Eric
