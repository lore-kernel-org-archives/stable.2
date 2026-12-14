Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245845;
	b=SMXTLs19mojPRdKvTTnuM784k/O4gL6trCfxJOTFXIxS8HcKWB5QqhyUJNNk1okqhw6n
	 7oYaY3JQ+7zo5X1xsFGZIVrH7yuidqU5TXDuIycI5JxP3mfyqJQ+8RH/oqtMOlfUYjF3b
	 DqjxQeGLeYUvEwaJK4KLdwL3uKQeE1BwlNyESpC8p+cwCV5Z1ZnGdv7n5+sxykdZs+jfs
	 kyt9iWOR9Mgzw+1Xj7hqY9Bv1x1ICwF08RaNlCa7DjsgeR4RspL8Y5Rt4ra+a686Der9Y
	 he5GqCD9DylCvrzDl5TyPyatfULRfgbaoCzQVUDcd7O8uGF1L5qNlemj0RNW9+iyc1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245845;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=b2fycIcmO8SU2H0OTToLagtyX3+2NjfHYpv+Nn2CcOc=;
	b=ZLrCW1njo9l/eZmIig3sVcHPpZkAqq9rynjWPC+R9d25dKnrA5YSgJ0/TUfok6E9lDRz
	 eoGWtkZHV2kwcR4zIxeaZ+El1EascMRzWQLizEUkMVyVWBYcqy+n3TKb95mP/G4gqQnb0
	 MLpv3/x0YQbJW6zOwZSY+uiz4wvmSRkRw/L8PCHaMAGHmPQ6nf33n6Hx9KROgU/7ANDeq
	 30z8hwUJU3ndJTqAr5BadAVZ6PRp9OEqc4no3Y9OVSEd8+wc8Og7qIRXGYMx0hBOz8z1v
	 CbRZatLXPD8QHIC13K5Ti+3kqrJDtbye5Z5mup0OdysIt0pQ4CT5SfVVQxa4YT379iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REyKWH48;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA6DA606A31D;
	Mon, 14 Dec 2026 10:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REyKWH48
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFA111F01563;
	Mon, 14 Dec 2026 10:57:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245844;
	bh=b2fycIcmO8SU2H0OTToLagtyX3+2NjfHYpv+Nn2CcOc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=REyKWH48QD7bJros8vImqRdekW6ELNCMrN8ldVl5gGH1GPTaL3xv4b0OucHY8lTGk
	 aOJcvWZh3KN5gs4k+GMROcjwMIcUOpPklVzi22N2IdqnY4SDAVq2wi6XtgwhQUjatJ
	 5Rb+ugZd8HhUwA3IJr73ivDnrMsQgZGqFVciyezFFp7YXzG8v1D4JwOKnlkCk+qvv4
	 fVHwqsMfS02k8jo2zyoPRi8dx98mpMffa9Zg/z+yXU6T9ppTdEODUn2m0TvMJz6YUm
	 br/VHUHfNQDPrAfjkaI0rQ2JOla4VngOLuljHGSNoeBcXfryiScIIgexgr8cVy71cr
	 jltyBTaLsJ9rw==
Date: Mon, 14 Dec 2026 10:57:18 +0000
From: Lee Jones <lee@kernel.org>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, linux-kernel@vger.kernel.org,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodms.org>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	stable@vger.kernel.org, mfd@lists.linux.dev,
	linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller
 provider
Message-ID: <20261214105718.GH4353@kernel.org>
References: <20261210074442.386124-1-shanshanzhang711@gmail.com>
 <20261211051729.542007-1-shanshanzhang711@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211051729.542007-1-shanshanzhang711@gmail.com>

On Fri, 11 Dec 2026, ShanShanZhang wrote:

> The EN7581 GPIO system controller is described as a generic syscon.
> The pinctrl and PWM children fetch their shared regmap from the parent
> DT node. Child probe order therefore determines which driver creates
> the regmap.
> 
> The pinctrl driver calls device_node_to_regmap() on its parent node.
> The IRQ core holds the raw interrupt descriptor lock and then calls
> the GPIO irq_chip callbacks. Those callbacks use regmap update, clear
> and write helpers, so the access path is:
> 
>   raw desc->lock
>     -> airoha_irq_unmask()/airoha_irq_mask()/airoha_irq_ack()
>       -> regmap helpers
>         -> generic syscon regmap lock
> 
> The pinctrl GPIO IRQ callbacks run in atomic context, but the generic
> syscon regmap uses a sleeping lock under PREEMPT_RT. Creating the raw
> regmap only in the pinctrl probe is not robust: any child can create
> the generic regmap first, in which case
> of_syscon_register_regmap() fails with -EEXIST.
> 
> Add a dedicated SoC provider driver and register a raw-spinlock regmap
> before the pinctrl and PWM platform drivers probe. Force its probe to
> be synchronous and select it from the EN7581 pinctrl so disabling the
> provider cannot silently restore the broken generic map. Restrict the
> driver to ARM64 Airoha platforms to avoid enabling it for unrelated
> 32-bit Airoha SoCs.
> 
> Keep the generic syscon DT ABI by accepting any reg window of at least
> one 32-bit register and deriving max_register from its actual size
> instead of requiring exactly 0xc0 bytes.
> 
> Cc: stable@vger.kernel.org
> Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
> Suggested-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
> ---
> Changes in v3:
> - Accept DT reg windows other than 0xc0 bytes and derive max_register
>   from the actual resource size.
> - Move the regmap-only provider to drivers/soc/airoha/.
> - Add HAS_IOMEM to the selected EN7581 pinctrl dependency.
> - Include linux/ioport.h directly.
> 
> Link: https://lore.kernel.org/all/20261210074442.386124-1-shanshanzhang711@gmail.com/
> Link: https://lore.kernel.org/all/sashiko-outbox-260471@kernel.org/
> ---
>  drivers/pinctrl/airoha/Kconfig                |  2 +
>  drivers/soc/Kconfig                           |  1 +
>  drivers/soc/Makefile                          |  1 +
>  drivers/soc/airoha/Kconfig                    | 13 +++
>  drivers/soc/airoha/Makefile                   |  3 +
>  .../soc/airoha/airoha-en7581-gpio-sysctl.c    | 87 +++++++++++++++++++
>  6 files changed, 107 insertions(+)
>  create mode 100644 drivers/soc/airoha/Kconfig
>  create mode 100644 drivers/soc/airoha/Makefile
>  create mode 100644 drivers/soc/airoha/airoha-en7581-gpio-sysctl.c

Firstly, please do not send subsequent versions in reply to older ones.
They get real confusing, real fast!

Also, this is a complete pivot in strategy, so shouldn't really have
been treated as a whole new submission in its own right.

-- 
Lee Jones
