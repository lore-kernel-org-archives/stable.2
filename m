Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797444537;
	b=YqtVzXEwtnXM8hr8ySgMguMvJnTCZFVDPESvDBeBwTqlz9APIBx3dj+XcHVGxxWT/Fqs
	 i5nGucEKvh3E08lMB4BkF9hngO4ktAE0za3mtjO2l5uR0OdGg5aYUQMRbmQlIZQaSkTht
	 Kfted3eWY/uhYC2nFm49nHxY09XNiqD+1FWJwNuDdjhcdvELVxRzazIfvtffSaPEaVTCk
	 FG5RBduxCeSZimadJgTXnI4RcRaOaHgVKI3VIpTnT5dj99lZEYWv8Rk/rqJYgszMsmQAN
	 9ifyMtT4XUnu+GKThXqocbCXHQvTZgHVCrVRVrCJW9NO86DCLT2faMGoiR7rnZDAx+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jnexwTO7Kt9w7jsw3v3jTo7PiH99BfbpewL/Nz1+OVU=;
	b=yz+uboAPNRC+Fd6sFoDF1aXwn+F7HMcTI/c1IjLzjuTALQ7oA9A3X3BS/KmZ6TU4PwwV
	 FrMJldw+gERjLwGfh9zqx09MTUslS0ZQrRfW7m6kGbuHmWnrWvF4mTPCPRpmrdZiB6du6
	 mgtHfwY+UFkqu51Q2lZ6nP2H8XBEaFLKLj7C7hyKkFZgG1jWbx4yVfD387N6ep3XvJaBh
	 Ak6B1j/bfWQ6a3O+dg+6o97wAPmD8dyVouQx2pZwRFaIeiyeEscW7jfbMdnSxdjLCZIvd
	 NOBHdRQz1O5a9OajPE6a8ZOapATNyrMxfxOfoZRO0t2aj6KoIjtzFqfValGeYtBDUPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iVxLnsJl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC19606A6A0
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:08:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC19606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iVxLnsJl
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f02e836727so1346608e0c.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:08:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797444536; cv=none;
        d=google.com; s=arc-20260327;
        b=JvzyeLsjxErPGyI5gXL1ccCO2ilHRDrHRhGczhbfm/pe3YDayMU3/S0k7t2KDh/mt7
         d+XhgxGP/aotnaA8vrhXy+HccQk/gEEJ5BToRnchdavp/gwrmmYwX/iuW5PwqZYfQo9D
         BvPkwbUnZ2MEhwLWP7YhsUSAG5qDOXOtq9uXCN5CAdDJP4NxEosmcOjoQg//wEQk9ORL
         oq+aYF/bSW4kVNloEjA8YfTxthwNCRG9FenehIvnds0Gk/GtUrpMyaAqm6M6UzHwgfjo
         cjm9hYDsyc3ExzujOerNh1psFYAcTIwVQWnFPmwTh8ptSx6KOe9ZLQTwQu4fJ6CeGoHK
         qq1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jnexwTO7Kt9w7jsw3v3jTo7PiH99BfbpewL/Nz1+OVU=;
        fh=H0sscInq/7TQTP7MSNRTxRUh1tXtmvidFmMSKSepseA=;
        b=BmpT8g+Ko4D3tdPUFDw6ZQSko+zbA471keNeAgi8wDFiTx50A8CS2GouTKRdkgu2p4
         wyy/n7P79IEJTTjxfhh3RMUGo3luSs9NLtruw8iyLHnp9qYywCho0BSKK47vYzHw6T+k
         Qh1tgqUwtu0u/S2zcNi+I+RCHvlfEBdESGkHnwGimohVMTKSMd+aPfHTcT+Tq8sNahAT
         LL1kjXeuuU/0N6Qx6mYobRyatC33tH1o39hqIeFcaHUJpnwrJUYxz+6nDxRGvQ29mYD/
         S0upEeK+81AnwBhKKdyWmyvrx1awR3J5PjtbgIgBbEiEwDLxSN6iaXg4Z5L9bRL0wFfJ
         XcXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797444536; x=1798049336; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jnexwTO7Kt9w7jsw3v3jTo7PiH99BfbpewL/Nz1+OVU=;
        b=iVxLnsJlQdQPukAEkRUDsqXzWdhQ1BTUqzU5mqWIC+KsHd5PCTzCJoDu7ZpP8lkA/U
         16HYdqL9G9IIBe++NR/6zXSgEkvD8wvaKZXQDsd+sJQxX2TMszwW0GhK6noEnKbYMHlD
         FP4C4+bDejHfUnCj8DIBo7Br8rrLadVpoItQxkUPNR07EFiHi6GD4nkt1nvoYGRHe7Tl
         E+FxV0+ydACcKUmd08IR0trv9H4kcCCuajkXznePjCtvUlE7p5aUSVcCOYhgb4jJvpoh
         FkuxiB5Dagb3//krbyEzvfijQgnymbWGwOUanVLS2H2AhA/WSNw4GXacdNYb3sowW9Kp
         2JTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444536; x=1798049336;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jnexwTO7Kt9w7jsw3v3jTo7PiH99BfbpewL/Nz1+OVU=;
        b=yVeYQDWvXXcpAJ59ZzRF35no1q13uehqemEDi6vVQzjM47kJDxDuNQ9jiIAAy5LW4W
         haHtCoKhf0bbNh7RuUHj27DyAc4x+R3mml+dhBF+D1DjkJxsSeETFdmwtULZNQLdSsEP
         npcOobcukhIyTCDXYTf2M83BVD8pW7vQkQ31w4hpszPpRW4/4kyzpvEpZRSN1VLlhVF6
         DrmnP0eCqWLE3y4qz2eVAOauHMJo6IdqWjUAQefz/gppToPF4uFKxiju1oNNd8TRsNOy
         4QCnRpdLa5M9ghrB2Dk06oB3JH0hbPVLYsy1Y99tnSLPtszcYUELPw41sRF/sHql5WwX
         1lVQ==
X-Forwarded-Encrypted: i=1; AL+hErGHSGuqp+uSvlCkr5WX9TycfOwYSrn52tN7/B11kfnCMJpQ1/CihqZg5ph5Ly45liz7uWSrq2c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhE6Gs+jfJYvFCMbPVd67K5Xhuh42zOGqb5mZxQAdgDJo2hw2w
	bh6fARje9TgGxGbXpVH4Y04AqhB0TGuuVhPSPJ2eXUTCyBJVzPfRSuvlMqx5w93q/bZ3u3SCiG4
	CFvmLiNTJlC5rfUJUVCTGjH9XQIOeNHk=
X-Gm-Gg: AZFdTZe1tiSpmbY/AonLFczhzSofOwEFBHk6F8Yu2Ks4P731q0wCZYtqb4GOy3XB2Wt
	YkTm8XZwaO1aoyh/smBaIBwK63L0+x+pVfLZQgxRSUaVIHI6M3p9Mr4zCsJeFtQeqvqMxDX7oLG
	52AvL5PSPX6e6dwbviIb+UGG3pDk8B2qWaa49HOHD7q2J7c492VIJuyJ53v3pYunZxFYCv1CWq5
	Ow0RrzJqnQu0JwmzeN6Z1lFckK1SPas7kOEz25d+CV7BMXhP/leYm4Kt+CVqkxCvZonLhnrjvFO
	3z5gRUpD+prlpGDKr7X93p5Th3TpejAWXnwv1xOqXdkyPQIG/vEydV4C3kh+bBATPhowI3YWV7n
	wl/AOUlLFReWy0T2Bl/4hL8BMX+paT54yWGY0m1d32CTpCwTZ39q/+582HCTctipB7776SAtKcK
	KL198mw14vKciYNW+r8diSvouAwLv8qYh1ZPjQZDMBOz36MqAmP5QdR6nMOPGjktiuNVs2BmBms
	vto4rOR3YyDoxtwCKtwkxbuTh2W+U0k/NFYGCONBx3gsQILyRoP/2HgYCodZ+ejgdibZLN6k0Q=
X-Received: by 2002:a05:6122:ec2:b0:5ea:d03c:f0cb with SMTP id
 71dfb90a1353d-5f1ab2f771dmr2393273e0c.0.1797444536185; Wed, 16 Dec 2026
 10:08:56 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com> <ayJPtwzHK0gRStfQ@ashevche-desk.local>
In-Reply-To: <ayJPtwzHK0gRStfQ@ashevche-desk.local>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 11:08:44 -0700
X-Gm-Features: Aa3M54pWphfkZt5vxP350BBnNE0_cgoucvG488XD5WIxwn3TtEzCb9iECh9RhJw
Message-ID: <CADvTj4qfrLuBYfNFr5TLMKk9WQYuywJZuniFjCEcSA0xTOPMtA@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jisheng Zhang <jszhang@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	stable@vger.kernel.org, Leo Yu-Chi Liang <leo.liang@sifive.com>, 
	Raul E Rangel <rrangel@chromium.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Crescent Hsieh <crescentcy.hsieh@moxa.com>, "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, 
	Vinod Koul <vkoul@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Ferry Toth <ftoth@exalondelft.nl>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Tony Lindgren <tony@atomide.com>, "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, John Keeping <jkeeping@inmusicbrands.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:45=E2=80=AFAM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Tue, Dec 15, 2026 at 07:26:37PM -0700, James Hilliard wrote:
> > This series combines eight previously posted 8250 submissions and
> > applies directly to tty-next.
> >
> > Patches 1-5 prevent a reused port from calling the previous driver's
> > divisor or RX trigger handlers and fix baud rate changes on busy
> > DesignWare UARTs.
> >
> > Patches 6-8 serialize Intel MID receive timeouts with DMA completion,
> > account for dropped input and fall back to PIO if DMA setup fails.
> >
> > Patches 9-10 program the Renesas RZ/N1 UART with the length of the
> > current DMA block, including when the transmit buffer wraps.
> >
> > Patch 11 accounts for completed transfers and stops DMA callbacks
> > from restarting a closing port. Patch 12 lets serial core shut down
> > OMAP ports on removal so shutdown cannot race the first open.
> >
> > Patches 13-15 keep software RS-485 direction changes in sync with
> > the transmitter across timer expiry, DMA flushes and live changes
> > to the port configuration.
> >
> > Patch 16 blocks late TX starts during shutdown, honors the RS-485
> > post-send delay and releases the transmit runtime PM reference.
>
> It's already like 20 versions of this series and still counting...

This particular combined series has only had 2 revisions. I think you
might be thinking of a different series of mine that was also 8250
related.

> You need to do something on your side to make sure one of them is
> kinda stable. Before doing that there is no sense even look into
> them.

Yeah, I was trying to do that...but then I was asked to combine them[0]
which kind of broke Sashiko's pre-existing condition analysis. These
original isolated patches were fairly stable before they were combined.

[0] https://lore.kernel.org/all/2026121411-guru-parted-a57f@gregkh/

>
> FWIW, last 5+ version of the series I just dropped from my mailbox
> without even looking into them (and yes, I was right to expect more
> to come).
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
