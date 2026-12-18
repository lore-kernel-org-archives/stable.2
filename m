Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560928;
	b=JYowvrcufa5v5zrRT+OOARxSqLBuj/jw9uRL1encHJ5qVdfvWgbUTO8l4zbA9rF78DmA
	 9LHiXxvGoIbaWlXCbMrnA84ECrZ3NuS03+YxwfBFtNQqKa1wXN3iB4HXRdABs6oaeBeaP
	 HHv+Vvr0jYi2jfrlt73FGxgXkxjtcN/40/csAYpNyLlJ6VZerVw6T4XsJrZbmKwsxLv+D
	 +jowQ5VH3Q1uOhzkIcS+HCSTWDp3NBdcR6+iFoHtX4RtEnKX33bKflN5Veb56qbuSZ6mB
	 zs+RBK9AA0xxX/7f6ASxuEpjgVQpA5GKhk90UqG6FmbGGVUUq05Wdepqk6DTx18o4Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560928;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=wN3CA1I39UlcjzpZZlNBsGLlrGr3AXBRJhMQ5DXQVIVkA3et5reZmvodgvpEWaS7KrH2
	 1Vt1A0nPWcQ57/M6Gj4bqlX+yc2L2Ii3TzmrZvi4Vc5YTWNN92hcZGdpT7qSTD1IHWs06
	 vh14QHkHVE19AiPHbst5FXoEqT2Uon90UCDjTdyABcrEYblSR1Nl9G6fg9HpFuYqSZpGx
	 q/YUvFzvZQgDq3i1EQ2rS6V70rETBF3qa+NNizc14z290FRwGbMkKZVkLLPB6D1+bGuSO
	 Mm6KkiYBi/a60wjdcWFX6e4QhwWupqSCEYljuHOGckoQSaH5INV4PpwfQFBTCrDSQsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8UtnfZ6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B28A7606A31D;
	Fri, 18 Dec 2026 02:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8UtnfZ6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B23691F000DA;
	Fri, 18 Dec 2026 02:28:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797560928;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N8UtnfZ6DCJSt55Che3hZ6PZuqHJWDfo+8lmd04ADcxhTJDRisK0W42tdmzxS0hqe
	 W7Vwqv4tQNoNdSoXWJKZwwzKzd5NrAG3FHQhmgmnP2KJ30f1COXseLTIDIbyfwWcc0
	 atpOA0fzKa2QwFf9pYxa2BpPjx85DDfZW6IQDPvtRywdRbC4wp+vhNS9iJY2qeGT3K
	 FVPoYbQ6EdgQ4dremCuSqSz8P90Rigp+ir5RwAQwJD+Qtod+DVDFmfX/oCLLLRfSHI
	 laEi64+nKoIs99RaSvor0dpKochG8TWbgvd2oOT0yvEqdwKaYdRBQCE03uFdEI+kmb
	 DNzBRENx5+ExA==
From: netdev-bot+sinfo@kernel.org
To: Guo Zihao <guozh23@xiaopeng.com>
Cc: =?utf-8?q?=C5=81ukasz?= Stelmach <l.stelmach@samsung.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: 
 Re: [PATCH net] net: ax88796c: validate the packet length from the RX header
Date: Fri, 18 Dec 2026 02:28:47 +0000
Message-ID: <179756092727.3303.18121788340342476384@kernel.org>
In-Reply-To: <20261218022406.136649-1-guozh23@xiaopeng.com>
References: <20261218022406.136649-1-guozh23@xiaopeng.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
