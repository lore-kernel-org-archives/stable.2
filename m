Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568217;
	b=Usx9cjjY0jFdkZEMWxJZ3w66lHgWSP9E0emOrYqQ5LpuRmzpkO4bCm4Zw7IBQt31x5gt
	 JBPykIGYiu/483nMzLm7HYFMjPyfB1xPYj7eAn94bE2hs20o9cb/fxgaazJcmcOplpWXa
	 /84DGKlPdDajNbOBsLDb6AVF+Zuv+CPudVICvk7FbHWI276v24CSx0Pu3b+XX8ZtFPzBF
	 c/8IQly0AOiWACF/ggzqNXr3KTnf56En/r0f1FkyajlBWVg23JxlzwyXXC5hCp0DMjlm1
	 NRwONKoATE1s/dCjCnBloBxBvBlWajmLyjsu29/j0GonOaSSdMSeJHscfS3mLt4NxRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568217;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:X-Mailer:Thread-Index:Content-Language:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:
	 cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=SoElkQIDPQMlJbyTy2KJwzKoEfzG6pmhe2c7+1kR0WQ=;
	b=LLkVJeOwjdKLAW8yVfRY99z8xGZDNyszDCDuZ4CP62f/bxmKkaCfNabDYN8UHGLEexgC
	 p0cnjFEjBYIA5GZygW4GlOPbvhucYJHJ+cRYsHqlGo0rGBUbJOiOGiFxosM3DTgBQedAY
	 WBAGrv4Zf7BXext/zB6e4j5WlDvhDF5MlgXwKSODg0EctRbJheNLy+3MPZ/DbSABTcFAE
	 LVtMLPpkURqPKhmLJSTQyr6cQ4Vw4XXf99KC17uQGOiC6UzVpn9T3dhrcHOHVTZYpFmja
	 Hc8bwka630VELCQGVfyDUzPr/ROlxLgI+8baJwQi06ahZ4fqmpi5SKzzJlN4rmSE/ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=QhtDRj0m;
	arc=none smtp.remote-ip=203.254.224.25
Received: from mailout2.samsung.com (mailout2.samsung.com [203.254.224.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8024606A31D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:30:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8024606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=QhtDRj0m
Received: from epcas2p1.samsung.com (unknown [182.195.41.53])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261218043013epoutp0263aceadade01b44c58c73ad3c18e22cf~yPsQ0cuQ12526225262epoutp02X
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:30:13 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261218043013epoutp0263aceadade01b44c58c73ad3c18e22cf~yPsQ0cuQ12526225262epoutp02X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797568213;
	bh=SoElkQIDPQMlJbyTy2KJwzKoEfzG6pmhe2c7+1kR0WQ=;
	h=From:To:Subject:Date:References:From;
	b=QhtDRj0mluwzwwJ+iJrbWAzOZ54HkKpGz86IJpdMmBu9SU0cAo/iVB7fKPLC6c0kC
	 dpHdXJSJSlXAyyUBjdpbK30cS01h3m22vaJHBVHuZ8KMcKFYBms/hZgHhFiIfdbFGi
	 3NIuzzBYTeyQIvhKkeFoDGFWhwAl20QRRPVk/wLY=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas2p4.samsung.com (KnoxPortal) with ESMTPS id
	20261218043013epcas2p4255eb41c378700521dbdf52c34746b14~yPsQmLhIW2449924499epcas2p4L
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:30:13 +0000 (GMT)
Received: from epcas2p3.samsung.com (unknown [182.195.38.199]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jrF7T1bSbz6B9mB for
	<stable@vger.kernel.org>; Fri, 18 Dec 2026 04:30:13 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas2p2.samsung.com (KnoxPortal) with ESMTPA id
	20261218043012epcas2p2604ac668cd2f5abc7f322cd50d4685dd~yPsP7OdmS2045420454epcas2p25
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:30:12 +0000 (GMT)
Received: from KORCO164647 (unknown [12.80.211.160]) by epsmtip2.samsung.com
	(KnoxPortal) with ESMTPA id
	20261218043012epsmtip27eff0e8bfbfaee53e5b5b11554342e50~yPsP2pVCC0919109191epsmtip2c
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:30:12 +0000 (GMT)
From: "Kiwoong Kim" <kwmad.kim@samsung.com>
To: <stable@vger.kernel.org>
Subject: Please cherry-pick commit e510b597d8af to stable
Date: Fri, 18 Dec 2026 13:30:12 +0900
Message-ID: <000001dd8ea8$78f49e10$6addda30$@samsung.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Outlook 16.0
Thread-Index: Ad2OqBlfar32r6zYRo25ZN+mxt7D5Q==
Content-Language: ko
X-CMS-MailID: 20261218043012epcas2p2604ac668cd2f5abc7f322cd50d4685dd
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: AUTO_CONFIDENTIAL
CMS-TYPE: 102P
cpgsPolicy: CPGSC10-234,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261218043012epcas2p2604ac668cd2f5abc7f322cd50d4685dd
References: <CGME20261218043012epcas2p2604ac668cd2f5abc7f322cd50d4685dd@epcas2p2.samsung.com>

Hi,

Could you please cherry-pick the following upstream commit into active stab=
le trees?=20

e510b597d8afca2e790e2b5429bc5e01e3386f65

This patch is to avoid the situation where two UFS queries are in flight, w=
hich can lead to UFS UTP errors.
The situation actually happened with products.
The patch exists in the RC list for 7.4.

If it could be merged into some branches from linux-6.6.y to linux-6.18.y, =
it would be great.

Thanks.
Kiwoong Kim


