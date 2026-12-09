Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813389;
	b=27L93BEEGPhS40lBbKTVGwE21wd2mAxd+9lmT1tSmHxcxvVLu5FyAJ3nQXNXMeaLbof4
	 Ia1mnzoDIkaJY2e0eGu/kcaGdn4Kasrq1NTo5Ns9iNMn3vCmHeuVd2m9uRT0t+UwR1xE8
	 XquFUHke7VRm9vv14mCK7O1adlxorXcZvzpXySqc6AeDtJBoC7ZCUDqCIsDtbXonXMLNZ
	 Sh3cHHLGa/5wGrS27E2gb7Ztxx3vxupV1wnZcmhixWElzI9Z6DqCTSk9pmUki/VMDvhTt
	 ZgW+QM2yJTA5lyZmLmz5pnX3oxyCrcBQmyE8eer8TmMIxl+n9AzBvvQKeFHXJoa30/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813389;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=BwPPQWX/bNGNmoautdEiMuhY8xU1jPDV/HVAjUPArYE=;
	b=2nTo3+lR7+rnP3XYWdNHGoaikulNj1Y/bcFS2fRibRPGZK1mUy02XavJdVSju6siv7Lk
	 krencZ0pyP2dcTk5nEuS9p/vbL3Ij/qd1QfIhmVvYqqsRzdTez3rEkaHWxRkUiZz3F6m3
	 Zvg0z/fB8jfa+cbk5psFpgP0lVs97Wr2C/tFJgD9Q8F2m15PljxQJ4KuCs+n5nEbkwsde
	 k4PwlvNbuJpwHwUVPxAYwCCf20T7/DeFmqrClYAV1dCVdTtOo+oWIcG1JRT39gKxVD4SD
	 ckohd8HtelzKsLoPei6KgoFpaC5fwkcJCI6+nzPc4TB9At2pCEUXd8rngy507V652/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=K07dOCDW;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC0BB606A32F
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 10:49:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC0BB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=K07dOCDW
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id AF8FC4E4192B;
	Wed,  9 Dec 2026 10:49:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 844B1601DE;
	Wed,  9 Dec 2026 10:49:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F25EF11ED0A2D;
	Wed, 09 Dec 2026 11:49:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813387; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=BwPPQWX/bNGNmoautdEiMuhY8xU1jPDV/HVAjUPArYE=;
	b=K07dOCDW2YaUpylOciW1wsgNIkau877POLCJaqdZBNcqO0dDF3MmfZ8l9VZgwaNQJk5pqh
	XyOc7o9PGwdkE7yhHWuPnpaG/ejVfotzL6MgNoXp/eYlMzRdrgBTelnsdhLJrlQx8NFK9G
	V2MPpJbisYBUqbS8IBaJBvXrPq6mfltnjGOscjA4ns0/Ncqfwi5LB9eD0sbuHug/Biv9WS
	Q7ouTf/g538LqP4J/uVbrWW0VLHgUfCjd2YVUx7zyNhiS5Fsd6aPcWxAr/0fUZqpWKWmOL
	bKLigWnKMh5k7gH0lVEBGWdQAwSffzGtgl9aiIm6o5h7rgCPe87BUuZEKr6F4A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261204-submit-mtd-master-open-reference-v1-v3-1-8db0cbd1fe62@gmail.com>
References: <20261204-submit-mtd-master-open-reference-v1-v3-1-8db0cbd1fe62@gmail.com>
Subject: Re: [PATCH v3] mtd: take a reference when opening an unpartitioned
 master
Message-Id: <179681338584.2394714.5352054143718181028.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:49:45 +0100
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 04 Dec 2026 15:29:36 -0700, James Hilliard wrote:
> With CONFIG_MTD_PARTITIONED_MASTER disabled, a flash device with no
> partitions still gets a /dev/mtdX node. Opening that node does not take
> a reference on the master MTD. If the driver unregisters the flash
> before the file is closed, the core can unregister the MTD device and
> its NVMEM provider while the file is still open.
> 
> Take a master reference for a handle on the master and drop it when the
> handle is released. A handle on a partition still takes a master
> reference only when CONFIG_MTD_PARTITIONED_MASTER is enabled.
> 
> [...]

Applied to mtd/next, thanks!

[1/1] mtd: take a reference when opening an unpartitioned master
      commit: d4d6be40edc8352079f5c7fccd391d75fcb9f80a

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

