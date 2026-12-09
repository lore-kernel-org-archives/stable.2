Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789024;
	b=kx7UfsK29rwImibxXDxqO0/aMySulYmKFMiN0ukfU61U1bU7PXNXfxxSogCx6aY+f4dV
	 SsHuLA/hBxj8gtAJBxccln0tylRATk2ZfKINP3Z1pd/ol5s0pls/lBYTqxQXJ7g22Rgz0
	 I4vmE7qhjEmdHJdZ4r5cUTdlbzGSLO9lErzj58cvAAipSoXC95aS8AQ1gwwBEvMpj/pFC
	 LQx260AEq/NONFSojTLyXRbGVIjkn+HDTXi8sGsOwrr0aWbRV2V4hDNU01B771R8uxBUW
	 SiBA5RR5s7zv1zm527PShRiC+SyFqhcCQC9O25hYaz48IryPnlSNDBoMxPPNEINdULg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789024;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=46dlLtL7dGtVGCFycjcY3BZ+QtrUJMa46nKD5e8FBEo=;
	b=yRZVENptR8cAoD3IzzkoHCcOEa9ufRhNFRCzgqLGFR4HW3Er2f2OXAVd2p/rEH8UeZwM
	 EO5ut2v3tURVTCk5X1uDBPin0tUAq17mHGhKGwiejKxgLxfTFjlS3OjAKaYnJ/S8qiAn1
	 n8sLPuyqhPSDUXnFii9ZtcclHm8n82qRYLjgB9GYjDy1XCtKqFR9gavo4yZY2bldqOo/E
	 b/9Eg6mJuRZX2ycUjmdSXb+elbFMt6sSmYXyYUl6SKkvIPvM4Iz2xFk8GNvfX0oFTWRow
	 1BI2N/elxG9athzxVWNwpDi42dj00ilZOvLcv/LytFKH91zAb/E9DuW4tE1zbSAY+8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB45606A31D;
	Wed,  9 Dec 2026 04:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACB45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 9 Dec
 2026 12:03:34 +0800
Received: from mail.aspeedtech.com (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Wed, 9 Dec 2026 12:03:34 +0800
From: Joe Wang <joe_wang@aspeedtech.com>
To: Liu Chao <liuc63@xiaopeng.com>
CC: <gregkh@linuxfoundation.org>, <neal_liu@aspeedtech.com>, <joel@jms.id.au>,
	<andrew@codeconstruct.com.au>, <ryan_chen@aspeedtech.com>,
	<billy_tsai@aspeedtech.com>, <zhugl3@xiaopeng.com>,
	<linux-aspeed@lists.ozlabs.org>, <linux-usb@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH] usb: gadget: aspeed_udc: fix u16 truncation of descriptor lengths
Date: Wed, 9 Dec 2026 12:03:34 +0800
Message-ID: <20261209040334.1677933-1-joe_wang@aspeedtech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261027024029.1310175-1-liuc63@xiaopeng.com>
References:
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

On Tue, Oct 27, 2026, Liu Chao wrote:
> -				    u16 tx_len, struct ast_udc_request *req)
> +				    u32 tx_len, struct ast_udc_request *req)

The u16 truncation issue looks valid, and widening both tx_len and
total_len to u32 makes sense.

However, as pointed out by the Sashiko review, this change exposes an
existing DMA descriptor ring wrap-around issue.

I would suggest limiting the maximum DMA stage size as follows:

    descs_max_size = ep->chunk_max * (AST_UDC_DESCS_COUNT - 1);

Could you include this fix in v2?

Also note that according to the AST2600 datasheet, the maximum transfer
length per DMA descriptor is 4096 bytes, rather than 7680 bytes.

This has already been fixed in our ASPEED SDK:

https://github.com/AspeedTech-BMC/linux/commit/09b74a8c153ce122213dd8a121a5f25fa1ec1402

This should be addressed separately.

Could you clarify whether this issue was observed on real AST2600
hardware or identified through static analysis? If tested on real
hardware, please share the test scenario and results.

Thanks,
Joe
