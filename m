Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305813;
	b=i2/dKF8ZmYopicUZXLb/juL6dNts+ng3DYBI4QTBMXbdkgbju2+w7D2nmjrN9mlZ05+t
	 6LngSPkMRHDmeJzH5eFLmiTtunh9Vrs7xJwl5ePYz/1/mtUBaw0I+PPG99bvBsLdHKkpJ
	 J0H30wx3Y0pYTXTB90wYymC8MtMAmHJkLH+32XU+oOiR4xZQYL8fmt6oYZ9TxbaM2eqzU
	 b7igL3MJFRLz/PwOK6+uCcSGQ1B6qNn6bW9vK/wnpgdYe7Z4tfB747tTuseue8k79oLty
	 EdsPFlbWkg6KgUrh9ZfT7C/nOXMARhNOwwrvACCanMYRl51T11H/m+2zl6gogZKwHXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305813;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DsUXcDsSy3cp1igH3vSD2pL2xcP9J6eLVaM1lQ2nzYk=;
	b=SlRmyHTiqoP+OC+FUD/RcPogsAVUC6n5Pug6V/Z1/8cTqLMxOD4niWlSNtiLilWqTEAN
	 YtVY4/E8U/nYYINAnA+ylJYvQWDNwXJFAms4Til7FU1Ke3Z0GMrwNy1wq+vMEmBgG57S/
	 t3SSOCT1DglfutZXHPLGDQWeuS56o9jw6IVYz1FR8Lti9HkPxf6Dt3vBdxcje4N1vNVGP
	 NfU50OktL4bEIjBLkzn0SiqhfmZM6rnU4kdzMjek34vgfzNd2sboGx06HUa/yc0xTuKWi
	 HY4Tz9Ejhg2MCshEXOyu6bSbIJlNrtzO67xe/uLknKE8El2Q9/pFxw7ntQVMDD3PEZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxnKk5yv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A243606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxnKk5yv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB8BC1F00899
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305813;
	bh=DsUXcDsSy3cp1igH3vSD2pL2xcP9J6eLVaM1lQ2nzYk=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=AxnKk5yvb+LXRhtJ61LwVHH2549lVPw69YpRdvP+0N7XsbGluShvQbLIgm9c8hY9o
	 B22jZ7GNQJMPIwa+jTyxhSMwEgpUp6CkR4loJK7dmqv26TG+zdE4rHwDxCN9/gvMQr
	 YQrevTa+xOs6sgOHerCjEAe+Fq2RTH7V7wR4h39uVd5e3BJFo7oft+A+KQvfexVGGp
	 2GPsPqH8CgLXuUynR1fl3wJ6NIL89xlz1wxGouYthmMnSu7TaHKx4OSpv2E3wfu7ro
	 N2QbvRYL7H/U7c3DwS+pSGduAPohM0IVGGelp4OsqOoaVc5w2cI2cGOhC0ofBdsO0k
	 r8kH5V214/aOg==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3afe9073bc3so14288871fa.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 05:50:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGIJDUMTyuS5oMXpY0ScTb2DeJp+ye3ILHy5IDPxr5KsspdCWEGmMqm7h2zraIAx2KNJoxg2B4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/V9ejsK8MPp8nWLWKcwX99hhBnGWW/TdkKzZEqrK5lo3zHRgM2
	nzR9h9416hosogQzzcQ67wlkT2PHNy2u0oXnW1FXdvOgLrPRdLuvUq63rru9xGK0FRvqm/aNN/3
	24n9VrddDOcSZE3ZgEyfMcIRP082LG1U=
X-Received: by 2002:a05:651c:991:b0:3ae:25c8:dc80 with SMTP id
 38308e7fff4ca-3ae7f9e0d68mr131543791fa.14.1796305811427; Thu, 03 Dec 2026
 05:50:11 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796286447.git.lee@kernel.org> <3de6323c3365658d81976170b9ea1460d9033f39.1796286447.git.lee@kernel.org>
In-Reply-To: <3de6323c3365658d81976170b9ea1460d9033f39.1796286447.git.lee@kernel.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 3 Dec 2026 22:49:59 +0900
X-Gmail-Original-Message-ID: <CAGb2v66811iCcVvaZHQQohBj7O4djyeZUkwH4DTwYC34GoB0Dw@mail.gmail.com>
X-Gm-Features: Aa3M54oPOpeb7RtINRoUbH2xoGlDrHJgob7WfEMziYOa02wEpy2VLMiX4c96U1g
Message-ID: <CAGb2v66811iCcVvaZHQQohBj7O4djyeZUkwH4DTwYC34GoB0Dw@mail.gmail.com>
Subject: Re: [PATCH 08/10] mailbox: sun6i-msgbox: Synchronise IRQ during
 channel shutdown
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Jassi Brar <jassisinghbrar@gmail.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	Philipp Zabel <p.zabel@pengutronix.de>, Samuel Holland <samuel@sholland.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:28=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> sun6i_msgbox_shutdown() disables the channel receive interrupt and
> immediately flushes the receive FIFO and returns to mbox_free_channel()
> without waiting for an already-executing sun6i_msgbox_irq() on another
> CPU.  Both contexts can concurrently read MSG_DATA_REG(n) and underflow
> the FIFO, and the ISR can invoke mbox_chan_received_data() after the
> client is torn down.
>
> Call synchronize_irq(mbox->irq) after disabling the channel receive
> interrupt and before flushing the FIFO.
>
> Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
> Closes: https://sashiko.dev/#/bug/linux-bdac10dc-aab3-41b2-a13a-eb012e1fd=
2f9
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
