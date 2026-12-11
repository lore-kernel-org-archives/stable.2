Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948513;
	b=AJaBuonRVj1ZTJXqR/BE8bYDGUqEu9FBPYPRCEbpyjk5pqmBMSAK0oPQbXX6YmTsBoNb
	 J++tTnjj1s77DeIuJvHJZeHkrVgcLvodFr4f5KI1B4uO4zHBrg9e4S+gXoruddBHwYBqP
	 OXl/mX7PZr2F7OMpSPpm6vyRCO7NN9VHx8n1orrqHupZ+X6yz5LNhakwhsvwgevDooHsd
	 gz9o4Ow9i8xs/x8edb1XK8jHsczDmmv4COPgok1hrpY3odQLROIYtTfW2SKRxjH9Tq5z6
	 elgAizlWoTIzDXhMxURmigHjMWJ/J6wmmz84C8IdORHwi0XXVqgvkoJ8xsbTEYuoAag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948513;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=j+CXEqm9/sFALD3dYSAmVkpdO0WA2G/KCbtqG+vkkvE=;
	b=RwuD44rJd72aHdSeE4x3MOVy3iDfYHa8Vu2A0fUS7p2zFUy8y/DmbZVaV+6EUxkV6QoX
	 9ybLCVtHXSWUYKZshUIhGdesLINW6xUJGb+5zkQU0p0WZxtz4crAWmy9QjUGd826D2qoK
	 Pzn4h5jMI70Lef+TVpoi6lSFElt6Ykzz97h+J1mGcsspoj14KSe9te3uU+suh1Tb01YLj
	 u4fovRj2d0PaApaBszj3E5O8dr9IYfxzfsEDuvp9IYEfDR5h5MyNMoz6WsRE5HRTSkOps
	 GAk2zxGcn8Eka746ICe7lUwuRGXSIvvMpJL8KDZQZSgSns/PwMkAVwTLkggyBkjxP2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tdf7ObiT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F29606A31D;
	Fri, 11 Dec 2026 00:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tdf7ObiT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 983AB1F0092B;
	Fri, 11 Dec 2026 00:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796948513;
	bh=j+CXEqm9/sFALD3dYSAmVkpdO0WA2G/KCbtqG+vkkvE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Tdf7ObiTVWdBDlrpHTlPSMHt8LOfRlWNdbJSISypGVVVdbXyQvXEN1WrUy/JZbEXM
	 4i7h2ZzMfvB8x73eNa153D47aRPMSbR0UFCrSVshDs0xZUgXVcebC8EVy2BkKHJW+f
	 CwbrqdGjArSjD1+fVSS414ARXmmU1Dm8C88GzedgFkSCP7miCwxK4AHoo9bsSHjNdq
	 kG/PGaqz1eUurPCyAkW/KhxFJNi1vwPuF37oTX4NU2CRoLHlZu4nzw9SCUpJZoWVwQ
	 goVQByWy2KQjTmLOWpwOdzMK3pO8Je58CTsxoZK+R7KMo6fjuDTkZ/88ctwjY+Yxjk
	 B6MMv+4AdwDcQ==
Subject:
 Re: [PATCH net] net: wan: pc300too: request irq after the ports are set up
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: khc@pm.waw.pl, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Fri, 11 Dec 2026 00:21:52 +0000
Message-ID: <179694851211.3148.9563199201360939111@kernel.org>
In-Reply-To: <AF615ABC-67A9-4961-AE7D-53EA4BC02465@stu.pku.edu.cn>
References: <AF615ABC-67A9-4961-AE7D-53EA4BC02465@stu.pku.edu.cn>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 (2) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new register_hdlc_device() failure path in
  pc300_pci_init_one() (drivers/net/wan/pc300too.c:458-463) brings back…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  drivers/net/wan/pci200syn.c has the same probe-ordering NULL…
- [High] This problem wasn't introduced by this patch, but card_t
  declares the IRQ as 'u8 irq;' (drivers/net/wan/pc300too.c:99).

--

net: wan: pc300too: request irq after the ports are set up

This patch moves request_irq() in pc300_pci_init_one() after the port
setup loop, so sca_intr() cannot run while port->card is still NULL.
register_hdlc_device() moves into a second loop after request_irq().
The failure paths clear port->card for unregistered ports before calling
pc300_pci_remove_one().

> diff --git a/drivers/net/wan/pc300too.c b/drivers/net/wan/pc300too.c
> index a91564e53caa6..131be703807f7 100644
> --- a/drivers/net/wan/pc300too.c
> +++ b/drivers/net/wan/pc300too.c

[ ... ]

> @@ -448,9 +440,25 @@ static int pc300_pci_init_one(struct pci_dev *pdev,
>  			port->iface = IF_IFACE_V35;
>  
>  		sca_init_port(port);
> +	}
> +
> +	if (request_irq(pdev->irq, sca_intr, IRQF_SHARED, "pc300", card)) {
> +		pr_warn("could not allocate IRQ%d\n", pdev->irq);
> +		for (i = 0; i < card->n_ports; i++)
> +			card->ports[i].card = NULL;
> +		pc300_pci_remove_one(pdev);
> +		return -EBUSY;
> +	}
> +	card->irq = pdev->irq;

[Severity: High]
This is a pre-existing issue, but card_t declares the irq field as u8:

typedef struct card_s {
	...
	u8 irq;			/* interrupt request level */
	...
} card_t;

request_irq() registers the handler on the full unsigned int pdev->irq.
card->irq keeps only the low 8 bits.

pc300_pci_remove_one() uses that truncated value both as the "irq was
requested" flag and as the free_irq() argument:

	if (card->irq)
		free_irq(card->irq, card);

If pdev->irq is a multiple of 256, free_irq() is skipped. For other
values above 255, free_irq() gets the wrong irq number. It warns, and
the real action stays installed. Irq numbers of 256 or more are common
with irq domains on arm64, or on x86 servers with many IOAPICs.

In both cases pc300_pci_remove_one() then iounmaps scabase and calls
kfree() on card.

Can this leave sca_intr() registered with a freed dev_id (and, after
rmmod, pointing at freed module text)? The next interrupt on the shared
line would then run on freed memory.

The new register_hdlc_device() failure path relies on
pc300_pci_remove_one() releasing the irq through card->irq, so it
inherits this.

Also, dev->irq now takes pdev->irq directly. The netdev therefore
reports a different irq number from the one the driver frees.

pci200syn.c has the same u8 irq field in its card_t.

> +
> +	for (i = 0; i < card->n_ports; i++) {
> +		port_t *port = &card->ports[i];
> +		struct net_device *dev = port->netdev;
> +
>  		if (register_hdlc_device(dev)) {
>  			pr_err("unable to register hdlc device\n");
> -			port->card = NULL;
> +			for (int j = i; j < card->n_ports; j++)
> +				card->ports[j].card = NULL;
>  			pc300_pci_remove_one(pdev);
>  			return -ENOBUFS;
>  		}

[Severity: High]
Does this failure path bring back the NULL dereference that the patch is
fixing?

By this point request_irq() has succeeded and card->irq is set, so
sca_intr() is live on the shared line.

The loop clears card->ports[j].card for the failed port and every later
port. Then pc300_pci_remove_one() does:

	for (i = 0; i < 2; i++)
		if (card->ports[i].card)
			unregister_hdlc_device(card->ports[i].netdev);

	if (card->irq)
		free_irq(card->irq, card);

When i == 1, unregister_hdlc_device() on port 0 can sleep before
free_irq() runs.

pc300too's get_port() only checks n_ports:

#define get_port(card, port)	     ((port) < (card)->n_ports ? \
					 (&(card)->ports[port]) : (NULL))

So sca_intr() still gets a non-NULL port whose ->card is NULL. If ISR0
has bits set for that port, the handler goes through:

sca_intr()
  disable_intr(port)
    sca_inl(IER0, port->card)

That loads card->scabase through a NULL pointer in hardirq context.

sca_init_port() has already enabled RX DMA and DIR_EOME on both channels
by then. The port that failed to register can therefore have ISR0 status
pending.

With CONFIG_DEBUG_SHIRQ, __free_irq() also calls the handler once more
for IRQF_SHARED, after ports[j].card has already been cleared. That
makes this deterministic.

Would it be safer to call free_irq(card->irq, card) and set card->irq to
0 before clearing ->card? Another option is to track registration in a
separate field instead of the pointer the handler dereferences.

[Severity: High]
This isn't a bug introduced by this patch, but drivers/net/wan/pci200syn.c
includes the same hd64572.c. It appears to have the same probe-ordering
problem.

pci200_pci_init_one() requests the irq before sca_init(), and before the
port loop sets port->card:

	/* Allocate IRQ */
	if (request_irq(pdev->irq, sca_intr, IRQF_SHARED, "pci200syn", card)) {
	...
	card->irq = pdev->irq;

	sca_init(card, 0);

	for (i = 0; i < 2; i++) {
		...
		port->card = card;
		sca_init_port(port);
		if (register_hdlc_device(dev)) {
			pr_err("unable to register hdlc device\n");
			port->card = NULL;
			pci200_pci_remove_one(pdev);
			return -ENOBUFS;
		}

card comes from kzalloc_obj(), and pci200syn's get_port() does no
checking at all:

#define get_port(card, port)	     (&(card)->ports[port])

Can sca_intr()->disable_intr() dereference a NULL port->card there in
the same way? This could happen in the window after request_irq(). It
could also happen in the register_hdlc_device() failure path, which
likewise unregisters before free_irq().

The commit message mentions a static analysis of probe() ordering, but
it does not cover this second user of sca_intr(). Should pci200syn get
the same fix?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/AF615ABC-67A9-4961-AE7D-53EA4BC02465%40stu.pku.edu.cn
