Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830081;
	b=wXovDpTU4n4p7opjEqmyOW3kRydL7mvWeW/mgUpnZFpiuPhFnEkXOegeNodsCFDKXz3J
	 St0LqAwef8KKjQTWLcgLLsj0Qi1JHRcp0i6Ji7+QHa12CDyXdm8OE5C7KwMh7cxeHDGSs
	 aktA14Y1BVfqor5NQAZn5347X8Ljq6b2qMCtRve0D4Ku4QnUU2qD2+GvQIsXoUtkWGlIr
	 23eUtZ5E+5AfcDwYBB1eLwKIan3LXz+nOqsA6hi5lKzz/eS4HXgxcLOMlT8sINy/yfEnh
	 7QhWJJJacwJ42lItRPFdfknQoJkIRZbwyt9DPMj5Aj8+7OSt054RrOsqWjCwLDBFKdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=I2tu4gZPjMCI00CPIpibo37eDvifIciNRtXbUUdiS6k=;
	b=NBL1jSjsegWJmqmPQo4FFqSewHztUMd0rtpad+9r+XHb1pBqjEjFY0oP2mK5ADR92lNS
	 0ds6y6/7M0f4kMWsb54nYsngnzq0y5y1mhN8vY/v0iAROOO8asXbb8/yYF0RAILeEW3vt
	 G8afxjgNb7C4qRH+ahzoccoY+i2DtKIroEr+MeLGBDeOt6I2OrKoa2h4IopubJeNNyEZJ
	 Y6vuFgwmYU066vMf+AnXmx4FFU39SfdE0vDK0YyPm2faZZAfSExs+kAc7Y6TcbR2VNfgq
	 Gjg1Ss54xTMRUeqHIdoJDfzRXw3uEuw2btzW4p7TpvNoIWLXYBW8mFV3ELO2F9n4faQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=a9yF7DUq;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6798606A31A;
	Mon, 21 Dec 2026 05:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6798606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=a9yF7DUq
Received: from pps.filterd (m0045851.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4cUxA684724;
	Sun, 20 Dec 2026 21:14:26 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pfpt0220; bh=I2tu4gZPjMCI00CPIpibo37eD
	vifIciNRtXbUUdiS6k=; b=a9yF7DUqtFjUVrwYkrUOSS7VY47wOq4G/W1VjYXRS
	nxBHSJFO/3Q8C9ux1l5xTBqMlPKqQ4XVXpvV1vTGkk7RNehaZLV7ZydYYfP1f913
	GwIQ/j+aA3y4phbQfAwrAlNd4WMaCvjSzOD0JROovB9HLW1fqJ1fHgjYZHD7amES
	SNP0YovL+ljLdR9w4CYyeKjgZfuBoasj6toaPlYdDVBoCP41FoeOhs/sm7XV9G3F
	2S/fV+pnl8IfkoDKst1STa/vzBQ6jXUE4IAvydzv1NUKPig0YUHQUxQt1p92U/20
	EDmknT6dlZ+19vMKMQmBrizB+xcTNvobE+qg3SEKKUnSQ==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jntan38gt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 21:14:26 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Sun, 20 Dec 2026 21:14:25 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Sun, 20 Dec 2026 21:14:25 -0800
Received: from rkannoth-OptiPlex-7090 (unknown [10.28.36.165])
	by maili.marvell.com (Postfix) with SMTP id 46A383F7053;
	Sun, 20 Dec 2026 21:14:21 -0800 (PST)
Date: Mon, 21 Dec 2026 10:44:20 +0530
From: Ratheesh Kannoth <rkannoth@marvell.com>
To: Runyu Xiao <runyu.xiao@seu.edu.cn>
CC: Sunil Goutham <sgoutham@marvell.com>,
        Geetha sowjanya
	<gakula@marvell.com>,
        Subbaraya Sundeep <sbhatta@marvell.com>,
        Bharat Bhushan
	<bbhushan2@marvell.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S .
 Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>,
        "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Sabrina Dubroca
	<sd@queasysnail.net>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Jianhao Xu <jianhao.xu@seu.edu.cn>,
        <stable@vger.kernel.org>
Subject: Re: [PATCH net] octeontx2-pf: macsec: Fix RCU dereference usage
Message-ID: <ayi1rOItxbVp8Yow@rkannoth-OptiPlex-7090>
References: <20261220103337.4086040-1-runyu.xiao@seu.edu.cn>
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
In-Reply-To: <20261220103337.4086040-1-runyu.xiao@seu.edu.cn>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNCBTYWx0ZWRfX3R1z72vy9WOv
 CQkqmSR/BNy9PnyeYfVkDVE838b2XOeZSDlKMoIuflhTUoZvBu/DJiDyhpCaKQ6uxGEPbA3q96K
 6sn7B3XT9QyRkRN8iHQWP65+qqRe7js=
X-Proofpoint-ORIG-GUID: mzM-ATPITj4Y-fm97vOBmQCwK71-MQx8
X-Authority-Analysis: v=2.4 cv=dNAzC+Zb c=1 sm=1 tr=0 ts=6b28b5b2 cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=QXcCYyLzdtTjyudCfB6f:22 a=VwQbUJbxAAAA:8
 a=4ody46hSD_0aKuAuCvAA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: mzM-ATPITj4Y-fm97vOBmQCwK71-MQx8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNCBTYWx0ZWRfX/4d9XoM5ljXL
 ZQ7GTrLnig/TVQYTxRtitOeMDgsfz4sf7Jx5ixUOijLaMzCsg4fKx2XSzvMqBE5Qr/BLZQvokHG
 BILucJ0Hmf0wmxXKfdGWSqXAg4JX/Il0vcOXyNKaVLcofRA4/ssi6Iuf/8Jqky5zfxrwr5Wt/id
 Nxv5hWf1UXhLCFocUfbBCkDbwfa1QBC1h9O8sIzEPCBfKxYE1/lM5YRvAgMoiFZs0rhhTBqz6II
 sXmRjIZxgyugAcMTSgHVCqkcMt85SlZxNYKVkVBi4F7KgvH8WUcCVHyknIvWNwF05Fncf/3/+No
 wZb93r2wDjvCrw0klmX05ugNFy8KO9dEo2G1ujuxgXdvr2jkgxs5D2KC4/ZbJIlqddLv8EZwO6B
 bAu64MLa7tWL0+2HUiUX0Of+A60jMGKSpfuORFH05qytzrZmcXQsV9BE9pJ/8nxtjfpLEVbXvvw
 KqieN3ROYSFe0Gl8Elg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01

On 2026-12-20 at 16:03:37, Runyu Xiao (runyu.xiao@seu.edu.cn) wrote:
> All rcu_dereference_bh() calls in cn10k_macsec.c run in process context
> without holding rcu_read_lock_bh() or disabling bottom halves, triggering
> suspicious RCU usage warnings under CONFIG_PROVE_RCU:
>
> - cn10k_mdo_open(), cn10k_mdo_upd_secy(), cn10k_mcs_secy_rx_cfg(), and
>   cn10k_mcs_disable_rxscs() are macsec_ops control paths invoked under
>   rtnl_lock() and acquire sleeping mbox->lock while iterating RX SCs/SAs.
>   Use rtnl_dereference() in these paths, matching drivers/net/macsec.c.
Will it protect race with BH ? i agree that code was not safe before the patch, but as
you attempt to fix race, fix those as well if possible. Address sashiko comments as well as
you are unable to test these changes.

> - cn10k_handle_mcs_event() runs from the otx2_pfaf_mbox_up_handler
>   workqueue without rtnl_lock() or rcu_read_lock_bh(). Wrap the
>   rcu_dereference_bh() lookup and macsec_pn_wrapped() call (which only
>   takes spin_lock_bh(&tx_sa->lock)) in rcu_read_lock_bh() and
>   rcu_read_unlock_bh().
>

> This issue was found by a static analysis tool and validated by manual
> code inspection (not reproduced at runtime). An LLM assisted with this
> patch.
>
> No Marvell OcteonTX2/CN10K hardware was available for runtime testing.
> Compile-tested only (x86_64 allyesconfig and allmodconfig W=1 builds
> with GCC 15.2.0 and CONFIG_WERROR disabled, plus ARCH=arm64 defconfig
> W=1 build with Clang 21.1.8; zero warnings in
> drivers/net/ethernet/marvell/octeontx2/nic/cn10k_macsec.c). Kernel
> selftests were not run.
>
> Fixes: c54ffc73601c ("octeontx2-pf: mcs: Introduce MACSEC hardware offloading")
> Cc: stable@vger.kernel.org
> Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
> ---
>  .../marvell/octeontx2/nic/cn10k_macsec.c       | 18 +++++++++++-------
>  1 file changed, 11 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/cn10k_macsec.c b/drivers/net/ethernet/marvell/octeontx2/nic/cn10k_macsec.c
> index 9524d38f15822..6fc27f4a12fc8 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/nic/cn10k_macsec.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/nic/cn10k_macsec.c
> @@ -1034,14 +1034,14 @@ static int cn10k_mcs_secy_rx_cfg(struct otx2_nic *pfvf,
>  	struct macsec_rx_sa *sw_rx_sa;
>  	u8 sa_num;
>
> -	for (sw_rx_sc = rcu_dereference_bh(secy->rx_sc); sw_rx_sc && sw_rx_sc->active;
> -	     sw_rx_sc = rcu_dereference_bh(sw_rx_sc->next)) {
> +	for (sw_rx_sc = rtnl_dereference(secy->rx_sc); sw_rx_sc && sw_rx_sc->active;
> +	     sw_rx_sc = rtnl_dereference(sw_rx_sc->next)) {
>  		mcs_rx_sc = cn10k_mcs_get_rxsc(cfg, secy, sw_rx_sc);
>  		if (unlikely(!mcs_rx_sc))
>  			continue;
>
>  		for (sa_num = 0; sa_num < CN10K_MCS_SA_PER_SC; sa_num++) {
> -			sw_rx_sa = rcu_dereference_bh(sw_rx_sc->sa[sa_num]);
> +			sw_rx_sa = rtnl_dereference(sw_rx_sc->sa[sa_num]);
>  			if (!sw_rx_sa)
>  				continue;
>
> @@ -1067,8 +1067,8 @@ static int cn10k_mcs_disable_rxscs(struct otx2_nic *pfvf,
>  	struct macsec_rx_sc *sw_rx_sc;
>  	int ret;
>
> -	for (sw_rx_sc = rcu_dereference_bh(secy->rx_sc); sw_rx_sc && sw_rx_sc->active;
> -	     sw_rx_sc = rcu_dereference_bh(sw_rx_sc->next)) {
> +	for (sw_rx_sc = rtnl_dereference(secy->rx_sc); sw_rx_sc && sw_rx_sc->active;
> +	     sw_rx_sc = rtnl_dereference(sw_rx_sc->next)) {
>  		mcs_rx_sc = cn10k_mcs_get_rxsc(cfg, secy, sw_rx_sc);
>  		if (unlikely(!mcs_rx_sc))
>  			continue;
> @@ -1155,7 +1155,7 @@ static int cn10k_mdo_open(struct macsec_context *ctx)
>  		return -ENOENT;
>
>  	sa_num = txsc->encoding_sa;
> -	sw_tx_sa = rcu_dereference_bh(secy->tx_sc.sa[sa_num]);
> +	sw_tx_sa = rtnl_dereference(secy->tx_sc.sa[sa_num]);
>
>  	err = cn10k_mcs_secy_tx_cfg(pfvf, secy, txsc, sw_tx_sa, sa_num);
>  	if (err)
> @@ -1229,7 +1229,7 @@ static int cn10k_mdo_upd_secy(struct macsec_context *ctx)
>  	if (txsc->encoding_sa != secy->tx_sc.encoding_sa) {
>  		txsc->encoding_sa = secy->tx_sc.encoding_sa;
>  		sa_num = txsc->encoding_sa;
> -		sw_tx_sa = rcu_dereference_bh(secy->tx_sc.sa[sa_num]);
> +		sw_tx_sa = rtnl_dereference(secy->tx_sc.sa[sa_num]);
>  		active = sw_tx_sa ? sw_tx_sa->active : false;
>  		cn10k_mcs_link_tx_sa2sc(pfvf, secy, txsc, sa_num, active);
>  	}
> @@ -1722,6 +1722,8 @@ void cn10k_handle_mcs_event(struct otx2_nic *pfvf, struct mcs_intr_info *event)
>  	if (!(event->intr_mask & MCS_CPM_TX_PACKET_XPN_EQ0_INT))
>  		return;
>
> +	rcu_read_lock_bh();
> +
>  	/* Find the SecY to which the expired hardware SA is mapped */
>  	list_for_each_entry(txsc, &cfg->txsc_list, entry) {
>  		for (an = 0; an < CN10K_MCS_SA_PER_SC; an++)
> @@ -1733,6 +1735,8 @@ void cn10k_handle_mcs_event(struct otx2_nic *pfvf, struct mcs_intr_info *event)
>
>  	if (secy && sw_tx_sa)
>  		macsec_pn_wrapped(secy, sw_tx_sa);
> +
> +	rcu_read_unlock_bh();
>  }
>
>  int cn10k_mcs_init(struct otx2_nic *pfvf)
> --
> 2.34.1
>
