Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733137;
	b=K2OP66KYhJy/rObYHHZEvTZcXUmNqh01RMV7zZBtmsOUYBu5Y3XXsc/f1aojOrMfCxcl
	 4GQWU+Jbij4/wyvbmwXCjoJhlLpX25xy4FZBVW2W7DmePyvQwQwHBm1NAgkW/yLZnvyt4
	 3TffRiKhKOdf8ijjnKlhtKjHO02/MxbwC7AHqcbHxyB0O1wWLQk8P3f6CKiuJHKq7KkOC
	 Wz6TOmIbIoBcv2h99P59sheH05v+X8YPnwkZ/DrfxCeoug9sENMW/CBnyRW4qPOwPWMAL
	 dc/t943Mq3VqcNiyLo92U5TTpF7GKKGphi1c1po+z6oT6PohSXAoHr4jWU0+bhxF8mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733137;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pS0lYCqOKQUwLwoqUc4uTFcqbBkVLxGH8PRIdk+NDfY=;
	b=pWN9RVeDBEJgnByKFIdeyEXr3RiIGY2SRlywiuoPPPau/TrlqgeNrzrDYrPheg7VyLk/
	 1sAfjZHqrrUm5Zms1Fw160Gg8ZY/4ScA8ostJX4QouPZskwGndMcl63/ZVkhNLnayxAjU
	 byksQrjs3HYBOyhL6ihjcLRMr32d3TD44OcX0dvwYmAwGh6T82CwffU+4eDd/NQjasXKn
	 IPI9q8eIvf6KUxeV0/sqz7tE4gH4XKHbH53XzWw+TtvBjqhk5uv4MsEif3fBYzQooRh0n
	 qbIcvvBooKJgti/v4OgiPEb1xIvaL6Ux1tyIgBzuQegsGp/yPEYAgHz1BLTfdoldQ5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+bJXs2C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CE0606A336
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 02:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+bJXs2C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA1471F000DA;
	Sun, 20 Dec 2026 02:18:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733137;
	bh=pS0lYCqOKQUwLwoqUc4uTFcqbBkVLxGH8PRIdk+NDfY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S+bJXs2C4PFzItU/hH7rxkwiCJCYLkn0obIwAeBWqlHObCk19PF02uPODHh8U2BvM
	 oEhrDYpy6EnuCnLZdQlT+jBVahfYtl5jsQSYNSqw+xPGFrcpKubEVwIZTL0SL8BGDz
	 /VPIcCpDmMIinj/8JP6MFmQcGvaDZLEcll02ErZmqZBSvy/uq1qCVwCguaktp4OBD+
	 1QzsYa6GH0We9mJ29x7D0i/HOwIAQ+HNuM00Kralo4TedmGI+vo/kPId3me6D0W/bh
	 lQ75Fy/DBNih0vSZrxgZPd3h2I4QMVYI9PSbhGAYo6OTEfpRv+cZ+fz1QpEdobJmGQ
	 LvsgPcPEPD6jQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Mark Bundschuh <mkbund@amazon.com>
Subject: Re: [PATCH 6.6.y 0/5] Bluetooth: L2CAP: fix and annotate l2cap_conn::chan_l locking
Date: Sat, 19 Dec 2026 21:18:24 -0500
Message-ID: <2026-12-19-1-daily-reply-0011@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217214155.754337-1-mkbund@amazon.com>
References: <20261217214155.754337-1-mkbund@amazon.com>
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

On Thu, Dec 17, 2026 at 09:42:15PM +0000, Mark Bundschuh wrote:
> The fixes of the upstream series https://lore.kernel.org/all/cover.1788013041.git.pav@iki.fi/,
> in its order.

Queued the series for 6.6, thanks.

-- 
Thanks,
Sasha
