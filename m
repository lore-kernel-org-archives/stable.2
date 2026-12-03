Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282922;
	b=eWTCaeD+hdgkrerZJdyrFG1ofBdRldBuDYFa5lThf/UEzqZngO2UvIiRIthqtxd8dzeY
	 02Zgo+sArI0A4dCMaB4AYfmdHEoWkjlwUy0il4Mk9EojFcKhR2r8ybg880lCpLB3uOXia
	 VpJUimoLRQVpjUQQgscdkmdSpogmbsMIdwgMoNKU8Vaar7AJtlyHuxITb1aiZY8L5mM3K
	 HtvVVkNlUy7R/L4R8gWZkeBkvosln8dsJPISlrMxmqpxfOfqkUisY5OZyLi3smpKdL0Zf
	 c3Gpee04WbdUdtywn5yVxMCVbkdkyxteAjkJVELAXG7WZgQX5VkTJ9f2ej8ycxBJg8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282922;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=qJ5ReWDdm1Y0bJOJ107utOlu9R86NmGKG4d3C6tiuvg=;
	b=a/aWC/YzWXOe1AlGtjs8HdQDKTNGYwD6+Fz++SSoafJXSLjrT1gcXG3icaBNDLrhxefF
	 hptVOvFQDmlqlWxDPDTkR67arnnsJ+1+F+7cAa1+ZsInjo22EvPct9ttFoUFBjTNl0X0F
	 iMapn5oQqELA2enBuokIrxamppPB8EvDnY1w5wFDqQtarBEzGgLTGGqLnJtKglhZe7vij
	 AKiEpW5xG3eA6hPPfJB4vgzxAwoTc/m3H1uH12GwgaL/8PBvShobIYwp+tTUAWfvhUjeW
	 ADz6kEoaLI7/IIilQ7aXn1PzfO20rO8FDTJzV0SQfRVl4dYHJxRI5JbBOZzLnt5SaZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=F+SbzzB7;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672B0606A322;
	Thu,  3 Dec 2026 07:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 672B0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=F+SbzzB7
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=qJ5ReWDdm1Y0bJOJ107utOlu9R86NmGKG4d3C6tiuvg=;
	b=F+SbzzB7TE0A5T+Sx/TJWumbRHSxBXUws5HJUqltd+fobQWBg0xwLSuM0fU6sg7CdfeXNKaMD
	LyAFDDCqNzh0679pCWnx2K2RT876o/ilXeWRMJjpo7odx06ghuj+Zq3D9eRNJsVaqvcM2DjKXft
	PzGpzbhzCjG2TltIyDTQuGU=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jg5nb717LzLlSl;
	Thu,  3 Dec 2026 15:28:03 +0800 (CST)
Received: from dggpemr100008.china.huawei.com (unknown [7.185.36.32])
	by mail.maildlp.com (Postfix) with ESMTPS id CA2F940578;
	Thu,  3 Dec 2026 15:28:32 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr100008.china.huawei.com (7.185.36.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 15:28:32 +0800
Received: from huawei.com (10.50.85.155) by whupemq100015.china.huawei.com
 (7.152.185.230) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 15:28:31 +0800
From: Zhihao Cheng <chengzhihao1@huawei.com>
To: <thdwjdgkr123@gmail.com>
CC: <dwmw2@infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-mtd@lists.infradead.org>, <richard@nod.at>, <stable@vger.kernel.org>,
	<syzbot+250fde257a3eebba4426@syzkaller.appspotmail.com>
Subject: Re: [PATCH] jffs2: keep alloc_sem held when a write retry cannot reserve space
Date: Thu, 3 Dec 2026 15:18:39 +0800
Message-ID: <20261203071839.4130742-1-chengzhihao1@huawei.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261102173342.314251-1-thdwjdgkr123@gmail.com>
References: <20261102173342.314251-1-thdwjdgkr123@gmail.com>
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
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemq100015.china.huawei.com (7.152.185.230)

Reviewed-by: Zhihao Cheng <chengzhihao1@huawei.com>
