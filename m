Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891433;
	b=hcgkbzjD882mHtvWKSrwnsrUYRfBzL3iKYO4W26P3FQcglW0TYFZcXStKVIP8fahQLw7
	 XedWBsZp4w+C8B9YGJGlqOnOSwRHFJ75rnTFQpNrqaG0XkMpRIT1jtcw3fLQCgfifz27D
	 FKF8PrZJtWwfOGRq48CQfIc4MWYTeH2eLT56RzFCag7Jm8HZcZN3lTdIlq+kXS7smvcsY
	 2i93VtZv+8SHPpkWrGBpKjtUIoBzGOI2lSyZoakwHw073eMk6QEUhbUnTzTdRweIthsuu
	 iN3ajsR9g0MtAEvx5/e7OvHgJpe7ImZlv45Z6OmIdrsOVK1u+1cOg8Ui494EkMOcWVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891433;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PWKBS4Cu1Vhn6sWokQf8rApw54khZlha1QmtdxnvdBo=;
	b=IOtndTwn5B/sKq40fZzQeQixM23ZCXBMg+Flq/IL2Derry9HI5gHKItWHymFzh5ykdUN
	 2IEUzc652CrCcZqk13W0xAkgkYILW4nXX/Yrvxo10/XizSPHYljpxm08d4YkKNATsvAyp
	 4ZvOSqXO4wCMNfHmXmn9wmD+SOYuV30ipFqWN4eUxNIzP+ycoISdxb3ano22PfRlsqCas
	 cQIdDdpe1qP7nnVRViX3cR4AHPBszNHkQ0Dps738N0UeBPT5n41je8uSFPCoinnqCtuKl
	 gvku7bT5sbuFjY9wTghYe0GJ9UqXZHPCK2zXz0kjZiX6BKTDI1liHHULkC25NU79URg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwOAH0ra;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D86D5606A31D;
	Thu, 10 Dec 2026 08:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwOAH0ra
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A19301F00936;
	Thu, 10 Dec 2026 08:30:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891433;
	bh=PWKBS4Cu1Vhn6sWokQf8rApw54khZlha1QmtdxnvdBo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hwOAH0ramxJ+mQQN4eILRAqOLP58MiM0sl3dvP4um7f4diLrFxL0NlncLjqE5DXgn
	 3pmPI1uGb+STy3ZK6E3xllBZtC+VRNq0d4m54u0vXGKZyf/N9uC4QlbNW63psyeuNg
	 Akm8QFpaed6rLmzoUeomC77kpiPC9KY4BYW1kc8fqmFOCt5hCHBXfuluLg4Gb7Ve5a
	 xbn7P7uhTRFIgcMzVZh9DuC4Fl+hqbCjbnDZn0yI/IdgkNvmDh0el6M2Cp4w1d7uxe
	 H9wCvqth42TzBbNFkKiO+NO6OoLV7/Y+ZbsjqnDiLIRxn11rGbbgc7MoFc2g2dFXZ7
	 6nhvTsLtVr4SQ==
Date: Thu, 10 Dec 2026 09:30:05 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: l1za0.sec@gmail.com
Cc: Kent Gibson <warthog618@gmail.com>, Linus Walleij <linusw@kernel.org>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] gpio: cdev: fix memory leak in lineinfo_changed_notify
Message-ID: <kkiubixoelbfcwdtx3eufrjqax55xdg4xtfqjsi6ntcuesu6du@pc7ilg4cusd7>
References: <20261210025131.3401706-1-l1za0.sec@gmail.com>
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
In-Reply-To: <20261210025131.3401706-1-l1za0.sec@gmail.com>

On Thu, Dec 10, 2026 at 10:51:31AM +0800, l1za0.sec@gmail.com wrote:
> From: Haocheng Yu <l1za0.sec@gmail.com>
> 
> Commit 1feb5d39b05a ("gpio: cdev: fix kernel stack leak to
> user-space in error path") made gpio_desc_to_lineinfo() return an error
> when the GPIO chip guard cannot be acquired, introducing a new error
> path in lineinfo_changed_notify().
> 
> This error path can be reached when a watched line changes state while
> its GPIO chip is being removed. The state-change path may decide to
> emit a notification while the chip is still present, but before
> gpio_desc_to_lineinfo() enters its own SRCU read-side critical section,
> gpiochip_remove() may clear gdev->chip. The newly acquired chip guard
> then observes a NULL chip and gpio_desc_to_lineinfo() returns -ENODEV.
> Driver unbind, hot-unplug, or device-tree overlay removal can create
> this race with line request, release, or configuration changes.
> 
> At this point lineinfo_changed_notify() drops the file reference and
> returns, but it neither frees the newly allocated notification context
> nor queues the work that normally takes ownership of and frees it.
> 
> Free the context before returning to avoid leaking it whenever the race 
> is hit.
>

As per my b4 response: I already applied it. When resending: either bump
the patch version and include the changelog or use the [PATCH RESEND]
tag.

Thanks,
Bartosz
