Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499632;
	b=gyl9855I7cOlPG6xMp3VR5Q3xAtla/N9IPOx+df/AOyF3G8eXAfr4TenHWoZpkI+uzqY
	 g6T/j9ADwXvooFF8zvIEaRWsVMy2+2u8vmXps29jRDBv/Jc9RiGOUZ5tuKX9WKom0UZbT
	 pYzj921uRBWAhoYl2xpZhyKeNRMoFxhW7hmaDfD8jycwCPCJ316/z9BTQ2KLaatN8A9vn
	 opsS3CNcZhKshFtLjhsxgXsLVAf9KRz1Rv3Pzso9R7Z0VeYw3O+Lnq+km42F892jHOpNG
	 71ZQL4ieYyG/ElxSqSI+SjT2rSNCU/8tdDnK3BwmxqsU4Cm3Zmk53eLkCY9T0GOqQ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499632;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9XFsl0BYMOQ8wlNxfVwNHisAyua+EigeI5FWHUGph1g=;
	b=CrjWsvi3IKBYyKJ+jmMur39NaLCQCJAHO6b6ejzU1zua6CpNnRWN6XNlK8ZlLmOhS8H3
	 RIXQ/10Iuud5gnZFizfYgnEvKe3pl+AYRqm8SK5/LJ9+wLbTVqXw6w8SQImQ+1fp1E6yQ
	 Ya/2g3xH4QgHd5ed8fg7LfMhhRo8t2a52m6Tyxddi35MTTVjoIFifS/WV5f7fAkarpxQz
	 8Ws00/uK6B5YrUE1aPJD6rpuWUZ9dZgyH1EzUigWTRdOBrxSMajrN4jMl+LJ+ktrca3SL
	 ph8QOpli4GGUKvYnEppwE7Y7oVN+xQ3YA0bEK+ds7f0QTZnav0YFarB0jio/H1HFC6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm3 header.b=kqi8gQ96;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=O+ruXuPt;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6583606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6583606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm3 header.b=kqi8gQ96;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=O+ruXuPt
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.phl.internal (Postfix) with ESMTP id 07481EC0237
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:27:11 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Thu, 17 Dec 2026 04:27:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797499630; x=1797586030; bh=9XFsl0BYMO
	Q8wlNxfVwNHisAyua+EigeI5FWHUGph1g=; b=kqi8gQ96JO/jrXEeNamtD+mVdB
	rTtwch2RTJ1AXufagVWgFWM7FFfhJRbrODT7nb79S6ueHt3yfTMtSn4OgYysJyAU
	uwurD2/b9aGlDrv7Bw8NQ7xZtDM/8Xuk84rur5scVmC+SjwrOBsZ2ZinQzL7YW+7
	gTLEzYhNNj/6TdPirmN2cJaq4l8/1dH7yOUmcQ+0ns6TGNm/69V8ZiNSotd/207A
	qYNZ25oHY4dMbg5DC+j/+qRpfCkIKL08fwpSLqv9vPWD0qZC/LwA0h4gp8NUglrt
	kKGu2p7aNyLEDWJTcXU3d8zf/VNfSleB1MKRt29ur0atNlxeQmwluc87PWkg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797499630; x=1797586030; bh=9XFsl0BYMOQ8wlNxfVwNHisAyua+EigeI5F
	WHUGph1g=; b=O+ruXuPtd+/E/5TDqKYY/ole2D653DBDmaIbjZ1oTR1GaSTyc7g
	NZAE7jhCkdaoX8P5k16Tf9XxaezXiG1Ej24wq86KhA14yE40f5cnSQXZxIQNcBGY
	OrnlSXEoe6oNY3Tm9Ru372nvORC6081MDR6eQOFS+eOA+SeaGb0jke2b3TR9ogma
	r3CA5xfC462pgqUXuWEElnbwyyntmXI6x+qpsPmvEnX8abuaxq2OOzXkFDh0mR8Q
	Q091SaMb4+Zrpp88YRzS2stZZRLYmmertNbdw6JJcazQW0fBmxrPSJF1h8PCh806
	kpiMWg7pXoK33MIXa5hovPxTvwwy6JKXxbA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797499630; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=; rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:IUThI0gFi50l5nJE7dKuAt7P0UJ9MVH9XkXIIJdph+2BmUO
	a6cJ1qoYhzIATYL0Yb5SkiRVVsbtH/9QIr7EtBpUeYBApO6CkDsInvgW1zeSR3Az
	PUq5wdxVl/pcfKecvfOR4K5A8JM6C5yDD3lwwz1AeDL5QwjnBUQg25wqKx9CFt+B
	7D66ZKq0Cnva4HxNIX0jU0CM3gp4814Xtih5cC2pJlfsviS13PkgU8cvADhp4gWu
	N2k21FeYg+yCu55UDW7mHQoYPJXfmkU0coL02ZLVUvjdOAV5ulQx/BdcnxQ3BrJ3
	vmsfyaU8w5+W6rgYA4ZkF0RI8Uh4gDJXWgK2COA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:A/PpszdVoDFzV0ijkxGSNtzKK020vj+neGqKY+Lq6wk=:RLZnUbdMZYdzS6kGC8e/qYG1NjcHPUURmPdbyvRCiTQ=;
X-ME-Sender: <xms:7qoja-aENpf2X3bmwkinEHXS5CCNn_tbuMnGObyvDlw3Z2FKCYN9Zg>
    <xme:7qoja-yiZek52C1tT_5wnr8RsGkZ9k4c3HITz36nabMn5j36bfPoa-2AWd895nBu5
    E643RfK5Q5S_RCQZZZfOBity8thw-37bmJyXi7NnGxzF4eCcR8_R9Ge>
X-ME-Received: <xmr:7qojayd3qEzu6sX5YFQ84wV-5rkN-sZZ2d7GlFn4FervrqpXhDZ7wOpvJFCDb6u2bjCsxcOpR7gOvBmYHW4YYXs-kTAeZqrPGQ>
X-ME-Proxy-Cause: dmFkZTFjhLuxM+EMOC7Ah/rNXPg24VxiR4wNTkaAdIrSXtxg9itmsoCJJOB7NDYDAyPRup
    cHZanKZJ883/BxrBJt8CQM6lztXlQBCufdOdeijoI4EH5ktEHanupwLNuHP049am8xfq+4
    NZiQqDPFogcvf8b6pm+4/eN4sOPwK/48uYnq6/JnJiVapHcnkB+YB/bLM4fZBJt1cCnSzD
    kOM5Cr2/YJXH9LLX6lZJprJvADi15I1cVv1WoX9xXMc0mQXwQzSQ9j217sXQx1vniCfyKA
    fufn8f1sWLZiGvhLv4BgjZXJ4zKTltG2mdLgsvk8LzVbVFaOp0cCZVEdqvlEPF7yCl92fz
    8Qr+9NpKenJUcj0yiyFIBFZAtgR8KL6LHFFTdq6G94XEEtw/gEsyvF5ZC5ATBtmuJ7gGwd
    zn+trWlweBCNj9wXA9ouyn9qmeRIxK/ekYF0A2VWf/FRLwN7FE8VuESsz0yPXl8GcJ2xzS
    eSCOPVAsxBmWMi8CjsB55h2SZn5/TfOycybzJECbY39jlxHoapWCnKflxlVgy4cPtCHh8s
    efnfQlajo4M5jWRa3ziHJg0DpxVgTFPQl1hzkmHZ8N42ep76VskKNJ7yP0E1G6sCd5r4sA
    qYAkscx60ZC/7/ZLQ2gGHL+v8eizHxbSXmbnsUjr33m1FcOHAeihlAS4D9+Q
X-ME-Proxy: <xmx:7qoja76HNjIJEJG40SLHQNBSZwpUEVyB590LjzG0MILdwAESBrexZg>
    <xmx:7qoja_IFzai7IyFqKHnByQ_QCzq69q-7a1pt99425ou3omsJfYOukQ>
    <xmx:7qoja7w3CWG7xUdsIISIxkUY8C2sNekfDVZVs4esm4OqcCO34yC7ZQ>
    <xmx:7qoja_J1NPlvIzujc_171_uNQvZwjjCNlHgp-wDBpCkMfFQMuxWO-w>
    <xmx:7qojawiyMeUtdXNXXs3x5QbgDFtmMw9jSPVZrPK9IDzknY6SgzJWVKUU>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 04:27:10 -0500 (EST)
Date: Thu, 17 Dec 2026 10:27:08 +0100
From: Janne Grunau <j@jannau.net>
To: Willem de Bruijn <willemb@google.com>
Cc: Sukhdeep Singh <sukhdeeps@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v5 2/3] net: atlantic: AQC113: Limit multicast filters to
 available slots
Message-ID: <20261217092708.GA1489325@robin.jannau.net>
References: <20261208-net-atlantic-aq113-apple-l2-filter-slots-v5-0-0eba42c741ed@jannau.net>
 <20261208-net-atlantic-aq113-apple-l2-filter-slots-v5-2-0eba42c741ed@jannau.net>
 <willemb.1ba18a3e937e2@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <willemb.1ba18a3e937e2@google.com>

On Mon, Dec 14, 2026 at 09:30:30PM -0500, Willem de Bruijn wrote:
> Janne Grunau wrote:
> > Since commit 6c1ca112a6e4 ("net: atlantic: fix AQC113 HW init: ART,
> > L2 filter slot, MAC address") hw_atl2_hw_multicast_list_set() uses L2
> > filter slots based on the firmware-assigned L2 filter base index.
> > On Apple silicon systems with AQC113 the firmware returns
> > `l2_filters_base_index = 9` and `l2_filter_count = 29` which is
> > less than AQ_HW_MULTICAST_ADDRESS_MAX (32).
> > Add a new `struct aq_hw_ops` function pointer
> > hw_get_multicast_address_max to query the number of available L2 filter
> > slots. hw_atl_a0 and hw_atl_b0 will return AQ_HW_MULTICAST_ADDRESS_MAX
> > and hw_atl2 may return a smaller value based on l2_filter_count..
> > aq_nic_set_multicast_list() uses the number of available L2 filter slots
> > to configure the packet filter to IFF_PROMISC and/or IFF_ALLMULTI based
> > on the number of unicast and multicast addresses.
> > 
> > Fixes: 6c1ca112a6e4 ("net: atlantic: fix AQC113 HW init: ART, L2 filter slot, MAC address")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Janne Grunau <j@jannau.net>
> > ---
> >  drivers/net/ethernet/aquantia/atlantic/aq_hw.h            |  2 ++
> >  drivers/net/ethernet/aquantia/atlantic/aq_nic.c           |  9 ++++++---
> >  drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_a0.c |  7 +++++++
> >  drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c |  7 +++++++
> >  drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c  | 11 ++++++++++-
> >  5 files changed, 32 insertions(+), 4 deletions(-)
> > 
> > diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_hw.h b/drivers/net/ethernet/aquantia/atlantic/aq_hw.h
> > index 338c956ad1f7..98b37d025e67 100644
> > --- a/drivers/net/ethernet/aquantia/atlantic/aq_hw.h
> > +++ b/drivers/net/ethernet/aquantia/atlantic/aq_hw.h
> > @@ -374,6 +374,8 @@ struct aq_hw_ops {
> >  
> >  	int (*hw_read_module_eeprom)(struct aq_hw_s *self, u8 dev_addr,
> >  				     u8 reg_start_addr, int len, u8 *data);
> > +
> > +	unsigned int (*hw_get_multicast_address_max)(struct aq_hw_s *self);
> >  };
> >  
> >  struct aq_fw_ops {
> > diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_nic.c b/drivers/net/ethernet/aquantia/atlantic/aq_nic.c
> > index 42e0fe9248f2..8ef54be36037 100644
> > --- a/drivers/net/ethernet/aquantia/atlantic/aq_nic.c
> > +++ b/drivers/net/ethernet/aquantia/atlantic/aq_nic.c
> > @@ -976,11 +976,14 @@ int aq_nic_set_multicast_list(struct aq_nic_s *self, struct net_device *ndev)
> >  	struct aq_nic_cfg_s *cfg = &self->aq_nic_cfg;
> >  	unsigned int packet_filter = ndev->flags;
> >  	struct netdev_hw_addr *ha = NULL;
> > +	unsigned int mc_address_max;
> >  	unsigned int i = 0U;
> >  	int err = 0;
> >  
> > +	mc_address_max = hw_ops->hw_get_multicast_address_max(self->aq_hw);
> > +
> 
> Does this have to be a callback, or can this just be a branch here for the
> atl2 case?

From the driver design it can't be a branch as the information is in
struct hw_atl2_priv only used within hw_atl2 subdirectory. It would be
possible add a field to struct aq_hw_s and set it in the hw_reset ops.
I'll update to that for v6.

Janne
