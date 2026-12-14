Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267235;
	b=SgHAz9FZqOmUypkR0hNK/9pW2wKxW3IkDhEZuowXKHIa4l3+mLuIp1XJoNXxtOPvsE5N
	 VmZYYOAJsX5FuV4ydTCCA1//ZPip2mNEKEedS/bM8TpPNtIHm9R6esgP8tARxGWfPSaxD
	 js+/uQwboFvH1779Ecq0x6O64CugwAF2FqpbUfk2RuYaHXMpV8G98et/Y1OEue+KxDndg
	 tw3Jx+QfNJYKHQBLsFTRNsDstFzfe6SLE+ZXHFxpxWl8Ut1AsHEkC0ewXBQRZj5Cv855B
	 kc6EWAg1ClBMI8WwZpIDRBo915EAN0X11veFCZu8kHS5bcwbhWB3OQexwpmVg90ALog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267235;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=B9zIsGU8S/AH9WKTY18vq5BwfhLLYlBJdXjQJfNfXk8=;
	b=ToacXIzschFI3QZjmkTSgGrcPvjPgd4xbeeeG67NJ+LfSxrOMLnMaHWJfn+K9k+phzrO
	 rIy6I+CoInF1PpYeW5q7mYLPdZAcah7t9+vZWkBfL/y5MJ7MsKGC7uma+RTDWeB0ovw/l
	 NAyoXg0ASQpfK5g2Zr8BE+YnxBeZ/ygb96G56sMngGrCjxTUyBGZ7RxeFfKr9N91tiUCE
	 OTlNyDrlB/cj/2WhdoquTrAbKG0B5YAfDWm0hqroNJQ8GYVBfpch4fXnt0VHnE1nRaZPD
	 mdpwypXIujhOHqFRacJ/Y3xeaXsYKlgSvUUp4A9MxlBASqxL34PgrSkGJlqOKTIjP+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzIVSCIi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F84606A31D;
	Mon, 14 Dec 2026 16:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzIVSCIi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27D311F01564;
	Mon, 14 Dec 2026 16:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267234;
	bh=B9zIsGU8S/AH9WKTY18vq5BwfhLLYlBJdXjQJfNfXk8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XzIVSCIiwxuhqhqA6Usc4eAvg/M/gycX5Zg0HBeb2leG9Q/4pjULWCuMHEkauGO+C
	 DbGyLLGKBdG15ALI0ACMwDmSO03LTr/8TpxvuzA+033W/Sommkdq/O2Gg8iVO2bIEc
	 3FvRfS5jmtnTEpT+ARFqmTCcdD4PuGGVlxASyTgnYlhov8PWgwWSd5c8jL8eUlQXHC
	 dwlFupmB1KLlTysrhF7uqQF2tMSpnsniW+GoVw5qJqMqASSZggBQDgXLN5LidDJ2Z2
	 4KZRl6sbUYCRoxH1CIOee0ks9jZQiUX7egxOGcXZnfn1RFLUpR6IhS95MLffkVUXiT
	 n5ARe5aKuFsCA==
Date: Mon, 14 Dec 2026 17:53:45 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: felixmarti@microsoft.com
Cc: Ryan Chen <ryan_chen@aspeedtech.com>, 
	Benjamin Herrenschmidt <benh@kernel.crashing.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Brendan Higgins <brendan.higgins@linux.dev>, Tommy Huang <tommy_huang@aspeedtech.com>, 
	linux-i2c@vger.kernel.org, openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] i2c: aspeed: clear bus->msgs under lock on transfer
 timeout
Message-ID: <ax_1-cCbG4Oddk1A@zenone.zhora.eu>
References: <20261212-i2c-aspeed-v1-0-eb797754ee51@microsoft.com>
 <20261212-i2c-aspeed-v1-1-eb797754ee51@microsoft.com>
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
In-Reply-To: <20261212-i2c-aspeed-v1-1-eb797754ee51@microsoft.com>

Hi Felix,

On Sat, Dec 12, 2026 at 10:33:18AM +0100, Felix Marti via B4 Relay wrote:
> Callers such as i2c_smbus_xfer_emulated() allocate their i2c_msg array
> and data buffers on the kernel stack. When wait_for_completion_timeout()
> expires in aspeed_i2c_master_xfer(), bus->msgs is left pointing at the
> caller's stack frame while bus recovery or controller reset runs
> unlocked, and bus->master_state is only cleared when it equals
> ASPEED_I2C_MASTER_PENDING. A racing interrupt on another CPU before
> recovery/reset masks interrupts can therefore dereference bus->msgs
> after aspeed_i2c_master_xfer() returns -ETIMEDOUT. In addition,
> aspeed_i2c_recover_bus() issues ASPEED_I2CD_M_STOP_CMD when bus->msgs is
> NULL (both at transfer start and after timeout), which previously hit
> the !bus->msgs error path in aspeed_i2c_master_irq() instead of
> completing bus->cmd_complete.
> 
> Acquire bus->lock first on timeout; if an IRQ already completed the
> transfer (bus->msgs == NULL), return bus->master_xfer_result directly.
> Otherwise clear bus->msgs, bus->msgs_index, bus->msgs_count,
> bus->master_state, and bus->cmd_err under bus->lock, mask any armed
> master command bits before running bus recovery or controller reset, and
> allow ASPEED_I2C_MASTER_STOP to complete bus->cmd_complete when
> bus->msgs is NULL.
> 
> Discovered by an AI code review agent and drafted with assistance from
> GitHub Copilot (Claude Opus 5.5) during OpenBMC AST2600 I2C timeout
> debugging; the cross-CPU timeout-vs-IRQ race window was not triggered
> directly, and the patch was compile-tested (W=1) on i2c/i2c-fixes and
> regression-tested on 1e78a080.i2c under 2-SMP qemu-system-arm (-M
> ast2600-evb, CONFIG_PROVE_LOCKING=y; no physical AST2400/AST2500/AST2600
> silicon attached) using a loadable module inducing timeouts via
> disable_irq().

Thanks for your work here, but I'm a bit sceptical about
accepting speculative patches generated with the help of AI.
From the very first few sentences I could tell that this issue
had been identified by an LLM, which is not wrong per
se. The problem is that we end up fixing non-existent issues
or extremely rare locking scenarios by overcomplicating the
code and the algorithm.

I'd like to see fixes for real world scenarios with real, valid
error logs. Otherwise, if everyone starts accepting speculative
patches, we'll end up running kernels whose behaviour we no
longer understand.

Anyway, I'll leave it to the aspeed maintainer to ack this.

Thanks,
Andi
