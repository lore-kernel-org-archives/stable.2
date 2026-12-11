Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974411;
	b=xpVnQSzzicc4PeulCWbmfGLl47OWHk0MpFpAvAyB8HJVKyC5d946TpBfV1vGoa2gM9Iy
	 gYyPiFlGHqgi4B0n3BOEW66mWXP/QbYe2BdLn09Ah1hSk1xq+pJPBbLlfS9Q57cRw0dgY
	 pEiLZNKw87oMraMOosouOwz0V5zkH4gsRAYlw/MiUPyhmMZGMzZM8C4I32KEKBc7ZQuqH
	 qeZgc05vQBThwCqh+SGqhL1d5YpkiX90adbfReZTzNdRZEOSzdaTZH4NDcfnudVp+tv21
	 PZRqjweYkGi0lSORilD3oAyXdcKjDdxr6EXtQVc3e2xYoj1na0Xwf3uKoe7NqyjfGNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974411;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=bFHooPx5JDO3xR5N0pJa8BZRYlJJ+U3+X2CNluNG/9U=;
	b=aCDPQJAEXzbT1a/vjUGEI/6v6Digm+p+g5CkJ7JdelUVJQzvyjmM/DeSSPoSvfp342pY
	 d8vJQ/n7Vfru5EmXYO+HeJjfnDK5XEWMObxM/kdyk3Ww/Ab4lk7yvibyAu6NT2I5X723t
	 XJeABZeaSP0CxjLbFrpC+dZOHk+akqAnDOoz8PHXsNezlacv8GN9vo6R3C/JrU2YvU9eg
	 3+v0C+DQpvpV98vbR/hfdcJ6/XHv3fBP+FS4bWd2mzKVUjsw3U1CR6xznLegCeyX+O/Mc
	 /1eLNwkKWadm4q/j/CdmlJGW2ubPg6ZL1xKaDt5vOGA+atF7J8VHt2YywepVDwVz4Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=QYqgigL1;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF027606A31A;
	Fri, 11 Dec 2026 07:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF027606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=QYqgigL1
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id A2B7D207BE;
	Fri, 11 Dec 2026 08:33:28 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id z4RqszKIWVpF; Fri, 11 Dec 2026 08:33:28 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 1FFE2207BB;
	Fri, 11 Dec 2026 08:33:28 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 1FFE2207BB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796974408;
	bh=bFHooPx5JDO3xR5N0pJa8BZRYlJJ+U3+X2CNluNG/9U=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=QYqgigL1Z5Yv0Yr+UEUuREvRNEgVHQ3sEuPVJrOaxNl6cjzirb4OLVx2iyVeZdW6j
	 Yomgp0fQKOIbmZutYVZRZVslDbeLHSQ5XWt7+10hkD8GgIwaaSNbrO0rtHUN98Z4pn
	 TkqCIjxDEA3KsEDEzcSK3ZsZlNYbYZqSxjCnxMTUqy3JwOO0w5TlZMPza379R4XOcp
	 nZFz7Hl/BVwOO37LLrzQXhUSwEsO8tj5IIf67zuA8tXuAxQaFmtTSG+tQ6VzfcvFTL
	 ToDD4bBtUc4tM3sn6q5fuIJxlnvxOUrcgcAKJ90L/G2WpTUUi8P75uY+eW+wmRDzYs
	 oiQtmBundkRNg==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Fri, 11 Dec
 2026 08:33:26 +0100
Received: (nullmailer pid 628082 invoked by uid 1000);
	Fri, 11 Dec 2026 07:33:25 -0000
Date: Fri, 11 Dec 2026 08:33:25 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: Rustam Mustafin <rmustafin@cloudlinux.com>
CC: <netdev-bot+sashiko@kernel.org>, <herbert@gondor.apana.org.au>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>, <horms@kernel.org>,
	<netdev@vger.kernel.org>, <ipsec@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH ipsec v3] xfrm: use the frame's own socket in the too big
 checks
Message-ID: <axunReKvE-8wbARV@gauss4>
References: <20261207141707.927138-1-rmustafin@cloudlinux.com>
 <179689067351.3148.33244166449591959@kernel.org>
 <CAG6=z5tduTROp8JKLMB6PGEtz1Kazq-9B2opPj9AEutiajtQ9A@mail.gmail.com>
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
In-Reply-To: <CAG6=z5tduTROp8JKLMB6PGEtz1Kazq-9B2opPj9AEutiajtQ9A@mail.gmail.com>
X-ClientProxiedBy: EXCH-03.secunet.de (10.32.0.183) To EXCH-01.secunet.de
 (10.32.0.171)

On Thu, Dec 10, 2026 at 06:23:30PM +0700, Rustam Mustafin wrote:
> On Thu, Dec 10, 2026 at 3:17 PM <netdev-bot+sashiko@kernel.org> wrote:
> > > - if (toobig && xfrm6_local_dontfrag(sk)) {
> > > + if (toobig && xfrm6_local_dontfrag(skb_to_full_sk(skb))) {
> > > xfrm6_local_rxpmtu(skb, mtu);
> >
> > Can this hand the outer tunnel endpoint address to the socket that sent
> > the inner frame?
> 
> This is pre-existing. Before commit 1620c88887b1 ("xfrm: Fix the usage
> of skb->sk") this condition used skb->sk, and this patch restores that.
> The outer address comes from xfrm6_local_rxpmtu(), which this patch
> does not change.
> 
> > [ ... ]
> > Another option is to take the DONTFRAG/rxpmtu path only when
> > sk == skb_to_full_sk(skb), or at least only when both are in the same
> > netns.
> 
> Steffen, taking this path only when sk == skb_to_full_sk(skb) would
> avoid the outer address. The ip6_tunnel case from the v1 review would
> then get EMSGSIZE with the inner address, instead of the path MTU
> report with the outer one. Should this go into this patch or into a
> separate one?

I can't find the v1 in my inbox. But do it in this patch to
make the fix complete.

Thanks!
