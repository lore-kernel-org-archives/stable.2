Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271071;
	b=r7mZ9Pldl/lT4EI4NnIzX6jlkEwkb0BDATYYv8gL0KRiBFxKTto1lEFYsSWXI2cuUE2p
	 PPTrs81dloYoQR6oxMuIz3kTlqhGsd1lIPeS1q9AEtDFSd28WLCbXQ10hSUhoYWAUEf4U
	 DkC3+0HFO53h6nuUq35g6MsMgCjQXw8gA9nhghVtyaZEeL2KiMMpRD1Z3ApQZVEelO4UM
	 gZ8TQpQamQNUjlzxR1yugMEw8GG6oL1SZ50hjiVr+y747rVyZalXRrWyxkhPEAm4IIA/k
	 ZU43bJkSz+rZn8DKhnBSKazilyFzHo6QvPQfUwtBLdK/dHty/WDg9K6GnxXuAB3D05g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271071;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mMYVyYxGi5N6WNFbQRCWKBoCcTWaebyUN1jh7Va4mB8=;
	b=oSvhQiIM+s3siWlv/Z1lNMYHcGMTDC7Haej6plYV42yu7itHQEWiiQEZYCac+OASWXTo
	 sWABaBLbgBoOqKwczVXfw5OZfSeCLTqSfKBwapQaQkNJTn5tUIlTGW2ypnmdSRPy/VnCs
	 P+sL6tPdDjQcZ2dL8cRnso3Rdxni/aVs/qsOHzncDfk7PtQmDDzGAG3R8sbSSLZEvXrwz
	 MZJwlHTZ73R1StLE9tx3qhHF5wauEpNutB3124g/WXeE3wO2blYwCA46zyey05Ro7+Inv
	 wI+NzgSIbKfUiYt6i+AYr8+qVqy2htoyYlUXCqSaTyB4/z/p2q64YyzR8w18KmFGfgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PhzA4WtX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE39606A31D;
	Mon, 14 Dec 2026 17:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PhzA4WtX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 268651F00936;
	Mon, 14 Dec 2026 17:57:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797271071;
	bh=mMYVyYxGi5N6WNFbQRCWKBoCcTWaebyUN1jh7Va4mB8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=PhzA4WtXatDiEOjvPVFfdBZlP9nuQ6J1XC7imFZinisPjem5jYUfYSxPRvVJs7rik
	 hhTFwo1cWcROCSan5gfyhs8hRhwRzMOtfvcMl3i67Kk1b8rIEFtoXOoPtcvhT51PaZ
	 X2gZIQi/k/CM4DZ3D9hhyOp4G/YZtUIVuKOYqi/g4jr8u3Cmek96Nkqsqj0+JQaFJb
	 3YKggY6vLdCdTQfIjzgJcxdi1Whrlkf5LLFaxf8Biy97I3EvZMnZTlDS5Kc6odfuQ/
	 rHF0k5DG6Rw25ixezbY/6tU9hCbZaZsGWIa5rQ+bniLOFY09ALNyDx5/1yDGAZGq0r
	 GEgz3Rd3XkzXA==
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
Subject: Re: [PATCH] ASoC: amd: yc: free the parent IRQ before removing
 children
From: Mark Brown <broonie@kernel.org>
To: Lingfei Cheng <chenglingfei@foxmail.com>
Cc: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, 
 linux-sound@vger.kernel.org, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, 
 stable@vger.kernel.org
In-Reply-To: <tencent_15CFB0B379B2E20A7EE02059C19874024409@qq.com>
References: <tencent_15CFB0B379B2E20A7EE02059C19874024409@qq.com>
Date: Mon, 14 Dec 2026 17:57:46 +0000
Message-Id: <179727106616.34690.17902930593799479153.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=661; i=broonie@kernel.org;
 h=from:subject:message-id; bh=MRNs5tsIVMULMAj5KI6qpldvYNqkeQVy6IUfHyZcifg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIV9KRt9ZIez9q0Ky2maPKqc3uSmoVk3q74dTXJzkDu9
 MqFcsGrO0pYGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRhn6GHxO8lpfn/zmxaIbf
 oSlevo9nd4qvUZHs3F5h+j7r2bYP/Az/dB/4GEQ5mp+qnZP9IijR6uWro6eKZ3WKf9hWZr5xnpY
 FFwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> snd_acp6x_remove() unregisters the PDM child devices before
> acp6x_deinit() disables the interrupt sources, and the managed IRQ is
> released only later by devres_release_all(). An IRQ in that window
> reaches acp6x_irq_handler(), which reads the child drvdata through
> adata->pdev[0] as the teardown frees the data and clears the drvdata.

>  
>  	adata = pci_get_drvdata(pci);
> +	acp6x_disable_interrupts(adata->acp6x_base);
> +	devm_free_irq(&pci->dev, pci->irq, adata);

If we're switching to devm_free_irq() in the remove function shouldn't
we just drop the use of devm for the interrupt entirely?

-- 
Mark Brown <broonie@kernel.org>
