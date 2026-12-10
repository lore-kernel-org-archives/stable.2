Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912967;
	b=wdRJrqsBRnj9Uu1pbqneN0BUEW+4NwfP3k29pb4HNZnEwbZk9qNRv0gxarLRBZTzR/GG
	 KXVRT8Hf+pfET06EQkq0GwBZbGO6V6Z+GJTlbDEoQnqEws2GvKV5NlZKTF4qGOxe2rWET
	 yTeAcNAut5UqzCkCmzI5UNY/hLMuUS4YTb3WWZuz16EW0IwCOi0G7+uBzOKZj5yF/qXWK
	 nuQ/splL8tFJPMF815NPxuMYLPWzK42n/Y2vZyV55nsn7vnOkVQeE5n0Egw8qHMqcQP14
	 K42ivYbuw/awMG1HUDmTwv0Ki0BF1uZWeQUrbQ2DbmWAaFUdHjmrEYlTkf1yQMACcUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912967;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Last-TLS-Session-Version;
	bh=4Cs2ZdC2/X8K6rcoMWwe71qj+a6lwmxJKccfEz4sgSU=;
	b=QyVctrX9MQ0btrP+J91+Mh+XYvC8zEC4Nv3IqLlkiAjmeh6LmeoySj2yRj2gwNv8gX9e
	 lg+fMyGzm2B+eJx4OwzpKwaTX5lAuCm2lBGXKa/0idJPqNxk7Y67ib/T5hL68AgxCCMrh
	 CdtVVw4VJvesvMn9PWOXtijw6aVodm6+4A9QZdxm0ktINRQYWOM41Koh3W+23v4LLHMOC
	 YHAYF6MdnFlVkQc0N+K6JmJV/2Cs3Jq2jp0Sv02Cr6p/saEBvrhT4JzXThA/jxcvXLLED
	 YD5qbW16VAYp7J+N9XtXq3q+2AlpsIKemwyFPy37Jj+RC8RfII/2AgU1PBTUQoQIi2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bb543qp1;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914EE606A32E
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 14:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 914EE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bb543qp1
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 100C3C08CBC;
	Thu, 10 Dec 2026 14:29:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 719F9604ED;
	Thu, 10 Dec 2026 14:29:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9DDFC11ED126E;
	Thu, 10 Dec 2026 15:29:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796912959; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=4Cs2ZdC2/X8K6rcoMWwe71qj+a6lwmxJKccfEz4sgSU=;
	b=bb543qp1IcyYIvwgojyDhxXyacLKWQbEBW6Wb/iMmUeNy0DE9KQjFP5bW5xX84vA1MNHV4
	TwkmiFUGp//S9bSS0y8Zpvn8hy66cOKNEoMI70CBR2QUVkr4QjXq21y+my2pRWtTc4u3vJ
	+3gYpRl2kPYgfsY5cTPL9xSwvFpWDckpsdRSRFzHHpsg0AIcmahIYm3dk+iNuhbxl919IH
	SCJgOzmIVM2oDYbrBu3X7yeUztdT4uvLXt5aeG9PG9KeUdnn5ipY5MO8k43/JmyrhoL6z9
	l3ohgEQPR/NShV+reG1ogbGi08QrsBj68g6wHe63glvU35TDAjt4cuhf9gELHA==
Message-ID: <70ba045ced9f347729134c25c03e6614051dc757.camel@bootlin.com>
Subject: Re: [PATCH v2 3/4] i2c: thunderx: Set DMA mask
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Robert Richter <rric@kernel.org>, linux-i2c@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>,  Sunil Kovvuri Goutham	
 <sgoutham@marvell.com>, Umesh Kumar <ukumar@marvell.com>, Shashank Gupta	
 <shashankg@marvell.com>, Tanmay Jagdale <tanmay@marvell.com>, 
	stable@vger.kernel.org
Date: Thu, 10 Dec 2026 15:29:14 +0100
In-Reply-To: <axqUL859wSaNAKJs@zenone.zhora.eu>
References: <20261113134128.58826-1-paul.cercueil@bootlin.com>
	 <20261113134128.58826-4-paul.cercueil@bootlin.com>
	 <axqUL859wSaNAKJs@zenone.zhora.eu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3

Hi Andi,

Le jeudi 10 d=C3=A9cembre 2026 =C3=A0 13:06 +0100, Andi Shyti a =C3=A9crit=
=C2=A0:
> Hi Paul,
>=20
> On Fri, Nov 13, 2026 at 02:41:27PM +0100, Paul Cercueil wrote:
> > From: Tanmay Jagdale <tanmay@marvell.com>
> >=20
> > Without it, MSI-X initialization can fail.
>=20
> in a world where LLMs write extremely long and unreadable commit
> logs, this one is a blessing!

My way of fighting back ;)

> I would still add a few more details for those who don't want to
> dig into the code, but it's not a requirement. I'll leave that up
> to you.

We want to advertise the device's actual 48-bit addressing capability so th=
at
the ITS/IOMMU can allocate the doorbell IOVA in the range the hardware uses=
,
otherwise MSI-X setup can fail.

This is also consisent with the other Cavium/OcteonTX drivers.

> > Fixes: 4c21541d8da1 ("i2c: thunderx: Replace pci_enable_msix()")
>=20
> Is this the right commit?
>=20
> I'd say it should be:
>=20
> Fixes: 22d40209de3b ("i2c: thunderx: Add i2c driver for ThunderX SOC")
>=20
> If that's OK with you, I'll go ahead and apply the patch to
> the fixes branch with the corrected Fixes: tag.

Since I need to send a v3 for [2/4] already, I will add the extended info t=
o the
commit message and update the Fixes: tag.

Cheers,
-Paul
