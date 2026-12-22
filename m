Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929031;
	b=Q3Vv0Z/Nxc/zC64UpUbr69UddE664n/VQbKJBoA5gf22yxYLbXgw1P5B8LHbPdo++3ie
	 TKzjHj2H4PLLGScJaMeCn08bkwliQQ0/j/m6pgbUKlSeff2EODJaPD6VfFWUWNlh6WkCD
	 92OWFWCx9iqzh7KOI8xk+5WC1aXE9ZHDcv9PrkovCYX297v34LP3iQ18ieDpvlqGYrwX4
	 NX+/fFcsgZ1qCYfabM+G9hwx8EB4pnkvI/Gqo4tjOUyQzvGEEmk5QOLPxfZheBDc0NfLF
	 dsamPPQX5qAQFPEgSvMsTZ4UtTcW+8UL9mRu8CIaGsSuynyGD9dGIUxJf3nk2IHmCmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929031;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=bppgy6pwQw/cc6XWeVuvZtdx9Q9E0lfo83uVbbRj1KnHnCYmKNg/Ip+TNTzZBfVKZuNB
	 DzzJINBNT6+EbPmhgD0uyLZf5TxvDmBhOGLC35EHvzm+7dxj0qXUw5R0p1R6bRQzQCYp4
	 1YpbByPKYaUKdyFX7sO+ySIx99+JZj0X0QbB5UZyuUo4bP1F0ABwU9hexTr9hbiazjtrI
	 7C6qvaeBe59dC1cxFmW2SuqBlgEf2WzNP4D/quWiR/oMqKuU4eyZxybmpCOoBv9SoDehq
	 BcLPqCVS4mpRMEEzO5MDqysAUDel4cK7asx/rR938Y3p8cp+ghU86VZeLuiNrLLGO/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=con15Tsw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68AE606A31A;
	Tue, 22 Dec 2026 08:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=con15Tsw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D926C1F000D9;
	Tue, 22 Dec 2026 08:43:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929031;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=con15TswPH5yjIZlmONmLmcvanwU5cyYHPisKQNnYlER1yRTW6toFapLGig4EN5r2
	 0SU2XeT5X4E5DzAeYVC087kIs5ilEryp8vhlhRtHreWmrCAR92kCx1PRogznbn/JBC
	 B2G3XE5AZ/8E09ePW+7xOZVtOebV5mLflF4hHGb6JEM7gOMhdokGiabkYDnkZgyyY8
	 6jV5r1kL9Ttc7XwRnTKCPJRDvFirkxxVGagsgdoKew2GOTl6oFUd3GLVo9yA05W2pb
	 XtA8WZYy+djeHWXut3EC5Tc0uS2EZJazez6WYzqmDrnMtSV5/U7yfNE36HG9RdZ83U
	 agI/jp4GJUG3A==
From: netdev-bot+sinfo@kernel.org
To: Liu Weibin <liuwb@xiaopeng.com>
Cc: Michael Chan <michael.chan@broadcom.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH] net: b44: validate the RX frame length before using it
Date: Tue, 22 Dec 2026 08:43:50 +0000
Message-ID: <179792903039.3287.18216470167584096479@kernel.org>
In-Reply-To: <20261222084015.895975-1-liuwb@xiaopeng.com>
References: <20261222084015.895975-1-liuwb@xiaopeng.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
