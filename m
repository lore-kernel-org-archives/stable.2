Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654233;
	b=toA2d4ZNedZY2sK3L7vQbYXfnkjYu2PPDMgckr7SsJMT5E4GUYFXvyypk9JoVZwJSwff
	 /t9aUYmQg93zdKaWtz8tfMLFTv/GCd9d3gaAQWH96pS0rRsbYNssKCavkiVzXOtqvSc+m
	 2g8LxljdGAb0rEaWMYb68tCHDA7LPUi9lBXor+yM0ABi46xznRpcgws79rfHz0j+WOvkG
	 edJYX0NOdSBurmJ+pIQnLnwhKZ5JSK+rQlpy52x5utLoTYPC2pAx6fCKRpFWcYXrRqSDb
	 eUvXrQaKRlYi5MHQdaLIbUyb+bzaguHHbbuLv6hFe7B1EqW75A01/Dviu32Vn8ACXYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654233;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=R4W9vvnoxh71ZflOzKefC1oKoFxRxPZk8CsDywuGhpY=;
	b=PpFiVy5RSS6P5pOEkybTVE2x8EC5aQUKouUCaKJHl3RjPJyP3u67o06JxnIZhau35Ekb
	 vHGS1ObOD6Il5YfD2xSN7W0PNxzWsUyDhMibwdZ5yYuZN3EfhxXoj1d8BWUuWQmBzpd8M
	 UdJ8RB3VbbhSk+XcqjayH6XYbOxoxVQqXsmYqxzG2MPx92x69mTG2Npi5S1+gBY+tEt/H
	 qR+G3hrC0NcU/jk956duGtlGktN9unapCP89Su+jlYg4Pv1lXSuNHJgdqQ+1FqkC6hBLe
	 CyVDc1jVdXwqKV93isRBhNCzpACiwXdImvZ2Qo4paompU7zbLMcIZy8rItWPlmE/JAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LBOef5Rw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B5D606A337;
	Sat, 19 Dec 2026 04:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LBOef5Rw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34C811F000DA;
	Sat, 19 Dec 2026 04:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797654232;
	bh=R4W9vvnoxh71ZflOzKefC1oKoFxRxPZk8CsDywuGhpY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LBOef5Rwh0utersWzHeCZ3pnpTB8eP6SuId3IuS7frLQqnwiahKJllLOn8llUxqSX
	 DFxiNkc5If9NrxsejcpnA8M/Qh6UrrZpyFF/OLRJn8WNANLlkWVDiJ8H2YvPe8QIy+
	 OI6z7JKf1XxIldP7XSrhVKvaI/2A95y+B6ooITJcuF84coZnWStaV/wvf6qowqKm/N
	 J798G/hHX/mRhnfCi4N8PqRRP7CTGB/mDFQ+6pA07S8ka4GKC9ZoEauKwJ0V/UJEJx
	 8aHbDQ6By5/xOS1BUTi5aBF9QghjYLEkDy6wy/e7QWqSSk5902Hq6wKtLREwxkAGvW
	 RZPvq5XPt5H9w==
Subject: Re: [PATCH v12 08/15] can: peak_usb: register the netdevs only once
 all channels are set up
From: netdev-bot+sashiko@kernel.org
To: s.grosjean@peak-system.fr
Cc: mkl@pengutronix.de, mailhol@kernel.org, wg@grandegger.com,
 error27@gmail.com, lukas.magel@posteo.net, linux-can@vger.kernel.org,
 linux-kernel@vger.kernel.org, tristmd@gmail.com, tristan@talencesecurity.com,
 stefangun@pm.me, joasantonio108@gmail.com, stable@vger.kernel.org,
 kuba@kernel.org
Date: Sat, 19 Dec 2026 04:23:51 +0000
Message-ID: <179765423179.3144.15198294531650507897@kernel.org>
In-Reply-To: <20261217-canfd_check_channel_idx-v12-8-adc1da3ca7b8@peak-system.fr>
References: <20261217-canfd_check_channel_idx-v12-8-adc1da3ca7b8@peak-system.fr>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] can: peak_usb: deferred STARTED bit widens RX packet loss on
  open

--

> diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_core.c b/drivers/net/can/usb/peak_usb/pcan_usb_core.c
> --- a/drivers/net/can/usb/peak_usb/pcan_usb_core.c
> +++ b/drivers/net/can/usb/peak_usb/pcan_usb_core.c
> @@ -539,8 +547,6 @@ static int peak_usb_start(struct peak_usb_device *dev)
>  			goto err_adapter;
>  	}
>  
> -	set_bit(PCAN_USB_STATE_STARTED, &dev->state);
> -
>  	/* can set bus on now */
>  	if (dev->adapter->dev_set_bus) {
>  		err = dev->adapter->dev_set_bus(dev, 1);

[Severity: Medium]
Moving the set_bit() after dev_set_bus(dev, 1) makes the RX loss
window on open noticeably larger.

peak_usb_start() still submits the PCAN_USB_MAX_RX_URBS bulk-IN URBs on
dev->ep_msg_in first. Only then does it allocate the TX URBs and call
dev_start() and dev_set_bus(dev, 1). On PCAN-USB Pro, Pro FD and X6,
all channels of the interface share that one bulk-IN endpoint. A
transfer carrying records for an already open sibling can therefore
complete in one of the opening channel's URBs.

When that happens, peak_usb_read_bulk_callback() sees STARTED clear on
the URB owner and skips dev_decode_buf(). It then resubmits the URB, so
the whole USB packet is lost. That includes sibling CAN frames, status
and bus-off transitions, and calibration records. Nothing is counted in
rx_dropped.

Before this patch that window closed before bus on. Now it also covers
the synchronous usb_bulk_msg() round trips done by
pcan_usb_pro_set_bus(), which does two of them
(pcan_usb_pro_set_bitrate() and then SETBUSACT), and by
pcan_usb_fd_set_bus(). Your own test numbers (27 vs 18 lost frames)
seem consistent with that.

The new comment says the records received until then are dropped "as
before the open". I don't think that holds for the siblings: before the
open, the closed channel had no RX URBs at all and could not steal
their packets.

On the single-channel PCAN-USB, pcan_usb_write_mode(dev, 1) sleeps
PCAN_USB_STARTUP_TIMEOUT (10 ms) after switching the bus on. The frames
received on the channel's own URBs during that sleep used to be decoded
and are now dropped as well.

I understand why STARTED must not be left set when the open fails. But
could the gate in the RX callback be kept separate from the per-record
check done by the decoders? For example, a distinct bit set before bus
on for the URB owner, or submitting the RX URBs only after bus on. What
is your preference here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8%40peak-system.fr
