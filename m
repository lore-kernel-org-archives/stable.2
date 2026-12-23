Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798040915;
	b=b2upj7X2xYkp9KObAFnJObVgkKFf7b/y2AmjSDSuY57brGm+0QKk5sn7Z+yUzh477Teo
	 1mvnjQ2sH5Okxfo6QqSiL1Bq5dLOmMldwtYCfCuGoG0yWVu8zYXAeqG51lEawgXBvcI4j
	 Qe3YhvnkMsokOpRVokO1ggpn/6B9wBkbrT1qzogK5SJreMbSoMRPN5Ut0298aGCeJNMpo
	 c7Rd6zUxRmv1Q1Z2m0i/xoT9JRRJWJV2nvHU6i4N0kxp1rILiiq03HoygJhHL59NFymFV
	 q2/so3BMOfak+fCh85M6lGAUpm6uDkl3fRSOOzlbjR01mFrRT4LcWmDGf3GQ8Kmeazg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798040915;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5hslJ9Ydu4N/ohoyk0TkafneoNe2RaRvFkcVX9qMjG0=;
	b=UtQH2GuHXAAg2oebgzZ6QLJwD4tNBlgf9UM0qLA5IUkkPHc0tBaWWpPAzVjdAELNE8um
	 VGYPkBPak6qya0WF+xIURux/x82iDpZHYfV0+foBh2dZcRiCD7YirowPOycIY+X9+ivkf
	 6i8BT4QlqofJgKTxM5Lc4BGZ34/9ZivLiKDm2FGWLgqI43QGpHR55IVEzvC+WG5v4o7b3
	 oETsv4OC8bKbnAjN45tef+dSvfAgrBmwciGEiv07JcIkbxC95wnmuqJGj7rstrkjkoLcE
	 xK3p42v16tZeZgfUIa+Ozxd9Gm/W2n2km+cokzpZl2QOES++PbfidD17YkuGFbOqFPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjMZVinn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 402A8606A31A;
	Wed, 23 Dec 2026 15:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjMZVinn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECE381F000D9;
	Wed, 23 Dec 2026 15:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798040914;
	bh=5hslJ9Ydu4N/ohoyk0TkafneoNe2RaRvFkcVX9qMjG0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DjMZVinnAfPF62Vvn+DHGKtz/faLbr0ga1Dulm9PTE/evbFLhQQahis2CkcrPzZSU
	 dq4ft9NYfYuXsbwJG/OZDeTg7r/xIuf+olIdnkJPY1C0CbA4jV0Kn0HBpq94jEd2ZB
	 KrEKh82/S6iNPnS0SHrLE5A55YZkRCK0y8IoGJPFCcywv4xYEjdNeNKKMAtdpdPUHd
	 xQt5xh1j/Ij2H94Z0ug4zAhrhISuH9rnhIJ3mhlsMancpnHbLO1fZyCECLvm+dNGmd
	 yvHb2sbHnQ/j/QBmIe/xYkmFWbogtlv1OCxUiZzskyWI1i0xUy+UujsEsEIe4Qz9EJ
	 YJpSy0tjG+Kow==
Subject: Re: [PATCH net v2] e1000e: close interface if reopen fails after
 offline self-test
From: netdev-bot+sashiko@kernel.org
To: zihengw03@163.com
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 23 Dec 2026 15:48:33 +0000
Message-ID: <179804091342.179043.97271594620538072@kernel.org>
In-Reply-To: <20261220084649.83189-1-zihengw03@163.com>
References: <20261220084649.83189-1-zihengw03@163.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (2) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] When e1000e_open() fails after an offline self-test, the new
  recovery path leaves the PHY powered and the link possibly up, even…
- [Low] The patch has `Cc: stable@vger.kernel.org` and `Fixes:
  d5ea45da1f04`, a 2016 commit, so every maintained stable tree is a…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but three sibling
  Intel drivers share the hang this patch fixes in e1000e: e1000…
- [High] This problem wasn't introduced by this patch, but the
  e1000e_open() err_req_irq unwind frees RX DMA memory while the receive…

--

e1000e: close interface if reopen fails after offline self-test

This patch checks the return value of e1000e_open() in the offline
self-test path of e1000_diag_test(). On failure it calls netif_close().
It also adds an __E1000_OPEN state bit so that e1000e_close() does nothing
when the adapter was never reopened, and it clears ring buffer_info
pointers when ring setup fails.

> diff --git a/drivers/net/ethernet/intel/e1000e/ethtool.c b/drivers/net/ethernet/intel/e1000e/ethtool.c
> index 6f45a37b17d4c..28634b036ec90 100644
> --- a/drivers/net/ethernet/intel/e1000e/ethtool.c
> +++ b/drivers/net/ethernet/intel/e1000e/ethtool.c
> @@ -1854,8 +1854,18 @@ static void e1000_diag_test(struct net_device *netdev,
>  		e1000e_reset(adapter);
>  
>  		clear_bit(__E1000_TESTING, &adapter->state);
> -		if (if_running)
> -			e1000e_open(netdev);

[Severity: High]
This isn't a bug introduced by this patch, but do e1000, igb and igc have
the same hang that this patch fixes for e1000e?

Three functions do this: e1000_diag_test() in e1000_ethtool.c,
igb_diag_test() and igc_ethtool_diag_test(). Each one calls its ndo_stop
helper directly, so IFF_UP stays set. Each one then ignores the return
value of the reopen:

drivers/net/ethernet/intel/igb/igb_ethtool.c:igb_diag_test() {
    ...
		if (if_running)
			igb_open(netdev);
    ...
}

In __igb_open(), __igc_open() and e1000_open(), napi_enable() only runs
after request_irq succeeds. None of the err_req_irq, err_setup_rx or
err_setup_tx unwinds re-enable NAPI.

If the reopen fails, a later ifdown or unregister_netdev() would run this
on an already disabled NAPI:

__igb_close()
  igb_down()
    napi_disable()
      napi_disable_locked()
        while (val & (NAPIF_STATE_SCHED | NAPIF_STATE_NPSVC))
                usleep_range(20, 200);

That loop spins forever with RTNL held, and igb_free_irq() frees the IRQ
a second time. igc_down() and e1000_down() also call napi_disable() with
no guard.

ixgbe_diag_test() and i40e_diag_test() also ignore the reopen return
value. They are less exposed:

- ixgbe_down() returns early on test_and_set_bit(__IXGBE_DOWN).
- i40e_vsi_close() only calls i40e_down() when __I40E_VSI_DOWN is clear.

A failed reopen there leaves a dead interface that still has IFF_UP set,
but no NAPI hang.

Should the sibling drivers get the same fix, or at least be mentioned in
the commit message?

> +		if (if_running) {
> +			int err = e1000e_open(netdev);
> +
> +			if (err) {
> +				e_err("Failed to reopen interface after offline test: %d\n",
> +				      err);
> +				eth_test->flags |= ETH_TEST_FL_FAILED;
> +				if (adapter->flags & FLAG_HAS_AMT)
> +					e1000e_release_hw_control(adapter);
> +				netif_close(netdev);

[Severity: Medium]
Does this failure path leave the PHY powered and the link up after the
interface has been closed?

e1000e_reset() only powers down the PHY here:

drivers/net/ethernet/intel/e1000e/netdev.c:e1000e_reset() {
    ...
	if (!netif_running(adapter->netdev) &&
	    !test_bit(__E1000_TESTING, &adapter->state))
		e1000_power_down_phy(adapter);
    ...
}

On a normal ifdown, __dev_close_many() clears __LINK_STATE_START before
it calls ndo_stop. So e1000e_close()->e1000e_down()->e1000e_reset() runs
with netif_running() false and powers down the PHY.

On this path, every e1000e_reset() runs with netif_running() still true.
That covers the calls during the self-test and the one in the
err_setup_tx unwind of e1000e_open(). The err_setup_tx and err_setup_rx
unwinds also never call e1000_power_down_phy().

netif_close() then clears __LINK_STATE_START. But ndo_stop now returns
right away because of the new check in e1000e_close():

	if (!test_and_clear_bit(__E1000_OPEN, &adapter->state))
		return 0;

The local if_running is still true, so the tail of e1000_diag_test() is
skipped as well:

	if (!if_running) {
		e1000e_reset(adapter);

		if (adapter->flags & FLAG_HAS_AMT)
			e1000e_release_hw_control(adapter);
	}

After the link test, the link partner would keep seeing carrier from a
host whose interface is down.

Would setting if_running = false after netif_close() let that tail block
power down the PHY and hand AMT control back to firmware?

[Severity: Low]
This patch has Cc: stable and Fixes: d5ea45da1f04, which is a 2016
commit. Will it build on the older stable trees?

netif_close() came in with the 2025 netdev instance locking rework.
Trees such as 6.12 and older don't have it, so the patch won't build
there.

The commit message explains the use of netif_close() by pointing to
netdev_lock_ops() in dev_ethtool(), which those trees also lack.

Could a backport note say that dev_close() under RTNL is the equivalent
call on older kernels?

> +			}
> +		}
>  	} else {
>  		/* Online tests */
>  
> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
> index 6f85dab5c55c5..c4955da298303 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c

[ ... ]

> @@ -4734,6 +4736,8 @@ int e1000e_open(struct net_device *netdev)
>  
>  	e1000e_trigger_lsc(adapter);
>  
> +	set_bit(__E1000_OPEN, &adapter->state);
> +
>  	return 0;
>  
>  err_req_irq:

[Severity: High]
This is a pre-existing issue, but can the NIC DMA into freed RX memory
during the err_req_irq unwind?

e1000_configure() runs before e1000_request_irq(). It leaves the receive
unit enabled with buffers posted:

e1000e_open()
  e1000_configure()
    e1000_setup_rctl()
      rctl |= E1000_RCTL_EN | E1000_RCTL_BAM | ...
    e1000_configure_rx()
      ew32(RCTL, rctl);    /* Enable Receives */
    adapter->alloc_rx_buf(rx_ring, e1000_desc_unused(rx_ring), GFP_KERNEL);
  e1000_request_irq()      /* or e1000_test_msi() fails */

The unwind then does:

err_req_irq:
	cpu_latency_qos_remove_request(&adapter->pm_qos_req);
	e1000e_release_hw_control(adapter);
	e1000_power_down_phy(adapter);
	e1000e_free_rx_resources(adapter->rx_ring);
err_setup_rx:
	e1000e_free_tx_resources(adapter->tx_ring);
err_setup_tx:
	e1000e_reset(adapter);

e1000e_free_rx_resources() unmaps and frees the RX buffers and calls
dma_free_coherent() on the descriptor ring. RCTL.EN is still set at that
point. The MAC is only stopped later, by e1000e_reset().

e1000_power_down_phy() doesn't close this window when management mode is
active or the PHY reset is blocked. In that case
e1000_power_down_phy_copper_ich8lan() skips the power down. Even with the
PHY down, frames already in the RX FIFO can still be written out.

The changelog says this ordering is left for a separate patch. With this
change, though, the failure becomes a recovery path after ethtool -t
offline, where the link test has usually just brought the link up.

Should the receive and transmit units be stopped before the rings are
freed here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220084649.83189-1-zihengw03%40163.com
