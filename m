Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379273;
	b=X1jhq164Y0gStcZ0Fjjt+GmG1mgH+3UyVFJXbs2JgYMZFOpkJEAXp/rzhqDfdMR7m9b0
	 7itky8U9vFTxH+VbUCQwgvQzSoedtFKrBjiLxdePATghSEYHJSJj1AJBS0YuPNE7gwZ+o
	 52yilZU5M+ho1Ocx5eaT9zwU2le7aSldGcTSTKkwAJouS3DFjh4aBnmG/Qsa/NsbwtrZs
	 zgkAikOiCBGue3/u4rpVmoObi7OKykdjPuzOLav7eVXOoqpQnpm8bAwwBjp3MY4IRtUO2
	 pUt70A4sSuEWtQamsvaS+wn7Gc17cr3WYUndDFjFKIQAMgFDK/squrlQO+kR30cUkbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379273;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=eKzf+r9zPwFfm/hNdAAfADxKBFoPZPEqlFdF7apl4PQ=;
	b=k9skUTrnJllvZM7nu2GKSP0Y1x8oRO6zh/5VlieXlBPDyClKPO4E6Zyq9s2/SWR/aeuH
	 Zyh+5ZVBX5YCnY0ho0rZPcv+oV4f8ZnzP0jwR3akGAvaqO/KHKPlPId6Ow/TkAtYu0aNJ
	 9iGBS695f055SAn63wgOO/M+D+uWU5fMA6x6VUMrcIh9h2g86YUBXvhXwM063J0acDk2B
	 NbqaJzaSwW4PYFllJxmHNnGi5y5a4nmFEXgXqsiCPv/ByLfzzOel6fnJoDf1RxrSPCMVz
	 sdLoWDrKPSxnuStXD2VDdZY667z1KEWv9KIsqcsj12tei5vU71KywKGmEAOFnYJpHZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b="qa5gm/63";
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF242606A322;
	Fri,  4 Dec 2026 10:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF242606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=qa5gm/63
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=eKzf+r9zPwFfm/hNdAAfADxKBFoPZPEqlFdF7apl4PQ=; b=qa5gm/63mhXoByWMNEEq/jpEqN
	N0RpcpiQdqzYTVTCRjfzgMd/Fn8Wv9n7awAmIW+R296HqrIXhBlBHlkGYeAEXH1l5+2cvM+rG7RqO
	knCfMG5tdnC8zfpgyWfz4funa7OQzolJOrzfqh0smu9lan+mTXp613i5Kq65jJPFceV7eclChZ2fq
	nnnZzP+eFANUbRACTAPVYTw4w829s8xZrrTa9uI9o44bv/ybiWBXs3bFx0cmdNBRQpeZ0AkU/4KK1
	JEmHaYL+nQ56+cnpaU72RMyf1WG5jHE2+wq7zNW3DLGu4AAjK3hWjdKQnXgNDdiLgfxommjI6iglR
	9jkTBrYg==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Lee Jones <lee@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Thomas Abraham <thomas.ab@samsung.com>,
 Doug Anderson <dianders@chromium.org>, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Jerome Brunet <jbrunet@baylibre.com>
Subject:
 Re: [PATCH 05/10] clk: rockchip: cpu: Allocate rate_table before registering
 notifier
Date: Fri, 04 Dec 2026 11:14:10 +0100
Message-ID: <010ICbrATgGeRZaQVEZmbA@sntech.de>
In-Reply-To: <179623822878.3767986.14190863098513127419.b4-reply@b4>
References:
 <20261127192620.3443537-1-lee@kernel.org>
 <20261130145138.GB90630@joneslee-mac.roam.internal>
 <179623822878.3767986.14190863098513127419.b4-reply@b4>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Hi Jerome,

Am Mittwoch, 2. Dezember 2026, 20:03:48 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Jerome Brunet:
> On 2026-11-30 14:51:38+00:00, Lee Jones wrote:
> > On Sun, 29 Nov 2026, Heiko Stuebner wrote:
> >=20
> > > Am Freitag, 27. November 2026, 20:25:29 Mitteleurop=C3=A4ische Normal=
zeit schrieb Lee Jones:
> > >=20
> > > nothing against this patch, but it's interesting that sashiko did not
> > > notice that rockchip_clk_register_cpuclk_multi_pll() has a similar
> > > pattern?
>=20
> Those and the other pre-existing issues can addressed with followups.
> The rockchip changes are the only one that would normally go through a su=
btree.
>=20
> Heiko do you prefer to handle these 2 changes yourself ? it might be best=
 if you
> have other changes for us in this cycle. Otherwise I can pick this up dir=
ectly.

Yeah, I agree with that (follow up patches) and do plan to apply this
patch myself, as there are more clock changes pending too.


Heiko


