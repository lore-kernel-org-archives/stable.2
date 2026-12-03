Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320506;
	b=qh3UNQ1gIEJQxhkBOKnNWxD5lIxxnSzcCusqwWNXxhNZeDgXTDT7CGaeXDZSisRkVTgz
	 pRlrN/VG8aInVw1JM4gc3nAAOYVa39ZDl0UY5kK7QMYj85H2tQ9f9Xy7PJwj2/C/1NBqc
	 iS9dAaMePw/hrtea1sVz8hPDOXVA5oDythXTFyfF8d80ZMqLGkI3vBQEmlGZdislqrWW5
	 Yp85uG3WrZbLDuRFv3nDgkJ/IMwr7q9CUFw4hx6jSScJkxmaEIjHCoVoq7uF8IzTZ1+vZ
	 G+n1RPieSbTW+ef0V6FA4sIkWPQUW3a0V9MsnkLCiFeyp+X6zQcsh5rIkkgBhJ22kow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320506;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=u3Tyk8JKb5f/IHfSY5rqHzZ17AUA/Y8fve5OkRYYS6M=;
	b=Z3w+RY3DtOVxR+iy5VMvI13XpdzKCLIxhM7qWM+OliUJkOLERNzN/R+Joe/H01biPkDp
	 uqyjcVBpFsaSjcPwlfXiGcqsD+Uk4uHcKvVxTp2wFgd7aC3MkSlxie2XR/wG3/CBLc8xu
	 E8ILEyi4qmBbvw40tKIRJXwgpIQu2iAocX9wEQyKreOIDvqtH/fpBlGIJvhauoEON/r24
	 jal7/0vqneJIiHhEVnQzWiZTL832nfAIC+dVlefTwDsk5pfZrvhF0dQCZVk3iKuZu3TKC
	 CJvnc97UBJFhijyqLkDEHLUOir78814gWOd2xZ6t+ZV9p+hs89hJUCyXmFIQOEFFwsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Nn/Ncx51";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D6E606A333;
	Thu,  3 Dec 2026 17:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nn/Ncx51
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 340891F000C1;
	Thu,  3 Dec 2026 17:55:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796320505;
	bh=u3Tyk8JKb5f/IHfSY5rqHzZ17AUA/Y8fve5OkRYYS6M=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Nn/Ncx51QoLIy9MtNL5AaJdaW+HFQa3Y/xty3J2Zbx+T/J8Wr6tPw8BmHbz92aPG+
	 glzEdyC0MdwfCMhLap/ZMd+CfQXt6gpz8dmpuFw4TvgDCdR8EhFIXhB3zny1k6KHjG
	 +1aKgHb4xFl6aiP6yUCVvzZZSJ15aP6AxTPRuJXdlqCpkD23vZltjjGjc3dOoxNZ4i
	 W63hUA9zCrTv7Wr4Mov/tlP7OWXhNzRZg0S9Twjtbv3WxyhjLjmd5iaRH3r6SLhR/h
	 bFICMuEnH+JKu7J3F8rG2kxXzQwIHtOycbC+tuhwNyH/CzJHy05HGdtCkoT41bg5hK
	 6a0APd0TT0F3A==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Matheus Barbosa <code@matheusmbar.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Matheus Barbosa <matheus.barbosa@toradex.com>
In-Reply-To: <20261201-nau8822-sequential-play-v1-1-7d79b093f0ac@toradex.com>
References: <20261201-nau8822-sequential-play-v1-1-7d79b093f0ac@toradex.com>
Subject: Re: [PATCH] ASoC: nau8822: reprogram PLL after it has been
 disabled
Message-Id: <179631936667.72655.4336530454777671455.b4-ty@b4>
Date: Thu, 03 Dec 2026 17:36:06 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1131; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Vbf8Ct2p9WQwRFlIJir4YwlKzPt/IDI9a2Pol6Mukus=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIF13zbs02D5WWJTX/+7eB1b/88vB+78/ze40ctDZidV
 e591byg31HKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJCPYzMjS8TnysNEtmTmaz
 /IdVx04s/ZLycH3DFkWHe6t+3WGfmaPJyDDhpv5svxUVr7TjT618unqBZntd/iazOOn3/+YbNq+
 p7OYGAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 11:17:19 -0300, Matheus Barbosa wrote:
> ASoC: nau8822: reprogram PLL after it has been disabled

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/1] ASoC: nau8822: reprogram PLL after it has been disabled
      https://git.kernel.org/broonie/sound/c/390cdd61a947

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

