Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648257;
	b=273Gzi1OeuHGzUbz8bbPjhaiIrRaoD2hhYqlIELo7NrYVf/+Yg3ubjI68vkP6BoUcdOh
	 pRFSS5x7t9Q1rnz1kuYhyDEvd3vtkagbOPTW5N0yKYvJbugkL2eAVYDpl7Wj2nS91Z/mk
	 bsjuf4+ZbfnOwMsGs1IeXWHB8Ucxw2Aeg2JAhrcZbFf3ZRF98BFjQHWZa1IZ4I8jXMRbp
	 MvyvXFuSSlru8NmtnSPYLwze6P8xQkRU/lo3FFnTYS9kbgmcAETVLI7JuXwXbQ5Cd0Xam
	 lmPdRcbitJX791B9Gd2s10xkY+mmw76op6gtN7yjpvASGrAMqSwW16uhv12mdEPCwqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648257;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8OMBQPgKoY0uOiK80/ADuc4b55ud6W4YAGjyZgdso9Q=;
	b=3axdKkzcayMxuqct/fDh3KfGP1wJxT2ad51aTclZcWgj9xXoJKuxR12KPewCpqOv4dBg
	 EpDUctj8DI6GZuPw0eYPaw6jbJIHi2VTkAdTsxBtEpMoGhQQRrXAdmf6SPJwPLRlmc3lb
	 pR/Ce7MsbOdHpxVs/a7+W3/YCtkhfHxQQc2lYEn2gdGpzNr5LWZRQndVpLdKRV1Y0grYG
	 GF5aJKZVKxo19EMDcI842UbtJz9G2LUQqjO2w3o393TzJDPc7P8z57BPOvUKYV4o4WVvs
	 C+vvMYikWDK9pzKVmuhLV7BR10cmCZZ5XAS6jvwt351r+ZePxVSpFDq44sw1qolss3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chxSnhG9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1821D606A31F;
	Wed, 30 Dec 2026 16:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chxSnhG9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CE961F000D9;
	Wed, 30 Dec 2026 16:30:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798648256;
	bh=8OMBQPgKoY0uOiK80/ADuc4b55ud6W4YAGjyZgdso9Q=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=chxSnhG9FM9ACsd8tJYwsAf+Miwx+wRzeMlKB4YrTFqSBDdbv+jvD2XB2hNRGCsET
	 d49tRE+VcO3nuyflK17Pu9ew5+i6I885bZNXo487hrK9NTZ9hYZSrrDixknNwj+3hL
	 3kucf3H3P8WuzVVnR3oUsplhEZpeM9nFtCQMFf7N/FPMgO095mW0359jrHrcwlkFRj
	 63ZyWa8QWoL+vyS90keSyK2BwJumhpNpm5o2ZbzTLmsGGulQoYvl71erpwpxi3U7kq
	 NK3ZafKi8VBJyTF/j+EhmjpFF8nRZHPayWTpW0l8Ht6YbTAJSar2E3H3Tzj08Nw/qv
	 /cl/cptmgClFg==
Date: Wed, 30 Dec 2026 08:30:55 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Liu Weibin <liuwb@xiaopeng.com>
Cc: Michael Chan <michael.chan@broadcom.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] net: b44: validate the RX frame length before using it
Message-ID: <20261230083055.3e319049@kernel.org>
In-Reply-To: <20261222084015.895975-1-liuwb@xiaopeng.com>
References: <20261222084015.895975-1-liuwb@xiaopeng.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 22 Dec 2026 16:40:15 +0800 Liu Weibin wrote:
> b44_rx() checks the upper bound of the RX frame length but not the lower
> bound. Lengths 1-3 pass the len == 0 retry loop, then len -= 4 wraps the
> u16 to 0xfffd-0xffff. skb_put() is then asked to append ~64 KiB to an
> skb sized for RX_PKT_BUF_SZ bytes, triggering skb_over_panic() in NAPI
> context.
> 
> The retry loop also tests a re-read length only against zero, so a
> device reporting zero and then an oversized length bypasses the upper
> bound check.
> 
> Reject zero or oversized re-read lengths, and lengths without room for
> the FCS.
> 
> No hardware testing was possible; verified with a userspace replica of
> the affected code path in QEMU.

We can assume SoC devices behave correctly, besides this is pretty old
HW. Please don't send such patches.
-- 
pw-bot: reject
