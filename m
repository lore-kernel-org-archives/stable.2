Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086887;
	b=q3ZWr8Mj1JWUNf6knfCPS5al8VUK+47dXQH6c+2YdEdL9cq+jiPa9C+fM7QkomiDuCiZ
	 +/BUorafPulI+O61UCfRQvJtn7V5kPMpvEFY09/Htgh5EowWwt+SPdpKugtVBG2soYmo+
	 d0VEkLnizL46Wclf4EwcAGbYhe+brA7ZUF4wtZPx2pdEmiTsj2Ff/lcMRoPnG8Vzx7n4X
	 J4CVR/7w5PK4Zs6fXEe3yuYcZk4sfCtl7ftPhlpoOTIlfiN20N8CrG0dYoOtHC0M29OAD
	 aSW+TISH/5/d0KERszDCW7eZrsr11amHJZNGOZ87SLZGz7dXMN8FxmqhpIk8Bm9M0bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086887;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=Q2XXSfUMPknrpR6lJ2BJjNaZt/uoREB5GLNqhyI4wgiSimqLuHVq7+pbcOM7Xx2BL38I
	 rwKq651Ao7a/jfUu5SphxRysDWLm7uZ3c4Q/uCbFLcGjK52gScsWk0DZ8dA3b7G+oAopM
	 UN9x6g5RN0xhziCo9iEl/ieYZj/+hQT65Hh3bzd5gyNVGG/L6xvluOZOZjybOOOP1rTG6
	 XQl6sTc/wYtS9vzGsFDAGWFQRgqpMlIo/lAWmYdPYTWMTR4k4+l2ciXg/mfI4sm/APKa/
	 c/4h1jPTCgVJDg84NcipFopyZ67VnfsMlxWP6ZQbD5aSgP2kyuQky5aVSSRC/Uq4xsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAHfBYxL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD60606A31A;
	Sat, 12 Dec 2026 14:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAHfBYxL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE1161F00936;
	Sat, 12 Dec 2026 14:48:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797086887;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TAHfBYxL7izlA+Od/iA82uLin/J4J4xP3dkN48nmXke7b1QVj2RLoLo6CyskDqOhF
	 ViUtLDweNyLsN6kebmrXTOsA0GVZNKb0TG2dtnKbzInYpN8pcX34V9PtTnuzscIw2H
	 GNFj5Tgo5cr2TkfjnwbUBAOybS5oRdUXDSNIyHC8TO6r2QRz36SUP7EvyxC2UHFCoV
	 83jmNynqmYqWk0Fpyj8v8PMQ5f5bPgCwRxrWltaS6rALapV6CCNTzUi8d8FhAItaLf
	 eK7yjMe1Y1HQ/rr7MGnK0y13j/+7l52EThDb0wSBI856ZhUVASVtj6KI5F2/Vh+dZf
	 WEp3HyQ0ducDw==
From: netdev-bot+sinfo@kernel.org
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Vladimir Zapolskiy <vz@mleia.com>,
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH net] lpc_eth: initialize NAPI before requesting the IRQ
Date: Sat, 12 Dec 2026 14:48:06 +0000
Message-ID: <179708688623.3307.16798889952425145601@kernel.org>
In-Reply-To: <20261212144537.3792475-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212144537.3792475-1-yuanfuxie@stu.pku.edu.cn>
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
