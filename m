Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524954;
	b=IBrOabg3NtBn5DXovtUR6e9Tze6puARc5FPnSgRu1MEfQbUnaVAR0PBePavgy09sgAA9
	 No9i8C8euz4uO32t04gVW6WDIu3mhB1Ay1BYijsHWa4dve5vo2X33SjQIqeATINLROWEJ
	 tExaYQHZTq076XDnpmtwJK/2i7shdid62Ir+Ec+FBJa/7MnQsubfIi1gHfMmM4w8Ignhg
	 qBMbtF8H3VTWwkkMtSBM9+39lkokjqSdVewEd+cOl1s6rTRhW5iHkZ9GYeJIC42ZvHa6y
	 RDAIFVJSDRoN25qX6jmAAwkM9s9/yTBcM+uhsxKJPTvbSA+KY/gXFwg3kFyeYV2tcdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524954;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=bsPLeN4+mpDVO9dTRAohpTuxwuBCw6/p8v9tZTyccVigypre+NGcGF6iDiZTY4+265Yd
	 23vrtnN4eoTojkZewnT/fYBBX8JpRlK6Qi1Tlo+ObO24aXzUczjqvGfnsGVBGzdC5+8SI
	 St3uzQUUqXeNKtCZT2f2l3uvNz5iGF/w0ubIjjAt7WDYi1ypb5A8Jzhfsm3T5rpfyVNv7
	 MxL9PnICtJkh6cWoC+go+wnFLlCKByIBm93ESk8vb4BcIUWPOV0bIZsRMf+XrpMKzFTEw
	 bNHpn3jmD7gYpeUkLnnYPfBWFDlkU+A0+Lrs8OiYYXOA4BqdNWQYs0V9hXb0/p+rxfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oe3PRXnh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D9D606A31F;
	Sun,  6 Dec 2026 02:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oe3PRXnh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD3031F0093B;
	Sun,  6 Dec 2026 02:42:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796524954;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oe3PRXnhTMIesB7CFRbMmCb3nl3nI0k0IbiKip7Dw4V7Y02BiPOMQi7hn8VM7Bw4W
	 vniLKhPbjMGLfNIl3dsaCRfEWNGAtjCK/ezN0bYkQ/Ay3zSeAzFu+2BDhq9rgRysiy
	 AUX6opN5aN2xnpupinUOXgKLOchcrfdTsrZSwSYnsc2pnKLJOecaxak34BHAuKiqcm
	 snaY4dDHQAAlpPuKYOqlENWEGgELYHCBr+1gL0sdfTx98/0H9NuoaSRPxcvZKmCh3R
	 ErGuqfBJVPOwJnl4/F/HvWbENq2Kd5xaGZT7EFb8DcqkUq56fJ7yRKqn/6xC+YscUR
	 /CJsMyNWVifQw==
From: netdev-bot+sinfo@kernel.org
To: Andrii Tereshchenko <opensource@andrii.net>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, ipsec@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH ipsec] xfrm: don't encrypt two copies of an ESP packet
 under one sequence number
Date: Sun, 06 Dec 2026 02:42:33 +0000
Message-ID: <179652495341.3307.16170987533515062989@kernel.org>
In-Reply-To: <d55acc67-0062-44e8-98df-69592dbeeade@mid.andrii.net>
References: <d55acc67-0062-44e8-98df-69592dbeeade@mid.andrii.net>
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
