Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663521;
	b=pSL6d5yvW+R/U05ZgQlcnw2/xm09H7efJBkd081g9NIGRzuXpvFPw9QZM4MXt3okKf9c
	 vm/Y9Kx0//GL9oUNUN9UJxBLBr4uCzrkk3bdyrzEbaq+cUCR1jk+miFEefbP61Ia4V7nE
	 l51w0bnTiuCjzzukcxWzdAlxUtZ9CR4/01n5vfTRbThhvL8uYKMBgJPmNV65NuEIkkFk2
	 SIJcegqe281TjTjrK8Xp3Z4H+XfD2mqK7rc/k9iYAoixehwuvMCh8Yh7TixLRyiwXtpPo
	 MC3VZTnIxP+BAzz7L5nHdjaZKmddX7UnMBSzsjDyLn4N2Zd6Nks54FIYSg2YGAOxbRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663521;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=insV0UrDSqXY8Cebxtzu5pzHn4yS1VW4oyp+q1GES8Y=;
	b=IOZYXCaz2rtc74zVv1KQty8rH+Rgnnrn1MRD6PcsEJ5HUOxuQ8TwIVPQpcOcBKAxMQGS
	 m5ZrbompuE9l/muxZMJPjAGBtHA0mJg7J6oc7FQDsmMN9dvSQnPCrnIaQYNNR+ActrtSJ
	 9j1511MkB518AnbFVj5pTZlD++m1pYp0EEyM9ovRIcil8EIQtr0ogOtWw1Y1YZ/wxWCBZ
	 21A0iFVhEqIGeva25AQjmxRf+zIONTxRyyvuBe+YJA1zLvUjrhQPe8PnH6bs8ZTw/UVjK
	 ETE1d+2BKDKh/bS7K2WEStMTO+838X0sB9NaETvDzCojzWaMWQtgg+NyrnK4Z92/7dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m0w6MYt2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D699606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 20:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m0w6MYt2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DE4E1F000DB;
	Wed, 30 Dec 2026 20:45:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663521;
	bh=insV0UrDSqXY8Cebxtzu5pzHn4yS1VW4oyp+q1GES8Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m0w6MYt2nSYsUEagfGpSba5+SH+Vi7lvnkZpWC/IGmpZYWvSzFBCDIKnmysaoRO0i
	 HqycYYadHSYYujhk1BNgE6QU7kRa+N9RsXKHH1oUjlfAmWEnQ34SuaO9WWGcNZL1Ij
	 NGcaEnYx55GyXGTgNO+0ukoE5eFZgZGBVFOUCRCS7/lEcTJ6Qo1gjfwvem4Emc7s6U
	 Yr7bExE2+hkWZXxxkOHtYdwlj7Dkwk9/HgxyHBg6wZFq8K6nSXbn34VRDjV7QD/9ta
	 ttAcq4Y7OLFWWT41EaHkukkwyhBYaFY4uVTp2dpkUDQtMsjqW4guWtPJNQ7d5jgMqo
	 gLjronFzQ+52Q==
From: Sasha Levin <sashal@kernel.org>
To: Mark Bundschuh <mkbund@amazon.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Diego Oliva <diego@bynar.io>,
	David Howells <dhowells@redhat.com>,
	Paulo Alcantara <pc@manguebit.org>
Subject: Re: [PATCH 6.1.y] smb: client: reject short or out-of-range FIND response parameters
Date: Wed, 30 Dec 2026 15:44:48 -0500
Message-ID: <2026-12-30-1-daily-reply-0016@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228182440.325480-1-mkbund@amazon.com>
References: <20261228182440.325480-1-mkbund@amazon.com>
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

On Mon, Dec 28, 2026 at 06:24:47PM +0000, Mark Bundschuh wrote:
> [ Upstream commit 531aa4239b0d80d7146b102b98f7aa7da989ccdd ]

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
