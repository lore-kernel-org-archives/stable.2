Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798084537;
	b=bFEsEfz7eDLR+qXtcYOt2tyNlE8R+SgYQqD01hT945qR8+gglPaCmOKgNmgLfbNuthLL
	 cSqH6efoCD3/Eg2emMAJAhOJa9Ihm+2v7dFWtZTVQ6CKi5iu4IqqdY1eTJ2Bl6BXNjVh0
	 xOf+HhVW++WE7ajg9yniIfwBe0LMHb8sPMlpk4wsymGpw3CWYZXJdI1QQMysDwFP40bxI
	 QbDKnA/nCE5wQ0OH1tMCwPIJBGcAdR9897eF097+ZxJelMTEoKzgqBV7m/dv3WFh/WegI
	 ib6UP4JCwJYm7AoTgxDddwowve0JsHrCaurlpwTvUyDR/ekmoNl3zjVRgAA/XlOoWVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084537;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zlXXJy37nA0+wB2kyWGHu8PSGQsAx393wRi3GRE/5VQ=;
	b=2bCMQq7Sr9DftRWkqXJFNOoXcHfhuNiXCprexmLKo82t6g1i5XKMPrb5+nd5C3cSYFfa
	 umOzJj86hCNEiL0mcBdNf0BRYjq8LlOahjf/plZn+CIPp0gnuqW2xnaGpkLT7tmHox+4j
	 +U8UMNj4VJCMNsx9rwloOLx+chmwhtU6l2PcyuqOZrz71USr7a/XSMqKRRVOPg3MUWyJI
	 A6CkDB0+LJD1yUyj76+gz2dI5OhEmnCayQ5N2mnk8vQY7OX9lF9NMmCuIMzAlKo/pZO0v
	 PFz75AjkYKUUgemcPBJV69O4ONLRT2GzIagZ5IV1DkcaU2GjM0cRYBnjTfstWd3dWLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gOKDLF3b;
	arc=none smtp.remote-ip=91.218.175.41
Received: from out-41.mta0.migadu.com (out-41.mta0.migadu.com [91.218.175.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D951E606A333
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 03:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D951E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gOKDLF3b
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NOswXZRsLTeuXNx31Uh0/AiyuAZRwbq50xjxan8Q2s4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798084534; v=1; x=1798689334;
 b=gOKDLF3bJaoikpumP+nrCoNXbxsClKHojHyq2TSb/wmyUxnlfyWv97VUdCrkdECDH8TNukNc
 fHTTiIFQ52KTPOl0Oo/tKdXGAQWN7xlf32QTpbhfYvvLn7UzZazhgVJ6maDRrWy5ic0zo+WWf8v
 5ilr8qMaLvXaEPaWvkxQ4ja0=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 81e9c491800fa8e4;
	Thu, 24 Dec 2026 03:55:34 +0000
X-Mizu-Trace-ID: 81e9c491800fa8e4
X-Migadu-Flow: FLOW_OUT
Message-ID: <9ddf7223-96af-41e1-ae2b-4fbdfe3d7298@linux.dev>
Date: Thu, 24 Dec 2026 11:55:27 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 2/2] ppp: protect SIOCGPPPCSTATS against concurrent
 compressor changes
To: Weibin Lin <linwb@buaa.edu.cn>, netdev@vger.kernel.org,
 linux-ppp@vger.kernel.org
Cc: stable@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Jiayi Zhang <zhangjiayi1014@gmail.com>
References: <20261223143831.1180197-1-linwb@buaa.edu.cn>
 <20261223143831.1180197-3-linwb@buaa.edu.cn>
From: Qingfang Deng <qingfang.deng@linux.dev>
In-Reply-To: <20261223143831.1180197-3-linwb@buaa.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 2026/12/23 22:38, Weibin Lin wrote:
> In ppp_net_siocdevprivate(), SIOCGPPPCSTATS reads ppp->xc_state /
> ppp->xcomp and ppp->rc_state / ppp->rcomp and invokes their comp_stat /
> decomp_stat callbacks without holding ppp_xmit_lock() or
> ppp_recv_lock().
>
> Concurrently, PPPIOCSCOMPRESS (ppp_set_compress()) or ppp_ccp_closed()
> can replace or clear ppp->xc_state / ppp->rc_state under ppp_xmit_lock()
> / ppp_recv_lock() and then immediately free the old state via
> comp_free() / decomp_free() and drop the compressor module reference via
> module_put(). Because ppp_net_siocdevprivate() runs under rtnl_lock()
> while ppp_ioctl() runs under ppp_mutex, the two paths are completely
> unsynchronized, resulting in a slab-use-after-free when SIOCGPPPCSTATS
> dereferences the freed compressor state:
>
>    BUG: KASAN: slab-use-after-free in z_comp_stats+0xf7/0x100
>    Read of size 40 at addr ffff88800994db78 by task race1/88
>    Call Trace:
>     z_comp_stats+0xf7/0x100
>     ppp_net_siocdevprivate+0x612/0x7f0
>     dev_ifsioc+0x11ac/0x1590
>     dev_ioctl+0x158/0xe40
>     sock_ioctl+0x49c/0x580
>
> Take ppp_xmit_lock(ppp) around the xcomp->comp_stat() call and
> ppp_recv_lock(ppp) around the rcomp->decomp_stat() call, keeping
> copy_to_user() outside the spinlocks. All compressor comp_stat and
> decomp_stat callbacks (ppp_deflate and ppp_mppe) only copy struct
> compstat without sleeping or taking locks.

STATS call should not block the TX and RX path. See:

https://lore.kernel.org/netdev/20261217090528.3993062-2-zhangjiayi1014@gmail.com/

Best regards,

Qingfang

