Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975641;
	b=qzBw7Z74DPyJ9gvEoxPs4xbyBcB1TlA8dgfQK/lKMjf+Wt9cqWIIEKWlGZibcSRUggXz
	 n5FiSVXAVrInaTJq5cAYCnmYvMOr2Vp/3Y8zylino4DGJnqhGFNaV85KgcSzqSkiS0u8L
	 28TZ6bzj7mlgWSg39qTkn2BlgWsWm0Yd6ReFxsjK/7Z6axfSmwyCV6746dxODRUQ95qi1
	 +f953C6/Lgh6N3toQkehJN95yKPO9LRE12vzSxcbsFmKmc0p7JPrtvuPahKnkjbOukv1U
	 DSWqRE28PAPqI9EZfxfjQYYsWmdXyMsnaoFQmUKBaag9tfAyOSHXTHOwh14VtEYuAWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975641;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=70L/kpBZ9EMwJXK+ZhWfc9Xt85sCygZiKKmfpf9Clo8=;
	b=MyvMLsHIxADupoP08rXdvqdtS2wkg41oFhM6aoEnu0yyL4jnmQZB92lrx1ucweQfvHTv
	 O1haV4LkW/PVJvUPhFc5TWxUxl83CU6n8ZMymVVlJriC4TUO2YI+qOi6LBiMkdLp8WHVR
	 niXc/J8lqtLBqnjcm7gnFBfuh4STe/QDfSQMZIDgRCoZ3Y9ZfYfk4QTT2rgfv3tz+VZZr
	 t6cIr/htaMqZL9HEmD0kHkeakes6LmgbiesYoAuOA5LHVDbWZMm++jINaD1d0bwazVya+
	 2JZ0Y4XfkmQlHRENEYn/GjTHZLB9ZnitcMpaiirg+eW13tiRlSJj8OaD2fSG6zv8Xmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRtaUiAu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB82606A31A;
	Tue, 22 Dec 2026 21:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRtaUiAu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D0161F000D9;
	Tue, 22 Dec 2026 21:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797975641;
	bh=70L/kpBZ9EMwJXK+ZhWfc9Xt85sCygZiKKmfpf9Clo8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dRtaUiAuNbKwJFk/VIOmQVF7drkeWiiAicEpXozJMe6U/2L4ISDjzzXySOBHx9DUK
	 qGRU8EuwxqyI/XFC4yR0DQs2bhWAY9A1BjMimpHxyVXF6O5zcX/Eh0iWJVf482oaKC
	 XdUO+0ioJ3NtRBoPxCF7Aw460RKIHV4i8WFusOmY6C2i2YAaznQanpd27Qr7faPY6H
	 N2l4Uf19G1/lbQ6errWH2xe7hzHJRCN+v7L5O2Koxi4pCFBM4MQ1Y0dgD9RPUZanzX
	 c7ksLyUC4dwyQTN4WkNyr7c9K3FF6F1JWXazCtvrKXJRbXEeCOgv7lsWI9/2iwmgG5
	 0W66eD43HadsA==
Date: Tue, 22 Dec 2026 22:40:37 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Liu Chao <liuc63@xiaopeng.com>
Cc: Jean-Marie Verdun <verdun@hpe.com>, 
	Nick Hawkins <nick.hawkins@hpe.com>, Lin Qiaojie <linqj@xiaopeng.com>, linux-i2c@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] i2c: gxp: drop the transfer state when the engine times
 out
Message-ID: <ayrttS2y_qfUXLKR@zenone.zhora.eu>
References: <20261220061026.1705041-1-liuc63@xiaopeng.com>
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
In-Reply-To: <20261220061026.1705041-1-liuc63@xiaopeng.com>

Hi Liu,

On Sun, Dec 20, 2026 at 02:10:26PM +0800, Liu Chao wrote:
> When the completion times out the driver returns straight to the
> caller, leaving the message and buffer pointers in place together with a
> state that still says a transfer is running.  The interrupt handler keeps
> using those pointers, so a late completion writes into memory the caller
> has already released.
> 
> Clear the state and the event register on timeout.
> 
> Fixes: 4a55ed6f89f5a877a39b7d06620457f0c4913c42 ("i2c: Add GXP SoC I2C Controller")
> Cc: stable@vger.kernel.org
> 
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>

where has this review happened?
How did you find the bug?
Have you tested the fix?

Same comments goe for your other patch[*].

Thanks,
Andi

[*] https://lore.kernel.org/all/20261220061040.1707055-1-liuc63@xiaopeng.com/
