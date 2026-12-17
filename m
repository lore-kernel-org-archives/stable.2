Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521403;
	b=nqDOMGqerGLeK+tzYmiOzxetg+6r3xYtwhNeySfK6/zLn8Zo3pPjOPXAH/dGViNrQZuf
	 pWaTLtJGgo49Uoq23GkvnpEsD1E0EyXv9JBWzNajQdlh+a+ViVzNrUkXG7bEeOWf9B5m1
	 STBUmGJSNEjUDMUqjwOxUtaHU8uiELSUOua332BFJGXXXwGyi7I4UIAtp2/AVyt6T/i7W
	 xFCoxkTL3c0oXW1vzWzj7gdKmImeHqVQ4C+WgsEojgER2Gz76MtLsput7GMeN9K5Ax6G1
	 kFJc50wbW16v1niopVs+e1R0tma3IJXQuVmBV1awiU7GHLs8Lw2J4OCHk1mG2G8Imdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521403;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=n1azvUC3oH0i2b8zOq1LauMXYVj1Dg1zyHYS6WPdDdJwgEWx+WKNR0tDVcAcxsvZ1/1F
	 /xcmrinrkuxm7FXc7Ppx9LH6aeRdmhgInDb0bdVfjcgmV9WtHi/q8YBxTvWUDpP40cl8v
	 QU2vGK+HDdoyXibJsF3251tcPW9laoOV7qjX49N6OUJjvL0D45zgYIwUwv3GKHSJukMEk
	 TDQGnOCaQ6vGBQE97x+nyuJR5u1cg9e3oVFiUl/zs/50/wRMXPrJ62SgrqexwmXAB8rCs
	 4/sl9kQ1LevukaszUOWqZ7NoicuvSa+hcU84l1IoQr40FMQqwJIOpv2npapguQGPvaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWVM753p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C03F606A33D;
	Thu, 17 Dec 2026 15:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWVM753p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67E6C1F000DC;
	Thu, 17 Dec 2026 15:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521403;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SWVM753pZkhyMYOcv16xbI4cxhD69eaKqzb0WDmF/zeJxp02IX0v6cH0rolefhVpi
	 u1yCKRBomUf1DXMh3jsorHDvBul+DWQK9jOFA2Grr6FT57dulMgFEMQZM5JybJw5Fy
	 Ucxgyti82jxSBvGMPsarhz7A2hehfvlztZWqbyf4IiDiKNyKb/QpBcxOfjJu5V2y7T
	 +XBq+OYu+eX1pwFaIzJu7pxGukazsq7F3n5NwBs5dKRC1WW2Bt6PKImUCYtI7EcCPv
	 JHlLRkpXyWoYp48x1r4+VLGIQaRjYvMHm9weL0OtTOKLMaSOIBzn09f51W7nTjOUMp
	 jZQo2hhFz8I6A==
From: netdev-bot+sinfo@kernel.org
To: Tristan Madani <tristmd@gmail.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 andrew+netdev@lunn.ch, maheshb@google.com, netdev@vger.kernel.org,
 stable@vger.kernel.org, Tristan Madani <tristan@talencesecurity.com>
Subject: Re: [PATCH] net: fix xmit recursion stack overflow on 32-bit
Date: Thu, 17 Dec 2026 15:30:01 +0000
Message-ID: <179752140186.3303.14598682405966081778@kernel.org>
In-Reply-To: <20261217152434.3619277-1-tristmd@gmail.com>
References: <20261217152434.3619277-1-tristmd@gmail.com>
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
