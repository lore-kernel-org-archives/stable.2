Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733138;
	b=vVVvPEiYTi6tbFAEMEysNqTen2pD5n7w8499ql9C0W6zjp5GFt7Gb7Qj2wnLJ/IlTEKh
	 /rWn/NnC1/mLXOn85aHSQ29cMgfMnszueGqWBzIK0FOG20cHMYlXh5c6hf3vib08BqKjM
	 X/I4j0ovkeX3giM0JVOM2HUg/A0ChtixP3DMnU3l8Y0BjI55TE+TlOAITRNYu9KtKfkYE
	 xxbecgMFUtb46GfB4vlfFZVL8or5hebhVEvYXnfP5NiHRQ+Jrs2cXMRkutanjteByEkvT
	 Uq4cxyG6rBcVOEKdQ1KHtWnQ+fRyk5Qs8sHZDaT1cGsDj6WgN7wlEV57EvdbXuYB8gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733138;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=m4u2mO4qsRczp5ZpVihc9HVci+O4L2rY9fsl95yp6dc=;
	b=V+BCh4rQapASv5T9B/QNuVzFBj41cqvN+AubSeSUo0c9UmtQwOEFv7vC/lt7KexHpnIV
	 RdUEKHQc66krAsaxYFeakck0cVuqWi42Kzp6j2+sEGH4wXSyCPY3FcjLiWJ2BJ1c+1/9t
	 xKuXwMxwwMMwDUssEKbjllSxzYbloHLY2i00mogMmPeWZEu2apxgusJTfeDq8h3WWhrfJ
	 XFR15VfMwIRsT0S2ESQn1nknpzHHJGE0rf/l02YCYpLqW3EWiIWOhGY4MFTjn4J1brc1B
	 ZW44yUf/zuU96PFrCV/h8icjojcczfsXW3VI1XGZRd74n+QdE0rFVPsO6O94ZSYuudQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1Gx8fdC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E5A606A332
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 02:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1Gx8fdC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90AB51F000D9;
	Sun, 20 Dec 2026 02:18:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733138;
	bh=m4u2mO4qsRczp5ZpVihc9HVci+O4L2rY9fsl95yp6dc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i1Gx8fdC0DvQWDVM5WECLm/zGhUNnopO6BcIxK7i5+nug/JOtxKsqeICmxVELkJJ6
	 rxihIclhpJo4cDn+5MGlYP0njMtDULvkYGh7MWFvjlsEbeFtvEx7thxzqNYcJ3v7ur
	 6+M8mOjrO57ICeW/mkr45/6tTH6XetTsQJZNWuhKOyyNHdgoqghM0qnB6EC1aMgNaS
	 csgGrr7hs4dvd1MGUARim97QNfQ8bI6evz19R+2ymSHs7vHYT8dbg/BH885BQLOR9C
	 Hfu2ULd3DY6a7jkCBSrlCKWseSV4/o+aTnDpiJiUFFNQvSKolBxvtCPcJr1uSwzNNi
	 8bN3iqskBpHsw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Mark Bundschuh <mkbund@amazon.com>
Subject: Re: [PATCH 6.1.y 0/5] Bluetooth: L2CAP: fix and annotate l2cap_conn::chan_l locking
Date: Sat, 19 Dec 2026 21:18:25 -0500
Message-ID: <2026-12-19-1-daily-reply-0012@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217214957.907332-1-mkbund@amazon.com>
References: <20261217214957.907332-1-mkbund@amazon.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 17, 2026 at 09:50:24PM +0000, Mark Bundschuh wrote:
> The fixes of the upstream series https://lore.kernel.org/all/cover.1788013041.git.pav@iki.fi/,
> in its order.

Queued the series for 6.1, thanks.

-- 
Thanks,
Sasha
