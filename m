Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798555225;
	b=iZR69G4YHQptRfFMNZxJSadpCwdoT/994iuV1hSZp86LQBGkPBmNELSzaQgH9QjxaOy1
	 Nsn9Pn5yAuQRuO6ZQVYC7PG3PI6xk8faezXjJ6uXr70EcIIDcnYLoFBZKnotQl5mVq8eX
	 2xLi7VHPsuj2BacxrT+2/Zanp2y09e7nPD67/RdUauwMECSlrXRyvoXDZsJGKkUg7tR2W
	 qP5hQ1L7BEaaho4Wg69/NdTnpMkfZBlJus9RTBAAnKK5MojwbzkX82Euh2pZR7SkfDluP
	 d/LebCwCJ4sU3PdmxAqhDK9WrgKTANCEfq2u0Ow6EhG7I7WVQ31/Snpo7VO+Nwbda2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555225;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=LCQhlD9fGQukDHYkNBEUF2S5bs8meBpt3PufgM2bVVw=;
	b=xkpuiKEO4/8PYchu+XzkmgVtA1YBIdGpGILJCXjls3HjWgWOOx7H0SYysuNr85YaIYtw
	 wtrziZyyC/b11vupSOzZvw/Q6vANoU8wQ+BUxHaHXrTUBPF/pUC2B/n74E+9WRUaBWDA5
	 ZSMaQGMIIidG16kyQKhBKGjDxGZgCaIvzN1G99OoODuca2vt9Rc8lhRMILvq+xkWuTMPy
	 B6WupTExENw7oCZyMrF9FYpuM2EpveJFiFLI/JDaDfMOo2CU+nZRV/wJsmDTRU4x4fqeg
	 luvhhy3KIymkeTAJZYYSn/vAGQmp9svG//74pEdX2GcCuQ8KHkJR5vMpYhGKPjELHRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=eR5+YCZP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB61606A31F;
	Tue, 29 Dec 2026 14:40:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB61606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=eR5+YCZP
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 3C2992017B1;
	Tue, 29 Dec 2026 15:40:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798555221;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LCQhlD9fGQukDHYkNBEUF2S5bs8meBpt3PufgM2bVVw=;
	b=eR5+YCZP50sZGfoA6tGcS42idjwQBddJSTMoyhbqFmKSZw95hOt8en+17lh0zjOtQzr4wv
	D7ik06CpPiKeTP0J/8hDeSWptAputC6hMGzxdUW45KLIRB3RUKBH0cAoWMLupz5G21iqmS
	iQWg5qq0etoM2MMC6C/FueXdVC8Ar0k8s9/T8uyD4cvTUQMIsjS+nfACB9Y6rTBD9P1cCi
	jLDEsJBg7QQitvTBHOLepZOPjDnPEoxdQ/ZpVjfb2EL+Zkw182lrHsGFv63EYbOQrGl/wW
	/qEkFDC0zArYdz/mAxJ2w5wFiTigtq9Rq5rct93Alcd96CcdOAlRVUmCwRjmpw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1798555221; a=rsa-sha256;
	cv=none;
	b=Cr1U1fIutrD97+/M2vSO7FISykipcrObgUPd+642vWOdvMxKKdxEeqI84Z68QNBK6s1x3Z
	G8XhKKKqOSrAkd26S16gLxQzRmotWS0jce0VwgR04ZqMukKTKyx1aRPo7lwW8S09H8t3XW
	C8d8ZKs6wAF+cc4ivHubWphbKCVBYPziYI+BpHaNczfiHDy1uCL7v9XJJWusU5YmbH3/gM
	gIadlaJBKVXss9yqvuvSZpzEUJhZyFQfyNjpdmmMRdptrImZUiXkI77HiRv0hpdAYYr0EI
	nphdNlVhMBYLXU+GALaKKzmXZS2l1K5Zm3T6GWmNly5w+taJfjTLowMYknl9rw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798555221;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LCQhlD9fGQukDHYkNBEUF2S5bs8meBpt3PufgM2bVVw=;
	b=gR7t0SyhRIgfX4PORy8OB1LHvwlrJpBA5PjS2Yjux/QJLYQvWxWfRqr7h+TrdWo8dybiYK
	K4VUEA8u5XCS+WdbO7IAUFYsk/DsCrvITNEJt/kt8lYoFP2LsR2qjzg5Ddo3i1AXU2F4J7
	DYseQn8yiZV1CTgYJU0wVMkJbZz4ekIo+vxHDSrYpoQykM6h4vQfqoTiY4j++DtdLQWaQ/
	z4ER8xjb34vUFQYcdNWFZi2x9LBkdoPaD0AkJGWnAo/+0fIo98gckWD6vOCmDMtg1YdVLU
	IgFR9dZIDCGBeOjbfjtiigWt1lEXi66nurI+CJhl0GMrMd4fi+uRSNWDbS8B9Q==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id 225B11BFAC3; Tue, 29 Dec 2026 15:40:21 +0100 (CET)
Date: Tue, 29 Dec 2026 15:40:21 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: Minjun Choi <sbfmt06@gmail.com>
Cc: Robin van der Gracht <robin@protonic.nl>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>, stable@vger.kernel.org,
	kernel@pengutronix.de, linux-can@vger.kernel.org,
	Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
Subject: Re: [PATCH] can: j1939: transport: fix session leak when a timer is
 rescheduled
Message-ID: <azPGVbxlwPOyILJQ@pengutronix.de>
References: <20261228071354.239-1-sbfmt06@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261228071354.239-1-sbfmt06@gmail.com>

On Mon, Dec 28, 2026 at 04:13:54PM +0900, Minjun Choi wrote:
> A queued txtimer or rxtimer owns a session reference. Starting a timer
> which is already queued only moves its expiry, so the extra reference
> taken for it is never dropped. The session then stays allocated together
> with its reassembly buffer and its reference on the network device, and
> unregister_netdevice() waits forever.
>
> This happens in two ways when a frame of a transfer is repeated:
>
> - j1939_xtp_rx_dat_one() schedules the txtimer for every DT frame
>   received once the current CTS block is complete, without cancelling
>   it first as the RTS and CTS paths do.
>
> - Frames of one session can be processed on several CPUs at once. The
>   paths which do cancel the timer first can both cancel it, and then
>   both take a reference and start it.
>
> Cancel the txtimer in the DT path too, and make cancel and restart one
> step by taking a lock around them. Each timer gets its own lock, because
> the txtimer callback restarts the rxtimer.
>
> The bug was found, and this fix and changelog were written, with the help
> of an AI assistant (Claude). It was tested in QEMU on x86-64 with 2 and 4
> CPUs, vcan and vxcan, KASAN and PROVE_LOCKING. Device removal hangs
> without the fix and completes with it, and regular TP and ETP transfers
> still work.
>
> Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minjun Choi <sbfmt06@gmail.com>

Thank you for your work.

Please pause - we currently have pending patches addressing different
issues. Potentially including this one too.

Best Regards,
Oleksij
