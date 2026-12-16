Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423083;
	b=e+zPXW54O5E7HiPhCkGLnwopg7z3hUxRITvQJL5qgg+/3j6/gs4u56hvmGCKFLbdvjnW
	 rUARYkFuQhWw6/wFfTxq55dnCvgMDppMWmuwJR2xv7R8bJEjI0OJziQLF/kM4r4SIbf38
	 ckshtybaOlFRAWTOxduP5NigQO7Dy476bYtpn5tywSMj6xnqRm3OARebQ8wJyddZCo/zv
	 SXUdC9XRnAUVNUSjezEP11NJCUJK1B8O6WR3gir3E0u/KWhx6+WpkyDCR3HdjC1lgWRH4
	 nr355Msr5V0c5F0Nq/fKPb9bSonfMuRiUf6ZcWPw1/in0WnEMcpKvETBmO+PFhGTlzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423083;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=tDUceW2ezD56l+eGchnjS8zGbT5GoLO5ci60FGXcxaM=;
	b=yCWRnyeZ8q588jF64zlCKv7nKQ5dmeGDCHcfdSOTHvbg7HXyPt75AjWCTRHTpjfrxZQU
	 4twLRKuVCyewgKofJAJUep5tj9G+cY18dTsI8MVaELWV7PPNnOZc5VTG9gYVKV/JgViIM
	 jnG395j8zQvi/8P7ZfLi2rSibbqwkMaCXs5WOkBz6nfrqgnPY55Vt3UIyA0+hwTT9F+Lg
	 kCfzeOopgv+ZUdB5oFUlKayciyBXvz+EuLANDMjGi2R+NamV7UJ9fMyYfwBbOJEzph1eb
	 xg+GPEmcveWUmXCM0rsRFEHa+/1e3Wlccx/Amk74JYBOQTk7XTE9qgQeDlD8vd6qC/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PwEadGCZ;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1969606A31D;
	Wed, 16 Dec 2026 12:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1969606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PwEadGCZ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BA0E2143D;
	Wed, 16 Dec 2026 04:11:18 -0800 (PST)
Received: from J2N7QTR9R3.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 37A8A3F628;
	Wed, 16 Dec 2026 04:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797423081; bh=WwpX/FPSEQiCcS68Ig4bjFv07MNTEAiGsEVjM+2vhXM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=PwEadGCZX0EVoicTywm2W00xzdyES8OSQqxl5H+HvWELky+nb0+ka79Qant0fo++I
	 DqnZ5mCAq2/kr6o2I9m08mrDpck/MBsOaMQCgxy/zL8CLcJRdMIZ0+OXcwxCFuZvpM
	 PQYV7PHZiCk/8R3XGkFwtvC3j7DINOoIRMIBUO3o=
Date: Wed, 16 Dec 2026 12:11:17 +0000
From: Mark Rutland <mark.rutland@arm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Bradley Morgan <bradley.morgan@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] arm64/fpsimd: signal: Require ZA context when
 restoring ZT context
Message-ID: <ayJ_5Rllw2va3CUw@J2N7QTR9R3.cambridge.arm.com>
References: <20261110221836.3265929-1-bradley.morgan@linux.dev>
 <20261110221836.3265929-2-bradley.morgan@linux.dev>
 <ee1998f2-69dc-419a-b388-dd4e08cc68d6@sirena.org.uk>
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
In-Reply-To: <ee1998f2-69dc-419a-b388-dd4e08cc68d6@sirena.org.uk>

On Mon, Nov 16, 2026 at 10:48:26PM +0000, Mark Brown wrote:
> On Tue, Nov 10, 2026 at 10:18:35PM +0000, Bradley Morgan wrote:
> > When restoring the signal frame, restore_zt_context() checks whether ZA
> > is enabled via thread_za_enabled(&current->thread). However, if user.za
> > is omitted from the signal frame, restore_za_context() is skipped entirely.
> > If the signal handler touched SME prior to rt_sigreturn(), ZA remains
> > enabled in current->thread.svcr from the handler context, causing
> > thread_za_enabled() to succeed and restore_zt_context() to write userspace
> > ZT data without restoring ZA state.
> > 
> > Require user->za to be present in the signal frame before restoring ZT.
> 
> I supposed there's an argument that the signal handler might've intended
> this but still, this does feel more sensible:
> 
> Reviewed-by: Mark Brown <broonie@kernel.org>
> 
> though as the Sashiko report identifies we still leave ZA untouched if
> both ZA and ZT are omitted from the signal frame. 

For the benefit of others, I don't think there is any real problem here.
Sashiko has correctly identified that the documentation is inconsistent
with reality, and I think that's a documentation bug.

There are other issues with that documentation, and it really needs an
audit+cleanup (ideally, merging the SVE and SME documentation). That's
been on my TODO list since the last set of fixes...

Sashiko points out that the SME documentation says for signal return:

  If there is no za_context record in the signal frame, or if the
  record is present but contains no register data as described in the
  previous section, then ZA is disabled.

The "no za_context record" case has never been handled this way
upstream since the introduction of ZA context in commit:

  39782210eb7e8763 ("arm64/sme: Implement ZA signal handling")

Upon signal delivery, where SME is present, we always create a ZA
context. The value of PSTATE.ZA is implicitly encoded in
za_context::head::size. Where PSTATE.ZA is 0, there is no payload data,
and za_context::head::size only covers sizeof(za_context).

Upon signal return:

* If a ZA context exists without a payload, PSTATE.ZA will be set to 0.

* If a ZA context exists with a payload, PSTATE.ZA will be set to 1, and
  the payload will be restored into the ZA tile.

* If no ZA context exists, the live A state will be inherited.

As per my other reply, this is consistent with the way we handle the
absence of any other context.

Given all that, I don't think any code needs to change. The
documentation is simply wrong.

This only matters where someone is manipulating signal context, and if
they get that wrong, they get to pick up the pieces.

Mark.
