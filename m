Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494839;
	b=Jlrqx5H7WR1GE1/O4pQHed9nxk5ihXic+gKE1gFd3ybRO+iS0K9ZmdbyCBU+Heww54Wm
	 SFHRiY+33tXTvXJFd5UEhAyUMVe0sZp7yurg1spNHQtfCxLuophoMGQ580z4av5eLIkC5
	 7F9YiIbDrxEph9Rhphkpv5cd7K+kkWvJU0pjzwMeRQyMW0EBjTCn2TEOovd9r35iYJ1ZY
	 twmJ13witFHPWmXL7iaScuAAybeCg69IacA2cfHOb9H2wBzstKCpq9nwVVR7arTezcGLQ
	 ooVLRqYD8Z6fVoupQ1V7z1ErPT4y3aXhgDiBduIXM3oMjs8t93RcA75BJ6zVBlBXTjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494839;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy;
	bh=vC4H8x3+MGtJrKBLVbN0y7WF3gq/b+vhFBQUuHU++XY=;
	b=ZVDFwQfVhufiGk2Q5cnyq2Vu/xMni+8gpEnyFgb6Ru8LAWaSIOA1OnvqSj3CNYB4wG+D
	 tm7kzkFPjDvTmmsvQrxjhpHHOFpVqEAzdIKa+NgrcaNGnRaP21iC26Y1y/QV06HPPThkx
	 cen03fIEBbbU9VSZDxguOqvWfD66hDbrFc0LHblGotdI+8/y8naIB27QNF3g8YDRWqtdO
	 rZiYdRDKRzloW01B77XoxswYZta8bGGU7HErZHm2o7zfLqLxyLKH5U8TKn8uPYUmr7NPh
	 2zWWwOMMKa7YA9/YauAApr9vVQEQrpdYu82oru3F+h6azZcdwzFSnIi2vmyOkN4y/DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=k1Vrf0Rb;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7084F606A329;
	Thu, 17 Dec 2026 08:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7084F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=k1Vrf0Rb
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id 756BF20820;
	Thu, 17 Dec 2026 09:07:16 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id HMqH0H2c9OWW; Thu, 17 Dec 2026 09:07:15 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id D40CE2080B;
	Thu, 17 Dec 2026 09:07:15 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com D40CE2080B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1797494835;
	bh=vC4H8x3+MGtJrKBLVbN0y7WF3gq/b+vhFBQUuHU++XY=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=k1Vrf0Rb5CA5bdrXftyGeJYYseeT3kXGeL/Hh0+jhmf6Llta10qXzJA1dWqUGVOiI
	 Ufy9uRFq01V6T1PqmWYFVoaUhJmghoU2ljuxPpw266PfIgNUaOLKw58WgZe5QPpFX2
	 v0D2bM+Xfn/l7KTvEggyeMlqhLqJ0U26JImTrIgbAWyk/TKB4Pwudnhs+TiVbLPcWb
	 c51xjaWoKA/3Ja1Lwn/o4bq6P7vRC2YPliedbE0zGtW0M62YN45S4bZ2Pzi+ogSFhc
	 9a5aUYbZDqZoyo0OwkD+IOpCu6DCyj3d5O6cJJDOH1WV0sKdDf1u909JywOJ7/3E+I
	 w4B9jDLRMqkrA==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Thu, 17 Dec
 2026 09:07:14 +0100
Received: (nullmailer pid 2858720 invoked by uid 1000);
	Thu, 17 Dec 2026 08:07:13 -0000
Date: Thu, 17 Dec 2026 09:07:13 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <pointerliu@126.com>, <herbert@gondor.apana.org.au>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>, <horms@kernel.org>,
	<ipsec@lists.linux.dev>, <netdev@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH net] xfrm: ipcomp: clear SKBFL_MANAGED_FRAG_REFS after
 trimming skb
Message-ID: <ayOYMXQLsU0zfZjt@gauss4>
References: <20261209080949.1268029-1-pointerliu@126.com>
 <179715262420.3136.9381860221874594857@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179715262420.3136.9381860221874594857@kernel.org>
X-ClientProxiedBy: EXCH-03.secunet.de (10.32.0.183) To EXCH-01.secunet.de
 (10.32.0.171)

On Sun, Dec 13, 2026 at 09:03:44AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The Fixes: tag blames the wrong commit.
> 
> Pre-existing issues:
> - [High] IPTFS output aggregation leaks page references through the same
>   SKBFL_MANAGED_FRAG_REFS mechanism this patch fixes in ipcomp, and the…
> 
> --
> 
> xfrm: ipcomp: clear SKBFL_MANAGED_FRAG_REFS after trimming skb
> 
> This patch clears SKBFL_MANAGED_FRAG_REFS in ipcomp_post_acomp() right
> after pskb_trim_unique(skb, 0) drops the original fragments. Without it,
> skb_release_data() skips the unref for the newly allocated GFP_ATOMIC
> compression pages that get attached as frags, and those pages leak.
> 
> > Fixes: 753f1ca4e1e5 ("net: introduce managed frags infrastructure")
> > Cc: stable@vger.kernel.org
> 
> [Severity: Medium]
> Is this the right commit for the Fixes: tag?
> 
> The sequence being fixed is pskb_trim_unique(skb, 0) in
> ipcomp_post_acomp(), followed by attaching the pages that
> ipcomp_setup_req() allocated as frags:
> 
> net/xfrm/xfrm_ipcomp.c:ipcomp_setup_req() {
>     ...
> 		page = alloc_page(GFP_ATOMIC);
> 		if (!page)
> 			break;
> 		sg_set_page(dsg + i, page, PAGE_SIZE, 0);
>     ...
> }
> 
> All of that code appears to come from eb2953d26971 ("xfrm: ipcomp: Use
> crypto_acomp interface"), which went into v6.15.
> 
> Before that commit, ipcomp_output() called skb_linearize_cow(skb). That
> goes through __skb_linearize()->__pskb_pull_tail(), which calls
> skb_zcopy_clear() once data_len reaches 0. That clears
> SKBFL_MANAGED_FRAG_REFS.
> 
> ipcomp_compress() then memcpy()'d the compressed output from a per-CPU
> scratch buffer into the linear area. It never attached page frags to the
> outgoing skb.
> 
> With Cc: stable, the current tag points at 6.1.y, 6.6.y and 6.12.y. Those
> trees have no ipcomp_post_acomp(), so the bug isn't there and the patch
> won't apply.
> 
> Should this be the following instead?
> 
> Fixes: eb2953d26971 ("xfrm: ipcomp: Use crypto_acomp interface")

This should be easy to address, please fix it with a v2.
