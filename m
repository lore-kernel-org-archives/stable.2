Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136794;
	b=R5L/JjlVd2B4uZNX18ALPG57AxdQmIqof+5XuV5pNZJmBGz69bOkled0o9KC2y8aTH7W
	 Rs1/tNBzu0qGmyZCNfgtkWVcvB6hZDz4BgEOozQ48t3rjvi4LR4dkWciMLSqySH7/fn1s
	 naUrH9jeTPELoreYOh+ozIvddfGs/aJMIebUIuTod7B/iOOkRpVF4FIqYAzRZt3lb1ELJ
	 sEbItWKOMttSXla46dIcZ2eUaIT3XDFFB4WWOa4LEqyQhzxsxKvi27iKglMucx61FmwpZ
	 lelPmRBToAPDwmaljoUTEzliCCsyiBLAQG0JGTEwqHdPq2IIA2u41rNkcy2jWBgzwgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136794;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=1wr9A0jw8pGwhyBEt5KPQJW97ajxZcaNBAXEs1kat7X/DXn4mGFgbjxh+3JqW6fQDmR+
	 PFq6bOmOb0qv0LZG3YzmbbbFE1QyGoRRKSg14e/nhkRsZR0X9Wgxu3R2x2oxYeWynx9H3
	 z+kysWHaq50uGGY/rUBpOdzFoWb0O/fAKxNrh0SJoRzYj4nxDAJLHsmos9Cg7K/XnnJFB
	 fJ2PhM+NIuHb2jMRE+jS3SWJvuuyI9YPUglxWmKpcvsMIDoLCu8VedbdvoyJLq2ZTGAZg
	 AliFDOxjI3YbaOExMUWaqawRnQEMQgg5udOy3imekkdIqXRM1YV1QS1grTBBylkfLMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsPNNYrC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFA0606A327;
	Tue,  1 Dec 2026 14:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsPNNYrC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B5F11F00893;
	Tue,  1 Dec 2026 14:53:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796136794;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EsPNNYrC1i1baRyUYd9DECQ6bTSIm4oCth3scydSk3fS2tUn2l/xdZ/A+2tL7Yfh6
	 ntIE2y19p+qq58E5iXjKx1O4bU+1ohFgwAdPhSQlgXCPtlJ5NurJ9IIe734N5zIEro
	 QAweYIFmLTg7k13Pm86z158hhIag5iy+EBIZSQJu3ZK0QDcTrERspnBPMYAXmlLgxH
	 M0AC3zU8N/CEifEOoXrHHaKU+RpeyLkTdnnu+L+LnJjl9DKaZbDbtD2AFqgPq00N2F
	 BvI/3g5L5yoXDkf59o9hgDnESOE6ISKWbokWkZ48kJoKjMkRso7TImhs85avkbD5p9
	 RlJicIy5Ch1Hw==
From: netdev-bot+sinfo@kernel.org
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, kernel@pengutronix.de,
 Felix Hoffmann <f3lix.dev@gmx.de>, stable@vger.kernel.org,
 Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH net 1/3] can: j1939: avoid address-claim timer deadlock
Date: Tue, 01 Dec 2026 14:53:13 +0000
Message-ID: <179613679373.3305.11716857015549220258@kernel.org>
In-Reply-To: <20261201145025.2264811-2-mkl@pengutronix.de>
References: <20261201145025.2264811-1-mkl@pengutronix.de>
 <20261201145025.2264811-2-mkl@pengutronix.de>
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
