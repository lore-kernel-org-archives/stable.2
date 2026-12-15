Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316744;
	b=tC64bQ6CYQFQu4G3Eaf5j+wTIpnDCl0R2HvSo2ZhF4P7QcsFAu0aoytwShemXOjTCW+x
	 84DEazif/Ub2X2qfELEKhqyBoZTQ2jGHx9w36xWrVLAZ75VTUT5upDqENWbG4EPllYGn0
	 7vbv/xZeWEq1BFZ+npxAy/EusiU38OHTmSVbNu+f9wjMThJ1LfkgU9HuR42kWvhYzo64l
	 iPPHdTJtviiY4GFzuGCjSij3NjGfKxwbCrF3sXCwPGPZdbgdRN2IQ2Y5mgnzXROqvKYDI
	 UfQ7NcZi9gz3tpZMckb9iM+aHJ13RZHcmeIQ+tcIiMhkZlnprXbkf/AtgIU519WISaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316744;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=guZG2Kn9J8eN9YR91lND1aKNlo8S98YuIaPRUawwcJc=;
	b=IY9hepgt/nAuro3DaSa229Snd8BeayTfuCDSEIUX35erV4w5ihjO/d61FWLoPETrZcgD
	 j2A17ie+5P+a48XczmI2ChDvhc4B7ucc7OXkCbP5Y6prIejpwJVas/6kylBM0YKugf2JQ
	 xVwXXyoIOsGHZAbVfg063lILlekFHgm8e2PoTYDO4KpNHIR8Lv79fjggert7AqL5VklMP
	 THtHpLwvv3pcWC4V/Dzw0Fx/dZWEck2HCmVFsy4ajed8tRuOlqoTORBtTxu/Cshs6crLf
	 8n3IePlkKwl6TPD/U2GrRMo45CTad+h8hGIkfHo48GMYpy/q+hPLRQ2O8k05saF3Flw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXvGpjyn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F51606A332;
	Tue, 15 Dec 2026 06:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXvGpjyn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D185F1F00936;
	Tue, 15 Dec 2026 06:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797316744;
	bh=guZG2Kn9J8eN9YR91lND1aKNlo8S98YuIaPRUawwcJc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OXvGpjynimdwcOu3NXHdf0vaJTs/GLWlj9/8OlHKDLgLRQolvegXQqoCNNZHbUgW7
	 nlpX0Q+I6P3EqG5+HuNhth14X9OTpK5+n5eaTbrg1juYDn+Y2Gp1inlaUA6tky9Mal
	 M3Ja06s8BzTB9+BZh/BoM8gzfOBbakfMesifiEcmPuN3scMwzDiZRkBRgGoV3cD4Oj
	 pgUwUpKdGLr3C/LYIk7HT7RGgG9f9MxSk+BMX9y61CTQrH6E39QyTyHocdnf7MIkLk
	 7m05RlDPuimSNicnHEhTqdbd6yI0eKdm71SEqW16yxs+COdAY1E/gXvQPDrHLsMQEj
	 sxm6/j0GF0ffg==
Subject: Re: [PATCH v2 07/10] can: kvaser_pciefd: Bound DMA word index against
 DMA buffer size
From: netdev-bot+sashiko@kernel.org
To: lee@kernel.org
Cc: mkl@pengutronix.de, mailhol@kernel.org, pengpeng@iscas.ac.cn,
 haas@ems-wuensche.com, davem@davemloft.net, wg@grandegger.com,
 linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Tue, 15 Dec 2026 06:39:03 +0000
Message-ID: <179731674336.3133.12228087034655184152@kernel.org>
In-Reply-To: <20261213172231.3533738-8-lee@kernel.org>
References: <20261213172231.3533738-8-lee@kernel.org>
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

- [Medium] The patch changes how kvaser_pciefd_read_packet()
  (drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c) parses valid…

--

can: kvaser_pciefd: Bound DMA word index against DMA buffer size

The patch bounds the DMA word index in kvaser_pciefd_read_buffer() by
KVASER_PCIEFD_DMA_SIZE / sizeof(__le32) rather than by the byte size. It
also makes kvaser_pciefd_read_packet() check that the header, timestamp
and payload words fit in the DMA buffer before reading them.

Closes: https://sashiko.dev/#/bug/linux-b4602a33-ccf2-4d0b-af53-0cbf67d122f1

> diff --git a/drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c b/drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c
> index d8c9bfb202304..6cf04d4bf1a67 100644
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

[Severity: Medium]
This changes how kvaser_pciefd_read_packet() parses valid Classical CAN
frames. Should the commit message describe that?

Before this patch, a non-RTR data frame with FDF clear and a raw DLC of
9..15 advanced pos by DIV_ROUND_UP(can_fd_dlc2len(dlc), 4), which is 3..16
words. With this patch the same frame advances pos by 2 words.

These frames are a real input. The driver advertises CC_LEN8_DLC in
kvaser_pciefd_setup_can_ctrls():

    CAN_CTRLMODE_CC_LEN8_DLC |

At the end of kvaser_pciefd_read_packet(), this check uses pos:

    if (unlikely((*start_pos + size) != pos))
        return -EIO;

So only one of the two strides can match how the hardware lays out these
frames. With the other stride, each such frame returns -EIO, and
kvaser_pciefd_read_buffer() drops the rest of that DMA buffer.

The TX path in kvaser_pciefd_prepare_tx_packet() writes the raw CC DLC
into the header but copies only cf->len (at most 8) bytes of payload:

    can_get_cc_dlc((struct can_frame *)cf, can->ctrlmode));
    ...
    packet_size = cf->len;
    memcpy(p->data, cf->data, packet_size);

That suggests the new 8-byte stride is correct. If so, this patch also
fixes a separate RX parsing bug. Could that fix be described in the commit
message, possibly as its own patch with its own Fixes: tag?

If the hardware does pad CC frames with DLC 9..15 to the FD length,
wouldn't this instead be a regression for those frames?

The only mention of this change is the v1 => v2 note below the "---"
line, which git am drops. The commit message describes only bounds
checking:

  Bound pos by KVASER_PCIEFD_DMA_SIZE / sizeof(__le32) in the loop and
  validate that the header, timestamp, and data payload words fit within
  the DMA buffer before reading them.

Since this is marked for stable, would it help to spell out the change in
behaviour there?

> +			if (pos + nr_words > max_pos)
> +				return -EIO;
> +
> +			ret = kvaser_pciefd_handle_data_packet(pcie, p, &buffer[pos]);
> +			pos += nr_words;
> +		} else {
> +			ret = kvaser_pciefd_handle_data_packet(pcie, p, &buffer[pos]);
>  		}
>  		break;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213172231.3533738-1-lee%40kernel.org
