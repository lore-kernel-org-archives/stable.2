Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808258;
	b=aQR25qDVYkK61PibWh6x1GMBnZTqfXZ1BJK8zgslGKPsVp+kOojuIjaSrQ5aplHHdtI8
	 gcYk6MWFRBltbmaH8KFG+//i1M5VWklm++0OdLoHYotTL3uCilqh79lWQbz6dmvSMgkqw
	 oT69uGYn7pcaPu+j0rJynOwRm9jmMbWR8p7JMkMNh3jWHBeEHBRIuLT86vx39xN+4q2K/
	 VphkKUBxTnm3A5vIR48mHXptvh7QJUjXDYQm8ViluNCTbhqzQT1kJakjdiJfhwNumIdjV
	 BRWYr4xEqKTm+G8a8s7XNvI7RhbdODFiTbK2Vo+g0xh5BSGB9oP26DvtKsojVOy6Aqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808258;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:In-Reply-To:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 Thread-Index:Content-Language:X-CMS-MailID:X-Msg-Generator:
	 X-Sendblock-Type:CMS-TYPE:cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:
	 References;
	bh=olUxeHeSAwUokmf6cvTpyy/aT2bi4WcMcl2YKhoW/vQ=;
	b=ryvOaUa1PTJpGKPDv8Lo6rsviC6cEX94gKgj8W1fBtO+FwLhgHM4kg3Xqbg2jdR0QSZT
	 WaueK7ses5r7wjL2TzC1+dNroHJOF0rQW5UCjxXR+VJ98ai+YRSiHVMHfLpCCsbanXYRW
	 OC8Nw0J0sF+RozVSY6cLCanCi+kc9UZltl6ZZq5YPggK0UUlbB6CoprNei/F85MwV7a7f
	 IW9MNxsyu9q99JScGx4alCyM9naFZLWokSFgdmm3BcKvupOkRwDyH9HD56+O2iVhUiEtg
	 orK7wiu3XBAM/Z7LC410StZOFKOtwWdg0Vk3YHio7de54NuQ5UxjxF6CzeYmoOUOeeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b="aeW5/Kmb";
	arc=none smtp.remote-ip=203.254.224.33
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5422606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5422606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=aeW5/Kmb
Received: from epcas2p1.samsung.com (unknown [182.195.41.53])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261220231055epoutp03a7cb6f9e18dbb0d80eafea350e059b22~zGRU0hArR3254132541epoutp03x
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:10:55 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261220231055epoutp03a7cb6f9e18dbb0d80eafea350e059b22~zGRU0hArR3254132541epoutp03x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797808255;
	bh=olUxeHeSAwUokmf6cvTpyy/aT2bi4WcMcl2YKhoW/vQ=;
	h=From:To:Cc:In-Reply-To:Subject:Date:References:From;
	b=aeW5/KmbRGm0hye30/Fpovc2qBvsgAFw03K2dRo7QEcMcJYw+FM6LCOAtiTdGGql1
	 E0Hi3lHQEwa4Xy24ay2vkKCM2nZpvX/NeQC6vgtEQ2tOETUrhRfUlctPCjeqXwjNFd
	 4nBkLOtxzTUIlI9TgTmkmmEhZIXHP8MUw05NUjgQ=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas2p1.samsung.com (KnoxPortal) with ESMTPS id
	20261220231054epcas2p10b08d9965802de5027e571119ef49170~zGRUo4e2X2247422474epcas2p1G;
	Sun, 20 Dec 2026 23:10:54 +0000 (GMT)
Received: from epcas2p4.samsung.com (unknown [182.195.38.201]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jsxvf51xlz3hhTC; Sun, 20 Dec
	2026 23:10:54 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas2p4.samsung.com (KnoxPortal) with ESMTPA id
	20261220231054epcas2p49f995fc70b143a344cc9cd6da5f054d7~zGRUBru-X1377213772epcas2p4d;
	Sun, 20 Dec 2026 23:10:54 +0000 (GMT)
Received: from KORCO164647 (unknown [12.80.211.160]) by epsmtip2.samsung.com
	(KnoxPortal) with ESMTPA id
	20261220231054epsmtip2ac71119f9379360737cca74bc5eaab35~zGRT7EUGH2750527505epsmtip2I;
	Sun, 20 Dec 2026 23:10:54 +0000 (GMT)
From: "Kiwoong Kim" <kwmad.kim@samsung.com>
To: "'Greg KH'" <gregkh@linuxfoundation.org>
Cc: <stable@vger.kernel.org>
In-Reply-To: <2026121825-convent-dreamland-0831@gregkh>
Subject: RE: Please cherry-pick commit e510b597d8af to stable
Date: Mon, 21 Dec 2026 08:10:53 +0900
Message-ID: <00c601dd90d7$5cd64ea0$1682ebe0$@samsung.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQJcpC3c9bdsl5rDWmHVB/mgrR6SawKXsuHjAWBoRRq2SKUxoA==
Content-Language: ko
X-CMS-MailID: 20261220231054epcas2p49f995fc70b143a344cc9cd6da5f054d7
X-Msg-Generator: CA
X-Sendblock-Type: AUTO_CONFIDENTIAL
CMS-TYPE: 102P
cpgsPolicy: CPGSC10-234,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261218043012epcas2p2604ac668cd2f5abc7f322cd50d4685dd
References: <CGME20261218043012epcas2p2604ac668cd2f5abc7f322cd50d4685dd@epcas2p2.samsung.com>
	<000001dd8ea8$78f49e10$6addda30$@samsung.com>
	<2026121825-convent-dreamland-0831@gregkh>

> On Fri, Dec 18, 2026 at 01:30:12PM +0900, Kiwoong Kim wrote:
> > Hi,
> >
> > Could you please cherry-pick the following upstream commit into active
> stable trees?
> >
> > e510b597d8afca2e790e2b5429bc5e01e3386f65
> >
> > This patch is to avoid the situation where two UFS queries are in
flight,
> which can lead to UFS UTP errors.
> > The situation actually happened with products.
> > The patch exists in the RC list for 7.4.
> >
> > If it could be merged into some branches from linux-6.6.y to linux-
> 6.18.y, it would be great.
> 
> It does not apply to any older kernel trees, so please provide a working
> and tested backport, and cc: all of the developers involved in the patch,
> and we will be glad to consider it.
> 
> thanks,
> 
> greg k-h

Let me handle it. Thank you for your explanation.

Kiwoong.

