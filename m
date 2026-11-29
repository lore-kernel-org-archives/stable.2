Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978842;
	b=5YQ24zj6Uifr87f1i5i/doT2dcKYRTxCQOTdZocrjC0e3aEhUJzYaAXmgOUgZkexzzen
	 AOGPpnni16l/SrH/ySHWlGila0WL8dR49slSKgSWioToAULZYRkojmsNfko3v4M0A4329
	 vQ7Q+LS+Dltmdqx29sjhDESHqA96XsHqedHxOsOWyDtwcQmCOOREO0pbWR/k5sP1OorSR
	 YA+xwsZpA8hK+1NFGswiU9eXFAMf7aExDc9VjxkEylJtJFbUYGQxf9KLYDHsQLo6coohG
	 jQeyqD9v+ownUJLE6W4LqH6xBLEQ1AVE9W+SZFQ7zZDw3QuDAYO9iso0reAGGlfoL0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978842;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TT9yPK6GsFjeyTM25dtaH8osdk2lFjMeg2rn/DhsJlY=;
	b=eY+Qv+P+oPT+/h0v2pLQdWMT76vBSuU78+YAsy1QJiDqTo7Pm4OhSTImyNGCOb1GZYbu
	 O8wmFHYE6nawgY/EISSuv//xlBvsQuyDGbe3KxhXpev89l9IX4nQORdgMmiO8Cpm1m+6G
	 67SGzt+I9Tm8IgomNfX6ml2/gTtA3AafU4uTwhQgKgvOg3DF2mkm/KU1PH9MtTYQPt8Wq
	 Vx2QKOKL1tWW/ggOAUlIqt2N/z9CagLhVMPc3LYecZvdUc2g4iCabb1rCxOf8GsNDH+pk
	 IXk/MHkWjh/y+gRDSFAv5WXEyM7Ks4s/aFT40hvOXgwRfXwvZyotTIG8sSvNL/cSBhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awXLthH5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E47606A329;
	Sun, 29 Nov 2026 19:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awXLthH5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1A691F000C1;
	Sun, 29 Nov 2026 19:00:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978841;
	bh=TT9yPK6GsFjeyTM25dtaH8osdk2lFjMeg2rn/DhsJlY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=awXLthH55UWZjCfUQlCru3rk6jb1ni+ClvvLQs/7Fvujzna/N9boLsWQjhlrBTW6j
	 6F+ULiMixECl14p4g8FRoQnNW6qrYtY26bdbuj/clsu3iJcf+yNsHi5sD5rwiglabX
	 MoPTvD0JyGvVLHjd1UQwb85uOA5Nnc7b7m/ywbaAte2G9zJdT2DM8ocl1I1V71aktl
	 Ny0RVALtl7aLsJmRxOQ6Vf5MUzbZ9ImuBrNuhZAwwJMwnADb6WjKM9JQi8SNlnoXt5
	 EeVuthmsEtTSaPDtBXXpaq47gE/WzL+gHuRyrTcQypkjoy/nY8bpuHC84yYgcyxDnw
	 KDQ5rAWdw0YCg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Eric Dumazet <edumazet@google.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	netdev@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 5.15.y] ipvlan: inherit needed_headroom and needed_tailroom from phy_dev
Date: Sun, 29 Nov 2026 13:59:56 -0500
Message-ID: <2026-11-28-1-daily-reply-0029@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127-so4-ipvlan-515-v1-1-b8cbc7c7d37a@certik.com>
References: <20261127-so4-ipvlan-515-v1-1-b8cbc7c7d37a@certik.com>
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

> 6.1.y and newer already have this fix. 5.15.y sets gso_max_size and
> gso_max_segs directly instead of calling netif_inherit_tso_max(), so
> the two new assignments sit next to those lines; the added lines are
> the same as upstream.

Queued for 5.15, thanks.

-- 
Thanks,
Sasha
