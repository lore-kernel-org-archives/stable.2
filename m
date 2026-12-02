Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203362;
	b=V/7QMo8BUPSPMTB4rT1efadLasKRST7Mzhy/Jbn9on830lgu9dbhx79qQ2KhdQKNj+jO
	 K6pRnG3+NZ9+uByRUj3+tmXWpYCSToONnSMXCA6lonkSoWb+aefre+zE6xp7rr+4NfVwM
	 qRDTn75abWjDrH5TUrzHpqiVh4sYbdpCCkhIk8b1QvcN9VoafVp15bMG6BtcuEd0zXfpu
	 HycyBbz8kW3zqPOIedq3oQq5pw9DdKdZtg8TqfCYXyEMh5GLx2XMBZfsHXSsHpTRZT/Ha
	 CnQ6rIKTn2XZ9/RTxXFSTXwtjdhFFxNBPe6OQzZ5fRP+vqSW6tDgTDvnK15I1j3VE2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203362;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=iAcL0eBjYWNpnHbWZQ6VO/WAUzmkSRxtC23eokbed8M=;
	b=B1GmLKbhZTdw0JwICz7vuVsm3FL0CYaJQn6bY7mXZ4gVVAXulqYUI576K+yU/oiy5fWG
	 zwDWRhrdbPXHvZUkm/jLwLmgcdoGazMV8jW2UqyCB5QWa1Xib6qXiCgusviB63f7BhamX
	 SciDb1hH7PzRvaE5b12sh4S6hOTMCnXMhRZXOAlpnzj2mS/1P1YCGoxU/Ur+R91dDR8QQ
	 Oam4h0qg5DYDRG5ciu+COgA9chGoXvjk5nsJimK82dPfIfuJc/W7iLN51Y3FQ2tTEEBvR
	 rWZBTfr8pXOGI+leXCX8qZaCye3MwhIvVSLMrUi3rlOClvnLQvz+QF7ZUJMaRc2QLGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bBOC0oNh;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB49606A323
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 09:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DB49606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bBOC0oNh
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 7C4DD1A18DA;
	Wed,  2 Dec 2026 09:22:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 44E086075F;
	Wed,  2 Dec 2026 09:22:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 07F1111EA147E;
	Wed, 02 Dec 2026 10:22:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796203359; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=iAcL0eBjYWNpnHbWZQ6VO/WAUzmkSRxtC23eokbed8M=;
	b=bBOC0oNh36e27l4p3U6rBLpKIdLsm/ucLtpO+mKR92v+vmoCN05Eu0AtlCRiCu/p4/lamv
	n4IJf8oszwRr6zM4Ac6bnliJjeLuu1HVm7LTFGoBMhIWSZN3NOivFH7X8MXccpqzo1/BKh
	W3dacKckvHb0ZNey+8qQiH3tN1GGAUBz+xccYFPdVQuMhVUOcfiy4zDwycm+sdAiHCRquX
	GIYAU9zPMdgwhPairkPhyKQoSRKQAkyzLYg6MlXZl2MGkiUGj0dIaUCcf0vpcXmyLN1LFB
	x2ZdnMH1uwTis2nVdGIuPGf3yY7twDYpLyGhQcPcu6IsWwndYXTRbf69PoEs2g==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Yige Jiang <yigejiang86@gmail.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <rc-b1-20261110-vc-19-b220c856ecbb@gmail.com>
References: <rc-b1-20261110-vc-19-b220c856ecbb@gmail.com>
Subject: Re: [PATCH] drm/exynos: hdmi: put bridge reference on probe
 failure
Message-Id: <179620335370.894022.18067755472303910799.b4-ty@b4>
Date: Wed, 02 Dec 2026 10:22:33 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3


On Thu, 26 Nov 2026 13:58:53 +0800, Yige Jiang wrote:
> hdmi_resources_init() ends with hdmi_bridge_init(), which takes a
> reference on the next bridge with of_drm_find_and_get_bridge(). That
> reference is only dropped in hdmi_remove(). When hdmi_probe() fails
> after hdmi_resources_init(), including the -EPROBE_DEFER returns for
> the DDC adapter, the PHY and the syscon lookups, the reference is
> leaked, once per failed probe attempt.
> 
> [...]

Applied, thanks!

[1/1] drm/exynos: hdmi: put bridge reference on probe failure
      commit: 766c402ebe98abf355319ee2fbbaf205f8be5814

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


