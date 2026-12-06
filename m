Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796526517;
	b=HwmGsmiDmK8QYZ4XZdlo5L43RivyNvKLnt2H+X4vMtjnwvjQHTS+i0WMPwNwmVFEKszv
	 yG/4VM81dZQUxwl8qEa/WJs25E49+3Cufbd9J4F+Lv689d1ufFPyv9ucBAFZoGtwL5qAF
	 hjvVwH/jT7rPu/lAgdta+Yf6RTfeCzxxlePjA5R/IjGrLPF6zHAtXcitPh+LIfDuYEabu
	 QvvxWj2rHCO8c2uvjtD38LAvsQrm/wXijpWe/ePWlY4mgNN6TYqbuqDLCNAdJZsOK/iWf
	 tUoaikpU2aGEyJ9zOTTvswUyeHKlmBn3jGIJCZ7LUWE9H9KnRSthyAR/y9PArDRO41g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526517;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=ntenilP23OLozewZZWuXPaVwGEHOMLmb8J/8d/FYTtoew+p5l1p0IbgyCFdRVIcleK04
	 9UIDuXoKLpDijn0yK2I4TShiMmLlivijGjEwtegRBbbfZYqa3KvreGTzTEiJ2bup2NLiT
	 GXkyaHGC5dBd+Lr3VrOFRS2kRoUFS710BvaB0HxO/MPzJbudxVrpD/uyex4qax6olWNrn
	 LDnullTyscczO69OdvJqyF/pz684pfRoIaf+LVBI90t4cs+BoXO4V/X3iLpo2hIKFnJrP
	 YLBuMP7QRYcEOMNY8ow282KFc0HCTJWlcoGFBTX8kl05s2EnC8LFdElfeCUrxFzdz7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJooiUSl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64404606A68A;
	Sun,  6 Dec 2026 03:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJooiUSl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE2DF1F0092B;
	Sun,  6 Dec 2026 03:08:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796526517;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LJooiUSlH4dzbCfGdfwRQ5YBa+FxOAnvj8CpYnwX1MTQzKpK2h25XCWO/+Q6l45mu
	 yRxsWkUHSG4zunSwFxHYiu2D4rx7ltVTMlk3kY0gi5yIJKcD8O5VVooj+wTMb99Uj/
	 oUFW1CbPMYeefCo4PW9wygUWVq/c84NByABdJ39G2fQSCHtj19dO9LRyugy5ml+KKN
	 SKbVHP7Ix0aRjDOhSmeWrIi0Pz1Ea6SZ2DQJURgF0MKTXMlhn4cDM2UOWTZQ8yBE4s
	 BRB4dzcE9PysyPW4ldXb0XOSFIk5m/yGM67sATqtpPP4DLSwmlDq3W1UfuWMG/DHJG
	 jOGMsKy15YD2A==
From: netdev-bot+sinfo@kernel.org
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Marcin Wojtas <marcin.s.wojtas@gmail.com>,
 Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net: mvpp2: clear rxq->descs after
 dma_free_coherent() on init failure
Date: Sun, 06 Dec 2026 03:08:36 +0000
Message-ID: <179652651620.3307.1355683994831636144@kernel.org>
In-Reply-To: <20261206030518.2273300-1-0xbeac@gmail.com>
References: <20261206030518.2273300-1-0xbeac@gmail.com>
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
