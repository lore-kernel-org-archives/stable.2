Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808173;
	b=xWrT2Yq380jzMOJxcDC8mc8RU3MSBRSsdCw74x22JcB4navTFxAZf7cymi+2wA79BF/V
	 ytozmoDej58+YYqrcQ8bKQhX7yd8AE0IhPzIDrjSSpzZlyzGoPk4ek0N+Vj9ulvkVmOci
	 C4On7U9b70ADDcjTGu0ksnFrCHbi7K9gdpDcO2yQ0uqnvpZmQLd4nGoOCyilzKf3mwocW
	 LVcfUYuRR9SrJ52knuJrXNZB6KelsE2R0jqzkHBYqLOxKj9XNSLQ6tRivwvPg2O04wuJc
	 jjTeDuHoUNTaHU900nv3hEKgaXhQcE5CfHskpt7YYi4DXH4WHyVUhNATA3DrsOOjnMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808173;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:In-Reply-To:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 Thread-Index:Content-Language:X-CMS-MailID:X-Msg-Generator:
	 X-Sendblock-Type:CMS-TYPE:cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:
	 References;
	bh=fs07TEZ+jlikHF3W4RU0Y5OqDzWhWFyGsmcV5c+2WUU=;
	b=jdr4wx+2Zt2hstVNdGMZNCWNkkZO/htg8yCZ9AZ6HTNZEujWifDIqknrLaYsFETIDbfT
	 P9KJuWnAFFnlzDfO4fDCWBs7n7Kz9qoKTEQHYYUXn7+GIWq0UU8we8O15f1dbU3jpSydp
	 YV+FCi4kcyd/HnVzWgW+Fr7XGLTLfFzJMgLJR0matYFaXCEzB9F7Iq/q3VRdICjuj4Lc0
	 syv1BS1iYLou4oleobywYZFtDTSD74HDB8DnSc1CbRTWe5x9DHJDoKz+RENgxfbzGQThb
	 O0uN1C6ovQgyHwOiR/7B44i4HhdTxIb8+LVYetYsaHLOG2gvzcdtgiHOTK1EN1AloTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=K20J8i5J;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47F8606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E47F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=K20J8i5J
Received: from epcas2p4.samsung.com (unknown [182.195.41.56])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261220230923epoutp01148a11659fe3b0de9b8ebb487015d83e~zGP-tDxOc2434124341epoutp01N
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:09:23 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261220230923epoutp01148a11659fe3b0de9b8ebb487015d83e~zGP-tDxOc2434124341epoutp01N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797808163;
	bh=fs07TEZ+jlikHF3W4RU0Y5OqDzWhWFyGsmcV5c+2WUU=;
	h=From:To:Cc:In-Reply-To:Subject:Date:References:From;
	b=K20J8i5JZc5Sh9j/3DyJ7NrneI7QqvNEqZuCqhz6d9EcIopD5X3WBRHCtKGsjZyFL
	 mDB25ROmpd+B886JkHiOMpElcUAQvXWeUDUAGSOdhzKjIiFPVltF0ELl0Z5Iazm/92
	 05Ie6JAlRYwBOXp+vzD1LzJoZcog+en4TTzCPvbE=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas2p3.samsung.com (KnoxPortal) with ESMTPS id
	20261220230923epcas2p38687c42a50d84d68ce5aa27ada908e11~zGP-daTCi2021520215epcas2p3K;
	Sun, 20 Dec 2026 23:09:23 +0000 (GMT)
Received: from epcas2p1.samsung.com (unknown [182.195.38.202]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jsxsv1mPgz3hhTD; Sun, 20 Dec
	2026 23:09:23 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas2p3.samsung.com (KnoxPortal) with ESMTPA id
	20261220230922epcas2p3a4d6e7eddbac0173b6d070de10cd50ef~zGP_jg14H1484814848epcas2p3O;
	Sun, 20 Dec 2026 23:09:22 +0000 (GMT)
Received: from KORCO164647 (unknown [12.80.211.160]) by epsmtip2.samsung.com
	(KnoxPortal) with ESMTPA id
	20261220230922epsmtip29a3d09fe45dcbae660de03053a910dd2~zGP_hTJwB2693326933epsmtip2E;
	Sun, 20 Dec 2026 23:09:22 +0000 (GMT)
From: "Kiwoong Kim" <kwmad.kim@samsung.com>
To: "'Greg KH'" <gregkh@linuxfoundation.org>
Cc: <stable@vger.kernel.org>
In-Reply-To: <2026121825-convent-dreamland-0831@gregkh>
Subject: RE: Please cherry-pick commit e510b597d8af to stable
Date: Mon, 21 Dec 2026 08:09:22 +0900
Message-ID: <00c501dd90d7$262dff60$7289fe20$@samsung.com>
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
Thread-Index: AQJcpC3c9bdsl5rDWmHVB/mgrR6SawKXsuHjAWBoRRq2SKUUkA==
Content-Language: ko
X-CMS-MailID: 20261220230922epcas2p3a4d6e7eddbac0173b6d070de10cd50ef
X-Msg-Generator: CA
X-Sendblock-Type: AUTO_CONFIDENTIAL
CMS-TYPE: 102P
cpgsPolicy: CPGSC10-234,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261218043012epcas2p2604ac668cd2f5abc7f322cd50d4685dd
References: <CGME20261218043012epcas2p2604ac668cd2f5abc7f322cd50d4685dd@epcas2p2.samsung.com>
	<000001dd8ea8$78f49e10$6addda30$@samsung.com>
	<2026121825-convent-dreamland-0831@gregkh>



> -----Original Message-----
> From: Greg KH <gregkh@linuxfoundation.org>
> Sent: Friday, December 18, 2026 3:47 PM
> To: Kiwoong Kim <kwmad.kim@samsung.com>
> Cc: stable@vger.kernel.org
> Subject: Re: Please cherry-pick commit e510b597d8af to stable
> 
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

