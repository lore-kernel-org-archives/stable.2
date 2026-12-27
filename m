Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499149;
	b=UKdJN6ZUhUf9jLRLM4QmWp4gfo6c5qpwedsmFYtJN1chxY83BRcwSgJAbttDtrqGV+d+
	 G3aDqmAr/EtQRYVPWg+R6yTgUEoqHJ5Yp/rD+zlfFCAi7IRuEXDkmVjk2q/6Pisa2ZuDJ
	 rdjj4dUoU2U/a2R7nKIS9xel9dX0ON08smg93o5jDgEwl0UleeNFhcp+l8EyGe5u6zI15
	 oOfKo2BQHrRMyFESHAry6t2rZBZF8afkOj9Lsow73KCmpZQizfTznJZ6qDnbGesOW4dYW
	 aHxBe7wJP101Z8ChebI9eqbA7pVXBrwCykplypG33X21HRnXZNxGzDqxqV30XOkeTNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499149;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=p1TyM9C0OFgxshg0R8sRnDdBIf6Zdp/uSxq2jOTtayw=;
	b=p619TLbHR66ogQK0gHnUSztu9NP+w1K1eNtkb4zDXXFFGlU94M6+q0yRAc7ByOoGUGMW
	 kGsP9eb/S1w9xcuIphdmCIiyb7yGWk3YIYZREfCddEpBExTtpRpE8z8DCLy8g3BqqJ5JG
	 EuEkx9p2lXyRtYX8x/hg9MN4sBDjyxZZKsEE9semRd+Pv5tlocgFmBlPz3G2xoX1L6oBj
	 9xmvze+n7Itzd6XVI5+barrM62Vpz2CbImnG7spwxKvhWUZHAVzPkS4N8Vrmg7mNlHOGh
	 Asc9N7s9pUpC9wZZA7lzgYCDi5Mxt1hdDYxbX00P7DX8PNIsfs/ZWvyFAHK7OkRbObg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTEw6oPk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A7B5606A687;
	Mon, 28 Dec 2026 23:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTEw6oPk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEC891F000D9;
	Mon, 28 Dec 2026 23:05:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499149;
	bh=p1TyM9C0OFgxshg0R8sRnDdBIf6Zdp/uSxq2jOTtayw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=TTEw6oPkis4mxPUCxsCQA4nLkD/noKooA4LyQfVVmrV+YYFXbS4xbp8uTGyoq1d0m
	 xLmZ11wqPE/aC2EV1PXEx6B6wDQQSyMGWm9VBJ4BCSFA+Ud5hByU4DLQet79d0ZyA8
	 9Dw+oLRZGkuOdQHmoYGK8B0KkaF3t2n0657EWklBuhHU7+qFKzdOLxCP6Utg2ab7cj
	 iD2nUvoDei2MrLMuNJLzfa//fQ8xziRGOqE4l0Uh0Ir7pfHeotvsuwwcf7f/RqFfn8
	 5NT5wAfflkKbjsbFYmkNGwkhrCwuoKm2woLjhtkjy9RRPvCv5gwuU8M6yfF3cCZXqf
	 60amueUueVybQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 4319B43636AF;
	Mon, 28 Dec 2026 23:05:47 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Alexey Charkov <alchark@flipper.net>
Cc: linux-sound@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261224-nau8822-disable-supplies-v1-1-a2e6712b89d1@flipper.net>
References: <20261224-nau8822-disable-supplies-v1-1-a2e6712b89d1@flipper.net>
Subject: Re: [PATCH] ASoC: nau8822: Disable the supplies after
 unregistering the component
Message-Id: <179833256102.962067.11218599322598710404.b4-ty@b4>
Date: Sun, 27 Dec 2026 00:49:21 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1158; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ZDnASBwEQkxAGlhHW/gSG3j7Loan74oWSFDCWehiYwA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNXnsf3G7c2KPzIyDzouWWzWt3rfmq9ikvIfkAw48Vy
 1gf9K+91VHKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJhIgwMszZJNXWVx5w8GTr
 9K29973Oih+R9nqupu/FrPan+AuXhzAjw2Q+W6YrfDfmvWr9t07Zdf7F7BfHd7zuv3vwW1HAwk9
 ROowA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 24 Dec 2026 13:50:17 +0400, Alexey Charkov wrote:
> ASoC: nau8822: Disable the supplies after unregistering the component

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: nau8822: Disable the supplies after unregistering the component
      https://git.kernel.org/broonie/sound/c/bee7bfbc39b2

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

