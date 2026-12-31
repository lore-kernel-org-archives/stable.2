Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708129;
	b=Hv0nXyVl2887OJenJhLWfzVhgSanFgGy4KO8wkfwORsRX+SxlXHMKiuZhb7PHy07HZDc
	 igl8us271wkelqicYfvOGn35YIf+ghQE+BB/jkJjcy6cR8buC7KpVets5ro7urKbFdxQp
	 WE2+XdmE2NjPlKmcvGPw8H7ABL7/dKNhPJzO9zaeQ/3FY3iFvE8T6dKnti3a4E3XgQtgU
	 jnZnzZWHVO/V/gH9YPat7HYh7X64vr2H7XPPCPa34Zvloxim3CmlqlgbbanIg7Amn9ljI
	 DW7U8gCtRq31FZkiyHFmer+z+JXZYJ6RTUgVFNEEqffF/TmhW/pLtqCCDfgBasl4MEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708129;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=defDpNZF8dsWQjA4JVP1L3tnUXsiGMMtell8owmqpMw=;
	b=M6PjAys/gclZx/r3qkmf0zeNrxnh6hB/NOZ7+j3EtCRpnYLZbmmLg3qTkcYn2wNOfcmA
	 2kImOQm43AKTb7oWux/ETcicR27J2QYoCRj3AXZcMfgV2MaPMzX1lz1qTr/tMyDaIef4F
	 jzqjO/t55hkXx2rxu+YeZOwHDBy3OB1gvYgkby28QlIr7uV5IQneEIajLmnyQ48iez3uB
	 wpDgwLyX5DbsFPZmeG9DEKsEI5OpH9opU34wKI61Jn1+wgAHIpzUUvlWtYsDAgo+VlH71
	 Njy3WG14MdaHAGlhY/K/LMBcnZZTjyXlRKrI4rDgkDyZtmCDx50+lc3gjotO/kITwbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b="LspB0/ar";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6F1606A31F;
	Thu, 31 Dec 2026 09:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C6F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=LspB0/ar
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BV98i2T2688873, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798708124; bh=defDpNZF8dsWQjA4JVP1L3tnUXsiGMMtell8owmqpMw=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=LspB0/arM04x6pDGcExkPW6W2kCUZQF92Pdl8zyi6gnaLtuX9iStoqOn+YebpH+T8
	 1K7uEEuUWzLdZCeFFtzNNubMpA/Ac13s+M2QqYkEGhayDWe/weeePk62s2ZFndocJO
	 uk/zeD6FGBXqm6mi9KDCyu6O+gert+pLyfmHDld3q/q/hLQGhJCipBkazv4Wlo2fwa
	 xLl/IKI8XbUQIhY+bUP9clh6ClB01a9w2olde0Z4jPxdsj620Gz2Ms9v4bRIhfPHso
	 CxlxO9Dg3KpI1yAtqUqp853/GuqrRCH4Mcbz4YWBA1VdlEpmpdk8G56L+i4+UAhVh/
	 9uLBlu0WbULGQ==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BV98i2T2688873
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 17:08:44 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 17:08:44 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 17:08:41 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 31 Dec 2026 17:08:41 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Alexander Mergel <alexion4@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtlwifi: usb: keep register buffers in
 separate cache lines
Thread-Topic: [PATCH rtw-next] wifi: rtlwifi: usb: keep register buffers in
 separate cache lines
Thread-Index: AQHdmQLz5gi/zv4eT0SF11HRdyuo3rd22m3g
Date: Thu, 31 Dec 2026 09:08:41 +0000
Message-ID: <9a3a1ddbc03a4045bf5b00c8be6796cd@realtek.com>
References: <20261231084216.26653-1-alexion4@gmail.com>
In-Reply-To: <20261231084216.26653-1-alexion4@gmail.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Alexander Mergel <alexion4@gmail.com> wrote:
> +static unsigned int rtl_usb_data_stride(void)
> +{
> +       return ALIGN(sizeof(__le32), dma_get_cache_alignment()) / sizeof(=
__le32);
> +}

I have discussion [1] using __aligned(ARCH_DMA_MINALIGN). I'm still
consider which one is better or sensible. Any input from your perspective?

[1] https://lore.kernel.org/linux-wireless/20261209075828.204629-1-a2321117=
678@gmail.com/#t



