Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420064;
	b=BW29CeeBI6mWgo9TdoMoYtorQrQ2jxXdXNp5PLfMgzJZVjG0h1rUu7Ky6hFFzaD5idxl
	 3TmCikKO6kxELadYL+DRcGQIBAvKI9SyCinsLMOUyx23NLWoRnvak9xIKLeO0XiEvFf2D
	 dosLvWTqHkvNkZHgWR41QLruQGc2AGDuv48BlsucZgB2Iiq3R4KzDOXwYqjYaaJ5DA+wA
	 WttohXbkvjEg/JDPE1vDMFZwV3fPG3Gpk4E6VE5CU99Eph5PqCNyirL6pXRf8cNULtM8P
	 4uwZquhniUbtqsUYVHQVQ/g9k0X+q8xCirN9/BLwsCiEweZ+DJOgrFTEldwrkoxFCcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420064;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=JWsFFHJq4iZANfhO0u+dWbXgW7iXRZwKK1cjPFr/lkk=;
	b=DePFCXJRMUviwuJiirLYK2qP50yd4e+jXT7A7r4tgTxZnlDkCzhPu8YDaICGQ/V93EXG
	 31z4xMBzQxlv36ah22YhIbYQ5E/2UXnZ7IYCq/C2k8ptzISIFFHWpieaSvgBTBS5kDz2d
	 iA2+IoV3+tIbWRamD5crZWqQYOSXSpbw3XV1Ew011bCG+UJ6EpHZ0dq7/k9Pv9DT5b0W1
	 YI7d5/XXUnsPBogpiPYGRq/1VnkdWd88zS+KZl9P4eBpS6N32V4EzMChQbpUxwDKr2xw1
	 5DMWsu4zqQ+difemQ5MGThNEOduecXDjSQJbXgGclzpjuGVFuQGbo4/wwFylRkVz+YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Uz8YS3va;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29885606A680
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 21:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29885606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Uz8YS3va
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 00BB81A1938;
	Fri,  4 Dec 2026 21:34:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CA830603C4;
	Fri,  4 Dec 2026 21:34:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B3DE511EA0CC9;
	Fri, 04 Dec 2026 22:34:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420062; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=JWsFFHJq4iZANfhO0u+dWbXgW7iXRZwKK1cjPFr/lkk=;
	b=Uz8YS3vatjNSqoHBV8+Jj95ZtL/SSnimmJqIuoVLvVuNo8yX+9pvI9/rOVNloGEJuszQR7
	27Nqe4/89TYxXavsHIimPMC+3XNS7dZPadoy9Vy+43XjXNKEWiHNV0FhbbWQlUl35DDtZJ
	haGh3HJMHp3D0HHneT0G+aU9TKjBqyoiVY2roaya7VNwpSkXN0/WDPFuAZ1iDccnOqAK5U
	uhmqLLGw1DsdjzJigJ1AnHSFCc/8nGARMW70vKsP8txL3kbo3YwSDNgILUqgWCcLAtRqb4
	k/tiGd+7H4DeU8yur2DH6hFVGxuban6ep1VnXjpPUoqSUZlnQBFQSDOwm2UgIA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Ziheng Wei <zihengw03@163.com>
Cc: stable@vger.kernel.org, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261204091047.1768390-1-zihengw03@163.com>
References: <20261204091047.1768390-1-zihengw03@163.com>
Subject: Re: [PATCH] mtd: nand: ecc: release OF node reference when
 platform device is not ready
Message-Id: <179642006147.1379194.2248076284569683213.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:34:21 +0100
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 04 Dec 2026 17:10:47 +0800, Ziheng Wei wrote:
> In nand_ecc_get_on_host_hw_engine(), of_parse_phandle() acquires a
> reference on the nand-ecc-engine device_node. If of_find_device_by_node()
> returns NULL, the function returns ERR_PTR(-EPROBE_DEFER) without calling
> of_node_put(np), leaking a device_node reference on every deferred probe.
> 
> Call of_node_put(np) right after of_find_device_by_node(np).
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: nand: ecc: release OF node reference when platform device is not ready
      commit: dab547f4666f6649360053a95104b8c4480f46a8

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

