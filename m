Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347091;
	b=yqS02YJCzAIzu+khbDnK01fF8xv4BQcxe9PTWsTdEkJR5m+XgvBYz0lYNLVToIwrIfE7
	 kzrMaT8+GayKgoLbxVS+HA/HO26g+7W5UT7YhOdXx9yNGTnVVVVnsm/mQ0WaIWs6XCiEZ
	 Jfrsh013+Q+LdtKYPHwQ31WCLBRqXDeFkGwtg2Q1X/GPjokYh4xRlrDkZpYsLZeLsWmj1
	 BXXPw/e0s9Nf+Sq3IVzhwvUQAdIin621rvw4++mtrjwHBKGHj9Xj4zySidRYpq8qRxOfx
	 To+goTVa/aVpORTLKGo9fNd25CQMSEGKvxJQTsfh1Wr6bK4bOGutz2fZ7zsd72bgLag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347091;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Ne3pasZBduzkL7545qPh/ZeRewWql1uaJeVTQi4yXZU=;
	b=wqb/YZB3WWRfLu1F49MJfaVf6HW01FozNjUUDIBFu0cjmg50VHoFGfyiurQxLUJ2sS2N
	 Fp59S6ddCNjUT/h0Jrj8fWd8RhRBl+3tZL43msX1Db8r74U+t1SR/1NrkJp7S5rPnY3xS
	 tEEVgBtGsso7evo5pt/KPDhoqfRlHBs/AaIuERgcgtYMGXAilEXhrqUCk9eret8SJfJyM
	 eQYEeF1OAwXiyHqGOtnSIWAdBePUo/DMeTATOYEbowvE7+fVMj66wxIsHBjK8KRqJ5KGa
	 QX4mJ9exdWReByLR/4xx/4Oxyz7HtcjDt/8d1SZtbXJoe74K8fJuNInLtdzgiHcCqbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=nIrr9Hr+;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A49D606A322;
	Fri,  4 Dec 2026 01:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A49D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=nIrr9Hr+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Transfer-Encoding:Content-Disposition:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:From:
	Sender:Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Content-Disposition:
	In-Reply-To:References; bh=Ne3pasZBduzkL7545qPh/ZeRewWql1uaJeVTQi4yXZU=; b=nI
	rr9Hr+zo5peXO9oF6q7B0xjR+2nPWbqUZCI9Cmvu6NXAnfLnQKEH3hBYltqng41Z7YELRCQEEOX0d
	YgGidJ8+5GOOheMpIMH+TOVv69QMIcaD5Tag5OMQOBAdk6eaLQ+pxk5JlY3ISb6MJ0L6ugoR/8f4+
	bOZrP66tG7liBBY=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xZHvt-0038Ef-2A; Fri, 04 Dec 2026 02:17:53 +0100
Date: Fri, 4 Dec 2026 02:17:53 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Rosen Penev <rosenp@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>, Jason Cooper <jason@lakedaemon.net>,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 03/10] gpio: mvebu: Clear chained IRQ handlers on unbind
Message-ID: <765b6606-a22b-4a03-a308-f42336fef91f@lunn.ch>
References: <20261203205606.3905705-1-lee@kernel.org>
 <20261203205606.3905705-4-lee@kernel.org>
 <8d62ea51-d733-4720-b6ef-96ce81a3cbd6@lunn.ch>
 <CAKxU2N8KdVR34K7nM68D8m5UMHkE4bpsW4OkCfYJSAdGO2ns=A@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAKxU2N8KdVR34K7nM68D8m5UMHkE4bpsW4OkCfYJSAdGO2ns=A@mail.gmail.com>

On Thu, Dec 03, 2026 at 04:05:36PM -0800, Rosen Penev wrote:
> On Thu, Dec 3, 2026 at 2:11 PM Andrew Lunn <andrew@lunn.ch> wrote:
> >
> > On Thu, Dec 03, 2026 at 08:55:01PM +0000, Lee Jones wrote:
> > > mvebu_gpio_probe() installs chained IRQ handlers pointing to the
> > > devm-allocated mvchip structure, but neither sets suppress_bind_attrs
> > > nor removes the chained handlers on unbind.  Unbinding the device tears
> > > down mvchip->domain and frees mvchip while mvebu_gpio_irq_handler()
> > > remains registered.
> > >
> > > Register a devm cleanup action after installing the chained handlers to
> > > clear each bank IRQ handler before the IRQ domain, GPIO chip, and
> > > mvchip are torn down.
> > >
> > > Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell SoCs")
> >
> > Does this bother anybody?
> The issue is, Sashiko is enabled in most places. If not merged, it
> warns on other unrelated patches, preventing merging for small
> obviously correct patches.

I'm not saying it should not be merged. I'm just saying it should not
be submitted to stable. The stable rules say:

   It must either fix a real bug that bothers people or just add a device ID

I expect this patch to be merged into gpio-next, or whatever it is
called in the GPIO subsystem, and then into -rc1. That should stop
Sashiko complaining.

	Andrew
