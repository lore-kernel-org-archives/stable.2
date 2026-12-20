Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733146;
	b=crRA0qlHEzqVJyNamQ8hXGCm2Ur7z/vLgYiAu30njK98IW4yboUJ92n2j2tUm32IaVLr
	 uEPlCtBGm4I3AjVKZTKZtunweCZ10QbVYIuj9igBmcolWQonooyV8bmhf4KD6TaFMwuPf
	 4hCcz16N9In0DlWfhFcKtWPAGAej9iZXjYKWGFNL7SC5oPuM1Jn5RYLSYDGmszNKs3yJm
	 SLI5vJxXsJ4u7mZTIeaIKNvny3QzW6HXtrnBsZOLRMBAtRqdARtjetK1qCMJ8kIIjAF6j
	 4CLs+BTejT1+oPhztfOLhUBdUhRXFAgXI/q8ZSh/WA7/8cUqkIvDbOSTdv2+a00b4jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733146;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xiyVijzlI09I9Np7H/k6F1OAIjJ7/xC4WQgKodFgLNU=;
	b=zegMBTTXRE9S/VhP64cnNvRKMu2dm8nTtbqV56HFg61ACgLG48p74dbhHf6yevOG4Gtq
	 HpEsemBZt+wtuWZyPhntIE+hWZFZ0ZpTLntoKjBO/pnHg8+AlDzoG3UxFdIK60KFU/OR6
	 FY66e6+YOxwIJs5Gc1HxFf0lqDoW2F6FxakMHxGlmyNdNrfS36G0xS6ggb6kJmQV7Q12k
	 dOG5qAc1mKP1hcp4NSqGnBkN5aqaKESw9GR0eXbvHF/F8WkbvoZBFh1B+r3ub+nKS+Bz2
	 Ygocftq8ky7uzfOUbVBeCuLonXhmKgmsGE5eNA+/Nwdu7116S8Ab8Pk3vQuWK6II8tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oo1O3ZoT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA40B606A334;
	Sun, 20 Dec 2026 02:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oo1O3ZoT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 133E01F000D9;
	Sun, 20 Dec 2026 02:19:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733146;
	bh=xiyVijzlI09I9Np7H/k6F1OAIjJ7/xC4WQgKodFgLNU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oo1O3ZoTps1CFmO6kwm/NYAtd55gFiE4I7yHWLyUJuoGk9qEKNJJFaHXE0NCvoqMj
	 3VXQXkN9wvc9hII7FWaFhuoBgdHyVOvS7hXvHxShVl8p9rATs4wja3F6MZjCN0SCK4
	 SoFhxMkkVfizo0AKub8Bdse4ircr9TqSxJq7xPnjdHrsMPcBv0YB3o+WU7dBZueovI
	 t+A/gQyC4epquR1quXqjnKwQ4MQ4wfP26y9L10zD/l/IXYTck06SZ/5vp/JHTe1x/6
	 AyZFT+5uWRLOO5QQ4KEgW7wt7OX+QvFPPxkfPOBU5ki7ZUQgRVO64tBNr0NmmjWPiJ
	 nZU82oDH1f1kA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org,
	Jens Axboe <axboe@kernel.dk>
Subject: Re: [PATCH 7.3.y 0/4] io_uring fixes for 7.3-stable
Date: Sat, 19 Dec 2026 21:18:33 -0500
Message-ID: <2026-12-19-1-daily-reply-0020@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218165804.1625064-1-axboe@kernel.dk>
References: <20261218165804.1625064-1-axboe@kernel.dk>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 04:58:00PM +0000, Jens Axboe wrote:
> Here are 4 io_uring fixes for 7.3-stable.

Queued the series for 7.3, thanks.

-- 
Thanks,
Sasha
