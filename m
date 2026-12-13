Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173233;
	b=k0PJOB8d4O47a81oANBs9TEIVozcKhmLRYnW2JwH8zRoagoUEn8nx0nLM8GNjH/8s1Bi
	 As21GeOxXadA4L6UzXHzPT8gxgLB+F5B/V1HwHEAowQIcdw71YeWgE7rtXT4xJrpCKn7H
	 MCndiufvR3l0wyvnlzXVkd1/iChRR9ojqjk3DFKH9ZEgXNh6rtr+OugLzaiA7K6eD6VeC
	 Dlgq1Bz+UOOCQ8UQ2aIoDiqurjmY7Yk8a1PmgRJpmj1Lnfgu9l6NZ90OT4KQ8kUIFKudN
	 c5T7KoDaCJqLqVHo4hvNSeBn0RB8zlgDla8uuQx37NrfxUxuCpwVA+rzc0Tr4JkD06w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173233;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=gRfeYLG5JJgPSSevixR6UBQ57tG5HymmJZWRFE1NA9k=;
	b=NiSDq44q0ni6uLFoR6eiVuh+ExH3/BxudbvixEW/l18BImj76sETu2+tGhbI0mAXUYy5
	 Fw37pliBUHTvdG36MCWCpk/WVHcBSl8LE6RmLgV4D5ss8FSn/2l7YOBTi1LUzkoqCXqOc
	 ceEW/PhJqZj5hELHJwF8awsMuFA8Sq0Lwyu1cq6Xv2k6yXlPcs1Hv3tOjFNvLWUQaao4f
	 B6eBGO+czyTaY/giml12h3zSXLYNmIAi94PiKmnYP3fgLKsFHKzScsnoZKl1ABBgepzQV
	 gzfcHeuHDxj+uvmHNr8qhvbIcuSRalVOWcO5M+cKV0HgKNW6KTCGy/cOt7QIyidVpCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NWHV20iU;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD8B606A6A0
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD8B606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NWHV20iU
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C4DA2C0A2A5;
	Sun, 13 Dec 2026 14:47:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9FFCC60887;
	Sun, 13 Dec 2026 14:47:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 170AB11ED0169;
	Sun, 13 Dec 2026 15:47:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797173222; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=gRfeYLG5JJgPSSevixR6UBQ57tG5HymmJZWRFE1NA9k=;
	b=NWHV20iUTZvCZwcGZPbCs/hvfg+e6Qe/dKsUvyRBwsiPzdLkxuofgXBCofo89i2f02WHKm
	Doifg1aSSbB3sJkHLAZ1izPaA/nnHcYJlEXXDZTXqUN5gr+8uVWcG415391QyFfvyD0JUA
	jxmJX6hF2L1RjyPNJT3bf1kRfJrPF8wVOjC3lvAN1eLyfRKQckTqvZoO3eFCvsWWtt2weD
	sgrt+pR/vYO2g1C8x7bLo8pX2JztaOVGPnJb1nDn0rRf4zGUY1kXCGNbmxCIIEDA68RWSB
	whaCntNrELIyONrlJFd9YWor2zEtucKQUnO6tmmC6Oc+WjWsW5uRObn/cAssgQ==
Date: Sun, 13 Dec 2026 15:46:59 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Frank Li <Frank.Li@nxp.com>, Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: Re: [PATCH v2] i3c: renesas: Fix MDYAD(x) field length
Message-ID: <179717319989.226480.3426351243478325002.b4-ty@b4>
References: <20261203-divo-ssgrlpcsrc-2966-i3c_mdyad-v2-1-04fc63ce9863@renesas.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-divo-ssgrlpcsrc-2966-i3c_mdyad-v2-1-04fc63ce9863@renesas.com>
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 03 Dec 2026 10:54:36 +0000, Diogo Ivo wrote:
> Fix the length of the MDYAD(x) macro to be 7 bits as it represents an
> I3C address, which is 7 bits. The length of this field was confirmed on
> the documentation of the RZ/G3{E,L,S} SoCs.

Applied, thanks!

[1/1] i3c: renesas: Fix MDYAD(x) field length
      https://git.kernel.org/i3c/c/c4bb0b3bc9c5

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
