Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668812;
	b=zH8qN8NXfIZYcrGTNA/CwTfptb2tm5FaRMf8dd3gmoI4HWE/urtJofs54ddIIGjoceo+
	 kv3iZx9Hhw3Bk2e3hNzfoLaLFVoHcq0x0KsG8o0n5bFFav3N7c5KukXKS/W9OKm4BG4U7
	 Oq91NMimNQn8gTXJiJDr4pLM+0F4mOUKo4Kbr13fAij6JF5K0xiKvUGAs1p41SCBwPQ5F
	 ib3wBBf8UzXB1iMOJS4xY5Fxgh8bnQblacGHtOnIpCpE1p4HJH1Jxz5Xz07J0JFoc6OA+
	 hpkShp+wTIRA87R3VxQEYXUAgAUOSr/LnH368f3yyKwkV43SYFteY2z9psGsb3HWx0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668812;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:X-Clacks-Overhead:Message-ID:MIME-Version:
	 Content-Type;
	bh=NGsfCaxqYK5CGyetS8tSkh6naIabNkCSyNjbJG8iujI=;
	b=KfirWQ37iERqeSVMf2Eva5ktU/HXZ8e6cPMQ0+sjSxHmkOMO53KiRRjJxly1v/OFhZlf
	 QWGsBKVlDt81rK8JOhyuS80+EChOvK8uY5RHyF8wvCmtb5ZnjU75FZGFFQnnlpD7EfOR8
	 GWBUzHQ/Hd3bcurZf390Lk/V4VvUUqZnPzxQGzxhnY5E1m5veHS1pc0e1P4D0EbgVfCzC
	 Ym5Z2JT0+nV54WvE9RP2jupfmTv1SRgtG3zTdFNCBUKlpzOwH8UISJozKho/0KucWK+Rr
	 ud8JiH22U0r40trJ9doTLu1jAm7ppGglImpAKokyLo6NXxcgxrFOF3todsgxffUCzcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=TY6sp2Fm;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480CC606A32F;
	Mon,  7 Dec 2026 18:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 480CC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=TY6sp2Fm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796668808; bh=6EFrp6PGF66cKz6/kKuD5ryNEqU9mwNLPinVXD5GJz4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=TY6sp2FmtiQU6Aoxa3pCSPv3LMB1uvUhlgCoFN1ZLSoAwR1C/nncjHEBONE/zA8U0
	 9Pdf1ghiTpNYpn0vJ2JOXrsDg7B01Iy0FqPINL5woyJmmuyy73SXmCUm6KQnHLUE5u
	 gDlBOMDSNnOZokaRKzheK3h3vJwTTs21+I0xcVifUb/WWBtUS8S9gtW8d/GWPzmJwQ
	 M2xNcwLyHsCALzd6giI35M4ka9o492lK38o4Q3ShYZ9+hz2+FevXwYGZmlw+v04cwK
	 9REbnMoKXg4LEMC16gYK64qcAmAQEsiLV7kz+HRNKR8Kx/N2F3RkRXW9gOwVfNCfL7
	 q9wkTjakOW3YA==
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Tanuj Sharma <ertanuj96@gmail.com>
Cc: kvalo@kernel.org, linux-wireless@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] wifi: ath9k: validate skb length in USB HIF rx reassembly
In-Reply-To: <20261130212414.85571-1-ertanuj96@gmail.com>
References: <20261130212414.85571-1-ertanuj96@gmail.com>
Date: Mon, 07 Dec 2026 19:40:07 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <87v755sznc.fsf@toke.dk>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Tanuj Sharma <ertanuj96@gmail.com> writes:

> In ath9k_hif_usb_rx_stream(), when resuming a partial packet from a
> prior USB transfer, rx_remain_len bytes are copied from the current skb
> without checking that skb->len >= rx_remain_len. A short USB transfer
> following a large packet header causes memcpy to read past the skb data
> into adjacent slab memory.
>
> Add a bounds check before the reassembly memcpy to ensure the current
> skb has enough data. If not, discard the partial packet and return.
>
> Fixes: fb9987d0f748 ("ath9k_htc: Support for AR9271 chipset.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
> ---
>  drivers/net/wireless/ath/ath9k/hif_usb.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/drivers/net/wireless/ath/ath9k/hif_usb.c b/drivers/net/wireless/ath/ath9k/hif_usb.c
> index 7d2f292..79396ac 100644
> --- a/drivers/net/wireless/ath/ath9k/hif_usb.c
> +++ b/drivers/net/wireless/ath/ath9k/hif_usb.c
> @@ -570,6 +570,14 @@ static void ath9k_hif_usb_rx_stream(struct hif_device_usb *hif_dev,
>  
>  			index = rx_remain_len;
>  			rx_remain_len -= hif_dev->rx_pad_len;
> +
> +			if (skb->len < rx_remain_len) {
> +				dev_kfree_skb_any(hif_dev->remain_skb);
> +				hif_dev->remain_skb = NULL;
> +				hif_dev->rx_remain_len = 0;
> +				spin_unlock(&hif_dev->rx_lock);
> +				return;
> +			}

We should increase the drop counter as well when dropping:

RX_STAT_INC(hif_dev, skb_dropped);

-Toke

pw-bot: cr
