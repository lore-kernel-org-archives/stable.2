Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408038;
	b=cJGpzV9LUvbdu1KRohsw6hGeqbv0dVz4wzZCTSxvUOEK0ay3nOy4TLOn/K8Zw5NV+KJC
	 F2j/udW61iIiSXgwvtVkIrFKQEgzI6sbj9n8oJjHsgExcqj863qRPQkplqSufL6cKXTbx
	 6gYz0/t0/8t5fqxZAypYQC8yHS8MnkH08MZs5mzugagRRqF171mFONqNTejg7Yl45r+2D
	 O2nHnFdPmbSFFIvg6PI+aZ6gyQpoMqz/ZcAHyBOim3BsaeMr2U2F98uT2LubJsxUFVYvM
	 d0MvJahLlMCixffAqYHQvu7olj1jJp+zddzT8jpiMC6bNweiWYAWPu7gsU+KXAmOuHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408038;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Debian-User;
	bh=tuUzm7spuHnGinkquNC6NcWoXTucgqVFxwWaNv2Q4fg=;
	b=rSZ9FGEk116QkqJHfQcRt6idw6Fj+OuFeUIwvk8pGzxwHrvPDc6/Uf+k+OWdpKYVoo5n
	 0TgRMHkKGnX0kf+PcTQy6XpUiIUI1yfIOS2NL6vHg70IhscoF1EDjlj6AMB97V6B4lFBL
	 ycQVBO39y4KoSl6hBa70936UhB2YWtMDZdLUTUFguYpUZyJvu9Uyni71jH4mE6acbw+m5
	 ikCUbiwDafQb1oh25UPHifjZJUMgKLI0R9Vb+pgTVM+jWBfqRPGG8xSpdJHBHipXWRYJL
	 a/sb56vfP9RdB7wo4ieZTSwUmOaQtC4cBFTHYjj/yEOiiRdyzTfeYcpuiw8CgftJt2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=uRWWAd0a;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57345606A32C;
	Fri,  4 Dec 2026 18:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57345606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=uRWWAd0a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=tuUzm7spuHnGinkquNC6NcWoXTucgqVFxwWaNv2Q4fg=; b=uRWWAd0awIRADaFnubqEer5bOf
	Cn2bMzQ7QSfdkyxdKX+PcZqeVait+XPbppBW/OMNnTiE3E3qH+DFunFSMxmnt44vi95mIcNrKrhjQ
	1Bhfpt49622TedO6Adj4dAy4aSTmobfwO0Obe+vXFLG3I3ZPKFgM4gCn8v+h3wf8he7AjmAFi784W
	W2N5envPLVmdwhkRkkFzM65WzpBPNzBCxzx4DgT+WFwwsa7+D5gR3uIvbCKKe2iSWbDug6M/8d5uO
	1LSPVgCLs1Rvw+jRP+XMdzpH8IOc5rKzgCcPUm1xN06oKdxr1gVt3wK2kYmzkhdPZgl8kLieznPSe
	uXHfE8zA==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <carnil@debian.org>)
	id 1xZXmq-003FDH-1q;
	Fri, 04 Dec 2026 18:13:36 +0000
Received: by eldamar.lan (Postfix, from userid 1000)
	id 7881ADC05EC; Fri, 04 Dec 2026 19:13:35 +0100 (CET)
Date: Fri, 4 Dec 2026 19:13:35 +0100
From: Salvatore Bonaccorso <carnil@debian.org>
To: stable <stable@vger.kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Cc: Francis Laniel <laniel_francis@npnm.eu>,
	Karol Herbst <kherbst@redhat.com>, Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@redhat.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
	linux-kernel@vger.kernel.org, 1155040@bugs.debian.org
Subject: Re: Please apply bf57105b00e3 ("drm/nouveau/devinit/gf100-: fix
 double vbios init checks") down to 6.12.y
Message-ID: <axMCz3ZFO1hTuLGu@eldamar.lan>
References: <axLsZp9QlnabnNm2@eldamar.lan>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axLsZp9QlnabnNm2@eldamar.lan>
X-Debian-User: carnil

Hi Greg, Sasha,

On Fri, Dec 04, 2026 at 05:37:58PM +0100, Salvatore Bonaccorso wrote:
> Hi Greg, Sasha,
> 
> Francis posted this already some days ago in
> https://lore.kernel.org/stable/20261125111925.8651-2-laniel_francis@npnm.eu/
> . In Debian we got for 6.12.y a couple of regression reports, said to
> be fixed with the bf57105b00e3 ("drm/nouveau/devinit/gf100-: fix
> double vbios init checks")  commit.
> 
> The problem is that 2139cb633d48 ("drm/nouveau/devinit/gf100-: try to
> avoid double-running vbios scripts") got backported to v6.12.118,
> v6.18.64, v7.3.5, but bf57105b00e3 ("drm/nouveau/devinit/gf100-: fix
> double vbios init checks") is missing.
> 
> Can you please queue it as well down to the 6.12.y series please?

Plase disregard. I noticed that the change was actually reverted.

Sorry for the noise.

Regards,
Salvatore
