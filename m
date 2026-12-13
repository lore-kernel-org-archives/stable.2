Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797133730;
	b=q/8Fsf6hNLJ0oK048lrZ9fnC+qp9dL0fhE+ufUJd7oCDkxQEtsQmCjmQ9xg2PBnXa2y7
	 ZW74/He94gNvXWQ63ubjxgZNjNXbkutoXCESGCbQmkCtJcBYQBlEyAia09Hp0szILnrSr
	 VyzuxJh7Eza+eSxHtoytnQi+z9vnjCsKYLphb0u9VffRItaJyhVbY8UbFbbl0KdEYn0xf
	 FKSgDt24Bfogl9E5oX/EmFM+dT/lcXAnuSIFuOoF1WFeNmqFNhaepcI0ocVPBMy1lLp+T
	 nkemix5UofpUvjC3+d4v6dgsp6qX7AM6lQpkpBgnn+8u4cLMmY/tRN0w+2Im33nTuJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797133730;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=f0QaX3QdqW/qihpZuG+wTZMManDZTUG8r+JLAAhlvpo=;
	b=WN9rCqdiFdJAGz5GqsGC5XJV/j94TUKN9OMIgKpLRRqFvqKtn0gyP48jsG5UHCY/Y3Tx
	 ydY6QM162yxAhikE2WHFs1QzXjrozJDeoAz123LF4BICJ6V2piVWsTBErpbWC2hzvdFd2
	 CJR9rXSF6yPVx8rmBz3afa8vD+sZ4Khy+q1hut930u4IiKpOphVDLJh01imF/FHSE07CE
	 wZ2f23EFbqTOCJ2N/82fJYB9MwXDmr816blPwsq/O4omdxGgPtNfBLvn2N+Z1L8+/WGrV
	 s3PzWNIDlM+T3nTC8r1iKOhymwxfyo7OLuoUdeYQPJW+o0YOR5aVKk5nC3smjq7UhSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4Qivrke;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3F9606A327;
	Sun, 13 Dec 2026 03:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4Qivrke
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 922141F00936;
	Sun, 13 Dec 2026 03:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797133730;
	bh=f0QaX3QdqW/qihpZuG+wTZMManDZTUG8r+JLAAhlvpo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Z4Qivrkevppx/eUyysshJX+LUL8xa5ztL38T0wNWpG2eon+EbTwK+3Vvp8+JEsk1c
	 sGKcs4C2NfgWmdEzZ+Zw8AhfuwvZCvoJEXTwwA/dLmmnZC+pGdQD3VaxJGRVUYqZFL
	 7X7I3okFThxpJnUoHOFxdOigYLOBMtfqYtZiQxDQlofS12/dFsLjLJwPeq71U6rb3U
	 FRKnm6DtmaeJSWvkKwArjBTiYCXAXMo+BXcMtbZ7c721cINXN+7PumX2BEBtryRjia
	 AKeVTgyF1DPBXmpvPJN8gov8+z+Rbm6w9SnqhiRPlKnPR3DYoFTktJ+4ZsWVP1hKpv
	 k0+WfMLcl/aSw==
Subject: Re: [PATCH net] net: tulip: fix NULL deref on early open during probe
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-parisc@vger.kernel.org, u.kleine-koenig@baylibre.com,
 stable@vger.kernel.org
Date: Sun, 13 Dec 2026 03:48:49 +0000
Message-ID: <179713372904.3136.10889902086281049142@kernel.org>
In-Reply-To: <20261212034142.2876402-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212034142.2876402-1-yuanfuxie@stu.pku.edu.cn>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.

--

net: tulip: fix NULL deref on early open during probe

This patch moves pci_set_drvdata() and the tp->link_change selection in
tulip_init_one() so they run before register_netdev(). The aim is to stop
tulip_open() -> tulip_up() -> tulip_set_wolopts() from seeing NULL drvdata
when the interface is opened right after register_netdev() returns.

> diff --git a/drivers/net/ethernet/dec/tulip/tulip_core.c b/drivers/net/ethernet/dec/tulip/tulip_core.c
> index a7200eb66594d..8d2dc22850a56 100644
> --- a/drivers/net/ethernet/dec/tulip/tulip_core.c
> +++ b/drivers/net/ethernet/dec/tulip/tulip_core.c
> @@ -1690,12 +1690,19 @@ static int tulip_init_one(struct pci_dev *pdev, const struct pci_device_id *ent)
>  #endif
>  	dev->ethtool_ops = &ops;
>  
> +	pci_set_drvdata(pdev, dev);
> +
> +	if (tp->chip_id == PNIC2)
> +		tp->link_change = pnic2_lnk_change;
> +	else if (tp->flags & HAS_NWAY)
> +		tp->link_change = t21142_lnk_change;
> +	else if (tp->flags & HAS_PNICNWAY)
> +		tp->link_change = pnic_lnk_change;
> +
>  	i = register_netdev(dev);
>  	if (i)
>  		return i;
>  
> -	pci_set_drvdata(pdev, dev);
> -

[ ... ]

> @@ -1707,13 +1714,6 @@ static int tulip_init_one(struct pci_dev *pdev, const struct pci_device_id *ent)

[ ... ]

>  	/* Reset the xcvr interface and turn on heartbeat. */
>  	switch (chip_idx) {
>  	case DC21140:

[Severity: High]

The commit message says this puts "everything the open path touches" in
place before the device becomes visible. Does that hold for the hardware
state?

After register_netdev() returns, tulip_init_one() still programs the chip
in this switch, and then snoozes it:

    /* put the chip in snooze mode until opened */
    tulip_set_power_state (tp, 0, 1);

Suppose tulip_open() -> tulip_up() runs in the same window this patch
targets. tulip_up() wakes the chip and starts DMA:

tulip_up() {
    ...
    /* Wake the chip from sleep/snooze mode. */
    tulip_set_power_state (tp, 0, 0);
    ...
    iowrite32(tp->csr6 | TxOn, ioaddr + CSR6);
    ...
    tulip_start_rxtx(tp);
    ...
}

The probe thread then runs this switch. The DC21142 case also covers the
QEMU 1011:0019 device used for testing:

    case DC21142:
        if (tp->mii_cnt  ||  tulip_media_cap[dev->if_port] & MediaIsMII) {
            iowrite32(csr6_mask_defstate, ioaddr + CSR6);
            iowrite32(0x0000, ioaddr + CSR13);
            iowrite32(0x0000, ioaddr + CSR14);
            iowrite32(csr6_mask_hdcap, ioaddr + CSR6);
        } else
            t21142_start_nway(dev);

The other cases also write CSR6:

  - MX98713/COMPEX9881 write 0x00000000.
  - MX98715/MX98725 write 0x01a80000.
  - LC82C168 rewrites CSR6/CSR12 and resets tp->nway/tp->nwayset.

None of these CSR6 values has the Tx/Rx start bits set. Wouldn't that stop
Tx/Rx DMA on an interface that is already up?

t21142_start_nway() also rewrites tp->csr6, dev->if_port, tp->nway,
tp->mediasense, tp->nwayset and tp->lpar without holding tp->lock. Could
that race with the media timer and the link-change interrupt path, which
tulip_up() has already started?

The final tulip_set_power_state(tp, 0, 1) then sets CFDD_Snooze in config
space on HAS_ACPI chips, DC21142/43 among them. That undoes the wake done in
tulip_up().

The interface would then be IFF_UP, with its queue started and its timer
armed, while the chip is stopped or snoozed. That would lead to Tx watchdog
timeouts and no Rx.

Would it be better to move register_netdev() to the end of tulip_init_one(),
after the xcvr reset switch and the tulip_set_power_state(tp, 0, 1) call?
That would also cover the drvdata and link_change ordering, so the
individual lines would not need to be reordered.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212034142.2876402-1-yuanfuxie%40stu.pku.edu.cn
