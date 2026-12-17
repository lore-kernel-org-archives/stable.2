Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.83.148.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512236;
	b=df13H0dMBOsVe7e2Qtk3gfheqNoTC3zJVAYtwTPI9Sn+Yx3uxi8RPxOy5JjDG2BpTVC2
	 sy+EYAJwDRusOrnCL15oGsbOHs+H4zTmYh0NU5Jxl/Z7/Naycg1tmbBMXEi9fmZJOsBle
	 ePDAOtP64zxNUA9HRG/LoBnqhnqtkeZRy3zfT6AQaiOt1hQvpnyHnkkzfj3Wrfcr/J57S
	 k6cocHZlGzR6KAWkqZ3mH3JbtFB6Y58QqcBLTd/s8/Zf/57q5W8z20gNaayPJw5t8ZSS8
	 oJBxo/yXpAvmkX4OUBintxtWP1Ijo6bgB+EiRT2kupbX/jsqDDaaJLTnqZK2jbf60ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512236;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=8STrJtllUEWaGWqPp3/dcRlWIURgQjVHB+rTY8fix7M=;
	b=RmvhZgZokR6Rn4JU1nEhbBWZZybj7fKyZ7l78A3Sp4K9ZxClnUqRKj5OYUjgClaONXtt
	 RAiLP5SsMHLeGYuULXOrEO/0HPxD2wdlW++wff30UlafI5hPw1WIkwTL+2vhha7X+9fmJ
	 5UVag+5cQQiSNCP5kdfB5Z/+cX06lqaGG+Y2I63ABDYwp4rcK/bs2qBrzWKUjJA7y5rwt
	 EcxGr6MkHGIOHtv3FzFknweaZlgURGnqBg9c2TexlBmOkbebCjs1vj6Xqd9w6TU04B64+
	 1B6885r4TKjqCFrUodBDqbD7rZ3FkPINZusvqNRMqUccgwjHSpatZaoiydgMSYyfR8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Xtk6Gc65;
	arc=none smtp.remote-ip=35.83.148.184
Received: from pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.83.148.184])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6610A606A31D;
	Thu, 17 Dec 2026 12:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6610A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Xtk6Gc65
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797512236; x=1829048236;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=8STrJtllUEWaGWqPp3/dcRlWIURgQjVHB+rTY8fix7M=;
  b=Xtk6Gc65kaYyHxrUGsoc1yO2g5ZFXbcP4uegPmJerlkTtYR1c874yCgO
   w3vsycBktlYYlqX3y+Y+BDT6id4qTb8zRn9NHEU44Pvvl2et42sHcTt1x
   1IXcbKLpJdz2dKHwIQwWW6qoyjgu5xnqHMncId6XN1lFgaEJHeguoMNF5
   x2E5dGc64stgeYU+i57A+4yqcGjY7qCXbG8xEvx8hHwWirQpI6bPEMih3
   cvx/TnG27jenCHpazBiR5p09OWTD5xKk8736YJkXOChh+GWBICkfCKsgl
   vUdk1WTlpIxIxHtHikZneZJKGBfdWGpPrsQue8HfzMPrz698cPXBuYcQG
   Q==;
X-CSE-ConnectionGUID: faC9uOn2SVSo2DfbBpGP8Q==
X-CSE-MsgGUID: Cjn1yY8USuWUiXZJyn+agg==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37066850"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:57:14 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:6829]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.10.47:2525] with esmtp (Farcaster)
 id dfe94678-342f-4ebc-be1d-f962f5a70674; Thu, 17 Dec 2026 12:57:13 +0000 (UTC)
X-Farcaster-Flow-ID: dfe94678-342f-4ebc-be1d-f962f5a70674
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 12:57:13 +0000
Received: from dev-dsk-evostrov-1a-14f749d5.eu-west-1.amazon.com
 (10.253.90.84) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 17 Dec 2026
 12:57:11 +0000
From: Evgeny Ostrovsky <evostrov@amazon.com>
To: Guo Zihao <guozh23@xiaopeng.com>, Arthur Kiyanovski <akiyano@amazon.com>,
	David Arinzon <darinzon@amazon.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>, <ena-linux-upstream-maintainers@amazon.com>
Subject: Re: [PATCH net] net: ena: reject RX buffer lengths that do not fit the RX buffer
Date: Thu, 17 Dec 2026 12:56:55 +0000
Message-ID: <20261217125656.23779-1-evostrov@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217072119.2322363-1-guozh23@xiaopeng.com>
References: <20261217072119.2322363-1-guozh23@xiaopeng.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Hi Guo,

Thanks for the patch.

The length the device reports in the RX completion descriptor is indeed
not validated today. Only req_id is checked, in ena_com_rx_pkt().

This patch cannot be applied as it is. Details below.

On Thu, 17 Dec 2026 15:21:19 +0800 Guo Zihao wrote:
> Fixes: 1738cd3ed342 ("net: ena: Add a driver for Amazon Elastic Network Adapters (ENA)")
> Cc: stable@vger.kernel.org

It is tagged as a fix and copied to stable. No ENA device is known to
report a length larger than the RX buffer, and we have no report of this
in the field. The AddressSanitizer run on a userspace copy of
ena_rx_skb() does not show that a device produces such a descriptor.
This is not a fix for an observed bug and does not belong in stable.

> +	for (i = 0; i < descs; i++) {
> +		rx_info = &rx_ring->rx_buffer_info[ena_bufs[i].req_id];
> +
> +		if (likely(ena_bufs[i].len <= rx_info->ena_buf.len))
> +			continue;
> +
> +		adapter = rx_ring->adapter;
> +		netif_err(adapter, rx_err, rx_ring->netdev,
> +			  "Invalid RX buffer length %u > %u. qid %u req_id %u\n",
> +			  ena_bufs[i].len, rx_info->ena_buf.len,
> +			  rx_ring->qid, ena_bufs[i].req_id);
> +		ena_increase_stat(&rx_ring->rx_stats.bad_length, 1,
> +				  &rx_ring->syncp);
> +		ena_reset_device(adapter, ENA_REGS_RESET_RX_DESCRIPTOR_MALFORMED);
> +		return NULL;
> +	}

The check is too late for the first descriptor. ena_clean_rx_irq() reads
rx_ring->ena_bufs[0].len before it calls ena_rx_skb(): as the size of
dma_sync_single_for_cpu(), and in ena_xdp_handle_buff(), where
xdp_prepare_buff() turns it into xdp->data_end. Both still take an
unchecked length.

It also checks a value the device did not report. After XDP_PASS,
ena_xdp_handle_buff() sets ena_bufs[0].len to xdp->data_end - xdp->data.
A program that prepends bytes with bpf_xdp_adjust_head() makes that
larger than ena_buf.len, and this loop then resets the device. With a
program attached ena_buf.len is 3520 and ENA_XDP_MAX_MTU allows a frame
of about 3512 bytes, so a prepend of more than 8 bytes on a full size
frame is enough, and such a frame is valid today.

Thanks
