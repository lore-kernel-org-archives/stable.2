Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797436907;
	b=pb6GcVRQqrSoW2bpApQ72JdXn5nL1eDazpfG+B1+eahxWydmBVbTFg5TTF9SjuWJgPjs
	 FxDGiQQpqsLBN1KEY4qEYmM+yfOdlglQ99eXK01mEp2/sVgWxLEUluUt+432a+h0NebPd
	 PXvWbYBWOzJv+kp6t5N1dpnXrwu4667G4NkKHesZOZK27YZKccHT/xsyE0vOcnNDKP+t4
	 23pxxSaD3XINdzS4+joMkPOjD99oH9VDm12P6ChL3ugcOcK5S+gnP9DeL/uyS8vAh8hW9
	 Ak8soH0mV1GdWB5l8qVUCOsD4AHZSbK+/f4I7Ilj9CcWqXODKO5sUp3PVtYKFSvqDTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fP8DmUcZB4BuKtilkYhEtmodtKPMFOk49bA5rGnQvHw=;
	b=HwxWCVbImzQ+ls4OpMQms6Og/fiNsHQnN9hJDiOfQtwrUX7Ei6XG7Q4rJmj09o59YOFZ
	 UF0ProcoyRdsndXCQlSMH/QN3gtcIxYPziiw1V3DeA7jcc/eIXj+3z4/sQvN+Y5AoXwQ9
	 YjNSetTas0kKukTAHPVfEjwTxWH/+89Y1RjyG7mvuPaMsrSfe62c1ryVDuYovL0nkOofM
	 J4Rf66m2YsJ+N6wz89Hus6koR1H119qGa7wAQIhylbWiJ2+36GwpAnTjpI4hd48LqMDHy
	 MMg8Zcr6DHbx+b8NS6dq7tJiCHf3Oa7a5AGgff1kEfITsqSqq/htPLJ87cpWcqrfKWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPDp72ar;
	arc=fail smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B739606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 16:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B739606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPDp72ar
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f0389a4086so1139722e0c.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:01:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797436906; cv=none;
        d=google.com; s=arc-20260327;
        b=gmAacNhcHdf6SbKP0vurqPzMcx5R6oBfrUqVWEHvSR5cVA3/EDsehI5Fjjuo2hijuA
         rOGD/g5loucIbdsXCkMED1U01F9TEM9K66yQ0RgJWf6EFNXEoNCzcZm76/XaxhTLnW0O
         z7dPvY2aTkyWXuWy2zJUel7LxeRe9vPFAJSNZIJPON1vaUARy8dNMg0M0TUFfc9Onx6N
         lk/ZccPgBs4cx4AsJDusEExkBVkIT89ArTyvgyGIS+pIIH3iaqtgWCeGkRs9Zy1OZHhE
         QdwY9pLWSjviJFdmLEMe7YNnI7zdWsVauHDfZi/Do7UE4tI//NQMGl5UH6QlcGRjoX6/
         uCTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fP8DmUcZB4BuKtilkYhEtmodtKPMFOk49bA5rGnQvHw=;
        fh=x7RBk0sNEAJrEsiZpJJgOuJqrMfpbuybluWB2xQEYjU=;
        b=j16K+0AKlWNHkCvAnTcz8Qbb7iTaW4rx7Ciku/IdvsKlTqin1oK8LWKTw4EWf9HE6l
         LfnRnnQavWmM4G2y734TibPCXJ3o5ORYowIOO0VHmAMCDDH7oz+03sS7FwBf9a185vsR
         k+4nzRRpvTPrdcWHfQUYszRsmBQpuvKUUBk85qaS67e/nk16r8FM4h1jrcPKXeS0DRcg
         tiwP4SCs1FdY5vc8WSJJORUavyCmnNpYoM4RueDZJa9vHm93QL85mmKXUdFzbpifRAba
         203ikigNtWDnYWM/4D4NEM3pUQbkOXZFy+MWNk6/+FkwtrH5jEasiDSqfKfzPDEt2JyL
         UVKw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436906; x=1798041706; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fP8DmUcZB4BuKtilkYhEtmodtKPMFOk49bA5rGnQvHw=;
        b=lPDp72arDPsYfDz35vmocUpvLN9jDVnHzFzkuDT7G0r3RH5zZ2kXnTpeQyP+9l+61Y
         P2JzkNOrnW7lf4sI4kAc6KkzLoa+mk49eJSx3IPxm5GpcShy9+2HvG740PtJEOoDKF9Y
         qK/m6gTemCn7jtQhW4aXlCz9TzynS4LzbHnnNJCLwHbpgLRJbxmVBYQLEyEkxAEqbyIP
         X5Ru6B22TDqwEN+IwC7ooBUXIVOCTmOpb9D4lzvYrKa37NRpOOCWl76zDO5b/kVRplaw
         wKJrGS/t2aKk7K3DxVw6s1APyApH2quIEEe98ODwLgytn/U2/Y5C3+owk0abXW8r/du2
         NTOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436906; x=1798041706;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fP8DmUcZB4BuKtilkYhEtmodtKPMFOk49bA5rGnQvHw=;
        b=A7qZ46Y5OK2NwHVjilyuCmgF3DgaTNMAMTJ1aSkr+EN1HlelC/Z2dAel4iD2v85u94
         G7xYnlSvt8NnNlLfV1Jy8hDxmNJobYNMDU2g4oTT0CWePmUJ1aiWA9VQYr2Sjw5r6gtx
         HDgXNAT65umNYzVmYLD+yqeJRkY8Vv01FyZxed8yj0yjuKDigY5wFced9vP7xGT2xaOP
         1DZKo/vHvt1/9PKiVgKncUm2k61yarpFqGwiPyEoNfvTQQXQVen3EBLAy92QprqWeFaM
         TpMlZUA7rGftV0LjeGaF4GsizY2kOXYLzjw3l0GHnS5nxfexBMeUmwn2x2qP6xmuutUg
         bZLA==
X-Forwarded-Encrypted: i=1; AL+hErEa41KWD6hAAl/aoxS7Ni0iF0BFnSGiJYy+8LKORmcDAdUIl5jHTc5hO7Nza+vryPtpRuTZDxc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1VaQopY+tYvvmpjf65F20Qt5kCJS3ym1Lcj4+/xnnBjDwD1wZ
	mrLWk+WOt/9uPLuqgmHlyEeVtFhH/La9ma3hWgd6Gw2oBPsFH83J7sUem205znqLNIFajssK+P4
	rIRNQe87GnsovjITXX6ZLVA671WlODV0=
X-Gm-Gg: AZFdTZcJxkQ+HnyuYXuQtADBlWJ6PEDhX+RzvXXxiGaaNPLibuRJ8giYLIkute0abzb
	jq7gyf7tLcceM8f+cONpPuaos6KumV9907TMcPlGq+V7Qj31oEsp0dYeQFoewQ0wpb5n8aOnElV
	krY0Gn2ju39C888OCYFYhuohkIQg06mGGAE2AR82SgBYe25qgiHEZc31Tk4oiIHyasYOYFqECN4
	P8K8NHKQrvnjTCpdqVO1twkLJrtSQeJpmCEjYohBruiAUt/TLEwCwnYgct39RQV5YJUuEPMLTRh
	6zWX4Sc0Br1OnSKBgFhqU7kTLjKikumx3vjLQ90WGhYX8eTfkgNVvdxl0HmR3HeVxqiwA2DfRnF
	9qTubzxp71mpBL10g9uKB/3FSGTOn17xL4qp/XaD8Le3HA5G4bTCWUfgEdX1Sg7jaM3GEJMMDcd
	TBmFKGo3+KbNtM/w6U5NA3VacYrYe6DZ/aVIqqy7/lS5H4rBK91gsza3XL6WwwJS9r0v/Bsv3Bo
	tNe6w29MnmBBPpBlAacHDVOvPJy/ml0IzeSTgadjI5p54CukLYY
X-Received: by 2002:ac5:c76e:0:b0:5f0:2897:6e96 with SMTP id
 71dfb90a1353d-5f1ab6ad8b0mr1690982e0c.19.1797436904647; Wed, 16 Dec 2026
 08:01:44 -0800 (PST)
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
In-Reply-To: <2026121609-stinging-audio-9594@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 09:01:33 -0700
X-Gm-Features: Aa3M54qq5IDsMjV5-nj5Mez5-tct7hG5Y5C8uskmpAssi16BHCmswyltIa5GpGs
Message-ID: <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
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

On Wed, Dec 16, 2026 at 5:52=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Wed, Dec 16, 2026 at 10:45:43AM +0200, Andy Shevchenko wrote:
> > On Tue, Dec 15, 2026 at 07:26:37PM -0700, James Hilliard wrote:
> > > This series combines eight previously posted 8250 submissions and
> > > applies directly to tty-next.
> > >
> > > Patches 1-5 prevent a reused port from calling the previous driver's
> > > divisor or RX trigger handlers and fix baud rate changes on busy
> > > DesignWare UARTs.
> > >
> > > Patches 6-8 serialize Intel MID receive timeouts with DMA completion,
> > > account for dropped input and fall back to PIO if DMA setup fails.
> > >
> > > Patches 9-10 program the Renesas RZ/N1 UART with the length of the
> > > current DMA block, including when the transmit buffer wraps.
> > >
> > > Patch 11 accounts for completed transfers and stops DMA callbacks
> > > from restarting a closing port. Patch 12 lets serial core shut down
> > > OMAP ports on removal so shutdown cannot race the first open.
> > >
> > > Patches 13-15 keep software RS-485 direction changes in sync with
> > > the transmitter across timer expiry, DMA flushes and live changes
> > > to the port configuration.
> > >
> > > Patch 16 blocks late TX starts during shutdown, honors the RS-485
> > > post-send delay and releases the transmit runtime PM reference.
> >
> > It's already like 20 versions of this series and still counting...
> > You need to do something on your side to make sure one of them is
> > kinda stable. Before doing that there is no sense even look into
> > them.
> >
> > FWIW, last 5+ version of the series I just dropped from my mailbox
> > without even looking into them (and yes, I was right to expect more
> > to come).
>
> Yeah, frankly I'm just ignoring these as it seems like nothing is being
> tested locally and they are using us for a CI service for some reason.

I have been testing with local sashiko runs as well, but it doesn't
seem to always match up well with the public version running on the
list, that could be due to different model configurations though.

> Perhaps a LLM gone rogue?

You asked me to combine many of the patches into a single series which
seems to have made the sashiko bot more prone to picking up additional
pre-existing issues in surrounding code. I had kept patches split up before
to narrow the scope of the issues sashiko picks up.

There also seems to have been some change recently which greatly
increased the amount of issues sashiko seems to flag in general so
patches that weren't previously getting flagged all of a sudden started
getting flagged with new issues.

>
> {sigh}
>
> greg k-h
