Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633237;
	b=Y2uRn7kv8+IcDovHIlF+EuId1hPeJioxHMlXW2gJSViLpO7bBvOUDDw8mF+CUods7Sou
	 JmS+WyT716AJyauSMBIL5Lzoup0QtMnSxUrt6dBTnHx3jvF7vzvnvARrX036T2nBqH57g
	 Z2dkTYfyGayz5pf2yS9tsg+HPBoN4M+EriH/l/XmjPdZ+Vp9WSp2HQOp7rkQxHOcfbc80
	 gzHKJfClvDZ7mCXjeZ39T8p910Ok3lE0VvmqOe1M4yOI0xjht4GZS0hPkXjKUMUjM4rxT
	 ISPFj0LzkPTDmLYnVhhlfAMqpHX76sFC2CzcV3PMB/l1IAO9gR+lBFyPvN5tk7UXTvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633237;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=zrLQEUFszOF1/nG4jcsdurNkSsy2u2+9c7ZzLinPVps=;
	b=rMhU7Op2orrZo72q2P6zSKr1jSzSk6ew8BQdp6tNocfTpNh69/o6eBc+e260vbZd6ykE
	 eyDZVayEQukbFQltkrmTsuCic2yRsLYYWtKc9o8HUTvfs4O626xr8dbJiBjKrGZQame+R
	 AixoT7iK8IcKAiJ5cb6CUF6UXpYaUO1XbYrNNL0Z4FN9kZ2V/vwu8S1yJ1KQIYzUsrBco
	 s/v7gsdPVAq3FMnj8RLTou3kFVGwlU5JLPuol1bnqaMtXgVIw0W1XKAsgReIYJUvXx3qR
	 GM5tqL2UODViE7P+zg+H+mzjHSdRORmMg2K6t/m6AJ3N3Crm+8s+UiioFLFTwfNh6lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=XS+suBL+;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747A3606A321;
	Mon,  7 Dec 2026 08:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 747A3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=XS+suBL+
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id 940B220185;
	Mon,  7 Dec 2026 09:47:15 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id X6lp8zQ3Qiup; Mon,  7 Dec 2026 09:47:14 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id CEF5B200AC;
	Mon,  7 Dec 2026 09:47:14 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com CEF5B200AC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796633234;
	bh=zrLQEUFszOF1/nG4jcsdurNkSsy2u2+9c7ZzLinPVps=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=XS+suBL+Lzx2OsdLtphFCptqI0d2chYxRv0L53UNwAImLPFq5hn86FRThYM2vxZ/g
	 iWvZ1hWsDVCsooMZMTt+GMSAjHboGJHfGQv9+qFLvrx9PiExXva0V4HLrm8s2B/vAG
	 wNQTgiR0gNFXqqoNNXAOAMZa7sIi6L5wloO3X+iRa20MBJii7aToHa11JVCMjjdtXu
	 /Cci2F9NTpws2qMu1gxSQKJG9FiZiT3jlGk7J093FrlVthGWi29EUKo06N3wOaTXdB
	 //gimcSmBoVK9LUemYR8wh/+tL13bP67uZZpr5GyKDJt8cANhEf0ChQaWehZqbb6ms
	 DNFZRziIGV6MA==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Mon, 7 Dec
 2026 09:47:14 +0100
Received: (nullmailer pid 976829 invoked by uid 1000);
	Mon, 07 Dec 2026 08:47:13 -0000
Date: Mon, 7 Dec 2026 09:47:13 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: Rustam Mustafin <rmustafin@cloudlinux.com>
CC: <netdev-bot+sashiko@kernel.org>, <herbert@gondor.apana.org.au>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <horms@kernel.org>, <netdev@vger.kernel.org>,
	<ipsec@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH ipsec v2] xfrm: use the frame's own socket in the too big
 checks
Message-ID: <axZykZJDCR2qwSGp@gauss4>
References: <20261123104236.4179425-1-rmustafin@cloudlinux.com>
 <179551712630.3135.52212996809224784@kernel.org>
 <CAG6=z5vW4aPe9f5S_8m73oKvEkxSZySc7tJJo_hbK7F-bL3ZJA@mail.gmail.com>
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
In-Reply-To: <CAG6=z5vW4aPe9f5S_8m73oKvEkxSZySc7tJJo_hbK7F-bL3ZJA@mail.gmail.com>
X-ClientProxiedBy: EXCH-02.secunet.de (10.32.0.172) To EXCH-01.secunet.de
 (10.32.0.171)

On Fri, Nov 27, 2026 at 09:41:07PM +0700, Rustam Mustafin wrote:
> On Tue, Nov 24, 2026 at 5:45 PM <netdev-bot+sashiko@kernel.org> wrote:
> > Does iptfs_is_too_big() in net/xfrm/xfrm_iptfs.c still have the same
> > mismatch?
> 
> IP-TFS has its own output path, which this patch does not reach. It is
> fixed in a separate patch:
> https://lore.kernel.org/all/20261127142550.66326-1-rmustafin@cloudlinux.com/
> 
> > This isn't a bug introduced by this patch, but this branch leads into
> > xfrm6_local_error(), which looks like it can leak kernel heap memory:
> 
> It is pre-existing and this patch does not change that path, so I have
> left it for a separate fix.

This one was removed from the ipsec patchwork with 'changes requested'
before your reply. Please resend it, so we can track it properly.

Thanks.
