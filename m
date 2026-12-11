Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.94
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983085;
	b=Di1eTFobC6CSFuMeUkL38tTOP/E6+3MU0f1ggFA541K4PN+N/73t3gFUCfp8l6UHIKi6
	 t/U73S11sJZCfnOx1ZAa4UPkDUqqFcMi2UKInm887xugDUD7waedK3gMhz6x+3lJ6MS1J
	 wGpu5cYiJZFO4676svzPYTZsUEDNojhzBhU/ws2s271FLZVbtfEuNCTfMgcpzp1f6NwJR
	 /53WX6H5k36ZK+z3xnblBYW7jCBExtnD020rngWhzJ1KWj8jUBcZp7ZQD3XrROX43wauC
	 MuyydTAmvdEPs+w0EsPAveZacf8EbZcr6p8/zt3BFpzBl4/JFFWZ6ayLVGSfY727AJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983085;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=BI4Tzec+aFY9fB9TbeohkfdijfEmm8/6LCyePkJ1kcc=;
	b=EM21nYAl7BhOkDLUx2BC/BWDJhsJxj47KJFwgG/jknRv9RyWDxSCgSldBNjvaGIXfITI
	 n11aXxD5ArN0GKxXJnojIIAr+eksrdv1QSs9Jim9fxZv13xGwRArtcVSH9nYhSYGYsopN
	 hSsXxspl/9W/7iP0plMwzQLo5YTcFofgu7KL3FhwpY7/uEKs6jRMbkKmAkFEtgl7Lprt+
	 KFA5ZbovdJx4/lD4NEdNwieKBbdXtjcEx6sgozULsndh6Zf+wJmJVpjUfJIrH652SqEb4
	 uEoAYcJOuO7CTfVWiS9sWQ2FVqVlBbH81f0S15qq/7OIJQTkdoZz2L9O/HJonLtx7Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I+NxOzrT;
	arc=none smtp.remote-ip=95.215.58.94
Received: from mta1.migadu.com (out-94.mta1.migadu.com [95.215.58.94])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14FFF606A339
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14FFF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I+NxOzrT
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tAHe2Ef93SFYZsan3SUK8V349sfPoH7Vg9T+3lXN+So=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796983082; v=1; x=1797587882;
 b=I+NxOzrT0sneU7A8LG4Uz668gU2YOJc8LYmeifMpo0W6tehKW7GGie7LYe3MOHy2ue8q2Zd0
 cN9DgsVKTJjKYhWTmVhxNb+Rp+9C4oSMoO5JA3ItZoQlvzdnYJIvGv49uHkb5YSEIHB4p4FrxHd
 52zD3HaHBjF18WvOzip6Q1Ag=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 80f4d76dcbc15323;
	Fri, 11 Dec 2026 09:58:02 +0000
X-Mizu-Trace-ID: 80f4d76dcbc15323
X-Migadu-Flow: FLOW_OUT
Message-ID: <53d8126c-5609-4e77-9162-ed13ca81f9df@linux.dev>
Date: Fri, 11 Dec 2026 09:58:01 +0000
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
Subject: Re: [PATCH net] igb: initialize PTP before publishing the clock
 device
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Richard Cochran <richardcochran@gmail.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261211092035.561022-1-yuanfuxie@stu.pku.edu.cn>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261211092035.561022-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/12/2026 09:20, Yuanfu Xie wrote:
> igb_probe() registers the netdev before igb_ptp_init() runs, and
> igb_ptp_init() registers the PTP clock before initializing tmreg_lock,
> ptp_tx_work and the timecounter.  The PTP character device is created
> inside ptp_clock_register() (posix_clock_register() ->
> cdev_device_add()), so /dev/ptpN is openable before the function
> returns.
> 
> Userspace can reach the callbacks while the state behind them is still
> zero: a PTP_SYS_OFFSET ioctl on /dev/ptpN goes to
> igb_ptp_gettimex_82576(), which takes tmreg_lock and calls
> timecounter_cyc2time(), and a transmitting socket with hardware
> timestamping goes to igb_xmit_frame_ring() and calls schedule_work()
> on ptp_tx_work.  On a lockdep build the first is reported as
> "trying to register non-static key" for tmreg_lock, followed by a
> KASAN null-ptr-deref in igb_ptp_gettimex_82576 when the uninitialized
> timecounter is used (tc->cc is NULL).
> 
> Move igb_ptp_init() before register_netdev(), and perform all of the
> PTP setup - lock, work items, timestamping config and
> igb_ptp_reset() - before ptp_clock_register().  igb_ptp_reset() then
> runs before the clock is registered, so cancel the overflow work if
> registration fails, preserving the intent of commit b888c510f7b3
> ("igb: Avoid starting unnecessary workqueues").  Stop the PTP
> clock when register_netdev() fails.
> 
> Found by a static analysis of probe() ordering in network drivers.
> 
> The crash seen when a PTP clock read is issued during the window:
> 
>   BUG: KASAN: null-ptr-deref in igb_ptp_gettimex_82576+0xe0/0x200 [igb]
>   Read of size 8 at addr 0000000000000008 by task trigger_ptp/618
>   Call Trace:
>    <TASK>
>    igb_ptp_gettimex_82576+0xe0/0x200 [igb]
>    ptp_ioctl+0x18d/0xef0
>    posix_clock_ioctl+0x82/0xd0
>    __x64_sys_ioctl+0xc6/0x110
>    do_syscall_64+0x116/0x5f0
>    </TASK>
> 
> Fixes: b888c510f7b3 ("igb: Avoid starting unnecessary workqueues")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>   drivers/net/ethernet/intel/igb/igb_main.c |  7 +++---
>   drivers/net/ethernet/intel/igb/igb_ptp.c  | 26 ++++++++++++-----------
>   2 files changed, 18 insertions(+), 15 deletions(-)
> 
> Tested on v7.3 (c03c1a14507d) with KASAN and lockdep, using QEMU's
> e1000_82576 device model and the unmodified driver built from that tree.
> A kprobe widened the ptp_clock_register() return by one second while a
> PTP_SYS_OFFSET ioctl was issued on the appearing /dev/ptpN from the other
> CPU.  Before the patch, 3/3 runs hit "trying to register non-static key"
> followed by a KASAN null-ptr-deref in igb_ptp_gettimex_82576; with the
> patch, the same ioctl returned 0 and no splat was reported (1/1).
> The patch applies to v7.4-rc6 (292ac9b693fa) and checkpatch --strict is
> clean; W=1 and default builds add no new warnings.
> 
> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index 131df3e09ba1..4302aeb38380 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
> @@ -3535,6 +3535,9 @@ static int igb_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
>   	 */
>   	igb_get_hw_control(adapter);
>   
> +	/* do hw tstamp init after resetting */
> +	igb_ptp_init(adapter);
> +
>   	strcpy(netdev->name, "eth%d");
>   	err = register_netdev(netdev);
>   	if (err)
> @@ -3582,9 +3585,6 @@ static int igb_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
>   	if (hw->dev_spec._82575.mas_capable)
>   		igb_init_mas(adapter);
>   
> -	/* do hw tstamp init after resetting */
> -	igb_ptp_init(adapter);
> -
>   	dev_info(&pdev->dev, "Intel(R) Gigabit Ethernet Network Connection\n");
>   	/* print bus type/speed/width info, not applicable to i354 */
>   	if (hw->mac.type != e1000_i354) {
> @@ -3656,6 +3656,7 @@ static int igb_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
>   	return 0;
>   
>   err_register:
> +	igb_ptp_stop(adapter);
>   	igb_release_hw_control(adapter);
>   	memset(&adapter->i2c_adap, 0, sizeof(adapter->i2c_adap));
>   err_eeprom:
> diff --git a/drivers/net/ethernet/intel/igb/igb_ptp.c b/drivers/net/ethernet/intel/igb/igb_ptp.c
> index 638d8242b66b..85b0df5b71d6 100644
> --- a/drivers/net/ethernet/intel/igb/igb_ptp.c
> +++ b/drivers/net/ethernet/intel/igb/igb_ptp.c
> @@ -1378,27 +1378,29 @@ void igb_ptp_init(struct igb_adapter *adapter)
>   		return;
>   	}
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
>   	adapter->ptp_clock = ptp_clock_register(&adapter->ptp_caps,
>   						&adapter->pdev->dev);
>   	if (IS_ERR(adapter->ptp_clock)) {
>   		adapter->ptp_clock = NULL;
>   		dev_err(&adapter->pdev->dev, "ptp_clock_register failed\n");
> +		if (adapter->ptp_flags & IGB_PTP_OVERFLOW_CHECK)
> +			cancel_delayed_work_sync(&adapter->ptp_overflow_work);
>   	} else if (adapter->ptp_clock) {
>   		dev_info(&adapter->pdev->dev, "added PHC on %s\n",
>   			 adapter->netdev->name);
>   		adapter->ptp_flags |= IGB_PTP_ENABLED;
> -
> -		spin_lock_init(&adapter->tmreg_lock);
> -		INIT_WORK(&adapter->ptp_tx_work, igb_ptp_tx_work);
> -
> -		if (adapter->ptp_flags & IGB_PTP_OVERFLOW_CHECK)
> -			INIT_DELAYED_WORK(&adapter->ptp_overflow_work,
> -					  igb_ptp_overflow_check);
> -
> -		adapter->tstamp_config.rx_filter = HWTSTAMP_FILTER_NONE;
> -		adapter->tstamp_config.tx_type = HWTSTAMP_TX_OFF;
> -
> -		igb_ptp_reset(adapter);
>   	}
>   }
>   

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
