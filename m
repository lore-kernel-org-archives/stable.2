Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178160;
	b=H6ToMjydTz6reSvZzpMD0TerbKBaM2/jxEDLaIjj8Z+rPHK2oWaX9KJvyg6kNEutPOAU
	 ogt1qu/mBSwrwZJGAv//hBZGSeiAqyeOhhHMf6Yn9xxhCMmq2ZKX217YaEAY/0BZMXaCH
	 9RMZBq53hxrHe34mXAbMhFLHbfC2U75OXYOapoLVwNS5KXL4zuxNc4hwV/DiX6xT+VjC7
	 6W2n/FK2s9TUOl8aHFis1DsvboYWoqMr5XvbqZBa6vH7prLKpdML6s3vs/rXXjFPY+1VK
	 Kjp3bOqmzhWPyH+04zzpl5RfMcfXCvhriW0Avgr86ILWyifYZnfPpkMdkDdb+Ey8Gsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178160;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=leLRawasiEwvFHYmWRZfXxvIV+GCviuXJMmBGSjIgVo=;
	b=kS62O7kCiBdI80KjokLIpbLrf+fv0faYhjGzFZ5Oopv6FF573Uv8chP6SdoIuqN35Zrv
	 NX5bIXl+bwzrcHLm4GY9io9hfvzGNChCxdXF0TA2Vpd0T2dIAOZMDkAbD1GEvRZ4zsGkz
	 ps8CNeIopdeEwCEAnXiB8ScCm7DmRy0OO1kYxnSDOID9AkzBCIdZrjNMmpqLVbad+XHFy
	 RegW0Zc+TZ3dmWjyKi5Fb03OjkXb+u3s99V14dJFQosdVIze54lLSEJI0C97W+i+5kQdE
	 FQSGm7JB95D8tcw1XJORp9KeOy5eXuMBx+vBLXbUsyJeVar6/9yD6FPaPXnipZpCdjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aIsKomEq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3046E606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 16:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aIsKomEq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B8491F01562
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 16:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178160;
	bh=leLRawasiEwvFHYmWRZfXxvIV+GCviuXJMmBGSjIgVo=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=aIsKomEqyysaFJRsH3VF9gi96GGuhzx0ogmcozDL0pvjLHDazMW0nGUljTgiIqMc9
	 3cfjvsseaptv6jpTt27fvejY/uY1qYgCfz/V4Warg4CvQxxhX/EpEaDzciuvEDn0GH
	 fIZxMOYMk9RiwaGGwOQASTmpMmsnmltScG5Gl45I8Ygbzjq5dMnaK0UaN3xgBSk0Cz
	 aHPbBl8BYUileSkeNg+DaBmJDDX8oT74/PoG/0TfeUe+pLTnzno4+KOMSCEuzKMKRR
	 1mIx+F7IxKrzAOU96HONn6QuNlush7xOgGf7I9u1dLLvz5M0+OINUXWckAGDF4/1AR
	 6VV1c/PMzdoFg==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so21567281fa.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 08:09:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHLrjwKPLha4JhQZ1WyjO+B0FjzW5HxE11erA+okSARMs5lxtMRzbqdycT9J8mkE6+GPsSmfP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBgoNS7apIHR61KZ6/7LZi83BotauIHDKD3WjJ/KpTp/4YBifA
	2Q7dccxFUKNApnLmdTQQyemr4tMrJorlAP56HqHB4H9pgOR4ikHYJcr+ApfpRXU/WrkKpjh+lcT
	7faufKZNHYkoK5a7LWMlSQs4Q64OXfWY=
X-Received: by 2002:a05:651c:25cf:20b0:3b4:7f1a:d09a with SMTP id
 38308e7fff4ca-3b47f1ad289mr6828151fa.18.1797178158535; Sun, 13 Dec 2026
 08:09:18 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213160241.3094679-1-lee@kernel.org> <20261213160241.3094679-8-lee@kernel.org>
In-Reply-To: <20261213160241.3094679-8-lee@kernel.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Mon, 14 Dec 2026 00:09:04 +0800
X-Gmail-Original-Message-ID: <CAGb2v6645PO9cjsjUp1Ya3nVtTfzhkWMson46xrVGWSiBtHqRA@mail.gmail.com>
X-Gm-Features: Aa3M54rdiP6W1uH-By79gGSKqCrFo3gdaA8d51Gjt2LjLvC5ww4nZXEyRrItbF4
Message-ID: <CAGb2v6645PO9cjsjUp1Ya3nVtTfzhkWMson46xrVGWSiBtHqRA@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] mailbox: sun6i-msgbox: Synchronise IRQ during
 channel shutdown
To: Lee Jones <lee@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:04=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> sun6i_msgbox_shutdown() disables the channel receive interrupt and
> immediately flushes the receive FIFO and returns to mbox_free_channel()
> without waiting for an already-executing sun6i_msgbox_irq() on another
> CPU.  Both contexts can concurrently read MSG_DATA_REG(n) and underflow
> the FIFO, and the ISR can invoke mbox_chan_received_data() after the
> client is torn down.
>
> Read back LOCAL_IRQ_EN_REG to flush the posted write and call
> synchronize_irq(mbox->irq) after disabling the channel receive
> interrupt and before flushing the FIFO.
>
> Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
> Closes: https://sashiko.dev/#/bug/linux-bdac10dc-aab3-41b2-a13a-eb012e1fd=
2f9
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
