Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219334;
	b=kpoCBxDzDhJDoRRy7urdSn8ikQq1TUhVUu83+6P9lwHKUGkL321TkYQcjpTO0P7FlmGN
	 zUEelfxX1qx2HUgLiq5V+ZApkiXXDz864GqxWye5KkZimr+nhNhx7V7VxZSsdOEgnG9Ol
	 nNHmEImV8QkkCID4IMMYxXQN1ACPm1a4EvpCDybSn3YvA9JAqo6yPuwO3NOkIc0rFfgLz
	 FuxwmfhVq6hMEBDIA1wWL1xCnoli+fe4TDaAPFux/lOVDNSWJZYzSgvwKkYw5QIjwqq5+
	 LLqqPQHGNKK2ehf5sYkEbJx0g7BzKEcLd9wNdn52ssXmn8HsGJPXtUe0pI8318/+ZQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219334;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jKQiWdGVhQAbW6cawD4f3zg0PXmpF9iMsc4eK/XxBkw=;
	b=Dq83GtGl4sc2wKbAZIF1e/xdieSEnBQLXxoSAefKIBongdQ9nZpEH/raQgZG7i1nZhfw
	 0H1Y2M4UkDht6d42+nvHZX3c2XzSihr883W252AQ6dED552J7PPkOBHSi66i2tDV2zy2X
	 E85FKK5wOLbzouO897Pe70ZgXIf6eeHvHbBVicBKEjQA0MQWeXw4yq6NZ63kJD30Yh3f5
	 aDdWmcf9ufHDo7A9g1B+ZhiAaL3lnymbyNdv9WTUPvovpWtwAt/Gw0fmztEUI+7II2rO2
	 r0LUcC+KIkj5YR7vJXhCe/XcRY69xx8+6clec3XNgoAPxD+s/wCOU1RemBuWUlkRQGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxxjIvRr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795D9606A31A;
	Wed,  2 Dec 2026 13:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxxjIvRr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBFFB1F00919;
	Wed,  2 Dec 2026 13:48:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219333;
	bh=jKQiWdGVhQAbW6cawD4f3zg0PXmpF9iMsc4eK/XxBkw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LxxjIvRr6ihmeJGFxROJfnNsQk0ZYn2b0DYhBN/jwmZGGdKCt4X4XvZJcv/hChuLi
	 0ofQB8sftg3lHSVuLT/aNBTquFsV53YIwQT2nKWNKJE5LFibrVERcA3yaTJ24VJlyq
	 YFXRB+A7ILxaSM7cNj5M+2IuvQTuvPtlZBYeBP1fcaqW56JZdFfqwHOi+5uQUwtyZM
	 T2xG5Q5t36+xwO0x1ObveCKvR7tJR6z1Dkom4fBxOQru6KXZE2F97sMcw6qCq7w/la
	 5mYZ3is94yi7JYR6QzVy68AgkjVKAkTSj3R2qZudcDDqGFGwl7vskuqbBc5sn0jpyv
	 Cvzn8oNUOnXGg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Breno Leitao <leitao@debian.org>,
	Jakub Kicinski <kuba@kernel.org>,
	netdev@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.6.y] netpoll: fix a use-after-free on shutdown path
Date: Wed,  2 Dec 2026 08:48:17 -0500
Message-ID: <2026-12-01-1-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129-netpoll-66-v1-1-453b55c91c75@certik.com>
References: <20261129-netpoll-66-v1-1-453b55c91c75@certik.com>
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

> [ adapted to 6.6.y: drain RCU senders before cancelling TX work ]

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
