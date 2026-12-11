Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970341;
	b=koYkQJ/FcU4S30vOw/CuznGMc71V8J/AZAXNNogfp3EtJ/6E9agsbscbSBc23C0TS2So
	 sWEIc81zMbrhtOU0ptA1N1J/VhHoEWRgmogwSnIYBA+g+TU4pVxvTMVNyqk5TjPCM1mdY
	 a1GHb3g3lfi5MCT5cUG5D8ItKLLWcPYhNiu6/aRK4RATzsD/JrklPyRLYLzh8UihBo/Il
	 p/g+dXzLbAf+9qTr3VqGI6/lJf/8oSK+XOrFz03g60z4NB1hWDomwh5ArpgYY+g/vOcNd
	 Ri0GXgodFZyAYqqbZ+/JnhF8aXcm81h2+F6CA/kqLV9jxhXqQeQXrytJjhvslAVPoVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970341;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=VwENydov+IyFxbxFDheAw7jFx7N6c43IQ216FnOrz7k=;
	b=AcgcewfapZv2HMyQV+kPfFOE6+qJ0bLev7BDsL8CQIx85DOYlsNe2fbti/4epfB5aeco
	 FuhvZuKhYZ5CWBq12N+zWmVVNGjI5Zf7YqigwoHqmeDOLn5ythXayt1/v1oK6ni/ghJPQ
	 61vf1JOYMjdQGoh4FmmNlJJae9Xx2isqIZzmw5ZBTOaOxHYohnXM2cQRxT4yW3KE1pk/w
	 YGN6rjMo3AyCxPvc5IqQIFLhTVuwYPz+BjFGQvhaOGwHsCGzw9tuiN6T4jthmRfhTPjS5
	 ds2dOmbKau52poLQU+Gz6pqxECT005DjPWy578rshkiVDp61sSqjL9uyy/2eIKD7nwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=T6CDZOFu;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02316606A33E;
	Fri, 11 Dec 2026 06:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02316606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=T6CDZOFu
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id DB8C420748;
	Fri, 11 Dec 2026 07:25:26 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id 4yf6ZF2TIkqT; Fri, 11 Dec 2026 07:25:26 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 0E3BB2067A;
	Fri, 11 Dec 2026 07:25:26 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 0E3BB2067A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796970326;
	bh=VwENydov+IyFxbxFDheAw7jFx7N6c43IQ216FnOrz7k=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=T6CDZOFuYjxWRkmw9OfKsxR6hYeZsvi9yeljjxM1W/kCfUDIUpj+q25kDwLRoNZbi
	 bv4annp2d6ycSM4oyQ5pYiyXbog6PAS7ZQiA72hOvgEYNH3bmh5Afe2ugKda598VYl
	 OPeTu6NoIv3M/UVXThK/LWpD9DGR5G2AgTcscFmEBty4kmldWu0lvZ3hAEcZYgLVTF
	 4QVUNdirzv21rV6nwSr/Q0xN94Op831J49/xSwpgrsDMHcZTfjGx9dsLV/CFfFN6Cv
	 XAETmoGo39HkzFWUeKJlsFZCIvX2+4OlJER21z0Zvf5yt1tjdzf9mHli9wH0ery2fm
	 gJdk9edSIxtDA==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Fri, 11 Dec
 2026 07:25:24 +0100
Received: (nullmailer pid 460271 invoked by uid 1000);
	Fri, 11 Dec 2026 06:25:24 -0000
Date: Fri, 11 Dec 2026 07:25:24 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: Rustam Mustafin <rmustafin@cloudlinux.com>
CC: Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, Simon Horman <horms@kernel.org>, Christian Hopps
	<chopps@labn.net>, <netdev@vger.kernel.org>, <ipsec@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, Sashiko <sashiko-bot@kernel.org>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH ipsec] xfrm: iptfs: report the too big error to the
 frame's own socket
Message-ID: <axuXVBfBravjI6-m@gauss4>
References: <20261127142550.66326-1-rmustafin@cloudlinux.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261127142550.66326-1-rmustafin@cloudlinux.com>
X-ClientProxiedBy: EXCH-03.secunet.de (10.32.0.183) To EXCH-01.secunet.de
 (10.32.0.171)

On Fri, Nov 27, 2026 at 09:25:50PM +0700, Rustam Mustafin wrote:
> iptfs_is_too_big() calls xfrm_local_error() when its sk argument is set,
> but xfrm_local_error() reports to skb->sk and dereferences it. vxlan
> passes its tunnel socket as sk for a forwarded frame that has no
> skb->sk, so an oversized forwarded frame on an IP-TFS SA with dont-frag
> oopses:
> 
>   KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
>   RIP: 0010:xfrm_local_error+0x92/0x190
>   Call Trace:
>    iptfs_output_collect+0x2c2/0x1170
>    udp_tunnel6_xmit_skb+0x713/0xd90
>    vxlan_xmit_one+0x1ebc/0x3490
>    ip6_forward+0x1573/0x35c0
> 
> Check the frame's own full socket instead, as xfrm4_tunnel_check_size()
> does, so a forwarded frame gets the ICMP error. Drop the now unused sk
> argument.
> 
> Reproduced on a KASAN kernel with vxlan forwarding over an IP-TFS SA;
> with the fix the oops is gone and an ICMPv6 Packet Too Big is sent. The
> xfrm_state.sh, xfrm_policy.sh, xfrm_policy_add_speed.sh,
> vrf-xfrm-tests.sh, pmtu.sh and ipsec selftests pass with and without the
> fix.
> 
> Fixes: 0e4fbf013fa5 ("xfrm: iptfs: add user packet (tunnel ingress) handling")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/179551712630.3135.52212996809224784@kernel.org/
> Cc: stable@vger.kernel.org
> Signed-off-by: Rustam Mustafin <rmustafin@cloudlinux.com>

Applied, thanks a lot!
