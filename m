Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932253;
	b=H7emIUgr1Gb80aXF7VE+uXTjPmoxSF1/ge+GtIAS7e23joLvNSsLEaj+MYPviFVHos6F
	 Zg9pWkocWFGoIRV6Cd5dBjFmWcBYcngFoNvwwaBgjjKXyiYpTxILOFd2HJWrFecNTEVmG
	 B6Qr4XvMszoBkgIUnBMxQwfmVvzbAkWaGUs52GTEix87non8RdC5UoKzTjAt8GZRmBw8V
	 vxFb4tYr5xeVOjFGIB55WY2oiSPI1y1o2UsVOGbwyGqpunKjroCFZh1TF4A/pXBHLPYaH
	 1MQdLu9/jit1323zpc219GyzALqyuFdq/YBlFtIJCYFyFL8GKtXvRFE0vk7WILeDt9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932253;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=6BqAbcwoGUXhNrrm055PBcYluGBzYq0A3kMRIRi0aqk=;
	b=PNVxQHQmvGRUPCnEFPye2y3+Kvyy+9h+L9wpMg6quBjzBfjMRF0thM9zK7Ns684Y0Ey7
	 0VGChH4R8gX+u42uMa2Mtg1egwbl5X2raNLztjDR0vrM8E8xeR52bekm8ykAzUoLGLT2z
	 0S+ysyS2aRgnBWVC1lO+W4us1aT033FAemVjS4hN4Kvi/hrtVQB0mNYfonwur3vaKof7b
	 jfjCy+wuM9XANJeHPkX4hEO3MRUz7RPhsYhGIedPP3ggQKSNvqKqkPu7r18lX3MR8VSJG
	 MaEnTG1LXpNTCHiWX/j8R647/tKXDCmShZrLh1VbUqrj0ODaKJm6UbEGtAxlBidUpqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvNNiXtp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995F7606A31A;
	Thu, 10 Dec 2026 19:50:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvNNiXtp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E252F1F0092B;
	Thu, 10 Dec 2026 19:50:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932253;
	bh=6BqAbcwoGUXhNrrm055PBcYluGBzYq0A3kMRIRi0aqk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jvNNiXtpW4SRcQSWVSfnXeN9b5ZUJOcLBLShuZu2nfnfOsuUSu0Y1SpY2ZQOpPLbA
	 6KsdbBdygajWI2KzKw8XBFHSkt5qUwCulkXISrq7iNASGMkemTcEw2D+xQCwldaaTq
	 pMqrQRpIyzcmXcYXOHGeHhypfkuoaWDquK7AY3dBtmaVPj582FSn4e8EcOxlbcCN25
	 JhxguRFTjWdnuVRGaO6d94rkX9B9eg3nC7DUxmekWDwQuH6+oWBqLOBbyOBG05bP0N
	 jqwnDlHwExFUuSIr7MZeMuNEADmeGv7kQVP4wEw+4rWJZ2Fhl8B3BuKKF5XXybX6z+
	 YIZa0WwMxSLyg==
Message-ID: <291bb21a-3a96-4587-a04d-56051da98343@kernel.org>
Date: Thu, 10 Dec 2026 13:50:52 -0600
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Content-Language: en-US
To: Michal Pecio <michal.pecio@gmail.com>,
 Philipp Plocke <philipp.plocke@delta4.net>
Cc: mathias.nyman@intel.com, gregkh@linuxfoundation.org,
 linux-usb@vger.kernel.org, rishabh.jain1198@gmail.com,
 regressions@lists.linux.dev, stable@vger.kernel.org
References: <323f7fe3-6fbf-45ed-8665-313753e45dd6@delta4.net>
 <20261210204623.0092a2a2.michal.pecio@gmail.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261210204623.0092a2a2.michal.pecio@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 13:46, Michal Pecio wrote:
> Hi,
> 
> On Wed, 9 Dec 2026 21:39:43 +0100, Philipp Plocke wrote:
>> Hi,
>>
>> since commit 555040535119 ("usb: pci-quirks: always assert xHCI OS
>>
>> ownership", v7.4-rc4, backported to the stable trees, e.g. 6.12.120
>>
>> as 1ea683080998), "poweroff" on an AMD B550/Cezanne machine no longer
>>
>> powers off: after the shutdown completes, the machine resets and
>>
>> boots again, without any wake event.
> 
> Not sure what you mean by this, the whole thing looks like potentially
> a spurious wakeup problem, doesn't it?

You might even see in the next boot a message confirming the reset 
reason with this.

# sudo dmesg | grep "Previous system reset reason"

> 
>> Hardware:
>>
>> - Board: ASUS TUF GAMING B550-PLUS Rev X.0x, no BMC
>>
>> - BIOS: American Megatrends Inc. (AMI), version 3621, 01/13/2025
>>
>> - CPU: AMD Ryzen 7 5700G (Cezanne, 8C/16T)
>>
>> - xHCI controllers: PCI 01:00.0 [1022:43ee], 06:00.3 and 06:00.4
>>
>> [1022:1639]
>>
>> Results (headless KVM host, all guests stopped; self-built kernels
>>
>> use the Debian 6.12.121 config with olddefconfig):
>>
>> - v6.12.119: powers off cleanly, host stays off
>>
>> - v6.12.120: resets instead of powering off, boots again
>>
>> - v6.12.120 with 1ea683080998 reverted: clean power-off, 2/2 runs
>>
>> - v7.4-rc6 (mainline, self-built): affected, resets
>>
>> - unbinding all three xHCI controllers from xhci_hcd via sysfs
>>
>> before "poweroff": clean power-off, host stays off
> 
> Isn't it enough to unbind only some (or one) of them?
> Isn't it enough to disable wakeup on the affected controller(s)?
> 
>    echo disabled > /sys/bus/pci/devices/0000:xx:00.0/power/wakeup
> 
> Or do they actually need to be halted to trigger this bug?
> 
> Also, if reverting 555040535119 or its backports helps, I suppose we
> could try clearing the OS_OWNED bit in xhci_shutdown() - see below.
> 

The below matches exactly what I would think makes sense too for this 
problem, thanks.

> Regards,
> Michal
> 
> ---
> 
> diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
> index 2bc9f71effb6..19531c2c4bd6 100644
> --- a/drivers/usb/host/xhci.c
> +++ b/drivers/usb/host/xhci.c
> @@ -749,6 +749,8 @@ EXPORT_SYMBOL_GPL(xhci_stop);
>   void xhci_shutdown(struct usb_hcd *hcd)
>   {
>   	struct xhci_hcd *xhci = hcd_to_xhci(hcd);
> +	void __iomem *base = &xhci->cap_regs->hc_capbase;
> +	int ext_cap_offset;
>   
>   	if (xhci->quirks & XHCI_SPURIOUS_REBOOT)
>   		usb_disable_xhci_ports(to_pci_dev(hcd->self.sysdev));
> @@ -777,6 +779,17 @@ void xhci_shutdown(struct usb_hcd *hcd)
>   
>   	spin_unlock_irq(&xhci->lock);
>   
> +	ext_cap_offset = xhci_find_next_ext_cap(base, 0, XHCI_EXT_CAPS_LEGACY);
> +	if (ext_cap_offset) {
> +		int val;
> +
> +		val = readl(base + ext_cap_offset);
> +		xhci_info(xhci, "USBLEGSUP %08x\n", val);
> +		writel(val & ~XHCI_HC_OS_OWNED, base + ext_cap_offset);
> +		val = readl(base + ext_cap_offset);
> +		xhci_info(xhci, "USBLEGSUP %08x\n", val);
> +	}
> +
>   	xhci_dbg_trace(xhci, trace_xhci_dbg_init,
>   			"xhci_shutdown completed - status = %x",
>   			readl(&xhci->op_regs->status));

