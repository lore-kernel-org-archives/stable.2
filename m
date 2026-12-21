Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813347;
	b=jwv+p0X9eDL/gmHyc+BiXKOxeWRvCC5peXbBCv5vd+WWsS3pgDVU4UAxYypzkrUntWe6
	 yL+NpTV0rN4ZnY3C4S3Ml1K7vmIkQ/smeQSzYzlmwXZ8F3TAWOU65p9T3a7MIqYAVCR+4
	 IYO7z/yKFhD9Nb5YKHAzS3+Ch3Ouv2e8GjoknngqFPKntIVlzaPhwVRuEFjESSQcMe1c+
	 BXwL1P4PLXUnOc2Ow3cAitRfanC1mes2UHxulLIX9elIDllqwVs3MWXCvftOFEVhatZdM
	 CRZOqPZflxG1k8Ew4u18pI4+ZWQqeMuYpJQi1ZCwS6J55AXrV2dbx5RuHxTAXpxkAJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813347;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZPz+dsRw7iG52bLDMmrvEuVAYFULXcKdT3uc1ASRlT8=;
	b=Y6DSyJVycYklvjSD26OofwOJgJEbUoJMal82uP/bakHi3LTp+enk6QFL0rOC9boLsLBP
	 n4Vdk+n4Shh6NREv0PPzQV/Az4RPR5fvjfh1YrozXsibFu3hzjN3bdXp+qnCrpz8mVdAk
	 69Db/ioOHl6qmcz3HypIQuKUIApGXYv3Sm4I3NhiKHM43i6kOZM7JJWIBVUtkVKuI8lg4
	 Ha0Da0JARRlooXewk58VK4YS45PFBnzuIYEcEitsruO3xqA2hnB34chTeKtXAAmnH69MQ
	 +LNWxHTdgy1XE2iZ2r3RguCE3HqP/29s+w4eUczCsPwoPU89cV6yONr7YmD6dyowc/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=HKAerDrb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.11
Received: from sender-op-o11.zoho.eu (sender-op-o11.zoho.eu [136.143.169.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE47606A334;
	Mon, 21 Dec 2026 00:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DE47606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=HKAerDrb
ARC-Seal: i=1; a=rsa-sha256; t=1797813305; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=eN0elXgyuMqkSn5roZnvE6aVHCX9762xPZMBwCPFPppAnN9rsTy3u9XQLCDk+fO8xVSbGYnVeGyjLmF9ay1joJjVRtYQcg5sTvgC74ROVQ2e6pLhJ+i5OX7kL84tbVtSSbeTns9m/IbMk4SNnHOlvNAJh5EfptUr4PAcmhkUuwE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797813305; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ZPz+dsRw7iG52bLDMmrvEuVAYFULXcKdT3uc1ASRlT8=; 
	b=WlRZdGfFo+v0nLS2Eir/I/zLdNWKZT5lQpAxml9imLg2p3CCZiNKwq8HPtT5TZaq92z7L1H2ULI8T09bEEjLfuighHS2JJr/8UWWAoQSzkx1Q9G8ZmVcNYdrfk8j9p5kmjJnUtW++fenvLdXRDWG3yNKg/I+vdB6OaytwgyhK6E=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=HKAerDrb+K18UT80m1tRzWsR7CXYId1qMHmziggHhU75r1bAY00G8/nmiyLXQ5bfsbFF4FAegWi6OZhsL59ORgkFvRSbLXMq4S+B1zPgC5cVVyqFkULCRM4ctS9IwlrbR2SeOR2/bH+CZppR93MCJ8KI9iQvRSNBmI+koiFTVnA=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=ZPz+dsRw7iG52bLDMmrvEuVAYFULXcKdT3uc1ASRlT8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797813303234227.26450810647134;
	Mon, 21 Dec 2026 01:35:03 +0100 (CET)
Date: Mon, 21 Dec 2026 02:35:00 +0200
From: Igor Velkov <iav@iav.lv>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shenwei.wang@nxp.com, f.fainelli@gmail.com, kmehltretter@gmail.com, xiaoning.wang@nxp.com, netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net: phy: realtek: restore the RTL8211F interrupt enable on resume
Message-ID: <20261221-010353-re-willem-rtl8211f@iav.lv>
In-Reply-To: <willemb.10497252ac82b@google.com>
References: <20261213-b4-rtl8211f-iner-v1-1-43b0b9e619ac@iav.lv> <179734835269.3136.6403872952382996258@kernel.org> <20261215-194226-re-c732d033@iav.lv> <willemb.10497252ac82b@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 15:06 -0500, Willem de Bruijn wrote:
> If this is causing real reported issues for this device (only) and a
> higher level fix has obvious risk to untested HW, then we can take as is.

The higher level fix is stalled: Biju has been waiting for Marvell on
the mv643xx_eth case since April and offers the series to whoever
takes it over [1]. I have no mv643xx hardware to settle that.

[1] https://lore.kernel.org/all/OSZPR01MB6600327E9F971ABDDDBB70E6865A2@OSZPR01MB6600.jpnprd01.prod.outlook.com/

Igor
