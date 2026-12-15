Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328108;
	b=sQOTFSF9mXoUPHUVzbMbknF2oZMVJrqTwtpUSxm2H655uH3vXRdUdgTmyunS0vdxb30D
	 fuGgIHampKLDbDihmrCYkbr8YwjSViHaoYm/vrvbeEESZQHf2IzILhfmJViXq/xe4beeR
	 piaE/2k+GeXhy38ooFMKRqLDXckaTdoojqi4aIFR/KARuNOpGQki/VLh43DbbaT4h76kG
	 jaWGMzXyc3T6hScOA7i+QRjpHS0FRogiilCzIxWr7xTgwcKufOgN4KdSxMA5jyF9YVBwL
	 FVw/RpOLO58HuUJIES1AmKDIQLNJ2izLo+34HA/9J6qoifDJQjFH0P1HiT8870G73GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328108;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lg4/E9gY8ep+7wG7zA/oI3yl84lSOnZNVLHsVWlmujE=;
	b=Y8SISI9u+QXWkbn+ZTzQeTUvD0dREqQooZkEbKnJxilxA6jY5TZbiBnQwaMOvpUl4MDc
	 tR9dQkiBbOkVDiHHcyGmgLFL3G602+BARoXI16BNiz1L+DmbrAkjw7wnvVG0mEjLnPFkB
	 GZmcikfg4H0mLXka1IgPnI0zqziT5i5BPe5F3fi5ThMaQR44LH5K49XWY6eYYOtJF/NVU
	 etzNrsBNmEqFJM+mRN7MuYyIPQDwj5HgLd67UIS9jrASpSaNcR8kpARNX4cAkOjkL3XoL
	 FQPWUyZTfa60Fw+6rYg66XXezBDtyoNnsGZu7PjCegVywT4a7ujNX0Sr0xxksbWoITQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LV4Na30p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E96606A339;
	Tue, 15 Dec 2026 09:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LV4Na30p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D20AB1F01566;
	Tue, 15 Dec 2026 09:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797328107;
	bh=lg4/E9gY8ep+7wG7zA/oI3yl84lSOnZNVLHsVWlmujE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LV4Na30pWjTWhvj9FU8Q6FbXqCHSyWZ7QD9EY0Y06oJw8ZyeRE5BRcUrNHo1n/DC7
	 +b2Ip8TLcO67IL8EFVQTFGO8iB4pF524nww5dGtnQ1XO50ddKigaNKTDvwdk3VUYdj
	 0HKN310rWMJHcaLjUwkE7WcFMKvRiWXEIYVp9kUPHpFvIJJftPeAFUc99Id0D2B2cg
	 NDGvvbWqAbV/m8IHUnL4GVgTF+5M5t4h+KVTVllMirPqV4GyawCNaysEaz4ITkLyPw
	 JdHd550A0VVliaWN/ZWViC6sS1ptoo3L/wYrLaDr5sKt1vze1Xnt3GBCjaK6Ds7psE
	 vn5Y4s9dpgr1w==
Subject:
 Re: [PATCH net] igb: initialize PTP before publishing the clock device
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 andrew+netdev@lunn.ch, richardcochran@gmail.com, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Date: Tue, 15 Dec 2026 09:48:26 +0000
Message-ID: <179732810639.3136.4803964593818924933@kernel.org>
In-Reply-To: <20261211092035.561022-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211092035.561022-1-yuanfuxie@stu.pku.edu.cn>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Use-after-free / page fault from ptp_overflow_work that is never
  cancelled when CONFIG_PTP_1588_CLOCK=n.
- [Medium] When no PHC is registered (ptp_clock_register() failed or
  returned NULL), ptp_tx_work can now be scheduled but is never…
- [Low] The 'added PHC on %s' message now logs the PCI device name
  instead of the interface name.

--

igb: initialize PTP before publishing the clock device

This commit moves igb_ptp_init() ahead of register_netdev() in igb_probe().
Inside igb_ptp_init(), the lock, work items, timestamp config and
igb_ptp_reset() now run before ptp_clock_register(). This closes a window
where /dev/ptpN callbacks could see uninitialized state. The overflow work
is now cancelled if registration fails, and igb_ptp_stop() is added to the
err_register unwind path.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index 131df3e09ba14..4302aeb38380f 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
> @@ -3535,6 +3535,9 @@ static int igb_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
>  	 */
>  	igb_get_hw_control(adapter);
>  
> +	/* do hw tstamp init after resetting */
> +	igb_ptp_init(adapter);
> +
>  	strcpy(netdev->name, "eth%d");
>  	err = register_netdev(netdev);

[Severity: Low]
This isn't a bug, but igb_ptp_init() now runs before the "eth%d" template
is copied and before register_netdev() assigns the interface name. At this
point netdev->name still holds the value set earlier in igb_probe():

	strscpy(netdev->name, pci_name(pdev), sizeof(netdev->name));

So the message in igb_ptp_init():

	dev_info(&adapter->pdev->dev, "added PHC on %s\n",
		 adapter->netdev->name);

will print something like "added PHC on 0000:01:00.0" instead of
"added PHC on eth0". On the new err_register path, the "removed PHC on %s"
message in igb_ptp_stop() also prints the name of a netdev that was never
registered.

Could this message be printed after register_netdev(), or log the PHC
index instead?

[ ... ]

> diff --git a/drivers/net/ethernet/intel/igb/igb_ptp.c b/drivers/net/ethernet/intel/igb/igb_ptp.c
> index 638d8242b66bb..85b0df5b71d67 100644
> --- a/drivers/net/ethernet/intel/igb/igb_ptp.c
> +++ b/drivers/net/ethernet/intel/igb/igb_ptp.c
> @@ -1378,27 +1378,29 @@ void igb_ptp_init(struct igb_adapter *adapter)
>  		return;
>  	}
>  
> +	spin_lock_init(&adapter->tmreg_lock);
> +	INIT_WORK(&adapter->ptp_tx_work, igb_ptp_tx_work);
> +
> +	if (adapter->ptp_flags & IGB_PTP_OVERFLOW_CHECK)
> +		INIT_DELAYED_WORK(&adapter->ptp_overflow_work,
> +				  igb_ptp_overflow_check);
> +
> +	adapter->tstamp_config.rx_filter = HWTSTAMP_FILTER_NONE;
> +	adapter->tstamp_config.tx_type = HWTSTAMP_TX_OFF;
> +
> +	igb_ptp_reset(adapter);
> +
>  	adapter->ptp_clock = ptp_clock_register(&adapter->ptp_caps,
>  						&adapter->pdev->dev);
>  	if (IS_ERR(adapter->ptp_clock)) {
>  		adapter->ptp_clock = NULL;
>  		dev_err(&adapter->pdev->dev, "ptp_clock_register failed\n");
> +		if (adapter->ptp_flags & IGB_PTP_OVERFLOW_CHECK)
> +			cancel_delayed_work_sync(&adapter->ptp_overflow_work);

[Severity: High]
What happens here when CONFIG_PTP_1588_CLOCK=n? IGB only depends on
PTP_1588_CLOCK_OPTIONAL, and the stub in include/linux/ptp_clock_kernel.h
returns NULL rather than an ERR_PTR:

static inline struct ptp_clock *ptp_clock_register(struct ptp_clock_info *info,
						   struct device *parent)
{ return NULL; }

On 82576/82580/i350/i354, IGB_PTP_OVERFLOW_CHECK is set. That means the
igb_ptp_reset() call above has already done this:

	if (adapter->ptp_flags & IGB_PTP_OVERFLOW_CHECK)
		schedule_delayed_work(&adapter->ptp_overflow_work,
				      IGB_SYSTIM_OVERFLOW_PERIOD);

When the stub returns NULL, neither branch runs. The work is not cancelled
and IGB_PTP_ENABLED is not set. igb_ptp_overflow_check() re-arms itself,
and igb_ptp_suspend() returns early:

	if (!(adapter->ptp_flags & IGB_PTP_ENABLED))
		return;

As a result, none of these paths ever cancel the work:

  igb_remove()->igb_ptp_stop()
  the new igb_ptp_stop() on the err_register path of igb_probe()
  __igb_shutdown()

Can the work then fire after free_netdev() has freed the adapter (which
embeds the delayed_work) and pci_iounmap() has unmapped hw_addr? That looks
like the "Workqueue: events igb_ptp_overflow_check" oops that commit
b888c510f7b3 fixed. Its message covers "If ptp_clock_register() fails or
CONFIG_PTP isn't enabled", and only the first case is handled here.

In this configuration the work also keeps running across runtime and system
suspend. If a SYSTIM read in D3 returns all-ones, igb_rd32() clears
hw->hw_addr, logs "PCIe link lost" and WARNs.

Would checking IS_ERR_OR_NULL(adapter->ptp_clock) fix this? Another option
is to make igb_ptp_suspend()/igb_ptp_stop() cancel the work items whenever
they were initialized.

>  	} else if (adapter->ptp_clock) {
>  		dev_info(&adapter->pdev->dev, "added PHC on %s\n",
>  			 adapter->netdev->name);
>  		adapter->ptp_flags |= IGB_PTP_ENABLED;

[Severity: Medium]
Can ptp_tx_work hit a similar problem when no PHC is registered, either
because ptp_clock_register() failed or because it returned NULL?

ptp_tx_work is now initialized whether or not registration succeeds. On
82580/i350/i354/i210/i211, igb_ptp_reset() also programs TSIM with
TSYNC_INTERRUPTS and unmasks E1000_IMS_TS in that case.

igb_ptp_hwtstamp_set() has no IGB_PTP_ENABLED check, so HWTSTAMP_TX_ON can
still be enabled without a PHC. After that, the work gets scheduled from:

  82576:  igb_xmit_frame_ring()->schedule_work(&adapter->ptp_tx_work)
  82580+: igb_tsync_interrupt()->schedule_work(&adapter->ptp_tx_work)

igb_ptp_tx_work() re-schedules itself until the timestamp is valid or
IGB_PTP_TX_TIMEOUT expires. On 82576 that can take seconds if the frame was
dropped, for example when igb_down() cleans the TX rings during removal.

Because igb_ptp_suspend() returns early without IGB_PTP_ENABLED,
igb_remove()->igb_ptp_stop() and the new err_register path both skip this:

	cancel_work_sync(&adapter->ptp_tx_work);
	if (adapter->ptp_tx_skb) {
		dev_kfree_skb_any(adapter->ptp_tx_skb);

If the device is removed while a TX timestamp is pending, can the work keep
running against the freed adapter, and is ptp_tx_skb leaked?

Before this patch, the 82580+ TS interrupts were never unmasked without a
PHC, and teardown was gated on the same condition as init. Making
igb_ptp_suspend() cancel the work items whenever they were initialized
would cover this as well as the overflow work.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211092035.561022-1-yuanfuxie%40stu.pku.edu.cn
