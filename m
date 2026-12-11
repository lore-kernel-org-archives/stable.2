Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028815;
	b=YhXraPRJYzBMahHAR3ttUIV820E90Xqp/vVikj4xnlKOVMe3GNcqUxizI6WgTkkd7TFP
	 9X5xHv03kCxQRBeOu44P8KuLwhjtwSRZqr2nfz3k6pT1Oe7F0qpVnaewb3NRxmniKL6bu
	 fXyC9BisGFOa7+sG0sOdsRvBqg05xLJjyIAchImYvzPaMfVuxgGq/vokPbPX9Fv4cbwXl
	 XaVh0c7Kg6vip2IeeVqNkd17k38z/L1YJhVz/aZkws/4Ni2CxLvLQhuumduBQH3wxLdVP
	 ZwGDEjHZyZW0x/OUIS/xguFOjyjoe6O/M4qVGifOrXoAztnIdXUc1n4y627reuXNEpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028815;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=vMNBQ+koBIF1f4vZg/868u/0EodNo29wzuVvmR+CSG0=;
	b=LubDXlDAQcp9H6Afbk2ZBQVuKHU9i8Nm8sIDNYHLG0TVDN3Ew4Rb99pCVkj/+My7r843
	 Rd+dJGtmp1PRCWlp0cAnrcWeiwR5PwkDwu1zAmHJHv1GkEfx3WoVHZ2bhlwYvjRZWj5Wm
	 Sl7gNlT2PqZBTw2lEjWJVHI2q7fxANPz3P2m6lSqwRBD2wqBlCaTaFSajbg0wpaKpEO0z
	 WSSjtKW3zWkxgo7N78JT3UAuqFJyDr2U9F0qZBRuW7MdpPwP3lGpFaxWs85JinTYkb8dj
	 wgxQS6aaZB2elsQkW2u8KFUa4qYQJuDDQj8EeO9xSXTSoWFSj5GOoqsMB1udNXF7TXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUyf6Nb7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C1A606A329;
	Fri, 11 Dec 2026 22:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUyf6Nb7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A64B11F01565;
	Fri, 11 Dec 2026 22:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028814;
	bh=vMNBQ+koBIF1f4vZg/868u/0EodNo29wzuVvmR+CSG0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZUyf6Nb72pkph4C+RL4ysYpj/W+dJHcj+yq/T46OuNfkp3S4q5fQ+LCjDb402rsyx
	 4q74rBI0+O4PAqttyMxwSQ4NLBH/EYNXm4JJFO/h85P45W3bWpfq38y0SFvd1ArjcH
	 hH51b6ZKjbdwL6Vtab44mLmH1Mt7id4JN7NlMtDaDtrGuTarYyPR0KHvebGrrJcb48
	 sFaTxHC2bFsr9kytjpRAmJIwCDmxjJoGJuJWjtAnFw3wcIKDsLeaE3gpLxv15gwVbo
	 Kg1jkJUSVIe0HRL9EREWZLU659Bzyz+IJOVep0pjMccjKcjJGuyKN9hOEFnJGC//vB
	 zgyTqSQ0o/rWA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BC03808236;
	Fri, 11 Dec 2026 22:40:14 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net v3] net: ethernet: mtk_wed: fix double free with
 mtk_wed_free_rx_buffer
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179702881315.989612.10854481786496298022.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 22:40:13 +0000
References: <20261208-doublefree-v3-1-fff4c061f74f@gmail.com>
In-Reply-To: <20261208-doublefree-v3-1-fff4c061f74f@gmail.com>
To: Zhi-Jun You <hujy652@gmail.com>
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 sujuan.chen@mediatek.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, sashiko-bot@kernel.org,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 08 Dec 2026 21:25:21 +0800 you wrote:
> mtk_wed_free_rx_buffer and mtk_wed_hwrro_free_buffer leave
> rx_buf_ring.desc, hw_rro.desc and hw_rro.pages set.
> 
> On v3 hardware, this would lead to double free because
> mtk_wed_hwrro_free_buffer is called twice and the NULL checks are
> bypassed.
> 
> [...]

Here is the summary with links:
  - [net,v3] net: ethernet: mtk_wed: fix double free with mtk_wed_free_rx_buffer
    https://git.kernel.org/netdev/net-next/c/5d669861e77e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


