Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592254;
	b=Ohj6dekTNzjMmz9ylZDBIejVjyWvyOjBfDnkeplZw2sMNylQwityZ4aLJIm9p6w/aRCb
	 mF89Abq2r01SolM7sFjBfqVH2TtRHr30Z/zhSr8Ba48P0cxMWYW8c/G/aiSDA9rYynRFC
	 sBvlbIrio3a/cWGXxghwQgDsXhF7pqR8SxIzhHBHcQ+gXqsMkgFbGJe7nmaXon5odvDND
	 blF1i7QeBKFU+AzdWX+ggByU1ODM0JTQXwni82VoAlDdITdwOKBATRuDZsKqBvZFwAAb+
	 4aPEK0kpO6N7DlAhWbQ1K9N5Lypa8jufTRS/+OuHvYXRM4q0wnbCWRe7OIzbqhAiygw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592254;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WiZBKDU+JXwFodJpbeRI34E0BgNPjQEO6CubeeVrHCo=;
	b=Vi/GIXgwbx9D3Aexk0GrruOjwY5kNvOSCVVToW2XlYaivZ6vX/C/aPGLG++zsxv3J7oW
	 oCksB/UGWR9g1YcCwprxIRrUrfBkiUbGRkwujSHeTzuYx8Q6AemtsPGDYFSFH7uYSIsuf
	 kADan8xlUGwz3j1dUF6fN5+dOqAfAuZatF0KUozOSVv6SNEd36heuHRma5VmYCy5R1W19
	 Adyj4n9yVlKuLdRHN3gaO/e7qA2/ZTMSnqhZhxbkAYpAYXHsJqdB9gihQaNUABhpG0odz
	 svFrntjOVg/zrP1gnf5b7lIUSkVgyBltMnYUodv1/5qE96mLkYlExqo0tO9FnVG4q7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYi2hY+b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2AC606A321;
	Sun,  6 Dec 2026 21:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYi2hY+b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D504E1F0093B;
	Sun,  6 Dec 2026 21:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592254;
	bh=WiZBKDU+JXwFodJpbeRI34E0BgNPjQEO6CubeeVrHCo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iYi2hY+b2psnCeuIgeXNwtuMJ/z/n4aIAf+PzUluej+JZANPYWUBILTa6q/yHBlf1
	 nX0AkDYp4U0BpN7Pbog1Fxi3tvoBeCE/0KiDnpFxBL/dXBFoFU0lSmsAJH7a/Yjz92
	 lcTBjgJoqhG+QfQoOr+NSmzwymtnKNTF72+gshHTNrOGFofz+3EZ0pGiGgmYknqiRG
	 T9ym2tBvVHBxZahX3QlT8O/Her/i6v+sSapb4crvw+GgBd35/PNhPsBfaEHtq7zOJC
	 lNA64SUUZ66dxen/MKy/31kU1w71qnkhf7AuRQNjd7hlwBNpoxwx/6JPydySZ3Zn+K
	 me5/kjLFIj6mw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org,
	Jens Axboe <axboe@kernel.dk>
Subject: Re: [PATCH 6.6.y 00/13] io_uring fixes for 6.6-stable
Date: Sun,  6 Dec 2026 16:23:54 -0500
Message-ID: <2026-12-06-1-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205231233.4140988-1-axboe@kernel.dk>
References: <20261205231233.4140988-1-axboe@kernel.dk>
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

> Here are 13 io_uring patches for 6.6-stable.

Queued the series for 6.6, thanks.

-- 
Thanks,
Sasha
