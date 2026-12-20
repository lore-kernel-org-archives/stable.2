Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733136;
	b=rzfIsRtG0mdSdORsd0PhXtEhIH4iX98138hyiY5kCHRHxu4r9ykGze0TINRkP6C9WTPJ
	 DIqsgxcI/rFRN7xBYpPTnVRx3luJMjuyOrcLmqStzDH3UrQHvtHt3LAqaRrMI1h5FfF+a
	 sq/WeX6fO3atYdb2b58P8giMd7ZksPAH7sPDks+iK5HmTiUaOgV00F8BpzS2qSXFYeoAT
	 0T1qDowA9tArG3ItXFtwbJJgq0GLHe2l2F/iGGAfQk+xGiBh/Pb5QuGz6SyUFP6ubUzTw
	 jg6Har8J2iToHn/smPd25JhcXLKIJsPcLW1QTBkBG9OYD3zYu+4cEeSh210wMriaRgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733136;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pYyiv+SIdheQykH9GymNqbgJCxDTWuEZfelFptoGygI=;
	b=BJZS91LeH1oc8MjLHb1WKgvvT936ScR3uL46QQxydZz1WPdCyysRYsEl/C6A1bLiBjJX
	 uFIuQaunCH0Cn1Gn8sAf4vMQDUp21vb9XnfDnSXxpEbJDGxNLgTi+5sLmSUdleBFMR97k
	 TrIFXbhL2f3VO9TaECsv4nG3FrM8QYKdnWfJGqFvqKrImEezKoqzOsLzYDEFsfZil3cIC
	 6U5ZwUaNpanNSPVupf/HRKCcoJbWjxG4xFuKWepJa4L0ypwBIJeNohSRye+lPj4TsBQsl
	 7kMukJj7+MuEDSvozPqkddpwKQQ1ypdcNjjKAj97J52yYIFZ64v+AQ3lYfgpUC2DS2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4GChwAa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD34D606A336
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 02:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4GChwAa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F0581F000D9;
	Sun, 20 Dec 2026 02:18:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733136;
	bh=pYyiv+SIdheQykH9GymNqbgJCxDTWuEZfelFptoGygI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F4GChwAaWJIDJFzDTNWTwlHwSjV89UAGlYow8xdvzqjSDiVO28gyLCtzYviCw62yI
	 dTIapA2DIo4iJvrHH7DkJwPCetIOxWnLsd9X8mxtoA4IvXKTfsemrQ0qddKUXmRs0C
	 hU0sxVHSStCFsmf7uwIUe4CThSY7mcgkSpRGAlvDqLa3MpA7Rq2MRtvc/pGB4Yyn1O
	 SAek6LMOmamU9wDuMkVPQGjixOiUXjFgbsGe5OdPUbL0G4LIq0Y/Kbi+hIJH6oc7gW
	 CIwjdxVVbnw/jyyELE2dWvS1mprxsq/tGvZQ2cGK5AzKzVztQzQ1km6cjObdLx9c6J
	 iD1KFqiZlWasw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Mark Bundschuh <mkbund@amazon.com>
Subject: Re: [PATCH 6.12.y 0/5] Bluetooth: L2CAP: fix and annotate l2cap_conn::chan_l locking
Date: Sat, 19 Dec 2026 21:18:23 -0500
Message-ID: <2026-12-19-1-daily-reply-0010@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217210721.595193-1-mkbund@amazon.com>
References: <20261217210721.595193-1-mkbund@amazon.com>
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

On Thu, Dec 17, 2026 at 09:11:32PM +0000, Mark Bundschuh wrote:
> The fixes of the upstream series https://lore.kernel.org/all/cover.1788013041.git.pav@iki.fi/,
> in its order.

Queued the series for 6.12, thanks.

-- 
Thanks,
Sasha
