Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797874997;
	b=qcQCQFbzEHdb7bzJuZpCiLtD/laNDJz6+E+X5kYXQd+woMoMCQOMw4EVGJ1bSDBUv+7d
	 WzhJnYLZWNkjtoJZx86JBv8yVqxGBWlrhONQzC3n8Hcr1QnatXZhM5BM7GrUftIQ++k5F
	 0bHJI9Ggcl7A/OUE+Sqi8+Zj0DIDW1BpveCt+gQ5uwGOZ/wxLvAcIzgvZxr/jHp7yR4iZ
	 2xtO51crhv66AsphyKLPHxImS6JcA7V/GREiVDHWHKon/MTYbTKoqNEfkLhFRVTuzdktk
	 dTACOnbEwLW0U1kng+vxuidLYq7GS+T13H29ArL3zGmpYRLCkxlIn7ej5LqWMXnzh9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874997;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GouX7TewZcAWY1ou5cp6zdEiv/snTkqLg9Lmwy8w48s=;
	b=ZC7TcRDZtrXk8yhFiuaG5EQaOQmx+z+cSXxpuoNnQsL/XsVkQk4+tcT68z8Izt/npTky
	 +c3tZTm5XqCWpzgSRq7nwABYkhQmydbjTeWOLMJcQSa9RSinWbY12qDw4hgaksOgNmzzx
	 ZN0uwyh/HGS3+mi6KayxpTwfA7bULitFCz3NSeaRmn/I1l1hQavteNKeNAcbXI9jG5j/F
	 FOUwPd/aeQdqP1n//YSUWLSpT2jXsGRbTF5UwLp9P9yq9IuXRYTuIF52RVcyJKLGloIYM
	 EKdz3f4YbIpgmhMea7O+g8tAP56rYWv0bgeQxzXFJ0uUAg4Fa9s6Pt0Caz4cI72H9kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=VV+NijIM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.11
Received: from sender-op-o11.zoho.eu (sender-op-o11.zoho.eu [136.143.169.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E07EE616D1B3;
	Mon, 21 Dec 2026 17:43:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E07EE616D1B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=VV+NijIM
ARC-Seal: i=1; a=rsa-sha256; t=1797874967; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=egORxFFaR/QRk2JWIjVwfL3/qZ+0iQ6tVmWwlRlh5pK/EckVL+kA0TRGG1DkJ7XRtdVjWz5nxuDqtRtW6zvmRqtjov2nHyXTyl7mypcQhXSzyCM4aVKwEz8IZNQVsUCy3FNv1oB/aAqw9XGQqQ4xPSBtjH/6DXAsC65SUKawE/g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797874967; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=GouX7TewZcAWY1ou5cp6zdEiv/snTkqLg9Lmwy8w48s=; 
	b=GJ9jhOG+HVxgBsIU1RW4I8sAUP4OXxrnp7tMwCQ8+wjHhuauo2QW2AAgsb7XAOLQ69rC8aSu8dj/isu5UgidHllL57giOkQkMRGb0s32zW7agplZY2rEubic62iFqeSMD5muTFAewKKjysBK0NUVx01cGjR95HB5Jc/ZyoWAj8A=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=VV+NijIMcZb17xZWshW9dJP86IKgdd0RIkytGP5K82zADUl8TFz7Tv/OT1AIIwLtQwAhBqzF98w0DHSFKwD/ishlsuk78Gx+kgSPUd+TIXhXC7qk02PR5nwu4cVDkqaCAjlr5seTp8AThsOC0JIymXIB3GU7ulRUKXgc5raQXRM=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=GouX7TewZcAWY1ou5cp6zdEiv/snTkqLg9Lmwy8w48s=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797874964022730.4847487247898;
	Mon, 21 Dec 2026 18:42:44 +0100 (CET)
Date: Mon, 21 Dec 2026 19:42:41 +0200
From: Igor Velkov <iav@iav.lv>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Biju Das <biju.das.jz@bp.renesas.com>, Willem de Bruijn <willemb@google.com>, netdev-bot+sashiko@kernel.org, hkallweit1@gmail.com, linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shenwei.wang@nxp.com, f.fainelli@gmail.com, kmehltretter@gmail.com, xiaoning.wang@nxp.com, netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net: phy: realtek: restore the RTL8211F interrupt enable on resume
Message-ID: <20261221-194200-re-andrew-rtl8211f@iav.lv>
In-Reply-To: <5ba57380-ee4e-4b15-86a2-02d687d060a6@lunn.ch>
References: <20261213-b4-rtl8211f-iner-v1-1-43b0b9e619ac@iav.lv> <179734835269.3136.6403872952382996258@kernel.org> <20261215-194226-re-c732d033@iav.lv> <willemb.10497252ac82b@google.com> <20261221-010353-re-willem-rtl8211f@iav.lv> <5ba57380-ee4e-4b15-86a2-02d687d060a6@lunn.ch>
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

On Mon, Dec 21, 2026 at 11:02 +0100, Andrew Lunn wrote:
> Please remind us about the whole issue and specifically about mv643xx.

It was Biju who asked Marvell, added to Cc. Biju, could you send the
reminder?

Igor
