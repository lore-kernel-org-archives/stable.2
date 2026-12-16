Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797442319;
	b=NIK1JMFJe1+YL+tQDZUzJLCT/ygL52xcIyva/WGUIL9K8ddxn1Fu9cK3W4Cp+NuzYlui
	 bWT3SLX5DQLefjiKbVQQlxIecKJgPETK/MozKUfe/qitYXK+fzMQ3C2SDPVDEcXUZ+vXJ
	 ozu9BaCM2PwhTE01CBUBlYMZTvfaEWiR+bqMCK05bC4EIi6R9gCc7Rxpps2kF14zn6o6e
	 fb9USDmHUsZG+fyrbHynGMT5X6iaIodTmJE7Isc6fs8oWdKJGdGkVCMezhFnixCzi4ES0
	 QNT2Wo6M3AS+fLiiY4G2pzyC050KSvqocWMJNyPyBWTp09aoxqDMU9ckOWVli7mNKww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vLP7IizXb9tZ/38ZlTDebSZ8ckwMk5xK9Qac74OD/iU=;
	b=xPMQBDi9rAZ+rsicpkHrGsslvvVwrysXtt7Xo+e3Kk6AigIszPOkXoN3wVYlKpUdv+l3
	 R92QpPS37PSDyMRpewAfR5n1l45w8fXmHsjCiDqFr20bpEuCPmJR2eA4UyYixZCwNKWtJ
	 5djGpoCT9PXcLUERDXNqsmWlldnEIuO4tFZQ2+fXXa4I2YwQTJfMzzmLtL0PGyDisIzj+
	 MI0903dnbeXzef6UyDaKCSa6T4bRt8geXvgX3zGS+Ure2gf7KswPtjZVJhNQ1w8njB8To
	 aTue9ejHFACAZ/IhWbd5qKwrDnvmJGDbhvSteUslwRuti8rVR6St+2AO7au059rwG/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpenF9TF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A8F606A326
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A8F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpenF9TF
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f046d57d99so819510e0c.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:31:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797442318; cv=none;
        d=google.com; s=arc-20260327;
        b=FYLvdSvitzjTidwFvavQGHX5BQDDN3ZqXgK1CQcymwVhcqSdYOxiz9ftypHv5QXTJq
         AKKwKuVpcbbfWHPgZhoni8w7fX3Jj4EM+MEXBlNGxgMbf/85laY6j2ePcKcI4zOMFr99
         axz7aBl9siDAjIbPRR3XeOubvrxkscsbHMSGfOwdDWEWNfjbZoHJUIl0//8jUhdr0/mw
         4oQvgM3H2jojPciWnHKyZgqQqtlDckLvQZ+XqlGW5HUk9bRPPCJuav+5SXV4Iq4IbdFB
         V8rOo0+CAJ9oAekNm8jCWu0jqBtSZ5e2ZQjO+XxRYsdH9EjraII1eGNpPGk2+7xC0sZe
         nUoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vLP7IizXb9tZ/38ZlTDebSZ8ckwMk5xK9Qac74OD/iU=;
        fh=gbKOmQIL4AfhP1aavC+tZ/ob6RfgzCMyeq89JRCZTds=;
        b=lLsksFCD+GumfOLs22BToj6eEccJN0z3nnHQliWJtw+uaTAKTlYCYa520gbNylSHhy
         eQhfLu5HopDvxC7YpQjKApz8rv9u8O/O9pXsX2Ho+C1guUllsKJh8EhL688+Ia2449C5
         mOoJ9MkVpnhigPhkAQLOZ//UYq1k24JbGFNzGIUVaNFsi1KIsJu+cXKYYDqXjOC4xtVb
         IxJ77aQD+3ZJxYKzt+rT0AYdcO8v4RaJkT25p7V9tIgOGSCOv4Ic7JdDP+Bmb6891gsK
         /I4uxcUkfgkFBZtTtI9XinmwpBIPD7mXtFDG87mV6jpvMemKCLLzWAd1aHBeeHPnlaeV
         Ra1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442318; x=1798047118; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vLP7IizXb9tZ/38ZlTDebSZ8ckwMk5xK9Qac74OD/iU=;
        b=MpenF9TFIu72YpARQQ5RSGV8lsT8q+owt/BoUmGe9zPE40yfY29kq4weGnY/GTMxm4
         jeJjMFEMbfo1Uh5VgbnS0qCANW+jdRmiw/a29bQ+LRm+WyEpvqVQjwQ/GQS4gtqDE80K
         IW17hqJrofS6ZftUb14CuWQeNttw1oTJeCn99wDd5WpIv1ZsGkr8ZawO+VyHLLVoFnTb
         E7EwuDKSx/OnwDnwz2uoGbDR6phKBkLZObLUGSoyGgDqbKm8rqyhExCikzmncGAgqRub
         c+snhjFlcvfgLW0CB+NBpQKqISTqX1gO8vKZRpGtUGoQghqv1aonDCVbG6MgQg++zVEy
         nOvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442318; x=1798047118;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vLP7IizXb9tZ/38ZlTDebSZ8ckwMk5xK9Qac74OD/iU=;
        b=I5ChHyh0SjzvlSDR05K/jZAdUQURLUjdbOL2Xobfj1kpkEJYUg6/RnymX03sb9dM35
         HmZysreEw9nvM179y5oUCYkvWYdG3pdWXu08VAyRFWiFO2BgzOGD83bqtrGOA/wuBdtn
         boa4EJnziJmyFaUnnwdSTOIfwJtwRiWeFvm86pKhnlax7F3uuQLp0M2i77MGwSLgjKln
         5ltRVam8JsL0tEkQ1eqFgiy/sogzxqZRwwBZTezyQzh0Ftro9aDzxLYjw8ieaaeoF4M2
         h6josAHAxUZQHtHwdNrXxrVSalf5onwbricsS/9+jrWU2fFZLCp+GnKmgEBH0xZhXAGN
         s7IA==
X-Forwarded-Encrypted: i=1; AL+hErEqRqEtJE9jZdSCMBmMoiQnKZrU9epwIt7KTe1+P5vn4DYy7sBnChWS52n7X/75M0BY81mf0s0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzJkOYSLjy1+Ax2S0tNA29AFu/7sOBqsVvmoPiQhTtfgaqK5oT
	1eK51osbObEdrPXliiCwXkqk4ivbj0ejrt8giNoCmaWeG5zmOMnDxmza+KvxD7NziegaBjF8S6+
	SO255b9rJ4QfDMoWRtLWXoHjnnTDUQz0=
X-Gm-Gg: AZFdTZfkdOQqObQoELc3wZ7lPaFTpYupLXfC8vmlBW79JlrSyoZT8pv/KqWcq/35ea6
	HYS4sd5ctqSwrjBR0JDTZonTNBiRWXKmGQeKhD5ytOkBvr54aP0s6Z3YH62aCezxU7SG3v+6ii0
	C1igg8ZmI55XNZdfXoX4OncTdAbUdpEtIjf28mrBi6eKaKIAPp1OpY1xQsUIx1lmTjih2h+XRhg
	RDgdoJDooGevTjx0e3BHOqogMvd9ej+ZRVG+awSEU5NXMSaMW96qhcfWVlvEqH8UU2ry0z3BH0a
	bC2lxA8XXfrvl8yNq/LiQRX6bgrmO6+vS28r3gFW14A3vrtfifzS/+PUlhVdPAulbNDEt1DWBAY
	bgrD0GeQZnJdALQUShrgjgvr82iV3DYJg22knFT4qNuD71V5V0lIGD9D0Tx20gkpC7jEvX6e9J8
	Gm7Mr1FdpzI7/MfIXMSiI1qrHfhdtZRgWuGv2ItQy2UCS7kav+Nan2/QB/v6cWk38bXO7yNg246
	9JVQNzK779SYoFBaPM8ATNEN6hIIdVAu/k7t3Gr20RaZsJs91PmwFXNHlrQVppERA7SugaP9w==
X-Received: by 2002:a05:6122:6b83:10b0:5f1:9ff7:f424 with SMTP id
 71dfb90a1353d-5f1ab6aacf1mr1555634e0c.15.1797442317542; Wed, 16 Dec 2026
 09:31:57 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local> <2026121609-stinging-audio-9594@gregkh>
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com> <2026121630-duct-subduing-f71a@gregkh>
In-Reply-To: <2026121630-duct-subduing-f71a@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 10:31:46 -0700
X-Gm-Features: Aa3M54qr-4dQiJxILlYtCwwjsx0jhTsaIEFjwQyIDGgsAhMb5HjebEu386UXdIk
Message-ID: <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Jiri Slaby <jirislaby@kernel.org>, 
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

On Wed, Dec 16, 2026 at 9:17=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Wed, Dec 16, 2026 at 09:01:33AM -0700, James Hilliard wrote:
> > > Yeah, frankly I'm just ignoring these as it seems like nothing is bei=
ng
> > > tested locally and they are using us for a CI service for some reason=
.
> >
> > I have been testing with local sashiko runs as well, but it doesn't
> > seem to always match up well with the public version running on the
> > list, that could be due to different model configurations though.
>
> Perhaps, also due to not good enough testing?

There are currently a very large amount of correctness issues that
sashiko and other tools flag in this subsystem, fixing them all at the
same time is obviously not feasible.

I can easily find more bugs that need fixing, the hard part is finding
a good boundary for scoping fixes so that they are reviewable and
so that they don't trigger Sashiko for pre-existing issues that should
be addressed separately.

> > > Perhaps a LLM gone rogue?
> >
> > You asked me to combine many of the patches into a single series which
> > seems to have made the sashiko bot more prone to picking up additional
> > pre-existing issues in surrounding code. I had kept patches split up be=
fore
> > to narrow the scope of the issues sashiko picks up.
>
> Putting things in a series shouldn't have messed with sashiko, as the
> underlying issue is still there.

I looked into how Sashiko handles this. While it reviews each patch
individually, it uses the state of the tree before the entire series
as its baseline for determining whether an issue is pre-existing. So
in practice it actually does mess with sashiko in a very significant way
that's somewhat non-obvious.

Sashiko has some rules to try and prevent flagging pre-existing
issues but AFAIU when I put patches in a series Sashiko then effectively
widens the scope of the regression analysis for each individual patch to
effectively everything the entire series, even when the patches are not
particularly related. This may not seem like it should be a big difference
but in practice it is as Sashiko is so good at identifying bugs.

This widening of the scope is particularly problematic here due to there
being many pre-existing issues in this subsystem and also many existing
issues even in other subsystems(i.e DMA subsystem) that then get
flagged when the regression analysis for each patch is actually being
done against the changes in the entire series.

> The point is you are "churning" out patches faster than we can review
> them, which implies that you are not actually testing them and they are
> being created by a llm, not a person :(

Avoiding this is exactly why I was isolating patches as much as possible
and not putting many of them in a series originally. It's significantly mor=
e
difficult to avoid Sashiko related churn when unrelated bug fixes are put
into a series due to how Sashiko works. It also greatly increases the
quantity of patches on the mailing list since I'm then re-spinning an entir=
e
series even if I'm just fixing one issue in one specific patch.

I actually was the one who added support to Sashiko for b4 dependency
resolution to make it easier to keep unrelated bug fixes more narrowly
scoped while still allowing for stacking of further changes that touch code
which has pre-existing bugs on top of smaller isolated independent fixes.

I don't know why you wanted me to combine the patches here into a series
when they didn't conflict and were addressing different correctness bugs.

I had carefully designed my original fix scoping and patch splits to isolat=
e
fixes and make them easier to review, combining them all like you asked
kind of broke a lot of that.

>
> Take some time off, relax, there's no rush here.
>
> thanks,
>
> greg k-h
