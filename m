Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798602358;
	b=Y1QOTsbfxFotMLW6EJ93elk+NoPVxn8LXWxG4hnmGhUUYqHVTIK5potO/oOt9SDyP4f9
	 x+cX/p/QOeLXBRu0/OlfogTWclO0Oqb0D8q09KX1cjwGe44En2ltNNHMutHRpQYhVZfAn
	 tfDQgGwYdczRomSxL88Hk0GYjO8ECptIxYWAembQB/YR/VhctZLWZ1vjfYCEcKNP1e/hV
	 YEHzC5tpugyGSYqVfzFtb0Ug+OwFypzgEdzmFrcQVvozQjy6YHHXyFOOv8qmrgxCJS1UQ
	 gr/CNnabarVJsNV4fX1+cvcoeSH5/jzBtJ5KFwxDQ0bfkmw345hZC3OTnYve3N8efsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798602358;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LFgKg11MCiicHUOciOcnISR3OMUvs9B9un0UXkdPsHU=;
	b=H5kAIlHnHrskvhcSuq2JaURv/NrJ20M2m9X/tleLDanholrsMAiry8PgqoipFBaEN3ZY
	 BRc06om9mB0GamTUR8vwUM9iIpQLzQrJS+fBVhOPDgkM4i5I7jcZahMSAIvXMqhEFCjOg
	 Pfmjx7hJxgdsmey8NjEVlV92mkbgaIuGo+kPDqUdVRpgng09iKxnUmIn/+q1ijFJwHFDw
	 3Q2hh6GKUKogJRpOSSO3GzuJUxsZ7fgYqoSq/+sH9gQAbpeMjIu0Yh0mI7NJ9g5FxlJwV
	 LGuMdsjnPoxgBLki+7liU1Eda4h2kA2xzUCB5YVbWxVmEcjhAREhozOKUJysp/Rn0Kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=EU560eAd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.11
Received: from sender-op-o11.zoho.eu (sender-op-o11.zoho.eu [136.143.169.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFF2606A31F;
	Wed, 30 Dec 2026 03:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAFF2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=EU560eAd
ARC-Seal: i=1; a=rsa-sha256; t=1798602302; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=gwkK1jWh7DU6zVJfWy856tdaISj2y/7ou4M2zNRHsrNKRjSlMCgg1hDaXJVnjvvicPUYlphVj10wUsr64pfHggFHSUaorzzqHKrxq10cuNt0i/TUrAFLw/XkmIjlWFheaJv6fxmt8gocyylZSaCLvMRTBT2U/ESKcyHEWdyMxNk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798602302; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=LFgKg11MCiicHUOciOcnISR3OMUvs9B9un0UXkdPsHU=; 
	b=RDOAql4eCFug8Rxua29RxlBZgrgFqfmPLTuw+MxP81AskQFVGbw1NnxlINd3cUXTpIQ+3UIw4qyIu94L/+xyv2oTKDDRETXCjbPnjwNJbIsJJBdaBJtdtetKL9lqtPXs7VKMD5DCzoYplvizBovhVBKOIyF5UFgY/ti+BFUoYPY=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=EU560eAd1yBCYYoKV2DiDHVWr7LtkL3eQTfm6Xkt5sFs59x/cmsf6A/JP9H+jLMIvLX+63e+5NqAXeJsSmle/yTkN1lQK8tUIid2dSrl43xV/k6iwuOce4nkwgVXYt7pgWm1Sq4fSvCsE0zSdj++6G+XU0ESncSYU2ybUlWiQ+s=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=LFgKg11MCiicHUOciOcnISR3OMUvs9B9un0UXkdPsHU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1798602301093519.9808476626785;
	Wed, 30 Dec 2026 04:45:01 +0100 (CET)
Date: Wed, 30 Dec 2026 05:44:59 +0200
From: Igor Velkov <iav@iav.lv>
To: netdev-bot+sashiko@kernel.org
Cc: iav@iav.lv, andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, biju.das.jz@bp.renesas.com, shenwei.wang@nxp.com, f.fainelli@gmail.com, kmehltretter@gmail.com, xiaoning.wang@nxp.com, netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v2] net: phy: realtek: restore the RTL8211F interrupt enable on resume
Message-ID: <20261230-053856-re-04713f58@iav.lv>
In-Reply-To: <179860014514.2435140.18059383625753210905@kernel.org>
References: <20261226-b4-rtl8211f-iner-v2-1-5b033956fadd@iav.lv> <179860014514.2435140.18059383625753210905@kernel.org>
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

On Wed, Dec 30, 2026 at 03:09 +0000, netdev-bot+sashiko@kernel.org wrote:
> If this phy_write_paged() fails, does the non-WoL resume path leak a
> reference on priv->clk?

Yes, the same way as the error returns already in rtl821x_resume().
That needs its own fix for all of them.

> Does the RTL8211F-VD still lose its interrupt enable in the same way?

Likely yes. I have no VD board to test; the note after --- offers the
same write to Karl and Clark.

> Is this write reached when Wake-on-LAN is handled by the MAC?

No. The PHY is not suspended then, so its resume callback does not run.
This patch does not cover a PHY that is reset in that state.

> Can enabling the link interrupt here cause the PHY to be powered down again
> while phydev->state is still PHY_HALTED?

That window is not new. rtl821x_suspend() does not touch INER, so a PHY
that was not reset during sleep already resumes with the link interrupt
enabled.

Igor
