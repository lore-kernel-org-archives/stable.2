Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004372;
	b=1TDUh3T21mKsxdXO632+s8khqE1atSCBH1TkG8MFpgpCsO2QFSDzdbjSAYGdXfMhfbX7
	 XMxDgVPcOP84WyMw2sSYN+mWbB9M66uldoPfWXSwMa5Q9LgsYbvPqA7zjgYS9W9LZ7/Kz
	 M18UKCRYQ58dEtvIbGnLSegQJ90/pCw0WVJz5E9DnmN6tZfdB5wiUnM7nQctCbIVL7biW
	 IiDGnTrrhHi3Yez0c/1j6ESDuiwxk1NWEf96b0nYRmtAKzR5tI4MIF1DKmoFQX1Zkdx5W
	 nGBSxLqWRmUAZiS45KoQPzvSxljLH1r6NEWKJV80DpsoepVsOHOAcaxYZFctTiJmfrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004372;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 User-Agent:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=9z++vuyRm2rq7bdtzW9t+uaup1EX9v9KIPImb+UK6k0=;
	b=zgFDfmvc+GAIlKvnY6bqOhaFgy75easbJzAeAA1rGU7y/XDSN/JuHz4suvftVy5GG6sh
	 BUcllBOmSVP1kGs/YIFFT5M2LW0D28SXYm6mpBg8mdq3cnLYx+Zp/GlXkA1Gc1Us4f0q+
	 99No4YKCQlXgKUC66B08wyz4PBsiFFcew0mWHvWfCHyCGJ4wsUclX8b0ZGbQECLH+DMTq
	 lxHMIswdNSX2PUXFwEDfozCb9xNDZMN/c3IUPnUklABpuEff6nsZSWDFVNJ+EdyxXy6ME
	 ivEDT/WWWAXGuAyu7PB4Yd8O1OQhsKA0EBNfGMkKmOI+zGOg+1oT+NMjpWFZsT8+Prw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="G52EIJ/w";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23FA1606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 15:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23FA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=G52EIJ/w
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 6D235C000A4
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 15:53:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6F39960223;
	Fri, 11 Dec 2026 15:52:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 546CE11ED0BEB;
	Fri, 11 Dec 2026 16:52:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797004368; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=9z++vuyRm2rq7bdtzW9t+uaup1EX9v9KIPImb+UK6k0=;
	b=G52EIJ/weLoF+QK71kKvC7IiwZNP+zMg9R6sJl90CrGHs0aA5XSQsKUg2W41dgyxjK9VpZ
	kpjJ2Lh/VRSRjartqEnxo3jT/HU9+H1mUzx62xtlCqNqZLYSwXmNjZkaFgrNPRW9Zpfgak
	YV0FIVVSA7NrCs7v27bBzAnRPoCWWUEIuGOeQA9wuj7JK0OVZVkhM3rEtAx7Dn1PMItzzG
	BJDAllKaAHuQ0zD+KdHAqhLyslzdq2mnx7Ueocn976zhLYE4Hl4os1uMueSjtkuxr+zq8X
	kGvsL8AyOB25+elGpF+6Zv1AweK3SUYkIAgzzBTWeaK2MgJqaMboerVPF1xIRA==
From: Romain Gantois <romain.gantois@bootlin.com>
To: Lee Jones <lee@kernel.org>
Cc: Romain Gantois <romain.gantois@bootlin.com>,
	Pascal PAILLET-LME <p.paillet@st.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	mfd@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH] mfd: stpmic1: Do not ignore main IRQ mapping failure
Date: Fri, 11 Dec 2026 16:52:29 +0100
Message-ID: <20261211155229.40840-1-romain.gantois@bootlin.com>
In-Reply-To: <179622729872.84330.5432911497731383038@kernel.org>
References: <20261130-stpmic1-main-irq-v1-1-a3b05b289abc@bootlin.com> <179622729872.84330.5432911497731383038@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: koshi/0.3.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hello Lee,

On Wed, 9 Dec 2026 17:08:37 +0000, Lee Jones <lee@kernel.org> wrote:
> > -	if (ddata->irq < 0) {
> > -		dev_err(dev, "Failed to get main IRQ: %d\n", ddata->irq);
> > -		return ddata->irq;
> > +	if (ddata->irq <= 0) {
> > +		ret = ddata->irq ? ddata->irq : -EINVAL;
> > +		dev_err(dev, "Failed to get main IRQ: %d\n", ret);
> > +		return ret;
> 
> Since of_irq_get() can return -EPROBE_DEFER, we should use
> dev_err_probe() here.

ACK, I'll do that for v2.

Thanks,

-- 
Romain Gantois, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
