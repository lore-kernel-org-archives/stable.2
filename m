Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890713;
	b=ww/Ihta9C6ITy8ddT9Cp3mlYsdmcLLho4rpkyn/G5nS2dP9evPfy9qlJ0ossynwJeCwT
	 OUSoZ19AqXGgN2F9VBbLgU6HJgg7Vb7yLS9WhMiIFKWH35q6VIZ+IbzrzJlAtGbkHvobo
	 fAQWuPKrTkP0MP6yWX5fCw0jSmtpje1KfA4hUTzgrMbMqhpAUnGGIRBKvxx0UEhL03/PW
	 YjPuK2DHg258Lg4rjV/vfdU/QajA/HYYLRkm6UonkurG/uS7MIaIM52GWBzSqVfcra6ZB
	 hndzunR+89Xz427ZRlL9HhAGZ5dxf4WNGIG9XIMWRGPtdw4Lr7L+5CZl3aHwVp8OfmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890713;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=t3cgYHEnQQ7yM01AkPlkW/F6iPES4q7EZdPaQZqohD3stb7G0x80aTBKAlC1VU4tXpmJ
	 4kMV8/9KEOzY3/axgITrF9mm2fYaOypABxzlqrC9tB+muk0tGGz+yzBwJ6WkbF9GhUsc/
	 gvDm8eyjpG0FnndukfxnuRy5K/aW8O04I6MKSGZ/sTYCuYGsV8CKG/VsLslcPKz3L9RMj
	 95V9mCEtC6EaajZpKy8PrytfOI3M5aIFCwl9LAF+T0dPipjs+x36kU+DFAJ/n90BzEl67
	 AFCBbJpDPhmKn+TcwVmaf+PcKlpVjqB3c4LsPPfmDA1ez6D4jmNYmHo8iT0xUyPA5Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2OyzIeF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F41E606A31A;
	Thu, 10 Dec 2026 08:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2OyzIeF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FEB51F0092B;
	Thu, 10 Dec 2026 08:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890713;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P2OyzIeF68bm2A0cbUOssMO5duS+CW6XE3Tt3rO1572Gym9Xd3Aux/VpvjTXWbF7s
	 rjz9/hXIUGw7NqRoaqpJvFIbbeq/KwKr9WWcGh6X078uMXBAaGDg0XaY1L01Ynu2il
	 pEqEAD5ZiJ9q0eliM5L8wwf5NIF3jdheoE2VNQE6iq2yz2jJDt4P1axeNrLccY920p
	 xlX0aM25ddndrJCpM8uA5ZuZ+S+Ly/KXPo+ECfZds8HquP+RfV2u08M4aqUyUoB9wc
	 X4Cwy1X/Rw+SMR5uIy04FBaHYEYqCkDr7aSHtPAHDabaqYVhA6k8r6SX1CofmJNYOG
	 nCFlWGk0Kau6w==
From: netdev-bot+sinfo@kernel.org
To: Atharva Vartak <atharva.a.vartak@gmail.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "David S . Miller" <davem@davemloft.net>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, ipsec@lists.linux.dev, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: 
 Re: [PATCH net] xfrm: fix UAF in xfrm_dev_resume() during async ESP crypto
Date: Thu, 10 Dec 2026 08:18:32 +0000
Message-ID: <179689071215.3307.1415761816453795130@kernel.org>
In-Reply-To: <20261210081220.971668-1-atharva.a.vartak@gmail.com>
References: <20261210081220.971668-1-atharva.a.vartak@gmail.com>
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
