Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014337;
	b=dGewEqol1r/WEl9ae0ZVjjR4zgM3rnHlIvrYndRdejkOkFTJ0EMuzIgAixacT9BwMeo1
	 cIgvKdC2zVpdu5aFjt0GTqumm8WIr00Z2omuygfgsmjjii3TRqSrIFSPwM2iDHv3i7nMq
	 P4wafcYZJJFMf5NFgjS7q/OESumBU0GLiZQVYMXHB/lVLO31MQRoj818HGN+uEovcz8q7
	 rHHLk/MQCH6auJXK+TvU5ET4E2Ub1M5kS6Y62VbCoG3xuPi1YAtkfsUEmDbZh4bEzr54X
	 5ilPFP3ZXtfSzH9u43Djl00CxKWlByoO3O6dKhFW/pXqWIrQJRO22mab3jPkE9kzvzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014337;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=TEaLakuhhC3fjHS/24Txi7S6sMZc/cZC90vsXEAtgzLbgYSXna9SBnRrP9qEd8ATPBbV
	 GmgVu0EmMCENcDNb/tqj2YEUSDLov4WHGD3f6HuTXMvYh0Dd0vXQwwGTsnzz5W06t5ZrY
	 su0IWm4tq7knYB47cliU1TwW5wv+UZDeNWukOX+Z5dOnOhN/z66q82C0hIE+Yx+rzXAYo
	 Elm8wzuXfCucDL3jr/AjPiWdbPqEdA1PPDyfodO2BKjQKCF8oSt6n0qMO2bJcbPBlq4Kr
	 rgwwl3DoFJ1C+N4NTASHczysr2TDkPIJOy7zQhMxIbg6Mz9ORHdjBuXrUPSKULRlYFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMDdEDhw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8F9606A31A;
	Fri, 11 Dec 2026 18:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMDdEDhw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53CBA1F01562;
	Fri, 11 Dec 2026 18:38:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014336;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EMDdEDhwn9BSULpbHgMgwjbfy6XUDS3VBsGw2GgkEa8ig5wBwCY7ORrWI3t9d8yJ4
	 h0Q8bY1zCmwOjT3LBExJnB9ZxEza9ltoKrFpWKxAVwyS2fYzpzsOBvA99DdRKJXyBG
	 o3AxKW+B7utRI5W1Y93GwY6YM6H7QQxmo05IZISaCQlHuvJWbVJYiyWlTIMtfd6TFd
	 wBktV6/9NOiuF0L/Ug5beKSwAhSTRYFQmLziGhAv39nQgNgtq6Q/sI4/VZa1pJScDG
	 FFwyzhlSHszhRKo7Fwm0udf/eyAlabv22efdrknoVWbPgtu5b/7u2DUI9fskt2DSZc
	 V+yIDvDUHTJLw==
From: netdev-bot+sinfo@kernel.org
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de, Hungyu Lin <dennylin0707@gmail.com>,
 stable@vger.kernel.org
Subject: 
 Re: [PATCH net 1/2] can: gw: reject frame format changes in UID updates
Date: Fri, 11 Dec 2026 18:38:55 +0000
Message-ID: <179701433584.3307.14218302409608327298@kernel.org>
In-Reply-To: <20261211183209.55813-2-mkl@pengutronix.de>
References: <20261211183209.55813-1-mkl@pengutronix.de>
 <20261211183209.55813-2-mkl@pengutronix.de>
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
