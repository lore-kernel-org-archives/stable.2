Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733136;
	b=r12en6u2O4Fx1wycImiqIlPFw7MnLJcJCqUJa3bc4PvvdtYW53B2/J2O3loM3Lp7huiZ
	 jdFGtDGJzQR0L42gTQKZpd0/L/Nlt+k2kOtdU9W4C1BJ9cf3yswlgZ9/7Rc0fihEygJTm
	 005fUds6Qtbk9IqM+NWz8dcgi4sUfmhD/7T7Hl5VhKp34P0+0yfO23yrP4pPJ2jARevP6
	 YG2dkJNjOS5D5gj5/XOzv3DdRcwJfw1yTrF0lXxm2Vi4aE80ItxTQq+xT+X5zxsHFi8Aa
	 oISJ+RdP1PONh2ptJZRoZS5WJtND0cscDB6xt9RHqR6mi/xsoUQ6g1ZseA2lGIrCH3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733136;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/0plNWI8xTN6JwiSCgCdx3Y/2HSWETftIfOHHD26AhQ=;
	b=1R0oa8R+/7wMnIwyEsQvEY5oOaqamfayNKdxfuUcy3GCEz0f83XbS06xBRkpCKhhmrnY
	 MVWNEQ5N1YioJu4Glzt6haPtA3oXZ+1ymIbMu6kEXLrqWsUaLxkWrvcj8aLeLHWQ721dR
	 s06ScijYX/o+U55lz5yEBgpqam8f+YnOa4yOzktv/0SfX1Qkxx48HVPBZRQNyfYY8hf70
	 r0Jw6NKtmc/dwDDdn5D1DivtmuK8KcEipPvBX2eFOUVzWxFqnD0AKPUmhGbrYMhGFGbKt
	 75tOVlCgHK7XsUb0TERm8br7P2zylGzFWkjbVZ/L3wtaAqty3gCB6u65c/juwP6mZ8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fm4rY72H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A06F606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 02:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fm4rY72H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78A4E1F000DC;
	Sun, 20 Dec 2026 02:18:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733135;
	bh=/0plNWI8xTN6JwiSCgCdx3Y/2HSWETftIfOHHD26AhQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fm4rY72HcEoHlSKSpfwocqFA7tsH0etmIAryPt5SEQ+ZeqG1fuf5TtChwjJhldaoC
	 lWzGsgeUR7tPNo7xW4ssSOXNks2z/NplA74nFVyGvi1y4E/lieJevAYxHbS7rXOOGx
	 plxjEjCdTmnyxwlxZpTw1Ush1PlYvNI15WItVvK3q5kxu1zNke31t/VXR1XvxL5lb7
	 /CvZ5pMTCtJj9xDZnQXUGlhaVOIEzIFIALKiZVUDKaY2qlJK9vKP9l4aQnVBYeOkPH
	 4lziImiQct8r0Ru8RUX2IpTXYKLx9nXtx7JT8FnP38HCWYEZdwP1qa45h0gzWUjkk2
	 hqsIYUipRj4Kw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Mark Bundschuh <mkbund@amazon.com>
Subject: Re: [PATCH 6.18.y 0/4] Bluetooth: L2CAP: fix and annotate l2cap_conn::chan_l locking
Date: Sat, 19 Dec 2026 21:18:22 -0500
Message-ID: <2026-12-19-1-daily-reply-0009@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217205317.907476-1-mkbund@amazon.com>
References: <20261217205317.907476-1-mkbund@amazon.com>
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

On Thu, Dec 17, 2026 at 08:53:31PM +0000, Mark Bundschuh wrote:
> The fixes of the upstream series https://lore.kernel.org/all/cover.1788013041.git.pav@iki.fi/,
> in its order.

Queued the series for 6.18, thanks.

-- 
Thanks,
Sasha
