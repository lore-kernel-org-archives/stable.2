Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464344;
	b=p+IWzriqdmlCs11VlFzaDmVcws7OVQSYPrWnwu6107PWs1w/eyNXJN83pZumhTCcbQPR
	 WbEfFTq/2nTir/ObaN4iCQKpbcg7lmos9EI2hPR1jC2ku0BXWcXpUh2Too95MKd2XPv7G
	 jABMAs1233Nm3zEs4sp9Yyatb7nW12pJtBx7oxU4oNytyAoYi+2FHFfMqYPYrJ9/OrKZS
	 Infk45JjiXZL2cMflT/DSrHoikQpVQdkzmX+W6M3i8ATskDk1YzlSh0avZaTcPWdvq3iQ
	 ZSEngVKsiGObcvCU0nMkVtTysJnqO2+8p07vhPPjK0XY2W9Q5Ew6Jg09Qtdg5Qxpeig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464344;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=GibKL2rGVli/kahsKFx9ZtzIy96VJ1O2Hus8ilLl5uLqdyTtxZ5JaFc4TnWxMqZkrT9F
	 MhhqfdfyuVE7h/WbFkm6Zeystrb8LQSDhVutm6X1o3BqiPyWrHvro0QJWPpWr2+byS9l1
	 a5b/Lhy/i3i4JBQoaDnVPMMFwc5oQ2gLYOfICdqDIzhUT1/7zJRUBoRIHMCV9PKzLiKpx
	 juoO8uuW4aW69hslrXjAA/zq7BUAY0IdH/PEewHCwCbIDxCNqevlx2CG/eiPX2PmR9gFN
	 osWgFnADJ6Nr9s4Ms3hVRWO9j4SHyIwKtvW6Mp0L/wDGhLFAXWLuqfo7/a/apEObnBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kuJEDxL5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93400606A32F;
	Sat,  5 Dec 2026 09:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kuJEDxL5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D052E1F0092B;
	Sat,  5 Dec 2026 09:52:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796464344;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kuJEDxL5+gfVnX0VVN7wsuMCK8wc1sE8ppgf4JbKrBYnZodOaoHqQOBA22hYqwTBf
	 VzLuZvJj5Igzdn/8c2gugA3kXNv190/pI9uva+3i9uT7bxuE2WBffMxSVo2gQZDjHX
	 qI4FidyY1KI195PW+lZFTYpg47IR4yits013Q8LrewAa/pbeds9CZMYC55x2hjgT/q
	 0sQ1Ky5L/B72F2k9yx2GWvDsGN1o8yxl1z16G75b/tyXwtwovmd0DDmyBECRZO9zTd
	 nwzBe2kIPodaQXDati2GOAd1piFIInC+jhb3+kYnYAHHkMYYP5U767KiMyIIy7poEp
	 NFHeZJnPZ7dcQ==
From: netdev-bot+sinfo@kernel.org
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: Oliver Hartkopp <socketcan@hartkopp.net>,
 Marc Kleine-Budde <mkl@pengutronix.de>, linux-can@vger.kernel.org,
 netdev@vger.kernel.org, stable@vger.kernel.org
Subject: 
 Re: [PATCH can v3] can: gw: reject frame format changes in UID updates
Date: Sat, 05 Dec 2026 09:52:23 +0000
Message-ID: <179646434337.3305.9611863144669600574@kernel.org>
In-Reply-To: <20261205094741.38176-1-dennylin0707@gmail.com>
References: <20261205094741.38176-1-dennylin0707@gmail.com>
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
