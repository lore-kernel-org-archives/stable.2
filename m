Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663111;
	b=oRiGUjiicJj+RkdQD6c6r651o0u7Y0bVngTtGxGdqeot28uWxNw5R/ntlCazMdm5gjzw
	 EuKvBgLdVEDeI9VQ8PqbR+R67EXhO3dN5Zne3v8822lQdtaVfsRqLuAr7dTLZajG8pW54
	 qw71jGnI7g3lwkuYe0BJBfu6XhsPh9ILGjTuENW24Vge1hTN/NU0UvcTRw7vc9P36qWsw
	 Me8HlRl3uLbcu5aAijeSRIrAVEfrqBo3YkovJQsLZbGqLUI5CE23kW0tbQn7rk4oxO1Dd
	 n14NNu8OxQ3fN9T9oGLVvj4TYqriRyA69qgOaS4xwbkyEvvcVWSvIEEdAPQqYKVkItg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663111;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=DlXSQG9ch7WN9eDbHFtKdNwOiQkgBeGJ5dHB8eduTfk=;
	b=lfGMo+ghclXWij5g3kMEu+8xHnNvyk73aLq9CvzFQJV/pUWsDFRxYJQWECVMEIbyzVfP
	 yN5uUBnKlqxxtyNboRxPTZO7JQzliVEVx36NdBK8rfsN5VG12T1WJ3VITF/NXBiDhVwbX
	 l9HsyVBaj/Rh/0fx8m0Y/0DppwsLLZnjUsHerFAhL+IPD7uOaeXbRCsGY7NHMIQAJj87R
	 U82hhY+crSdVSkaz75Z5jAHuiJy80vY972JK3RoTuTx11ijwcnFWsCS/UitsVM4QUodjz
	 KMG004+EDzyZsDUFRTxBvAE56LFdS/44RwETzItGwSLz8NIGWSpJybxJPt3mZIpuIQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1GWbrdqK;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E641B606A31F;
	Mon,  7 Dec 2026 17:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E641B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1GWbrdqK
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 44FFC4E418F5;
	Mon,  7 Dec 2026 17:05:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1277960435;
	Mon,  7 Dec 2026 17:05:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id ABC5811EA15EB;
	Mon, 07 Dec 2026 18:05:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796663108; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=DlXSQG9ch7WN9eDbHFtKdNwOiQkgBeGJ5dHB8eduTfk=;
	b=1GWbrdqKpqkZHLdkKy1XTPzRvER4BfcmsHdKtppuYK9zpUl9kaiCPs+3x2Lf0sBgFvqyh2
	0YnfXTfrbLJZNFX/V/T3AH69zvcqW7dFzXRK/CQ07LcobBf+3VJedgw2h35mov54nVjbKs
	h2W3/lTxVtnjqx+N97Zn72U1NyGkpHqRFloItpOGpVbZjNYjxqvoz47eAt1XORr5Rj8/Nr
	Em2hGZ1yy1fTqNO6puRxlR7gpnL+glfXLonzCfFT7oI+EA2PepkxRviaYxnt3YfZBZp22n
	cFiKLC1pfkgg79u0zNRB+FikPVV6qke+s3/Gyo4oN0xzcCKrc75sbk3PSc9Ptg==
Message-ID: <d7233cae-fa5d-4464-8d71-01e5cb45c478@bootlin.com>
Date: Mon, 7 Dec 2026 18:05:07 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mfd: cgbc-core: Add support for conga-PA7
To: markus.haberlander@rosenberger.com, Lee Jones <lee@kernel.org>
Cc: mfd@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261202-cgbc-conga-pa7-v3-1-5964985b95c3@rosenberger.com>
Content-Language: en-US
From: Thomas Richard <thomas.richard@bootlin.com>
In-Reply-To: <20261202-cgbc-conga-pa7-v3-1-5964985b95c3@rosenberger.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 12/2/26 5:06 PM, Markus Haberlander via B4 Relay wrote:
> From: Markus Haberlander <markus.haberlander@rosenberger.com>
> 
> The conga-PA7 is a Pico-ITX board with an Intel Elkhart Lake SoC, like
> the conga-SA7 SMARC module. Its board controller is of the same
> generation and is accessed through the same I/O ports, so the existing
> driver works with it once the board is matched.
> 
> Match the board vendor and name.
> 
> Tested on a conga-PA7 (board revision A.2, BIOS PA70R026): the core
> driver loads through its DMI alias and adds its GPIO, I2C and hwmon
> cells.
> 
> Cc: stable@vger.kernel.org # 6.13.x
> Signed-off-by: Markus Haberlander <markus.haberlander@rosenberger.com>
Reviewed-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>

-- 
Best Regards,
Thomas Richard
