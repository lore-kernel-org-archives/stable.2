Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908149;
	b=lK8D7dyWBoslKbZgyJ24HMGXv/0X0o/cnmPY2HsMXoqUk9lkQEOVClDLh2bw8RQupII9
	 EF8rteEqQu2dPYFh/3Iz5VHUd+ieSubjcTdZ1WyPCUcdRNR2cFLpAunoPwpZPaczhdPRU
	 SesUozrp9Jpl1QcihqvEZp8j0kit6g4lVcHb4kbXZBtEWdT5q/M/rS8DPNCQewxyXeaqo
	 Lydr/XyduIVM2jFqOjM8TpJ6apOj26J5a9lJKZUV8JMw1StQyxf8C/VGsN0iBY1XWVslA
	 oXbgPV1rBy06CKtXsEMLIiSQp3xPt5DrY9RIT9VuPC0ljcG+EeFd7N2drp9Td0wPUqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908149;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8hGAgfoXs+Dm+nRVewXOzINuJRpNhtFkFGhb4XnA/2A=;
	b=C1Bgo8wt9G7TO3za86s7tND67F2Ajkbz2q8SCUgordrYbZ3rk9DSDPxe7ubYKtOx407M
	 vX+VcCt1spJomwtnmuikpBhkj4BwuH1JmLKCwg0ZAZvAKsRKwJUfYPnDi8eRP6/PyR3wk
	 dZvvm5QZ5gpSyIBkNYzIaWiOhhivO1N+W3gKr3sdqme1kMb0opHUo0oqqvUEGv5qElxLb
	 m5T32ZLAK0R+DoINCdCB5YUGHlcz/ATmo+nk0qoVhq3/HboIhqkjB2KVTAkJABjzmvbSj
	 BQmrlFUzbFaNw7nhlpj6dDVAcC1uLAp6JwDLEh8xRugdOcU45MS7OT4odDfbcfp8IAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDdGqNhH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85887606A31A;
	Tue, 22 Dec 2026 02:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDdGqNhH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 784291F000D9;
	Tue, 22 Dec 2026 02:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797908149;
	bh=8hGAgfoXs+Dm+nRVewXOzINuJRpNhtFkFGhb4XnA/2A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kDdGqNhHU30FEtuIE6vQ7jcdCC5LmkiOEGlcfRJMTGEbW+VOcz+ymn9DEj2s6ozZx
	 tiHViUcJUxmDk3uqLtlBcfcCVozl/856SAdKGkgc2lCIJErog2xDDL3Uai6ofzfApy
	 S5YYbD56FHlYgLseruCfTXw4LsIMMHACxuin+iGr1TqTKBi4qm790pOPPtyXjOpy2f
	 nxmLiEQMXLXiKjg4RLmd3DuYHNWGuCZTNPotowk8xLX7lv0JOteffcUA43kXXhxkGI
	 ltBCoqwhzfAzAlC2xlGZwtyw6F+dYtXgnyG/4Q0ydoWSxHq1+K9znTMOuoVnvOuKI9
	 5Zp5Oe0kHyaSA==
Subject:
 Re: [PATCH net] net: ax88796c: validate the packet length from the RX header
From: netdev-bot+sashiko@kernel.org
To: guozh23@xiaopeng.com
Cc: l.stelmach@samsung.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Tue, 22 Dec 2026 02:55:47 +0000
Message-ID: <179790814795.3133.5017321889003442342@kernel.org>
In-Reply-To: <20261218022406.136649-1-guozh23@xiaopeng.com>
References: <20261218022406.136649-1-guozh23@xiaopeng.com>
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

- [Medium] In drivers/net/ethernet/asix/ax88796c_main.c,
  ax88796c_rx_fixup() gets a new drop path for frames whose header…

--

net: ax88796c: validate the packet length from the RX header

This commit adds a check in ax88796c_rx_fixup() that drops a frame when
the packet length in the RX header doesn't fit into the received skb.
This keeps print_hex_dump(), skb_pull() and pskb_trim() inside the
buffer.

> diff --git a/drivers/net/ethernet/asix/ax88796c_main.c b/drivers/net/ethernet/asix/ax88796c_main.c
> index 11e8996b33d77..5f7c1902152a9 100644
> --- a/drivers/net/ethernet/asix/ax88796c_main.c
> +++ b/drivers/net/ethernet/asix/ax88796c_main.c
> @@ -469,6 +469,14 @@ ax88796c_rx_fixup(struct ax88796c_device *ax_local, struct sk_buff *rx_skb)
>  	}
>  
>  	len = rxhdr->flags_len & RX_HDR1_PKT_LEN;
> +	if (unlikely(len + sizeof(*rxhdr) > rx_skb->len)) {
> +		netif_err(ax_local, rx_err, ndev,
> +			  "Invalid packet length %d\n", len);
> +		this_cpu_inc(ax_local->stats->rx_frame_errors);
                                                 ^^^^

[Severity: Medium]
Should this drop be counted as rx_length_errors rather than
rx_frame_errors?

The uAPI kernel-doc for struct rtnl_link_stats64 in
include/uapi/linux/if_link.h defines the two counters differently:

  @rx_length_errors: Number of packets dropped due to invalid length.
  ...
  @rx_frame_errors: Receiver frame alignment errors.

ax88796c_get_stats64() copies the per-CPU counter straight into the
alignment error field:

	stats->rx_frame_errors = rx_frame_errors;
	stats->rx_crc_errors = rx_crc_errors;

As a result, ip -s -s link would list these invalid length drops as
frame errors, and its length column would stay at 0.

struct ax88796c_pcpu_stats in ax88796c_main.h has no rx_length_errors
field, so the fix would need to add one, increment it here, and set
stats->rx_length_errors in ax88796c_get_stats64().

A related gap predates this patch: ax88796c_get_stats64() never sets
stats->rx_errors. The uAPI says rx_errors should include length, CRC
and frame errors, so this new drop path is also missing from
rx_errors.

> +		kfree_skb(rx_skb);
> +		return;
> +	}
> +
>  	if (netif_msg_pktdata(ax_local)) {
>  		char pfx[IFNAMSIZ + 7];
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218022406.136649-1-guozh23%40xiaopeng.com
