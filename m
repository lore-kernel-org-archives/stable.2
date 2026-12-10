Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912003;
	b=hFXMcNwP/3mqAVHaGD3ealRFjhH0fYFnuXKJTxizZqMo3CUHuWSxW/aCOc2kKctdW4Dm
	 4HRlNYvCT1lofmw9QV9k1kSVQJK+WG7lmHk1YDqfhWgbncyJeQXzKsVYPxzWQk98oNI/9
	 +higOuseEbYV7sLzsnSBifM5GfKCZjgwtZetnocKNzG/a1qbno8V/LqflOpRIVBZiDamX
	 lVwSNFt6JoAR8C+k3EPd/X/cLb3kIt4wxrzW9G7tygFzRmSVyg3ubgbICRl4ZssSbhdS/
	 vGU5Vv1KUuXeVxVa3Vw+uo79y9eQL3fMHT+7A4a1Eipb76RUU8wYGjKjImbG1Tc96gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912003;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=a9wwDQ8PQvNU+VWIW/j6Yrc4WxAElX6mLbWVs16mr58lyyo9BxjyIdE17BlU3GMdB8P/
	 u7Pi+LqU6rRyAvLm4yuxqT0PP8yx3WgW392DU8y+hvTlNZ82k+wBHYOxz9Ups7JLEye2w
	 u8mqENTkshkyWPnZR691XW2jgYjHBLlFsI9ISocwwwFJbkZKulF+lMcPJDRm/HzOWFyVx
	 5jMlg2oZ62FB1Dk2Xuv+VgVc5xRWGCJRt7RzuQKsR4GfBhI9C1yZcSHXevJmXanq0Bjms
	 HCFh8oQDGqNil1dr6w8TX+3aC3Fts/XFTFNgvntOBE0N1Z7McgZmS3ldBPq61AtnjhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7wH9vVY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A73B0606A31A;
	Thu, 10 Dec 2026 14:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7wH9vVY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D343D1F00936;
	Thu, 10 Dec 2026 14:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912003;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S7wH9vVYr20WCJMQPc/v9e3Uf/3V86duvYP5Sie5HFiSU8iBwT5kHribjSE41AMuR
	 PJcB4Bu8xv92yrTSmHf7AbbDg159N+krPiW+A6cO1kY11oqq7uDoidoo/ShU71ZQv1
	 3JMNU8gfifGAZuspp32qf012IAwtSbXPu75GjhgdPfEs+s7vaRodqvT7tN2WZLACmt
	 5LTaF0XcIOe+BFhcV7smiwW7kwYG8bR4+0bqjbamOhE8BRbc48hYR1MECZtn18OF4/
	 A+kcEaV/sPbkUS/S5oArlPKXn1AjYiN5lLRl6vuzhwdNh7Us3OMONZZBquYyT63PiL
	 UYbcYiD1RqfaA==
From: netdev-bot+sinfo@kernel.org
To: Antonio Quartulli <antonio@mandelbit.com>
Cc: netdev@vger.kernel.org, Sabrina Dubroca <sd@queasysnail.net>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Ralf Lici <ralf@mandelbit.com>,
 Antonio Quartulli <antonio@openvpn.net>, stable@vger.kernel.org,
 Ji WANG <jiwangcdi@gmail.com>, Bernhard Schmidt <berni@birkenwald.de>
Subject: Re: [PATCH net 1/4] ovpn: drop TCP packets instead of deadlocking on
 nested socket locks
Date: Thu, 10 Dec 2026 14:13:22 +0000
Message-ID: <179691200240.3307.8245565208770522551@kernel.org>
In-Reply-To: <20261210141027.1691668-2-antonio@mandelbit.com>
References: <20261210141027.1691668-1-antonio@mandelbit.com>
 <20261210141027.1691668-2-antonio@mandelbit.com>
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
