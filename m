Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173105;
	b=kpZxkbscdjnbdEbQhMI9ES7GpcuM3Thkb7yYn+XD1WobUvgebs28TQ8379mk2MZD3+2z
	 xbgLQzCp2rfwFuJdFMWMWq8VcjqAjucAMCA7wkU9T/iJyvrmAhYqyWO+MalT4or8cJlj6
	 HMCvOwQEqVeLP3jgze7jBYusCOXef8G9cqcCGZKScK2XxaergZ5gaist5b8e2JwlmyBVM
	 iIFDG8HVZCtRPHMsNmY4bXBXEbq8t0RCyRJPiyGB1pygo0DjDB1va7yhCfTRFArqf6dkU
	 yH3M19xMjrQ+G/I7fEETcu/wrQC8IDp9IiCjY/lnQNVh+g6GxdjNnm+UQbALMugJH9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173105;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=S8qaWWuaSmmdhPfTW3t3egyxpcA05xiMsCnehy0WBgI=;
	b=Zg7ZmDrCvb6HKyEvrPE1/71i3YniVpZAAFUh/LW0vB6nJ/GgbOK+anXeaIkyzbj2WqEo
	 OtoEO907HfhbRX6L0kKafH+dOwXWuqAhEcZuueSPPy43es8vqJAwEDDaTzATYRW2JBQox
	 qS3AXhfXxWdASXMGpNupNr+UGrrA1nNO3MmbWIN14D3QL8nK58/3MpmwzpuwTwlLDX+Pg
	 c52j9Mce8sxvU/aLWKVtX052Kp7DijiYt9d2lxslLALOeqq4voEu3p4gpMlspH3KpwlaK
	 TJKumiULxswoNxO1TEkrHJJs7M0fGzFidw39s+thlI2VuKzfzATJlVWdAxW7ouZlGcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1c2Q2sI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B0C606A33B;
	Fri, 25 Dec 2026 04:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1c2Q2sI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59B961F00AEA;
	Fri, 25 Dec 2026 04:31:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798173104;
	bh=S8qaWWuaSmmdhPfTW3t3egyxpcA05xiMsCnehy0WBgI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=S1c2Q2sIfenPldvFUuQN04OBLQpk5E/vt7j9RJ4eNziBb8oiot3eCgfa00SvONVF4
	 AtYBVl/wXbY+MqXvicdRYGfmu0B5V17L0LPtMifgmJKhl1H1kEEQztXWiZC6PN4qRS
	 RSDD16oOlDpjjMLGTWZE8YsM6ALAvsQontXkTrnf15JretYisR6+gD08uP1AIsvjdL
	 rTcdWRcPZQLZ9WSB48vsfX+tgAY5333KqKXs+xaWCDThRFqQO9tT0at3Si8tgm4e1d
	 aE9hPzVKZTGeGTiV7UuUf6N6vD3eoRnJ7zbZzeJKOGC7MYACGXalyn1FBy/9trHIXD
	 YCH4vxcCABDKw==
Subject: Re: [PATCH v4 07/10] can: kvaser_pciefd: Bound DMA word index against
 DMA buffer size
From: netdev-bot+sashiko@kernel.org
To: lee@kernel.org
Cc: mkl@pengutronix.de, mailhol@kernel.org, pengpeng@iscas.ac.cn,
 haas@ems-wuensche.com, davem@davemloft.net, wg@grandegger.com,
 linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Fri, 25 Dec 2026 04:31:43 +0000
Message-ID: <179817310390.3130.1109327661019396965@kernel.org>
In-Reply-To: <20261223143500.2034586-8-lee@kernel.org>
References: <20261223143500.2034586-8-lee@kernel.org>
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

Critical: 0 · High: 0 (2) · Medium: 1 (2) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In kvaser_pciefd_read_packet()
  (drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c), the patch…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  kvaser_pciefd_stop() can free TX echo skbs while the interrupt handler…
- [High] This problem wasn't introduced by this patch, but
  kvaser_pciefd_stop() calls netdev_reset_queue() without synchronizing…
- [Medium] This problem wasn't introduced by this patch, but
  kvaser_pciefd_read_packet() compares the record's `size` word with the…
- [Medium] This problem wasn't introduced by this patch, but
  kvaser_pciefd_receive_irq() ignores the error returned by…

--

can: kvaser_pciefd: Bound DMA word index against DMA buffer size

This commit bounds the word index used to parse the RX DMA buffer by the
buffer size in 32-bit words rather than bytes. It also checks that the header,
timestamp and data payload fit in the buffer before they are read. For
Classical CAN frames the payload length is now computed with can_cc_dlc2len().

Closes: https://sashiko.dev/#/bug/linux-b4602a33-ccf2-4d0b-af53-0cbf67d122f1

> diff --git a/drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c b/drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c
> index a0597db720864..26cd04e789a56 100644
> --- a/drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c
> +++ b/drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c

[ ... ]

> @@ -1577,13 +1581,24 @@ static int kvaser_pciefd_read_packet(struct kvaser_pciefd *pcie, int *start_pos,
>  	type = FIELD_GET(KVASER_PCIEFD_PACKET_TYPE_MASK, p->header[1]);
>  	switch (type) {
>  	case KVASER_PCIEFD_PACK_TYPE_DATA:
> -		ret = kvaser_pciefd_handle_data_packet(pcie, p, &buffer[pos]);
>  		if (!(p->header[0] & KVASER_PCIEFD_RPACKET_RTR)) {
> +			u8 dlc = FIELD_GET(KVASER_PCIEFD_RPACKET_DLC_MASK,
> +					   p->header[1]);
>  			u8 data_len;
> -
> -			data_len = can_fd_dlc2len(FIELD_GET(KVASER_PCIEFD_RPACKET_DLC_MASK,
> -							    p->header[1]));
> -			pos += DIV_ROUND_UP(data_len, 4);
> +			int nr_words;
> +
> +			if (p->header[1] & KVASER_PCIEFD_RPACKET_FDF)
> +				data_len = can_fd_dlc2len(dlc);
> +			else
> +				data_len = can_cc_dlc2len(dlc);
> +			nr_words = DIV_ROUND_UP(data_len, 4);
> +			if (pos + nr_words > max_pos)
> +				return -EIO;
> +
> +			ret = kvaser_pciefd_handle_data_packet(pcie, p, &buffer[pos]);

[Severity: Medium]
This is a pre-existing issue, but can a record whose size word is smaller than
its DLC implies still be delivered to the network stack here?

The new check bounds the payload by the end of the DMA buffer, not by the
record's own size. That size is only compared after the handler has run, later
in kvaser_pciefd_read_packet():

	if (unlikely((*start_pos + size) != pos))
		return -EIO;

For example, take a record near the start of the buffer with size 7 and a
header that says FDF with DLC 15. nr_words is 16 and passes the max_pos check.

kvaser_pciefd_handle_data_packet() then copies 64 bytes, 56 of them from
beyond the record, updates the RX statistics and calls netif_rx(). Only after
that does the size check return -EIO.

ACK, status and flush records also take effect before the size check.

Since nr_words is now known before dispatch, could the expected end position
be compared with *start_pos + size before calling the handler?

> +			pos += nr_words;

[Severity: Medium]
Is it confirmed that the hardware writes exactly two payload words for
Classical CAN frames with a raw DLC of 9..15?

For non-RTR frames without KVASER_PCIEFD_RPACKET_FDF,
kvaser_pciefd_read_packet() previously advanced pos by the can_fd_dlc2len()
length, which is 3..16 words for these DLC values. It now always advances by
2 words.

The size check at the end of the function is strict, so at most one of the two
strides can match what the device writes:

	if (unlikely((*start_pos + size) != pos))
		return -EIO;

If the device sizes the payload from the raw DLC, each such frame would now
return -EIO without logging. The later records in that DMA buffer would then
be dropped for all channels, because kvaser_pciefd_receive_irq() ignores the
error and rearms the buffer.

The in-driver hint for a two word layout is kvaser_pciefd_prepare_tx_packet(),
but that covers the TX FIFO rather than the RX DMA record.

The commit message describes this as a payload length calculation:

    compute the payload length with
    can_cc_dlc2len() matching kvaser_pciefd_handle_data_packet() so raw
    Classical CAN DLC values 9..15 under CAN_CTRLMODE_CC_LEN8_DLC clamp to
    8 bytes (2 words) rather than 12..64 bytes.

It doesn't mention that the packet stride changes too. The RX path also
doesn't test ctrlmode here, so any node on the bus can reach this by sending a
Classical frame with DLC 9..15.

Could the record layout be confirmed with Kvaser or on hardware, and the
stride change and its basis be described in the commit message or split into
its own patch?

> +		} else {
> +			ret = kvaser_pciefd_handle_data_packet(pcie, p, &buffer[pos]);
>  		}
>  		break;
>  
> @@ -1640,7 +1655,7 @@ static int kvaser_pciefd_read_buffer(struct kvaser_pciefd *pcie, int dma_buf)
>  
>  	do {
>  		res = kvaser_pciefd_read_packet(pcie, &pos, dma_buf);
> -	} while (!res && pos > 0 && pos < KVASER_PCIEFD_DMA_SIZE);
> +	} while (!res && pos > 0 && pos < KVASER_PCIEFD_DMA_SIZE / sizeof(__le32));

[Severity: Medium]
This isn't a bug introduced by this patch, but can an -EIO from
kvaser_pciefd_read_packet() leave a TX queue stopped until the interface is
closed and reopened?

The loop in kvaser_pciefd_read_buffer() ends on the first error, and
kvaser_pciefd_receive_irq() ignores the result and rearms the buffer:

	kvaser_pciefd_read_buffer(pcie, 0);
	iowrite32(KVASER_PCIEFD_SRB_CMD_RDB0, srb_cmd_reg); /* Rearm buffer */

Any later records in that buffer are lost, including TX ACK, EFLUSH_ACK and
STATUS records for every channel.

If a TX ACK is lost, kvaser_pciefd_handle_ack_packet() ignores all of the ACKs
that follow it, because ack_idx no longer matches:

	if (echo_idx != (can->ack_idx & (can->can.echo_skb_max - 1)))
		return 0;

kvaser_pciefd_tx_avail() then falls to 0 and stays there. The driver has no
ndo_tx_timeout handler to recover.

The two new -EIO returns in kvaser_pciefd_read_packet() feed the same silent
path. Commit 6d820b81c4dc ("can: kvaser_pciefd: Continue parsing DMA buf after
dropped RX") addressed this for dropped RX frames, but kept the behavior for
packet corruption.

>  
>  	/* Report ACKs in this buffer to BQL en masse for correct periods */

[Severity: High]
This is a pre-existing issue, but can the ACK records parsed by this loop use
an echo skb that kvaser_pciefd_stop() is freeing?

If the controller flush doesn't complete within KVASER_PCIEFD_WAIT_TIMEOUT,
kvaser_pciefd_stop() records the error and carries on with the teardown:

	if (!wait_for_completion_timeout(&can->flush_comp,
					 KVASER_PCIEFD_WAIT_TIMEOUT)) {
		netdev_err(can->can.dev, "Timeout during stop\n");
		ret = -ETIMEDOUT;
	} else {
	...
	close_candev(netdev);

The board-wide SRB receive interrupt is still enabled at that point, and
nothing calls synchronize_irq(). With TX frames outstanding and a delayed
interrupt handler, could this happen?

CPU0
kvaser_pciefd_handle_ack_packet()
    skb = can->can.echo_skb[echo_idx];

CPU1
kvaser_pciefd_stop()
    close_candev()
        can_flush_echo_skb()
            kfree_skb(priv->echo_skb[i]);

CPU0
    kvaser_pciefd_set_skb_timestamp(pcie, skb, p->timestamp);
    len = can_get_echo_skb(can->can.dev, echo_idx, &frame_len);

The timestamp would be written to a freed skb. can_flush_echo_skb() clears the
slot only after kfree_skb(), so can_get_echo_skb() could also pick up the
freed pointer and free the skb a second time.

[Severity: High]
This is also a pre-existing issue, but can the deferred BQL report in
kvaser_pciefd_read_buffer() run after kvaser_pciefd_stop() has reset the
queue?

kvaser_pciefd_handle_ack_packet() only accumulates completed_tx_bytes. The
total is reported by netif_subqueue_completed_wake() once the whole DMA buffer
has been parsed.

On the flush timeout path, kvaser_pciefd_stop() calls netdev_reset_queue()
while the SRB interrupt is still live. With CONFIG_BQL enabled:

CPU0
kvaser_pciefd_handle_ack_packet()
    can->completed_tx_bytes += frame_len;

CPU1
kvaser_pciefd_stop()
    netdev_reset_queue(netdev);

CPU0
kvaser_pciefd_read_buffer()
    netif_subqueue_completed_wake()
        dql_completed()

At that point num_queued and num_completed are both 0 and count is non-zero,
so this check in dql_completed() would fire in the interrupt handler:

	BUG_ON(count > num_queued - dql->num_completed);

Would calling synchronize_irq() before the reset, and also blocking or
ignoring later ACKs for the channel on the timeout path, avoid this?

>  	for (i = 0; i < pcie->nr_channels; ++i) {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223143500.2034586-1-lee%40kernel.org
