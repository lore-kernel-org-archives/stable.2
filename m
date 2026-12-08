Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742144;
	b=Ju0ygORvLThPRsGo1CaI2Pxxeg3OIjYzdqzHoxis1XN7dSGtWWoKTnLldAdGiTJ9HctZ
	 sP/eieVwCd5GYrdLglT1NOPweMy15L2nfZhtaipDDFwE/Mi2uwjhMucdRVDjtYXe0guv5
	 u8wrVgqPmspLGo4qMboKbahbzsUuwgQSEkoUlsPoIqA+2le/g7VIk6aVy2jHMOIhOe/NR
	 HVd0gTxD+gNGaEEoUkAsreixf0WTcV3n5c2QepSPom8zQ7dtIkFLI8yIlxIXlB94omulq
	 gVzr+aujz+BWaBUH0HsJ34lAGA4tVxku5KfgVJkHdcdArF4dXQdYNfW5FKUcZqv5/sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742144;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=k9Y9Bcemdarc5NnwYtgQDV75M0//bQee9kbKX+reBSs=;
	b=qqBryapmfBQSefVA/F97chKEKf/y49AS57frzs086GqbtMpatzOvxka3sQxB0e2o+N52
	 5WHSJbnABGdZ68dvA+8CF+DxFQnGhQI577TTHqHqSc4RvBVSpm9Vr3r8h9hQIThpiXC72
	 MW5y1c3ytu7qsnaZCmyv7pP2tkXVUoPrO+3UOetNLUTxq5D4QWG720FppXW57hEV6av4j
	 9JuwhWiX/kM4iVWXs2jo2nqgxJgro8VHfYedisyjT/g4LmJfZKCja6qsJ2W+8C6cc2EuC
	 W+NbeBeIbjzxUbloJZPf6+49Qc5u/lowFMRTCzLxOivJPbX5nhunIhjDuZjnkKrojxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbJCjKge;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9E74B606A69A;
	Tue,  8 Dec 2026 15:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbJCjKge
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 65DA01F00A18;
	Tue,  8 Dec 2026 15:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742144;
	bh=k9Y9Bcemdarc5NnwYtgQDV75M0//bQee9kbKX+reBSs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RbJCjKge9+5jnemYPLV5/zm/yul6mq+E3XTOjkXPJOHtKJovDX45aYMmdC06ZdF2S
	 WCR0likAbgbu7lMUkFhU4eryOk6xCs6EBilipWmRO99lLlu0zYieF8KYZSyptsdNke
	 CEVXC3h+MNyAfyoNO91jbowWUSgduV+PTVyrJ0nrdjJMP5kVk8YJJTJZVirHjDchzP
	 lua6oF9626SF5b2HHKuAAOmvIem4WxZmqR64IBUVhAOKPyO0wRhht9vDfVoIHmqxl1
	 +er4ptEFVzV+sJDtMlgceUIFRcFAkNS72FJoOPHZZZUnyoFRRcANh4aLHVic8Gb9al
	 psnjg45lT7CpA==
Date: Tue, 8 Dec 2026 16:02:20 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Lee Jones <lee@kernel.org>, 
	Khouloud Touil <ktouil@baylibre.com>, Linus Walleij <linusw@kernel.org>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] nvmem: keep write protection disabled while writers are
 active
Message-ID: <sagob7d7niwldzsvuixfta7k6yzgck7pwoctwkcpihewz7wpli@xma4sudd2tzi>
References: <20261117-submit-nvmem-wp-serialization-v1-v1-1-539d121f8f5e@gmail.com>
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
In-Reply-To: <20261117-submit-nvmem-wp-serialization-v1-v1-1-539d121f8f5e@gmail.com>

On Tue, Nov 17, 2026 at 03:09:08PM -0700, James Hilliard wrote:
> The core deasserts the WP GPIO before calling the provider and asserts
> it again on return. Two concurrent writes can both deassert WP before
> the first one finishes. That writer then protects the device while the
> other is still writing or waiting for the provider lock.
> 
> Count active writers per device under a mutex. Only the first writer
> deasserts WP and only the last one restores it, including on provider
> errors. Keep the mutex outside the provider callback so providers that
> forward writes to another NVMEM device can still nest.
> 
> Fixes: 2a127da461a9 ("nvmem: add support for the write-protect pin")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/r/sashiko-outbox-219526@kernel.org/
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---

It looks like lore lost my email[1] but marc.info has it[2].

Just for completness: LGTM

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Thanks,
Bartosz

[1] https://lore.kernel.org/all/cifzn2uoh4lvfuamvezuthqcebz2oz7eqdldnbln6untros5f2@oav3dnjjiv4y/
[2] https://marc.info/?l=linux-kernel&m=179562588346385
