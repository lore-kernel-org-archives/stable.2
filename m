Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827404;
	b=h2LhPc0XiIuKNRyA/jBWy9diXDwac6aDL6Y9bVoUEIifK/5+KtX2qVgNiuRwzv9MCitY
	 lhArqPDk6G1XggBSwM79XHZPx46pLu/1xA23IcdKBaHAIJhZGenTAA9Gxk3F+/JuoNkal
	 X4F6pXhcz5oiAf3GQEM2oA2N3PVfTtsL6FsXvwgP0cIvVEhqYurmFvh52IclyCG6cm8VW
	 XenE64aWIrQHWAuOn3ZvdU67UKkg1vxGGw8pj1zANyUOojJDIU27hP1adRm32O625q+ST
	 fnwgTDN4e5Hf5Maj0m1Tq7iwvbLL/MVBWFxoTXujsX6Z85gpl6v7LtN2aMrk+L8jVUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827404;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=NzCpcPmhgMd51nwaOGc20LrjvwYxb8hI98z5K8+oUJebKcI/hcjqpZB7ZxQIWubekcGk
	 3jDCRKCFBs1Jh1nmgEtstJUVnPXHG0meVfynfX0MSj6ZpelujPQm4ktPi5/Ze19JFxsAm
	 2eEAsqAyBELw/WRNyeJMjPm7RLiqOnkyK8KLbcXyT4nRNKYfmG2xPOvx9kP1sm2tlgC2r
	 hnBTfWrCZzdM8f8LL582pt8tosfNzso2/7hTGrAVENK5Le5l+Lx71GAAvC/l+p3kI9q4n
	 gr/hkr64LlxmaYL1jBvEmnGyKPe8m9oqtG6b+uctWs+msmjiaEpaacmYOVqIo0paPAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LOfMUQu/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BCA606A31D;
	Wed,  9 Dec 2026 14:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOfMUQu/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85F491F00936;
	Wed,  9 Dec 2026 14:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827404;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LOfMUQu/L9tT5v5iz7DnXbD53+RyDWrJ2h007wjWfKMHzGaz06tTpxGoMP/kVXE2Y
	 S5GsdDVEMBm7kDIMSSXFyjUFbZxuqM+SPSRbKfqxINzBFfJbuu2nd37yVe0Jc02CAG
	 bdenIGv6AG0w3pH5Dr29wO5qsWmrNuJEajzyCg3ISJf2PqlecgJzemMw5csVjEdCNL
	 9ca2mmS8wWvMLcfekkpQRZUAJWKxb55zCdrU2kHIBi/UcvewotniE/kjas0s1MlOsy
	 ndq5CxNxXurHLvMIrwgQVEoo1rRzKwRBc1Z1A7G22YMZMbH+Da9tfsV4XNeHFZ03wM
	 lPZ7bweS/QV9Q==
From: netdev-bot+sinfo@kernel.org
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Wei Fang <wei.fang@nxp.com>, Clark Wang <xiaoning.wang@nxp.com>,
 Richard Cochran <richardcochran@gmail.com>, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Frank Li <Frank.Li@nxp.com>,
 LnxRevLi@nxp.com, imx@lists.linux.dev, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: 
 Re: [PATCH net] ptp: netc: Clear TMR_OFF when reinitializing the timer
Date: Wed, 09 Dec 2026 14:43:23 +0000
Message-ID: <179682740300.3307.3066903831816940270@kernel.org>
In-Reply-To: <20261209143615.312548-1-stefan.ghetu@nxp.com>
References: <20261209143615.312548-1-stefan.ghetu@nxp.com>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
