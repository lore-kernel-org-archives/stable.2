Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499947;
	b=LyYQHQvnHm0HFb86ls/f2sPNCyed8Q5uOQeoj6kz1ckW0OXGkTBrV9EU92UwUWHtDCkE
	 dTdHp+C7+mDdRNHyhRj7aTuwrucalw3YBIWAswagGYKOYsakeQCAJjCMHinHBI36pF4QA
	 GxtniQj7PwotT89tPT0xHu9Jo7CAsRtPxZLdCVtVAOO2bPKTqPTKnPG+21B9z+eGX6vJp
	 DurT3UsX77NF/TNEwYEL2+d57wq5jVnoji/MJcLf5D35NzwZI0N1vFMsWBgh40p6sM59G
	 j8mtrKUtS501eidBD4h+uHWv438UsDMMtnmZH8HQCm7T4omlUMzuKqR1+uRv+g94u7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499947;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BLS7ndDYGe1KkYAIevtaZyVHtwu4+QVXxASFranYlcI=;
	b=rGXKviPj2RQ1VnlSVvZtLL7SBa6uJWo3nGl1YwDzr+RcV4bDAECHCSZ/zEcpekWWrqvd
	 55HchJK+VsSfoxOvwesmHfF+Vn/3tLOObDiKzbd3hU3CpEAK5sLvRLSPCa7H/QSsIHwC4
	 XnqqvxEP5/LsU04ocE4GPFTfcAle1bZXoZnn86yMHGvuVC1uG8WEPz4E/IVR/TscYvc5k
	 fJODnA3sjlDZnlQl9btuySGE4FdsO8FfaPGnAEDN7BV0PJzmOKgg7DQfs83Az8+sA1gpl
	 uXh5zf12v16fFALOssYWOXISIWQGY8VFsLqkTwzLR2IUczui+oPBkFwHtx4Jt4PsjJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZALG5sT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5860D606A32E;
	Thu, 17 Dec 2026 09:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZALG5sT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B91581F01565;
	Thu, 17 Dec 2026 09:32:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499947;
	bh=BLS7ndDYGe1KkYAIevtaZyVHtwu4+QVXxASFranYlcI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lZALG5sTXlMPqrsOLS/yaty2jriR/LTyg3IdEkV8qdFkn4YJsyZPlWwfF0XkAqown
	 3BuqkKcgoaRM8yFRhzGBYmukCsSNovqcKKm3Ctw4txJpl7hhyvL1ZjXInR40k254q1
	 4K+LX6Un3wdbHsq1NRjZUakrIvF5dJwVngztyjcetUsoSlAbkC9Sis9dDAGkngYMPF
	 0VkLqgYxFGQYCCxiRVpQovc29HbEmnVWG/FMpk6PmFRQ2CMDLDlkJAVa5O8of+K+WD
	 fV8gUItx7obJYR2SXH12dgk9enR2mry/4PvgNBX8BfX7bvlb1a14WcjNdvfaUzJLfY
	 oSX81bSpC0wRw==
Subject:
 Re: [PATCH net] ixgbe: ptp: init timecounter before registering the clock
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 richardcochran@gmail.com, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Thu, 17 Dec 2026 09:32:26 +0000
Message-ID: <179749994630.3147.11476540256875660831@kernel.org>
In-Reply-To: <20261214082939.2497544-1-yuanfuxie@stu.pku.edu.cn>
References: <20261214082939.2497544-1-yuanfuxie@stu.pku.edu.cn>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] When the PHC is re-created, ixgbe_ptp_create_clock() now
  programs the hardware from the previous session's timestamp config and…
- [Low] Stale comment: in ixgbe_ptp_create_clock() the early-return
  branch is still commented '/* do nothing if we already have a clock…
- [Low] If ptp_clock_register() fails, the PTP hardware may already be
  timestamping with nothing maintaining it.

--

ixgbe: ptp: init timecounter before registering the clock

This patch moves the ixgbe_ptp_reset() and INIT_WORK() calls ahead of
ptp_clock_register(), so adapter->hw_cc and adapter->hw_tc are set up
before /dev/ptpN becomes visible. ixgbe_ptp_create_clock() now calls
ixgbe_ptp_reset() on both the clock reuse path and the new clock path.

> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c
> index 6885d2343c483..43f2ced4031d0 100644
> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c
> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c
> @@ -1375,8 +1375,10 @@ static long ixgbe_ptp_create_clock(struct ixgbe_adapter *adapter)
>  	long err;
>  
>  	/* do nothing if we already have a clock device */
> -	if (!IS_ERR_OR_NULL(adapter->ptp_clock))
> +	if (!IS_ERR_OR_NULL(adapter->ptp_clock)) {
> +		ixgbe_ptp_reset(adapter);
>  		return 0;
> +	}

[Severity: Low]
This isn't a bug, but the "do nothing if we already have a clock device"
comment above this branch no longer matches the code. The branch now does
a full ixgbe_ptp_reset().

The kernel-doc for ixgbe_ptp_create_clock() still describes only the setup
of the entry point table and the clock device.

The kernel-doc for ixgbe_ptp_init() still says:

  If PTP support has already been loaded it simply calls the
  cyclecounter init routine and exits.

That work now happens inside ixgbe_ptp_create_clock().

Should these comments be updated as well?

[ ... ]

> @@ -1436,6 +1438,8 @@ static long ixgbe_ptp_create_clock(struct ixgbe_adapter *adapter)
>  		return -EOPNOTSUPP;
>  	}
>  
> +	ixgbe_ptp_reset(adapter);
> +

[Severity: Medium]
Can this program the hardware from a stale timestamp config?

ixgbe_ptp_reset() starts with:

	ixgbe_ptp_set_timestamp_mode(adapter, &adapter->tstamp_config);

The defaults are only applied later in ixgbe_ptp_create_clock(), after
registration:

	adapter->tstamp_config.rx_filter = HWTSTAMP_FILTER_NONE;
	adapter->tstamp_config.tx_type = HWTSTAMP_TX_OFF;

Consider this sequence:

  ndo_hwtstamp_set()            /* user enables RX/TX timestamping */
  ixgbe_close()
    ixgbe_ptp_stop()            /* ptp_clock = NULL, tstamp_config kept */
  ixgbe_open()
    ixgbe_ptp_init()
      ixgbe_ptp_create_clock()
        ixgbe_ptp_reset()
          ixgbe_ptp_set_timestamp_mode()  /* programs the old config */
        ptp_clock_register()
        tstamp_config set to HWTSTAMP_FILTER_NONE / HWTSTAMP_TX_OFF

ixgbe_ptp_set_timestamp_mode() writes ETQF, TSYNCTXCTL, TSYNCRXCTL and
RXMTRL from the old config. It also sets adapter->flags, including
IXGBE_FLAG_RX_HWTSTAMP_ENABLED, plus IXGBE_FLAG_RX_HWTSTAMP_IN_REGISTER on
82599/X540. Nothing reprograms the hardware after tstamp_config is reset.

After that, ixgbe_ptp_hwtstamp_get() reports timestamping as disabled.
However, ixgbe_process_skb_fields() still sees
IXGBE_FLAG_RX_HWTSTAMP_ENABLED and keeps timestamping RX packets.

On X550/E610 with HWTSTAMP_FILTER_ALL, that means every packet is
converted under tmreg_lock. TSYNCTXCTL also stays enabled, while the TX
path treats TX timestamping as off.

Before this patch, the config was reset first and then programmed by the
ixgbe_ptp_reset() call in ixgbe_ptp_init(). So each re-creation disabled
timestamping in hardware, which is what the "set default timestamp mode
to disabled here" comment describes. The same close/open path is also
reached from ixgbe_setup_tc().

Would it work to apply the defaults before this ixgbe_ptp_reset() call on
the create path? Another option is to split the timecounter init out of
ixgbe_ptp_reset().

>  	adapter->ptp_clock = ptp_clock_register(&adapter->ptp_caps,
>  						&adapter->pdev->dev);
>  	if (IS_ERR(adapter->ptp_clock)) {

[Severity: Low]
What state is the hardware left in if ptp_clock_register() fails here?

By this point ixgbe_ptp_reset() has already programmed the PTP hardware
from tstamp_config. The error return skips the defaults. Then
ixgbe_ptp_init() returns before setting __IXGBE_PTP_RUNNING:

	if (ixgbe_ptp_create_clock(adapter))
		return;

Suppose tstamp_config still holds an enabled setting from an earlier
session, as in the close/open sequence above. Then RX timestamping stays
enabled in TSYNCRXCTL/ETQF, and IXGBE_FLAG_RX_HWTSTAMP_ENABLED stays set.

With __IXGBE_PTP_RUNNING clear, ixgbe_service_task() skips
ixgbe_ptp_overflow_check() and ixgbe_ptp_rx_hang(). ixgbe_reset() also
does not re-apply the PTP state.

RX timestamps would keep being converted through hw_tc with no overflow
tracking. On 82599/X540, a latched RXSTMPL/H for a dropped packet would
never be released, so RX timestamping would stop.

Before this patch, a registration failure returned before any PTP
hardware programming. Userspace could already reach a similar state by
calling ndo_hwtstamp_set() after a failed registration, but this patch
adds an automatic path into it.

Applying the defaults before ixgbe_ptp_reset(), as suggested above, would
also cover this case.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214082939.2497544-1-yuanfuxie%40stu.pku.edu.cn
