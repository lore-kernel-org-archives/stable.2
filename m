Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842349;
	b=Axu9g0zdvmX16/Qd/+tt1XNzTTFS/s/xK+hm+s0Vbk+WLQ59PlQI6vdWotvAPlXP4qai
	 Tq/tGtlve8OH5DtcL0Ob52S/RrSA09zsH03EFKPXWrr4uyLsRcuOohnOIpCJpoPAhtc3Z
	 9WVrkFqdM62sZtvUZG6XYiKxloHo+ycmBzdx9MLRRPnEFA7LmJNIBP9cCBa/JRxVVzrWz
	 zb007CUCrFgkhzL02k54Yv+cMfE3yIeb/S0U+sUR6cnXtZ4RuwxKMJQKoTv6KWHg4dD2B
	 Vbv9KEAqSfFxC4aEMCHN1fUnFfAJbjlKBJSWkk8xSbUBd+uAuJpnZj/6j+puZTlk14Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842349;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=X27UuJUdy0EkGdPzBh3xIWn4XsI/5riuTUmQv28tS5w=;
	b=K3wSXDcKr6G0ScMLEZc8vqPLVNUm7Vv9tWHHFiwoyn/FaGmxcVtnqZKg7AP4Ak6Tf6jB
	 YkjIOk4xz3h/apJVofEIKnFSwFlN51iMqFvPxK8IKYOxs6S5UyLuJ9bXEmInBrutpCZt9
	 OCHUVc9KCitwq7/Np0pjmAYHdGfdeDTpawP1MnBvaLqBohyjzE6ZGHdSgWZKFMdQBwRkY
	 X8/4DxOCks0OMP8R6EsI1PLU3uAt/0kid10OpuBVsdO0YuURFVzLFm5lY8mTaHYQT/Gmj
	 LvuHiOTz30wZOBr0Msf99pHLUOGpWYD3uEMh0+aqTYRWWlIT0ZL0SDVW7v3kC4IVZTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGlpD6p8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBA6606A31A;
	Mon, 21 Dec 2026 08:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGlpD6p8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D7891F000D9;
	Mon, 21 Dec 2026 08:39:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842349;
	bh=X27UuJUdy0EkGdPzBh3xIWn4XsI/5riuTUmQv28tS5w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aGlpD6p8tSssBD6ZfdUeJPcayLSqXBDjYrKpsmSmuWrE7MKxqHGuSKIRc88+qryUs
	 h0zUq/YqI58AL88rfT5y5xPHPAaSMfNlmcSDsN+ATBp+kq96k5XM/NLm3dVwWWiiM7
	 Ouc4T39shRpgBUzkuwDbbjEdtoqwSxOVPpzhAqC8+n3cQL54NfYNK2od/lsJ+LnJEy
	 N2WZ/ZCReKGImvFq9jnH8f/0hR25JsBWCTS4P+6nBYFmI4uxlR5oFWTPScm4GL9zvg
	 YH+DGN/y89dFHHWuFHWqX/biLyp+xSEVnGPqwwEuM4rOAjJyP8v++mIQ17P95++rlJ
	 tr+6F1i5zLMkg==
Subject: Re: [PATCH net] net: slicoss: reject transmit completions that name
 an invalid buffer
From: netdev-bot+sashiko@kernel.org
To: guozh23@xiaopeng.com
Cc: LinoSanfilippo@gmx.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Mon, 21 Dec 2026 08:39:08 +0000
Message-ID: <179784234816.3147.3955582994654138773@kernel.org>
In-Reply-To: <20261217072118.2322030-1-guozh23@xiaopeng.com>
References: <20261217072118.2322030-1-guozh23@xiaopeng.com>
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

Critical: 0 · High: 0 (1) · Medium: 1 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new check gives an out-of-range completion handle the same
  return value as an empty status ring, even though the bad descriptor…
- [Low] The commit message does not say that a working device cannot
  produce an out-of-range index.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the RX path
  trusts a device-written DMA field in the same way the TX completion…
- [Medium] This problem wasn't introduced by this patch, but
  slic_next_compl_idx()…

--

net: slicoss: reject transmit completions that name an invalid buffer

This patch adds a bounds check in slic_next_compl_idx(). A handle written
by the device whose low 16 bits map outside txq->txbuffs[] now becomes
SLIC_INVALID_STAT_DESC_IDX instead of being used as an index. This stops
slic_xmit_complete() from unmapping and freeing entries past the end of
txbuffs[].

> slic_next_compl_idx() derives the transmit buffer index from the status
> descriptor the device writes:

[ ... ]

> A userspace copy of slic_xmit_complete(), given a status descriptor with
> hnd = 0x101, indexes txbuffs[256] and is reported by AddressSanitizer:

[Severity: Low]
The handles that come back in the status descriptors are set by the
driver in slic_init_tx_queue():

		desc->hnd = cpu_to_le32((u32)(i + 1));

Here i runs from 0 to SLIC_NUM_TX_DESCS - 1. A device that behaves
correctly only echoes these values, so idx is always in range.

Could the commit message say that this only triggers with faulty or
malicious hardware? Could it also say that the ASan report comes from a
userspace copy and not from real hardware? With Fixes: and Cc: stable
present, that would help in deciding between net/stable and net-next.

> diff --git a/drivers/net/ethernet/alacritech/slicoss.c b/drivers/net/ethernet/alacritech/slicoss.c
> index 9456ffd5067e8..95fcabd556b2b 100644
> --- a/drivers/net/ethernet/alacritech/slicoss.c
> +++ b/drivers/net/ethernet/alacritech/slicoss.c
> @@ -91,6 +91,8 @@ static unsigned int slic_next_compl_idx(struct slic_device *sdev)
>  		return SLIC_INVALID_STAT_DESC_IDX;
>  
>  	idx = (le32_to_cpu(stat->hnd) & 0xffff) - 1;

[Severity: Medium]
This isn't a bug introduced by this patch, but is a dma_rmb() needed
between the stat->status check and the stat->hnd load here?

The device writes both fields into coherent DMA memory. On weakly
ordered architectures the hnd load could complete before the status
load. It would then read the stale 0 left by "stat->hnd = 0;". That gives
idx = 0xffffffff, which equals SLIC_INVALID_STAT_DESC_IDX, and the
descriptor is consumed anyway.

Would that lose the completion? The txbuffs[] skb and its DMA mapping
would stay unreleased until slic_xmit() overwrites buff->skb.

slic_irq() already uses dma_rmb() for the shared memory isr field.

> +	if (idx >= SLIC_NUM_TX_DESCS)
> +		idx = SLIC_INVALID_STAT_DESC_IDX;
>  	/* reset desc */
>  	stat->hnd = 0;
>  	stat->status = 0;

[Severity: Medium]
Is this really handled the same way as the empty descriptor? The empty
case returns before touching the ring:

	if (!stat->status)
		return SLIC_INVALID_STAT_DESC_IDX;

The new case only overwrites idx. The function still clears stat->hnd
and stat->status and advances stq->done_idx. It may also rewrite
SLIC_REG_RBAR and rotate active_array. Then it returns the same sentinel.

slic_xmit_complete() reads that sentinel as "ring drained":

		idx = slic_next_compl_idx(sdev);
		if (idx == SLIC_INVALID_STAT_DESC_IDX)
			break;

Can completions the device already posted after the bad entry go
unreclaimed in this pass? slic_poll() then calls napi_complete_done() and
acks with slic_write(sdev, SLIC_REG_ISR, 0). Those entries are only seen
again on a later SLIC_ISR_CMD.

Say slic_xmit() stopped the queue, and the good completions behind the
bad entry were needed to reach SLIC_MIN_TX_WAKEUP_DESCS. Could TX then
stall, unless the hardware raises another CMD interrupt? The driver has
no ndo_tx_timeout to recover.

A low field of zero already took this consume-then-break path before the
patch. The patch extends it to every idx >= SLIC_NUM_TX_DESCS, and
nothing is logged.

The existing bogus completion check further down in the same loop warns
and continues:

		if (unlikely(!buff->skb)) {
			netdev_warn(dev,
				    "no skb found for desc idx %i\n", idx);
			continue;
		}

Would a separate skip result from slic_next_compl_idx() fit better? The
caller could then log a ratelimited warning and continue.

The commit message also says:

  Treat an index that does not describe a ring entry as an invalid
  completion, the same way as the empty descriptor above.

That doesn't quite match what the code does.

[Severity: High]
This is a pre-existing issue, and it is outside the lines changed here.
If values written by the device are treated as untrusted, should the RX
length in slic_handle_receive() be checked too?

drivers/net/ethernet/alacritech/slicoss.c:slic_handle_receive() {
    ...
			len = le32_to_cpu(desc->length) & SLIC_IRHDDR_FLEN_MSK;
			skb_put(skb, len);
    ...
}

SLIC_IRHDDR_FLEN_MSK is 0xffff. slic_refill_rx_queue() allocates the skb
with alloc_skb(maplen + ALIGN_MASK, gfp), where maplen is
SLIC_RX_BUFF_SIZE (2048) and ALIGN_MASK is 255. Alignment and
SLIC_RX_BUFF_HDR_SIZE are reserved after that.

Can a device that reports a length larger than the remaining tailroom
make skb_put() hit skb_over_panic() and BUG()?

A check against SLIC_RX_BUFF_SIZE - SLIC_RX_BUFF_HDR_SIZE that drops the
frame and counts an error would prevent that.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217072118.2322030-1-guozh23%40xiaopeng.com
