Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747309;
	b=LJje4CPuDeTGru1KiyfYF04sh3aCclPfjru1v7eTTvIlLUQQXIR0ZziQCuAqCWVyJ2Hx
	 2l+FKn0zVHqYUsaFRvnW0cfPDPGDNVCKzBfOMULor1/xNRW58IRhVYaaU81AlQGuPC/Sc
	 pnMkEA1nUAzT2XTr4SLRqy8PNMD8FYvkq7SpewKShiNN/BRimQDLWVIgVQjA9ioIakS9u
	 0mJa5s9DIq4KV5Ds1GN+uR55vLPQdDzFRG3CqErvz8ZYbMsX1ARS3FDmdQ7i+hmsYKhQR
	 g+Kqez0Jlg5jgGS/T3nFRoil43Og87YdDIUKiV9oDOKqyWp/08A9a8p0LGubX8YI9lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747309;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=clGw9O+0m7y9bx7kMJCEdizguXjHlexhplRcTJY/2M5bSv8ah2olR/KqrSvIx3HHKzJP
	 +w3XSOMmd8FOdoCJrXlwOSzFq5TAUE8TKkDA0sqE6Gqb1jGY7FAY1QhQJwwOmYIjmsZ7W
	 tQvn2kLowfT5rWE+pm5ZrdLeSiuVzPIMnToCMoIKd3fWsDD9tR3FUGRjY2djr3LcfxV/x
	 uHzbwohFBAGy5rgCQDCzBRp5mc5nd+cnox07v6XLHA8LpQPA6n26lZ9sSwOwUJuxl0wh+
	 F9tyALkaBb3UEFaj83zMiZ6svSbJ+0f5d8pPGCX+gehsEpEzQjf5W2ze/uvo51hJIWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEkyDcUD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61EB2606A31A;
	Sun, 20 Dec 2026 06:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEkyDcUD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EED8B1F000D9;
	Sun, 20 Dec 2026 06:15:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797747308;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NEkyDcUDnDFvhSlOBDmde92KTl3x8o/HtbA/mNk7EpCwfAEPZXaCm/tlJFEs2o6wN
	 90PhhPJuaEFae6eTfOsAbE/cC2mwSOs/I09unzUpuFpFAW2glWgwUHeiq8GwVX3aS0
	 56uZx+UEGzFludOpLPQYqzKie76pnbGhxXqz9Pk4gboIcww2/MQXtjqn3uQXuexD6v
	 AWYNNtnWqBpxw+BtnefZf8YbBK8HRw2o9FnhOo+WoNx4xdE2b2rRnDYKB+4RmaMa0z
	 zsncvhjhbcm+Ew42QDn10MaIuz4GfMCgxBSb53QuhHU17Tbx2t6TTGZ6ihfM/2quri
	 eznZSqrLgvxNw==
From: netdev-bot+sinfo@kernel.org
To: Liu Chao <liuc63@xiaopeng.com>
Cc: Ion Badulescu <ionut@badula.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Lin Qiaojie <linqj@xiaopeng.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net: starfire: reject receive descriptors with an out
 of range entry
Date: Sun, 20 Dec 2026 06:15:07 +0000
Message-ID: <179774730750.382735.5046909835589685879@kernel.org>
In-Reply-To: <20261220060917.1694293-1-liuc63@xiaopeng.com>
References: <20261220060917.1694293-1-liuc63@xiaopeng.com>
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
