Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219380;
	b=Fc/JHIdXo7B6wLtJfCE8Bougxu/H6P+hAPX3yWe/9v+GLuPixtUfoxg20Yq0DWhohKhy
	 yoVYZSwKnABtUypPXfXQ/A9Bjl2z8ZIGqZHx0+XOzBw7/k0FQh2mO7g2hXlh+SsYMOO/a
	 ClHmwtqJ5LHWQuSBR6jwmp8OiTamYiXBUIZ64pq9UYGGESRAp0AQHhO6UVq7scvkqygAP
	 20h8JK6Fbdh5hV5OwV4kLh2zwsIWg7fTmwXfpoi4/YxMRyUBjj4xQShMQkWMw3k6OMfI6
	 dfT1M2lQ2C+bMkBfSCfC+5DkwyPiRorA5SaEIEY+eaX18S03EhnAg9cVzL9LsyQUO7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219380;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jwgJneOGFIqYJLsGPWxb7rOqC+5rzMT+VnLCmzid/24=;
	b=u1PW4nO+wRdKvF/innBSNKG0KOhG6/xG5r11ctRNV3kjGa0EvDtoVVUgcP5/6Osf7xtb
	 u/duMefCryFyNPviGnsSOHeB/M9WyJ0b0CmBQeCrzYgsMTGrQy4p1iVPfftJvqMCs1mUw
	 RMO/VjdtxqwMzqou70iImr7fwN28kdvZmdrqQngjLX6DW+RccRvz51gMaDC8PrW/wdNN9
	 fcYBVyjSgYTJRkHDkWNyphPISHIdS4b/W5FYgdr/KJyYcdmJC6FVgzKUq4mPNGbBnhctT
	 43tieB18Kn1M5gw1z8TFNnSBCA4uZ6eiBfjyaI35b5ba4HYh6iZTdUzWtLbTUBOslvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvUZfkwh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67242606A6A6
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 13:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvUZfkwh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E7931F00899;
	Wed,  2 Dec 2026 13:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219380;
	bh=jwgJneOGFIqYJLsGPWxb7rOqC+5rzMT+VnLCmzid/24=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PvUZfkwhizvLiUgK9zHLy7/QdGH8qceahgbLt+Fp6sQyIyzrd0aSZM7Lj+0sTequO
	 hTLQ3Vn9I5HIQgvpBagYXLZDVeS9INef7ZnsqLwVeu2L7r0FOSw6BKIu77Wji33bFT
	 /9y1Nc1Og1vU8AQBkD8bjVByft9PxVy1e4yvcXBqEL7NAFI3R4xhX7YL0AZo2v0o9W
	 yklD8a7f8VC6vdWmdKBAnJJrciYOoOMEI9tJP/GS65V9u5UufaDNitCFPtRPEEsVT1
	 ddpnKUWRhCOyMwD0r3Gt/CAsQuSaO5h/OUxg5L5LyKu/16a691QZmSegjXQKsCAYLC
	 Lvlg3wkSfe/nQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: Re: [PATCH 5.10.y] mm/userfaultfd: wake all waiters on unregister
Date: Wed,  2 Dec 2026 08:48:44 -0500
Message-ID: <2026-12-01-1-daily-reply-0031@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130075334.246765-1-rppt@kernel.org>
References: <20261130075334.246765-1-rppt@kernel.org>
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

> (cherry picked from commit 3afb19d68cc5e7851fdb1069c8094af97bd80417)
> [rppt: applied to fs/userfaultfd.c and kept vma->vm_userfaultfd_ctx.ctx
>  because a VMA can be unregistered through a different userfaultfd]

5.10 and 5.15 are no longer maintained, so this one won't be applied.
The 6.6 and 6.1 backports of this fix are already queued with the same
change, thanks.

-- 
Thanks,
Sasha
