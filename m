Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182778;
	b=FM/v10sGz3ETqY1NtxoaiQ84nacW2/g84hGs3uaSZ+A1KR2eN5A2KpEgMwVWYvl1g2iE
	 +MsQ4b4M3uQ4TuyUmmXhV7bt1yQMiOIY3m9R8LIAukrdgA59mDYUxTWcUtEemVjvHWBXP
	 dcvYM9+Cy1ngWB0gJmgWK7RnmcvotVZQ3YfcLU2uLnm430kR0KtbAnbrP1ukpNPA1wejA
	 nA5qCNTM+qiGtupjE0Zupp3mZMgAAwIt0uwNkPVZ7GAuexAcnyZYtt/Y9eY+O3Je53ksk
	 V8wmEbhzLr7qzR9AVwduwoyiSZ7CafEcnY4OPMWoadGgedEs4VFqwtS66BmlsWnCLVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182778;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NYy7niixjp/IBr+pLHPjBl/VXSyt/51Nx4yzhirLk1k=;
	b=sJZs1KdD0TEsGSIL4+aqL/utRo3kJrnh5iuSry2S7OXQym5CUTlphx60gvva/G0Fq+cy
	 3sIQ/TqIv6lEQfUT0l7yc3gt5SvF6vajfrBiwrAKnitVaW/Y3s13FzaTQpvJMg7MxzW5E
	 yUFy1UxNz1FEKBwbOTHaIkWrYfGeSw4zF1x7xtvCTesp0wMheonTlvlZrZG40pj78eDWK
	 k3Jvsii1wF/3zvBVRvY55KreOgz4LNFae6qnUY+JnaTtCDCSn1FH+Bz88A1h+eIB1ej3c
	 iaqfLHZQjq0sAdU/+oaRWWJE1LumuA+uSQQ60z/YawVaddstAJMSIv4LypxbP7zo/Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X81AotAx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9965E606A31D;
	Sun, 13 Dec 2026 17:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X81AotAx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E72D41F01566;
	Sun, 13 Dec 2026 17:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182778;
	bh=NYy7niixjp/IBr+pLHPjBl/VXSyt/51Nx4yzhirLk1k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X81AotAx2o1MBGjbZ9ms2ASERNCsVV7FrChpjcVUzHCYB5UiLVzL5RSiNzPwK4O0K
	 y55MUiLDvZTOxJ064E5Kly0aodO0+N0kom+GoXRFnyoXWlHIJ71BT/7giig3mrr6q5
	 dCbYyCRPr3YrDuTsnCxdqd7rqMO9NpPJU+coCAHSYGBR0f5yjZK8o81zTIcjnKpQqr
	 1YHvR3dRn4xw9s2yMxthOG1NeDxnL5bBvQTz6wdpVfEyzDXK//mJ/FsbC7zNOmzEji
	 KpxH1oqDUVLB9D2vfHv0mCGrJY9visRA8bzIvz9Uxj0l4MmmhFeDBw+gu09DungXde
	 cTY717CbeHlbg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	dsahern@kernel.org,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	Damiano Melotti <melotti@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: Re: [PATCH 6.18.y] ipv6: fix potential UAF caused by ip6_forward_proxy_check()
Date: Sun, 13 Dec 2026 12:25:54 -0500
Message-ID: <2026-12-13-1-daily-reply-0012@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212181923.59445-1-ihopenre@gmail.com>
References: <20261212181923.59445-1-ihopenre@gmail.com>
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

> commit 7aaa8f5e45a92678256c1e17f1fa2c2f45c61dd1 upstream.

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
