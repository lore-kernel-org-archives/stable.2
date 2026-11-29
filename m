Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795988647;
	b=FlCxgCHsefmxiQXhopPFggWi69AlplwpOA4x2YQktkJ8rpy680/xxjrslgzDyI4jtFn9
	 EsRmxustKQiGpmMdtZuy2o6Bp8X3c0CrV/UJFmbOkNxGC9q+LHzu2iPk8uIPbcaEBrXq5
	 MyRk87R0sjkPUiXwQkup3NGBXIVMN6pdfJhHZIy2myQJ2cLv/aqEQH2oiu6sHCinBdlrX
	 U2JMyVLKGvFv6FDSuOLqVRpIgrAPyMvpAtZD9LaXI0iE3z9XwilK09shSD2lBKQKH2BcK
	 7tNxSr18vGjAU8cGlhYFjw2wo1x0gMYUAHwjD8TE/vTTTuAjpwZMnf2Opnq1N+aKjvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795988647;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 User-Agent;
	bh=aCetZevyhOlkg5f3xGJlLc35C0Bc9tQjhoKZP1DUvig=;
	b=zwVKh8WNt+EyGmxNM5qfnUzKJmYCU29bk2t3ffbtcOahL5yda7e6oLt0P4r5VMFPBOdx
	 vOquXOR9Eo6dprNxcI2n/Ca8BGjjT52QC9lK4Ap2xVbBrUh1b1gLaGg/qKVmTvjFtpI6Q
	 F7FZQdmY14vk6J/+CeufhKKqsO38o6IIbez2VnRMzGgMriSmbSQxA13akgBS+hW6D7TFD
	 H/s57c6uf/4q3d6s+4mjqL4HHsQN5pivLqDAQVQvQm02wL5G6HI3zvAH/BMcnRk8UlZcx
	 uBXuHgQUbuFntMq0o9qk3Nrf5bJL5hrLFFCaoKmri/3v+kQ0giMfrelAakMoSx+gMpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bnkJ3uyC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17774606A31C;
	Sun, 29 Nov 2026 21:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bnkJ3uyC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 334151F00896;
	Sun, 29 Nov 2026 21:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795988646;
	bh=aCetZevyhOlkg5f3xGJlLc35C0Bc9tQjhoKZP1DUvig=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bnkJ3uyCIoX2s1Vgv8ivRflwYBAi42Ekmlm/17zvJGxqiKkFZsbShhi7EAUqDO2Da
	 bpVA0Vn5LwMnNloD0nqnyfRsZXTcZCYUy0JNw2Hf5t5rvPdOpeuo2ztFFrqjnEwjMx
	 RW1uQNBDeY7MPoe7kk9DS0E/IhK17SYiob2jibMUpXoeHmrCtS9CzKtmgPwZylJGcq
	 K7KWLxCutG/j90ZgGSJmargri0s3skXZhyCeld+t2EsDupbM/NhEt8jAU9UddvchU+
	 NUsg71ko2nYaWtZYX8L1DIpI+lZUtQJEE7jrWlCzwgLrNl3/q4znXYoTto6xpXkVhF
	 AP9JSb3dd4+IQ==
Date: Sun, 29 Nov 2026 16:43:53 -0500
From: Brian Masney <masneyb@kernel.org>
To: Drew Fustini <fustini@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Joel Stanley <jms@oss.tenstorrent.com>,
	Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-riscv@lists.infradead.org, linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] clk: tenstorrent: Use prepare/unprepare ops for
 Atlantis PLL
Message-ID: <awycmXTyaNYNlVPJ@x1g10>
References: <20261127132958.2714501-1-lee@kernel.org>
 <awu9rfdD9BpYDGVX@thelio>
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
In-Reply-To: <awu9rfdD9BpYDGVX@thelio>
User-Agent: Mutt/2.4.3 (2026-10-09)

Hey Drew,

On Sat, Nov 28, 2026 at 09:52:45PM -0800, Drew Fustini wrote:
> On Fri, Nov 27, 2026 at 01:29:36PM +0000, Lee Jones wrote:
> > The Common Clock Framework invokes .enable callbacks in atomic context
> > with interrupts disabled and enable_lock held.  In atlantis_clk_pll_ops,
> > atlantis_clk_pll_enable() is registered as the .enable callback yet
> > waits for PLL lock using regmap_read_poll_timeout() with a 500 us sleep
> > interval, triggering a sleep-in-atomic bug via usleep_range().
> > 
> > Convert atlantis_clk_pll_ops to use .prepare, .unprepare, and
> > .is_prepared instead of .enable, .disable, and .is_enabled so that the
> > PLL lock wait executes under the sleeping prepare_lock rather than
> > atomic enable_lock.
> > 
> > Fixes: 23c8ebc95284 ("clk: tenstorrent: Add Atlantis clock controller driver")
> > Closes: https://sashiko.dev/#/bug/linux-980395a6-f282-478a-bf18-b5695a725735
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> > v1 => v2:
> >  - Switch from .enable/.disable/.is_enabled to .prepare/.unprepare/.is_prepared so PLL lock polling runs under the sleeping prepare_lock instead of enable_lock, per Brian Masney's review.
> >  - Keep regmap_read_poll_timeout() rather than switching to the atomic variant.
> >  - Drop Anirudh Srinivasan's v1 Reviewed-by tag due to the implementation change.
> >  - Drop the other patches from v1 that were already applied or superseded.
> 
> Reviewed-by: Drew Fustini <fustini@kernel.org>
> 
> Brian - should I take this through tenstorrent-clk-for-next, or are you
> planning to apply it?

I'm fine either way. Let me know what you prefer.

Brian
