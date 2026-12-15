Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797356650;
	b=bjIVypQNCYijDY9VBMyV7rSEqUeJiCzj4FWEK522cJJnN4vpC2evdEUJUgr70ksXbKLo
	 ePA8V019Ar3/CjoXjHcE3GWkxe5STt8Zl799wG6EwDOhKFfUoXIA2Icj7XxV1n9ETRo5t
	 Y6i84sAYDJVhG593sGTZ40axyZNp1HsT7Am5364W5wTXIiShWg2w7UYYg+4fPuUcpIm5S
	 YDC4g1QD95I/XhWYXXxHNU6SmRxGZYtTPL5gHygH+7dYK42qkVQwVzLKhvT2rHSY/+7b1
	 3LFHftLhVzmret8duIzC98JMjnpZ1AT7yhZI8LaVN5AvGydp+pL2wPUxOwK+qek1/AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356650;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lEKXK8qYgRwVw+g9UbwdsA66HU7eEhzysV+s/SMG65k=;
	b=EtBW4THFdrzf4GYcofLXH2/PCfzqIwOtAmt8vzncKfbX+nTDc5t8i2axWC/BNW+GHuU5
	 URHxmLqan4Fj8EW9EHxc0MUmkg1SdJ37A2SXt0MIbkT3DlV0KiyRrc5Jb2KyaBYMAx6bF
	 kOTGvwHdttw7i4V50v7MvaTlgK7n+Oq0QiyGdbBhP+GbVflYw8i0hn3pUUuwxsPpWBBYL
	 4UxZpywu0HgnOnkbXL3VITKKQdoQ9m2EWVqqfvXktCZ9sGc8gILyT2ydC1ox+43g7FLhu
	 3umkszpR0bTuF2KZln40Nj/vDNI1M0B77wGf8UVxeAuPEKANxqogfavwnIbEST0dcxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=C+F34wud;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.15
Received: from sender-op-o15.zoho.eu (sender-op-o15.zoho.eu [136.143.169.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C60606A684;
	Tue, 15 Dec 2026 17:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C60606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=C+F34wud
ARC-Seal: i=1; a=rsa-sha256; t=1797356611; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=WVBgm/83mPL9V8BmKlIEDTWWpgIVAQRfQW6zRoRu9z3OoVuzI2/hB5sP3sLTJcgBERUNNr5t2ZXAx7D/papMcearUKPpyzHAxQP6aL3HlKW5f+a4pxK1FFIlFGJKypgk/6hlH5NuKRfYPetQCaHm1adipSzXIzw3Y+UY8/cwwx8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797356611; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=lEKXK8qYgRwVw+g9UbwdsA66HU7eEhzysV+s/SMG65k=; 
	b=ZxM3s8wFvGsiMHxXofz/y9tECJNOUSAjzGm83kKG9XSSCQSnK6CSqt6VlvZkFKlnNBWNaWa4hvevDL7g99DcUFE3leTrOydEaHCEB80JmSyIsJbwzdztuJ6kchAmDgEZ7rwTdODhRnDG9xicWEdGUiI4YJbhyYFGqBDKnnC2RaE=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=C+F34wudXoF3a/aEPNnARXaZIlBANDyck0hT59JsAttrNLVYHLgGedQSiX8mg49ITanB/Z8iw6WYgVqozr5eGPvBqb9UmWZpB6tpXF0T3yNsWQHl3CHRJBr2CEduOIj1Xo12uUy7i36+d2254YOj/+d18jIMAtvlBBruzwd809g=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=lEKXK8qYgRwVw+g9UbwdsA66HU7eEhzysV+s/SMG65k=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 179735660913333.94284642224193;
	Tue, 15 Dec 2026 18:43:29 +0100 (CET)
Date: Tue, 15 Dec 2026 19:43:27 +0200
From: Igor Velkov <iav@iav.lv>
To: netdev-bot+sashiko@kernel.org
Cc: iav@iav.lv, andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shenwei.wang@nxp.com, f.fainelli@gmail.com, kmehltretter@gmail.com, xiaoning.wang@nxp.com, netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net: phy: realtek: restore the RTL8211F interrupt enable on resume
Message-ID: <20261215-194226-re-c732d033@iav.lv>
In-Reply-To: <179734835269.3136.6403872952382996258@kernel.org>
References: <20261213-b4-rtl8211f-iner-v1-1-43b0b9e619ac@iav.lv> <179734835269.3136.6403872952382996258@kernel.org>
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

On Tue, Dec 15, 2026 at 15:25 +0000, netdev-bot+sashiko@kernel.org wrote:
> Does RTL8211F-VD still lose INER the same way?

Likely yes. I have no RTL8211F-VD board to test it on; the note after
--- offers the same write for VD to Karl and Clark.

> Does this patch fix the regression from that commit, or only one register
> in one PHY driver?

One register in one driver, on purpose. Re-running phy_init_hw() after
the MAC resets the PHY would change resume for every PHY behind stmmac,
and I can test that on one board only. The Fixes: tag names the commit
after which this PHY stops getting INER back.

Igor
