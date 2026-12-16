Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452652;
	b=aot0Gn7KRmaQ92U4KVj1tmXgCrh7SffRr+s7qUPIUTMI/b572WLYcpwxQiqjiG53wQyv
	 Yit2NwEPjAms2cqihMkBBwZMJ5GHB7e6fcRYXNqBWmLe/Nui/KRrbS9YbcLx3QR1lBqU7
	 cyu84f5laNbx0kb0cgS6c2mst2QHsMmwfg/6Jpz1IC+GH+6QNhRYtbEO73V8fJbHZKsNq
	 QZ6A9W5aSyKc+c/paDoFQUPJjciCEddAlj7ZnlDfV3bKzw0w/YGog7y1cJkeRLD9ETwUN
	 PSU3ywYJ53LNM7i6dnynbw0LR+TMH3hOp/Rd6ePHCPAz5mmhZIQ+KqU2b1vw9ba4X7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452652;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=k0gKizUmgYvw+JXdzyRBVi8vYRPzEgY4nnJZtAWa6tI=;
	b=eBiwXvFLy6Jqaw5x6dkfpVufPDequoMGqaW5CQIeG9Qtf3DMAGP9loL2yqqWn4owQ/ZP
	 jKWhqnDjcv0H4n7UV1BAJfPE/ILy4KdEVxgKENPmhw2lL96YvRjmeBSzqb7jJiDbA6JRx
	 /x2D5mmGi9Sz48mhBXm9p+hLn11XJeO66O81yRJqlJXBe/ykTydMmG4JsXHrUjvFmql4N
	 wfdT/zPJZ0xF5ARxNgZrwju6yqO4n4bXPDO0ZD95x5iQ7DjLilr3pxOU3fRW8e+Nn27Cy
	 8gnihkYaT78mpI/SEa0HtJukCf7RQigchlB8AE0Gar+uI9VFg5BogWsfa6ibMnXcAbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcfN6Hby;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264ED606A682
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 20:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcfN6Hby
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC3A41F01562
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 20:24:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452651;
	bh=k0gKizUmgYvw+JXdzyRBVi8vYRPzEgY4nnJZtAWa6tI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PcfN6HbyI/gZe7WvKYXoR7YCxFs6E3taFm2m/WONVECH25GLIGA8veB9JMghcgeH8
	 KgsLZj1wDoWVBNkkig5LKMxv/Q6RlqEMTHf9j1lmWO+FcGuw28Q7Kd0lO0kyQCXlJ0
	 M40AFgzYC3YvRujAfhVa+HDZhoVnuQjmv+C/pnvt/LTelmHnJMbWGr3rfEESBtsNK5
	 aF+/y2uaGTUMaFuZTwKwwkGL3f/Wi2ttgN1eTCh69tUC8qOz0mCPe+1P2+muRGhRwT
	 tW92yxdYxv4SRalXlxTX37f0d+8z3FO8Hbug7H8hMz7kpavFtdSyY7eAoxS+FJHHrO
	 HjsUDuakQcnzA==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b00573377eso532811fa.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:24:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEdTMif7+Iq/+Zs+UK9XKn5EYwiMjLWQOhWuAjz6JCGh9mCnw5ktseE02prawNyGJWVJukR154=@vger.kernel.org
X-Gm-Message-State: AB4q+uEf2VVxiSEqx0fEdcoiucsGZiKsjOa00SWDSnGjiBykT6QGwYBv
	bqIN1UZofsGNpNihZfkJvGvZ8Cj4+ayCUPtety3JJCjGuwEZzcbaJiTmtFM5bXsyUEjYpsQ5Rq3
	iaRLNsMdJSfxe0HVaP310f4NzbgSOWWs=
X-Received: by 2002:a05:651c:a170:b0:3b0:3fac:36ee with SMTP id
 38308e7fff4ca-3b9ca5b5e94mr12001791fa.13.1797452650576; Wed, 16 Dec 2026
 12:24:10 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216191002.2963792-1-lee@kernel.org> <20261216191002.2963792-2-lee@kernel.org>
In-Reply-To: <20261216191002.2963792-2-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 21:23:55 +0100
X-Gmail-Original-Message-ID: <CAD++jLnuGsssAzFM7_EPvwOWwpj7RNeFrxOz43w7t2dnQgu=YA@mail.gmail.com>
X-Gm-Features: Aa3M54oxSUCbInFAHJDusOGzVo0oBUFo3EhY7dm1wRSOK1HhZffj5hw_Rfzt4ns
Message-ID: <CAD++jLnuGsssAzFM7_EPvwOWwpj7RNeFrxOz43w7t2dnQgu=YA@mail.gmail.com>
Subject: Re: [PATCH v4 1/8] dmaengine: pl08x: Defer OF DMA controller
 registration until slave setup
To: Lee Jones <lee@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	Peter Pearse <peter.pearse@arm.com>, Joachim Eastwood <manabian@gmail.com>, dmaengine@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Frank Li <Frank.Li@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:10=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> pl08x_of_probe() registers the controller with
> of_dma_controller_register() before pl08x_dma_init_virtual_channels()
> initialises the slave channels list and before
> dma_async_device_register() registers the slave DMA device, and
> pl08x_probe() does not unregister the OF DMA controller if subsequent
> initialisation fails.
>
> Move of_dma_controller_register() after dma_async_device_register() for
> the slave device and unwind slave device registration if OF controller
> registration fails.
>
> Fixes: aa4734da6674 ("dmaengine: pl08x: support dt channel assignment")
> Closes: https://sashiko.dev/#/bug/linux-4e233fb9-3b0c-4442-b601-c6706c9f5=
aba
> Cc: stable@vger.kernel.org
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
