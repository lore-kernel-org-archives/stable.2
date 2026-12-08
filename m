Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696853;
	b=0bhgsiFK4v8I3YFBLgsS6rsgP/XdKE0VSS2/ZuWpCbkgtELMlFFvtGWD8gk7RPIHoGA0
	 WMgFudg/Ghyz3n2NYc5xRsctXdQNrXN38Prs/bB/o0dMN9QSzGo/CyTldjWBm3yPrMTdP
	 aJlMJ/8B283cWP2i3pGpoBLSOCCgCTXffLbYrsh82U1TntmnOqtxRD+jQAvbt7+pDUQfn
	 DrOVChaoom6MD5rgOa+KsGTKkQil7Ilt3+VfauhIM00yErOa6LbactoaojeK7bMKcxmaG
	 zQWXVETYOdmvn1NxRlu78VJU+0QSo4+9SMU2S+FEo8Oh2GivXKXbIzPTkFKId0Fk5vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696853;
	h=DMARC-Filter:DKIM-Signature:Mime-Version:User-Agent:Cc:Subject:
	 In-Reply-To:X-Lms-Return-Path:Content-Transfer-Encoding:To:From:Date:
	 Content-Type:References:Message-Id:X-Original-From;
	bh=3i6F968wG+xW/EBWDSA0+SEvdOlcDZWVDYY0D9xV7OY=;
	b=ieOnP8PC+q3ravLW7Ll8mfD83JltuELnUKutNL78O9fy7n2FKqxu9eXJa/DZF9ieTtya
	 BhwljdpIQwxHqNcoG5AG3tQIo9RHLmhIReyZgE95FmxDmZG252kM+eYB6N8SDKTr2MaZ6
	 0KfLFKg+R8p54toM6+ZZbZTBFYGRLpK+Odvu0HPNeMiXIpQbm24gxNYffBoJYYRyJ5z+t
	 I276u90HYFKV4kMYoF4jtlbojogUzG0SE9loTwGjsumr8nuj3CLmGxV+YwSPXHoTgNv03
	 KWmm9p/lKO8qrW2YV0f/vsuTXBGrigQCm2tztSQkL6Mv87Fb41ZhstUKQfaXJVokn6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=XEL8MhvQ;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5818606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 02:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5818606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=XEL8MhvQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796696846; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=3i6F968wG+xW/EBWDSA0+SEvdOlcDZWVDYY0D9xV7OY=;
 b=XEL8MhvQR6hXBCGQBrLtN2JSFReVa1Ck/pzOI5N6zYNZo3eCaaU3i4jBPdFxHWqVA1fDHW
 og0YuOL4eAWA9KkW4isXgk0fw/mITmfH6QihXz6ngoeAH0F2pUQxPTInvS0cCmbI4EQc0/
 WWMcEQsP075ptu3EUuIh15B3q15cztYyyCIuUU4YbB46A7oeZXHHIoCcXx6uSAohlDyDS0
 oQaNjthLpxwM7+iKRxYUoxFHi8Cp2SS+t0Y+ZJuz0ACXqfzdKnavQvmNYW6t8vSCQk1QDc
 fDIA9cU3EZdFKrEwycdkrBdMusDfGUmL0YJ1Bfm92DtzNuip56FKcOcK+ZAqYw==
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, 
	"Jason Wang" <jasowangio@gmail.com>, 
	"Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, 
	"Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>, 
	"Narcisa Vasile" <narcisav.kernel@gmail.com>, <stable@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net] tun: reject oversized skb head allocations
In-Reply-To: <willemb.30d4ad4cfe4a3@google.com>
X-Lms-Return-Path: <lba+26b176b0d+3fb046+vger.kernel.org+zhaogongyi@bytedance.com>
Content-Transfer-Encoding: 7bit
To: "Willem de Bruijn" <willemb@google.com>, <netdev@vger.kernel.org>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Date: Tue, 8 Dec 2026 10:27:02 +0800
Content-Type: text/plain; charset=UTF-8
References: <20261129020508.70428-1-zhaogongyi@bytedance.com> <willemb.30d4ad4cfe4a3@google.com>
Message-Id: <3efaf039-32a3-4738-a016-88814bc2aa36@bytedance.com>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>

Hi Willem,

On 12/8/26 10:14 AM, Willem de Bruijn wrote:
> Please also fix the same pattern in tap_alloc_skb() and
> packet_alloc_skb(). Separate patches, but as one series.

Thanks for the review. I'll send v2 as a three-patch series, with one
patch each for tun, tap, and AF_PACKET.

>> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> 
> This was introduced in commit ce7c7fef1473 ("net: tun: change
> tun_alloc_skb() to allow bigger paged allocations") (ae6db08f8b56 for
> af_packet and 37dfe5b8ddeb for tap).

I'll use ce7c7fef1473 for tun, 37dfe5b8ddeb for tap, and ae6db08f8b56
for AF_PACKET in the respective Fixes tags.

Gongyi
