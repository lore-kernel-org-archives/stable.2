Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958826;
	b=c+WvR6cCYfxeYLna6A/erOdzO4wiTz+YiOO6d357rnwGec1232eW5DdCXXufUlDgt1nk
	 KqDaKE1iG6eozl3UL2jiAaOKfTAM+Uhu31UXf0f+AZOnr8X3FteIS8ICWtyIHaQHZLiv0
	 r4fqPlHrKx5S9SgQFDQ6HqyT7SqmNAk8zdyDiSFHRzA9Gh9721jPhji+VQzSvbON1UAIh
	 PexGOA5ywBL47wDZfB1tWTqzz/pAnLblFguQGlvkiK+gpzwJ7LkYPZoFWqvg1hPnVTvGu
	 1P8pyANfjM5YFPsByS36wYi2xIQEVEOpKRZfOgaTnoU9nweaM7uyxoEnBe42lWtegnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958826;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=ABehKMUOHKt7e5YYBHKv3eVcvlqvQiijH7PVLjYlOi8=;
	b=gPXSrSe4AE+X6jMPLXWr+rn1TUcwMVXpjNrGQb5pxjfQacigJblSr/9IDiD8SFFEQp3U
	 LS1PNyHFBjwDl9gjMiZuqAeb6n73jpMv7ctRbQukYT4dMRuFUSH8/NGjxodCdtdsKh4zx
	 BujRwnORZa8fBvzCyl6/pcwKS66mSDWvY9CAU3rvwehN/dGX4FoAyLlnT2vdK/q7ZsYpL
	 pH70sc9cdNtx5y58+JBdClKlxoRMu4GHVRb0Xfvpcq8o3E3K3JWxAVNLhQIprjZj+bMgc
	 iJW58slgHTNISakhd1nV0fWWKEpDdclsC6Kzy2SoQNcY+/SVArmBgUm73YrvcuzW5TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=YfvjRYHm;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 901D4606A31A;
	Fri, 11 Dec 2026 03:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 901D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=YfvjRYHm
Received: from pps.filterd (m0045851.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB30OSf2067857;
	Thu, 10 Dec 2026 19:13:25 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pfpt0220; bh=ABehKMUOHKt7e5YYBHKv3eVcv
	lqvQiijH7PVLjYlOi8=; b=YfvjRYHmWiQmqQ4wi5oGgytvfTz3rrqjLo91jbGgB
	h5RqREeeTnZYJWy2d5m9tvmgMOZsWtsiBr8A9tsWf19Us3kU6qAHaFA6m/9LbK//
	/bi2z6f+F1kHJBvE4odZfJx+/en4LUoMNiMbWQJHOAiDvqLcQlo5jUVTzII/EcDk
	e5hESf2nEauGCLaK8fRj7g7wix44AZhByTshSaa11fb5H8Wd8P8Uezp5wh2hQR05
	XhoUiXJ3ELXdr8c8JLJMO8UwvHHY1fDMFugxBWRxu6Ysa2zYIwfEa9Nkh6EQFAih
	VtSeuyZJ1vmXnbZJ1bPvxyZzG0ueeDcfWLyAs1PahtYvQ==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jfs6c52bw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 19:13:25 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 19:13:24 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 19:13:24 -0800
Received: from rkannoth-OptiPlex-7090 (unknown [10.28.36.165])
	by maili.marvell.com (Postfix) with SMTP id 1C4F73F7097;
	Thu, 10 Dec 2026 19:13:19 -0800 (PST)
Date: Fri, 11 Dec 2026 08:43:18 +0530
From: Ratheesh Kannoth <rkannoth@marvell.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
CC: Sunil Goutham <sgoutham@marvell.com>,
        Geetha sowjanya
	<gakula@marvell.com>,
        Subbaraya Sundeep <sbhatta@marvell.com>,
        Bharat Bhushan
	<bbhushan2@marvell.com>, <netdev@vger.kernel.org>,
        "David S. Miller"
	<davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>,
        <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH net] octeontx2-pf: create the workqueue before
 register_netdev()
Message-ID: <axtqTtu9LwbKh0tx@rkannoth-OptiPlex-7090>
References: <5A84043A-BEF3-4FF5-B361-CA5AFF5C3FFF@stu.pku.edu.cn>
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
In-Reply-To: <5A84043A-BEF3-4FF5-B361-CA5AFF5C3FFF@stu.pku.edu.cn>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAxMiBTYWx0ZWRfXxGyCD2RYZqLM
 tPLWRVJ0BgRNTdL572Vi/iYItBxOyu55gyX5Ax7MyII47JeOz9ZkQufn0Da/fH+rz0OcIBg7kan
 1Fl3ZkxQhQxAzJmr6mx8O6X17wiJH0M=
X-Authority-Analysis: v=2.4 cv=WdOZ+EhX c=1 sm=1 tr=0 ts=6b1b6a55 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=QXcCYyLzdtTjyudCfB6f:22 a=M5GUcnROAAAA:8
 a=WSP-FB1v-WEUn_44S3IA:9 a=CjuIK1q_8ugA:10 a=OBjm3rFKGHvpk9ecZwUJ:22
 a=lE-o1P7dZXGStIVtouZE:22
X-Proofpoint-GUID: yFRP7YrEazbGn82KagyQwJoWzCxy34y5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAxMiBTYWx0ZWRfXwDymGtTz9NEZ
 CJ70zp5dceuOhuwJKuQSr/0YL1Mq7XBKTaQnN5AdV+f3t3MjmFq4zUaZmsEzxLW5b1aboOJ15Ah
 vMvMjs8U7LHWfaf0yoxfa4Z/N+aDfKS1vM30o6c7IEcuD2AuDvGVGCw6sREUgBLJ3t9AcdzMh5u
 +jSdSihOm2mriLjB8SD31HsRr7LN9zcOBhhNNdnrlHW3ppeGEVxD7Zr7B+2jQsCl1jdYHLJeBc3
 7fZNs3ui+bLUC4CU9rl8cdgzkiaBDYLbTd1dA6jt2Tje8gaE84+1j7R+WRDpSliC8+eeKfFtdBl
 3Ic6/4Pao+t+Bo4nhXact/E4OoQrbTI3u5Vgrfwtj+A/zFDU0qUdwmayQcIt43Oeq2QfQLjAfom
 uK4rNtlyN1VPgaoZzv5Y15sCZ4nlNaZKvafWvGVm0z2svNBHU1mNDbIdgh8JUwHpt/n4euxdDo2
 XmcdUToO/HqVc3PhZ3w==
X-Proofpoint-ORIG-GUID: yFRP7YrEazbGn82KagyQwJoWzCxy34y5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_01,2026-12-09_01,2025-10-01_01

On 2026-12-08 at 20:17:00, Yuanfu Xie (yuanfuxie@stu.pku.edu.cn) wrote:
> otx2_probe() registers the netdevice before it creates the workqueue
> that the rx-mode callback needs: register_netdev(netdev) is at
> drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c:3368 and the
> otx2_wq_init() call follows at :3374 (master 292ac9b693fa).
> otx2_wq_init() (:3051) is the only place that allocates pf->otx2_wq,
> with create_singlethread_workqueue() (:3053), and that initializes
> pf->rx_mode_work with INIT_WORK() (:3057); the netdev comes from a
> zeroed alloc_etherdev_mqs() allocation, so in between pf->otx2_wq is
> NULL.
>
> Once register_netdev() has returned, the interface can be brought up
> while the probe is still running.  __dev_open() (net/core/dev.c:1727)
This race is applicable for other initialization/allocation done after register_netdevice()
in probe() right ? eg: otx2_sriov_vfcfg_init() ?

Reviewed-by: Ratheesh Kannoth <rkannoth@marvell.com>
