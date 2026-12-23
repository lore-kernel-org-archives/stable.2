Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064471;
	b=TSi7pw6jc/mcfvO0iLUtDUQzv221rozonzTQChnOGaQ0yh/qcSh3X34kn7Ra7oAGzidM
	 nGlitlEjHmIqD/aitPZ094lEh3oyaj7p4m68woQhBWSLTeAvxH9KbwMJ0UkjmuWBPtzKe
	 +dFCdoS+Bj3qv8WuPAFUhFhiLdJHNMAhF3QIaSO9+C8V3jNUK2r2kseNn35RBQExv3QTk
	 qnz7i6Ap1ouwj9/DwjtNLfscdbhIHkh+6qSPo9qJJXqOdzkTlFUHJRTKFmizqUi2u3os/
	 uJU8JvcbLmJ8mE7jSI39NDMKMY5qE77oNzg1KGf0nKt0QRxJA6X/J8NfftokANMAHYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064471;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ee4nQ17IKqVD4gMoStCLPYDUQJjXs2k1VknFxNWZrzQ=;
	b=MTwLLIYTYO/wGZqC7tMKicyYmUy/PhzywL0K8ixe8NAw4xBWGareQabI/kEMCkq+uTn2
	 zOYxjYxAbOZLvVS/mpxYiyTlwqUF4j44q6c2VlNwdrelxp6x1LJEPIR/XWa7KzajKtI6z
	 GUqlWLbvVyMjneU/ULTD/u4hyKbVMQ61tSdMi5WgiqAYYq8GKRr1u7ZsTUt84EudfRNGY
	 ynf5WCnE4q3UDStlc8R+gi1p20QHTcLKI1HwPJjtP51vcxcR2NnZHfnDQt5oJhRtYl2fH
	 szp8FmGclSG4MM7yxyI0yCJzBpVJ8AITYLZ/9uBre3FmLkM4+03+CzD+QeHO9OWw7Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bo0WLgla;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCE7606A31A;
	Wed, 23 Dec 2026 22:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bo0WLgla
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8466E1F000D9;
	Wed, 23 Dec 2026 22:21:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798064471;
	bh=Ee4nQ17IKqVD4gMoStCLPYDUQJjXs2k1VknFxNWZrzQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Bo0WLgla3pkodyyUb/GHThIWdhxtejF5aQJpncfPLYxFNzH7ENqLnJO41asKw8kgg
	 yp4io3nRX6itxUomwjW/1buMUuiDYPlTkHSBqlEgFBGVNygA9mv0AwA/aeXNe8vhWh
	 bbQCXoWGtcAWG9yZ5BowklnhgTQnYuG1ffl/oqaDH/56gxd+pdhspoJhkqxxUZqyWs
	 3LCQYsmnlxz2I7sLHCMiMCbnKYt/5FHMGDIh1pyHpkvZTLIWmDPoBXZ+VVjh/WKd/j
	 5+oLCWJ3x8WFF7FmyezvH8pSlosmUUskw/4LoGJR0l+kT8z/xSR/QS6yy+wdyZ0o54
	 uUEgnW2CM2oGw==
Subject: Re: [PATCH net v2] net: slicoss: reject transmit completions that
 name an invalid buffer
From: netdev-bot+sashiko@kernel.org
To: guozh23@xiaopeng.com
Cc: LinoSanfilippo@gmx.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 23 Dec 2026 22:21:10 +0000
Message-ID: <179806447005.179043.16682569631432878713@kernel.org>
In-Reply-To: <20261221102054.757760-1-guozh23@xiaopeng.com>
References: <20261221102054.757760-1-guozh23@xiaopeng.com>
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

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In slic_xmit_complete()
  (drivers/net/ethernet/alacritech/slicoss.c:362-366), the new…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the RX path in
  the same driver has a worse version of the device-trust gap.

--

net: slicoss: reject transmit completions that name an invalid buffer

With this patch, slic_next_compl_idx() returns a new
SLIC_SKIP_STAT_DESC_IDX value when the handle written by the device
points outside txq->txbuffs[].

slic_xmit_complete() then warns about these entries and keeps draining
the status ring. It no longer indexes past the end of the tx buffer ring.

> diff --git a/drivers/net/ethernet/alacritech/slicoss.c b/drivers/net/ethernet/alacritech/slicoss.c
> index 9456ffd5067e8..425ffe398c504 100644
> --- a/drivers/net/ethernet/alacritech/slicoss.c
> +++ b/drivers/net/ethernet/alacritech/slicoss.c
> @@ -91,6 +91,8 @@ static unsigned int slic_next_compl_idx(struct slic_device *sdev)
>  		return SLIC_INVALID_STAT_DESC_IDX;
>  
>  	idx = (le32_to_cpu(stat->hnd) & 0xffff) - 1;
> +	if (idx >= SLIC_NUM_TX_DESCS)
> +		idx = SLIC_SKIP_STAT_DESC_IDX;
>  	/* reset desc */
>  	stat->hnd = 0;
>  	stat->status = 0;
> @@ -357,6 +359,12 @@ static void slic_xmit_complete(struct slic_device *sdev)
>  		if (idx == SLIC_INVALID_STAT_DESC_IDX)
>  			break;
>  
> +		if (unlikely(idx == SLIC_SKIP_STAT_DESC_IDX)) {
> +			if (net_ratelimit())
> +				netdev_warn(dev, "invalid tx completion idx\n");
> +			continue;
> +		}

[Severity: Medium]
Can this continue leave the loop without a bound? The skip branch does
not increment frames, and frames is the only thing that limits the loop:

	} while (frames < SLIC_MAX_TX_COMPLETIONS);

The comment at the top of the loop says the limit is there so that new
completions arriving during processing cannot keep the loop running
forever:

	/* Limit processing to SLIC_MAX_TX_COMPLETIONS frames to avoid that new
	 * completions during processing keeps the loop running endlessly.
	 */

The slic_next_compl_idx() hunk also changes how a zero handle is
handled. Before, a descriptor with status != 0 and (hnd & 0xffff) == 0
gave 0xffffffff. That equals SLIC_INVALID_STAT_DESC_IDX, so the loop
ended. Now it becomes SLIC_SKIP_STAT_DESC_IDX and the loop keeps going.

On wraparound, slic_next_compl_idx() also gives each status array back
to the device while the loop is still running:

		slic_write(sdev, SLIC_REG_RBAR, lower_32_bits(paddr) |
						stq->len);

A faulty or malicious device could keep posting descriptors with a
non-zero status and an invalid handle. Couldn't that keep
slic_poll()->slic_handle_irq()->slic_xmit_complete() spinning in
softirq context, with nothing logged except rate-limited warnings?

The existing !buff->skb continue path escapes the limit in the same way,
and the commit message says this patch copies that pattern.

Would it make sense to count skipped entries toward
SLIC_MAX_TX_COMPLETIONS, or to add a separate cap on loop iterations?

[ ... ]

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but
the RX path has a similar problem with trusting the device. In
slic_handle_receive(), a length written by the device goes straight to
skb_put():

drivers/net/ethernet/alacritech/slicoss.c:slic_handle_receive() {
    ...
		/* skip rx descriptor that is placed before the frame data */
		skb_reserve(skb, SLIC_RX_BUFF_HDR_SIZE);
    ...
			len = le32_to_cpu(desc->length) & SLIC_IRHDDR_FLEN_MSK;
			skb_put(skb, len);
    ...
}

SLIC_IRHDDR_FLEN_MSK is 0x0000ffff, so len can be up to 65535. The skb
is allocated in slic_refill_rx_queue():

		skb = alloc_skb(maplen + ALIGN_MASK, gfp);

Here maplen is SLIC_RX_BUFF_SIZE (2048) and ALIGN_MASK is 255. Up to 255
bytes go to the alignment reserve and another SLIC_RX_BUFF_HDR_SIZE (34)
bytes are reserved after that, which leaves only a few KiB of tailroom.

If the device reports a length larger than the remaining tailroom, won't
skb_put() hit skb_over_panic() and BUG() in NAPI context?

Should len be checked against skb_tailroom() (or against
SLIC_RX_BUFF_SIZE - SLIC_RX_BUFF_HDR_SIZE), and the frame dropped if it
is too long?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221102054.757760-1-guozh23%40xiaopeng.com
