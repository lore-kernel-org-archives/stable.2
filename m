Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305700;
	b=yVZi6RZYh2Yf1rk5posdaqXLkaGyAMED2W6wt4fy4oZt5sWMNwk6UxbU66tqoftx2zNM
	 tpjjptUQR56Anq9EtQF8hQicV2EkVwSdH+SbGqTuT50Vn5Ac1wXrR/f1pFD5Sxb2VMWhz
	 yHbkfx7fEs2B6AohYeFUDLXr/ODHiyA5QxYkqocjOeAGkREhtAF23ykfb1TzCl7wxMDsi
	 Q0a93DhJS3inPf3F0kzUwbKImX9l3EE+EOIU2uBH1fl4o4Wk9BwDa8uHBXgKZbvdq9Bb6
	 KRY7Xmu9/Wr7i+p8tm9/mmVsYdxLJ6mNWpJ3JuRzc3Yi2gJQEZq+5/imGXX644T6ONA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305700;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nSemR1XIkmkRX7700uZgfRts7224eZ+UD2wXK1J/yjE=;
	b=GQzyPII3Hk017uvlyCFESdvCO0bR9/WrB4abwNWBnuyCHHMVdp5a+fnT9RVEHjqCkNs3
	 Refs3QCwjuXEjiYmO3oNZNCA0Se4IGsmnkp9/naJZaag4yt5Ice5iCPF7rmrIyb3PqM4P
	 ey/nEibuLABvAfiCn33FlgRwH+7lOMWfTrHjQXitjQpswFq2zCt96d6LkGxahx4TWFrpz
	 pWvHL1091M4eEoXwg97uMJlpQfvjJltsxQk3vvvHN+qK3qqudsQNd0g32cJnrE7U/1iv7
	 Ac1OqnFGmL8Pd4AtwXV0MRshbD+WlvRIarj1/1blUW5lS27bKEITl7YyG/Yu9UJD0Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3+9Jdzh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FCA5606A687
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3+9Jdzh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C14001F0092C;
	Thu,  3 Dec 2026 13:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305699;
	bh=nSemR1XIkmkRX7700uZgfRts7224eZ+UD2wXK1J/yjE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d3+9Jdzh7oJpzsVz9iN9Et7FwnKbndvw7UVjkohghLpela08DKUFLdxiBBGN1m1vf
	 pOHZEnkIHMQvOCDxA5cNPl68XxIxv3kLOenyjHY8LvXM0214MyuQxAHvj9awF9IFdG
	 vnlcbtRAHP+sPTX+4a7mgCM30Q/5Trvfz/9uqi8Yva7XBoJmBiHuWUrAjAJFXqP1Tf
	 7TutTP/fTUvxr8qKEQwY20S5jWpDPhXn6NLJ36rOpTjpcLdfPcy0CzcGN3UHeQo4kl
	 IBAFjIBLPNLmLv05cqje/PjdNfKTEPxIuHZq2eQJxV6wMIyS3gEe8qllitMcyfXOCl
	 ruGnu3xvrwxjg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	Yaohan Li <shunsheng1218@gmail.com>
Subject: Re: [PATCH 6.6.y] nvme: stop asynchronous event work before ANA teardown
Date: Thu,  3 Dec 2026 08:47:48 -0500
Message-ID: <2026-12-03-1-daily-reply-0020@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203085216.2391532-1-shunsheng1218@gmail.com>
References: <20261203085216.2391532-1-shunsheng1218@gmail.com>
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

> Here is the manual backport for linux-6.6.y.  The only conflict was in
> nvme_uninit_ctrl() because 6.6.y does not have commit a54a93d0e359
> ("nvme: move stopping keep-alive into nvme_uninit_ctrl()").

Queued for 6.6, and your 6.1 backport for 6.1, thanks.

-- 
Thanks,
Sasha
