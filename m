Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797633846;
	b=j7ZnR535kZ6Rs6nl25Sa+RVGhrLaDfjaZve/1DRzNFpzkSHBxnIvSWwB1pMBspFNbhCA
	 06Ays4dmB3M9TvX52kce4KiPt2rq2oTlPJmbZ77BlggZocVQCoL55mou6lgINKu5K4oiE
	 IE4Hom/19p01pLIX+aD7I4vMuJYSqxFPZ+p7Dz9A8GrJxdCDaz1JUR6bonejxe6iJlxst
	 jQvJ/ZsJmWlXlNxq6fS2UYUEhWmETTyJVHxU0BNOYgE0TiAzdR8ZEAFuUq7thciNMzG7F
	 GbdmciQYdsYwlTp7wWV0dzvHUjo+crfhsj4XXtDYjWacv9xrvXxZuRQkcVDcNjyzRug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633846;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LZzIjMPcIbFqiPAfP8Ng/WXHoRqUo2RTuvgVHb2gYX8=;
	b=l/ORiCp6piZVsQDp9D01+W7QiqfUmZJZmLvVZyhTXnoXNjKx/DT5OijpGvy4sQR+ltTl
	 gEx/0Qzp8LNYvTfgYF3ICoJNxCQHv/4bw8kgREhNpKBdS4Kto/g8U0RFkITMWOYilvy0f
	 ez3OEsYAQtjBtoj3f+aYhdZYlc+Z12ZQI8JlouQUJIh8BZVHIO63e/2ebr6F1lckHKdDg
	 BWI8crEjnmnunDw0UuzW+/QmAFiVXH9biaED4Bfgqkdwo/SsE2eIXze0bU0T6oZ1wjpNp
	 IA9THgZqVMOFvsicvWQbnKKJz3CNss/NCOyA+hnhAqt8+kniwcTSRpOhyWgXHUYw+JQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=Y3r+VYEH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.11
Received: from sender-op-o11.zoho.eu (sender-op-o11.zoho.eu [136.143.169.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8506606A32E;
	Fri, 18 Dec 2026 22:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8506606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=Y3r+VYEH
ARC-Seal: i=1; a=rsa-sha256; t=1797633814; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=ObnuHjzzARDaEQ9x4fAOM/J1XKqPJtzLpAHINJkMmmWIqdv+CRCjqqj4zOfOczlSusvsDqBHhPRWHDHAHnLx93G8TgAPHDwDp64Oj6bqasQE1rWKWK8Y5dbCbdjrySLPZTKv1bUwecvUCybIC8w17ZVJscoRnwPIKSm/1uPNwE0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797633814; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=LZzIjMPcIbFqiPAfP8Ng/WXHoRqUo2RTuvgVHb2gYX8=; 
	b=heVjODZysSeJLSKNS5A7FrTq72mX1MLnpSp/UvHSbX6XnhYS4Gu94xq4w3Idx39rMpGFLhcFAeo2fkykc+Mwwr5FJER1DxAtdvu44drtDbnsb3s2xEWAnHmzJt+bEKpCqghkv/FUXCH7F3UUi+O3f1emsp+i/tSAcRRBM/tzbGQ=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=Y3r+VYEH/jaNY1EB0I4eN3bUAMP+xqnlgriMw8lp/wqO0uv2U1JHx1c3+fPsPoWyIkAsfqaup07lYVoiBRagAUv7kl5b+LCsY8xp9o+fpTN7nQRjAp91ezxPsnHUw1RIC0Q3bfiMjtVRorrMbPaE3oygOS/GKbk2ZN3zf1woE8Q=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=LZzIjMPcIbFqiPAfP8Ng/WXHoRqUo2RTuvgVHb2gYX8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797633812156256.0837062511573;
	Fri, 18 Dec 2026 23:43:32 +0100 (CET)
Date: Sat, 19 Dec 2026 00:43:30 +0200
From: Igor Velkov <iav@iav.lv>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shenwei.wang@nxp.com, f.fainelli@gmail.com, kmehltretter@gmail.com, xiaoning.wang@nxp.com, netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net: phy: realtek: restore the RTL8211F interrupt enable on resume
Message-ID: <20261219-002628-re-2038e38c@iav.lv>
In-Reply-To: <20261218-re-willem-rtl8211f-iner@iav.lv>
References: <20261213-b4-rtl8211f-iner-v1-1-43b0b9e619ac@iav.lv> <179734835269.3136.6403872952382996258@kernel.org> <20261215-194226-re-c732d033@iav.lv> <willemb.10497252ac82b@google.com> <20261218-re-willem-rtl8211f-iner@iav.lv>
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

On Fri, Dec 18, 2026 at 23:03 +0200, Igor Velkov wrote:
> It is a real issue: on ODROID-HC4 the link does not come back after any
> resume from hibernation, 0 of 4 before the patch, 3 of 3 with it.

A correction: those runs also had my "irqchip/meson-gpio: Restore the
channel setup after hibernation" applied, which is not merged
(<20261120-meson-gpio-hibernate-v1-1-462fdd55810a@iav.lv>). With the PHY
patch alone the link was up 30 seconds after the resume in 1 of 3
cycles: the GPIO interrupt controller loses the setup of the PHY line.
The HC4 needs both.

Igor
