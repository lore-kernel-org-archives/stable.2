Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292221;
	b=zeUdEYAzJquEbUyTHCHmMMs1pDrhs1xl31JbzRaHZwYPJ+gXVfNHeh5I3pLQFwwXaChU
	 +UVmzNcD/6MdGCMeVF3gfszvKVuMofHC+npd7a19bqJK4sRWk8qfu7n23Xi1tILPuaNZS
	 4vfPnz0Cb0dnO9IPC6WH5FlKcQp9EZg83qWt/UDig02n1jEBHovH4cU58pxRnxQuw8AEe
	 wmBDPu6adC5t9CT6RvUZlzcqs8A6hYM2AypB0TavN1EC8dSsRKdb6dCT39GqF0N6rxMZD
	 U/0Yb+pVoRgLtd7Pvhpel+midz2CPiWwdEBRtMFyIO+MTMFuzNhziEfI+Xku5OgZwHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292221;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=i2wSuEsDSS2m/olirwFAX8tVSa+ggzUn9tCWJVekf35EOOsAWId8xeCD5RL0xvdAvpX6
	 USOFFBf5vQna/TxgMKJKE3N2Tmknxxosfm7F3+wFwYWMWX/5OjxNzaINRS/JPmQkEQ5lP
	 s0aK1ksdsgaL6I/iV71sjFv+sAp7NnxBimWW164JiOr2dTSQf6VeWahsT13JMg6IMQbsv
	 XWdj8z/iaYc5/c8fe4f+vtA+44+jrzp2c53J3wJEEheTlj9Utp8ZOPbn1fjFmuqV8cQiK
	 VYTlKzeA7dt1drIaI6Z3zUHHsQzWPp6Il+HJlCjczFQtAgHbEbR5PFT+mXGipL+NNfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFToP3vR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28AAD606A32C;
	Thu,  3 Dec 2026 10:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFToP3vR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E4CF1F00893;
	Thu,  3 Dec 2026 10:03:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796292221;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CFToP3vRbTP4PowLESew6kIAoAg5Git+KJ5Ck512OqeTkVcOy6DbZi9lVgmAOfyVp
	 IhyFwXV/RXQm4706H+QwsjF6fxzGkS7EeKXmNzi7RepNjIaXpXtl4rSIwfvJYcC7PS
	 t4VZUdrp5nsv2qFHioBZnF8lKfwJEpOQIbiFPfYQcAhmZlYrxYGpicn1r4qXkyP47q
	 iGEWxClUSSNdhd3DZzKoEjdzy4SB0pSlygCzYrzFVMetZpAfHtcZxgkLnH9RlumaSc
	 1oAvRidXsODtTJQcrJBhKdUPaQ+lT2tufHuB3I4av/53BdSeDjIuz5lEWbX/hY049q
	 DNpATFan+tBHQ==
From: netdev-bot+sinfo@kernel.org
To: Xingyuan Mo <hdthky0@gmail.com>
Cc: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>,
 "open list:NETWORKING [GENERAL]" <netdev@vger.kernel.org>,
 stable@vger.kernel.org
Subject: 
 Re: [PATCH net] af_packet: avoid divide by zero in packet_pick_tx_queue()
Date: Thu, 03 Dec 2026 10:03:40 +0000
Message-ID: <179629222002.3305.11140875053597494351@kernel.org>
In-Reply-To: <20261203100227.2266138-1-hdthky0@gmail.com>
References: <20261203100227.2266138-1-hdthky0@gmail.com>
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
