Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938744;
	b=ubNVBT1iuoMhCrobWbR5OIEHabWG2lN4zjAk14yLyX0NqMWrmKe1HivvTCIh6l4Oieyt
	 0L09YqJy8iQVlAKzn0WFS+DuevBCBM0q9WGpC8E+XrvgCVY7B9rEON1QRr1EpitmXfRVY
	 K+23XLzz1zwAxOQG7MTzxrEnKUlMvDZ8kI1V2drGzuPjFX/IekOGbST29euALcJxRV7re
	 OexB3O0etE3tIAJ7k1ksGEMvk0RcJcBYVfh8VGz8j79J6apvJluuVwRV6CtU1r+D4JMEi
	 Rb2nk3JdmtdhZ2mFvpbXa0EZMjhuk1tDH/k9QKPeOrEzNZ9uMe4GAWfDa3Ecp1xOAhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938744;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ulRy1xStWweJ0a49XUJtBtMz5fN+8F+BcwrxKCatJTQ=;
	b=C4FW4KzxTnTZXmuQ4RuN89c6klYUfNexT0tuX11VJ4O6DcNbdG51ZxZkJjJyI6EM0eGq
	 6Ol2DQQLyjbWLNHoJJAaqw9N/UyEnAVetrLJgjmizO+ps0cPLiOnBXviNJ3pQjIcJKyPO
	 sgylHGPkZxICselLvsLfUzQlWR3YT+BUbUX0ADjVSrsGmFWyJUqegYBkJr+xgnfUN+kR7
	 2VKIeUK2yvMBwZlxV40B2uOp0dGjCEL93ghq+j8YX7WwX+wCjCRp6BarbnS6Ig/uvxlP7
	 TUWsaKUC6Wg6IorjOUl+DSTEa+YxypvaBDdoiNHkofDQNfv010YAoLESC60D9xnWMLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbVHM+M2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8891A606A31D;
	Thu, 10 Dec 2026 21:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbVHM+M2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F19A41F00A04;
	Thu, 10 Dec 2026 21:39:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938744;
	bh=ulRy1xStWweJ0a49XUJtBtMz5fN+8F+BcwrxKCatJTQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lbVHM+M23BLIChNk9+NdZ++RtwUflDwqFLV0+j6CuAm8P+bfhy6gQIB2ssfmnd6vb
	 g/uTA0J1+m8cHVSwXjBMT+ztYH66mFPjojwZsodjg+YlH1ap71rRjDd8vYWYXsd7NM
	 QOGEKaNd+RYSJc+2HSa+SH+7JCpQbfAhgiNsk07dOXb0QoTgw+FUqWCG6bbgh7p9e0
	 FjgODxI5NiVQtbceUXTsZ5q7asy4woramL6KzQDSZCkSn0fRtGJGz1M46UbmGk/KJw
	 3uuqj8S/naekUmkNfkNvlOKhTiKAMCn71pKJi+KgwfUBr1Rev8yeN+hiDtkkjszY7h
	 N8Wp8I96avATw==
Subject:
 Re: [PATCH net v11 1/3] net: hsr: segment GSO before per-frame forwarding
From: netdev-bot+sashiko@kernel.org
To: xiexinet@gmail.com
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 willemb@google.com, shuah@kernel.org, kees@kernel.org, petr.wozniak@gmail.com,
 qingfang.deng@linux.dev, fmaurer@redhat.com, luka.gejak@linux.dev,
 bigeasy@linutronix.de, xiaoliang.yang_1@nxp.com, skhawaja@google.com,
 liuhangbin@gmail.com, stable@vger.kernel.org, sdf.kernel@gmail.com,
 lukma@denx.de, fmancera@suse.de, danishanwar@ti.com
Date: Thu, 10 Dec 2026 21:39:02 +0000
Message-ID: <179693874249.3148.8660209847134149057@kernel.org>
In-Reply-To: <20261207213652.1989-2-xiexinet@gmail.com>
References: <20261207213652.1989-2-xiexinet@gmail.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] hsr_forward_input() (net/hsr/hsr_forward.c:888-958) segments
  every readable GSO skb from every port type.
- [Low] Two drop sites now count drops of input from the same port
  differently.

--

net: hsr: segment GSO before per-frame forwarding

This patch adds hsr_forward_input() as the single entry point for master
TX and for frames received on any HSR/PRP port. It segments readable GSO
skbs in software, and each segment then takes the per-frame forwarding
path, with seqnr_lock now taken in hsr_forward_frame(). NETIF_F_GSO_MASK
is also removed from the master's hw_features.

> diff --git a/net/hsr/hsr_forward.c b/net/hsr/hsr_forward.c
> index 44f6d9c83180a..de820b8e21005 100644
> --- a/net/hsr/hsr_forward.c
> +++ b/net/hsr/hsr_forward.c

[ ... ]

> @@ -794,3 +797,162 @@ void hsr_forward_skb(struct sk_buff *skb, struct hsr_port *port)
>  	port->dev->stats.tx_dropped++;
>  	kfree_skb(skb);
>  }
> +

[ ... ]

> +/* One count per rejected GSO input on its entry device. */
> +static void hsr_gso_drop_stat(struct hsr_port *port)
> +{
> +	if (port->type == HSR_PT_MASTER)
> +		dev_core_stats_tx_dropped_inc(port->dev);
> +	else
> +		dev_core_stats_rx_dropped_inc(port->dev);
> +}

[Severity: Low]
Should the two drop sites for input from the same port use the same
counter?

When a GSO aggregate on a slave or interlink port is rejected, this
increments the core rx_dropped counter on port->dev. When a frame from the
same port fails fill_frame_info(), it still goes through the existing
out_drop path in hsr_forward_skb():

out_drop:
	rcu_read_unlock();
	port->dev->stats.tx_dropped++;
	kfree_skb(skb);

That increments the legacy tx_dropped counter, even on slave ports. On a
slave NIC that implements ndo_get_stats64, dev_get_stats() reports
core_stats but not the legacy dev->stats counter.

So whether an HSR ingress drop is visible, and in which direction it is
counted, now depends on whether the skb was a GSO aggregate.

The new rx_dropped accounting looks correct. It matches
__netif_receive_skb_core() and the rx_dropped counting already done in
hsr_forward_do(). Could the out_drop path in hsr_forward_skb() be changed
to count the same way?

[ ... ]

> +	/* features = 0 requests full software segmentation into single
> +	 * wire frames; tx_path is true only for locally generated
> +	 * traffic on the master.
> +	 */
> +	segs = __skb_gso_segment(skb, 0, port->type == HSR_PT_MASTER, 0);

[Severity: Medium]
Does this lose GRO for aggregates that never need a software tag, an RCT
or a local sequence number on any egress?

hsr_handle_frame() now sends every readable GSO skb from a slave into
this path. Here it is segmented with features = 0, and nothing checks
first where the frame will go. Two cases never seem to get tagged in
software.

The first case is PRP SAN traffic received on LAN A or LAN B. PRP has no
invalid_dan_ingress_frame hook, so untagged SAN frames reach
hsr_forward_input(). prp_drop_frame() never forwards LAN A to LAN B:

	if (prp_is_lan_dup(rx, port))
		return true;

handle_std_frame() only numbers HSR_PT_MASTER and HSR_PT_INTERLINK
input. The remaining egresses are local delivery and the interlink, and
both get the untagged frame via get_untagged_frame().

The second case is HSR slaves with NETIF_F_HW_HSR_TAG_RM. In-tree these
are icssg_prueth and xrs700x. Both also set NETIF_F_HW_HSR_FWD, so
hsr_drop_frame() takes this branch:

	if (port->dev->features & NETIF_F_HW_HSR_FWD)
		return prp_is_lan_dup(frame->port_rcv->type, port);

icssg also uses napi_gro_receive(). Its frames have the tag removed by
the hardware, are GRO-merged, and are then only delivered locally or to
the interlink.

Inet GRO cannot merge PRP frames that carry an RCT, because it flushes
when tot_len != gro_len. So these SAN or de-tagged aggregates are exactly
what GRO produces on member ports.

Before this patch they reached netif_rx() whole in hsr_deliver_master().
With features = 0, skb_segment() runs with both sg and csum off. It
copies the payload into linear segments with skb_copy_and_csum_bits() and
computes the L4 checksums in software. Each segment then goes through
netif_rx() separately:

hsr_handle_frame()
  hsr_forward_input()
    __skb_gso_segment(skb, 0, false, 0)
    hsr_forward_frame()   /* once per segment */
      hsr_forward_skb()
        hsr_forward_do()
          hsr_deliver_master()
            netif_rx()

Is this RX cost for locally received TCP on these ports intended? The
commit message mentions a performance cost only for the TX hw_features
change, and the Fixes: tag means this would also go to stable.

Could segmentation be limited to cases where at least one egress actually
needs a per-frame tag, RCT or sequence number?

> +	if (IS_ERR_OR_NULL(segs))
> +		goto drop;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207213652.1989-1-xiexinet%40gmail.com
