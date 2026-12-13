Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196386;
	b=ll0jT9tfzBOvRix91UD8QrR8R124pbjEptNQkgeItxcb6sPvU88unrB8KqiJagEn0tR4
	 3kKsyTbfdPG/Fe0k1LXnEUIbY7gkHmjJiasVdNEsWZWSxpLOuOXY5PKz8249JOU1fmT87
	 O55I5WFRkt8j8z1QxNX6VVZrsdRHqjmHBY8Bsk+o7Ko7sVb8zorCSlS4NaxKDh2CBx+bF
	 F3ZbYn3oVLa9OnF4qLct2zsks+t+YabC/SxDJOAbLEVvC13G9QrdZbGGKIg2BY3SD3N0G
	 0DZahsrxZVMBAFYC7Zu/R1RoPgZ3OaGMXZD1MdxCpBdOdpj6XKVvv6YH9vRaWS0hO6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196386;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=1UdgR9cuID2DKXSczSb/bbR9UmFW6V/j+bEJ5RJSRwx5jwcMwMpG5t0MLx6MtLcH/Xs6
	 C1gxVToMhJhNWg15c2bkWdkaTO0oyVwFvkGA1SIcZ+0MAqb0EssTFZFzVv5zpkXWukUmG
	 UVGKJ6UJW2VlayHCyY2408r5V7D4ZqP7E/BaosjU4IvXtpMptDYzIEdR9GpMmB3wxUSzl
	 2wildkoh0swAOXpUfX6mYgSOGy5ObUDC6JIg4c9CZESeppy/upzznGcAdTBRpm/Od7zWw
	 v6hQDIN/GdwG9WPV0b4oG7XpNOj4fpKzOQiTqNgTyPJqMLZO3PwJuIb+tFLTOgzfXFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTioFNLi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA66606A31D;
	Sun, 13 Dec 2026 21:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTioFNLi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D08A41F01562;
	Sun, 13 Dec 2026 21:13:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797196386;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gTioFNLiPWjXKPIKVOIyl0EmGXikF8q/fteUiif1ooyT8YVpqq1iFXWnZaB11JbGb
	 Codls3jgFJQpruVPgz3IQN0CTmh0f4NORC9bFzhuVetE0Bu/B5r+1GeiJbEQL0j7a/
	 RFy5z/bcLPDAH4g5SU+ZKif01uRT+w56A8TLcxSEc+W+UgFO0Um7/7UTrKxN73Bx3n
	 wafkju4nV9hD5k1eO1C5M4H307wzcFkWSWX2TCb3MTjSdrG22dI6TgJA1SQRo1U6Aa
	 sX3kjgpsihWWA5vAFwJ3wmpMoq/EKe0swoatr6vu1telHEJpSP/4DgNZ3SpS3+zmTa
	 7uDUrac7Bkgzw==
From: netdev-bot+sinfo@kernel.org
To: =?utf-8?q?J=C3=A9r=C3=A9my?= Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 Kuniyuki Iwashima <kuniyu@google.com>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 stable@vger.kernel.org
Subject: 
 Re: [PATCH net] tcp: fix MD5 and AO payload hashing for frag_list skbs
Date: Sun, 13 Dec 2026 21:13:05 +0000
Message-ID: <179719638539.3294.5093089961492039034@kernel.org>
In-Reply-To: <20261213210632.140056-2-Jeremy.Jean@oss.cyber.gouv.fr>
References: <20261213210632.140056-2-Jeremy.Jean@oss.cyber.gouv.fr>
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
