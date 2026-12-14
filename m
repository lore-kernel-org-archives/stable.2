Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244809;
	b=klAR80jsuzO1ycijTDi3uqHvjj9V04r5lfUKuwXt2fIFN6Sd3rLZG3uzZ1Apxcf1ysYD
	 dlb1JAogmr1GbkT9xb0jgPPFU88jdYcwEny+DYx/I2j/z6wK4ZkFHUtEyY7W+4epOQ/sP
	 xzIIJDEJMHqMilBocIr2MglVNCFZwwu2+MeGkk1pmp3+FvRk2Wa05TLl6vGWMnQcX9oQ/
	 unW0ypq9yWhDJR6hqjlaXiaQmybm9jSc9sbVTAev3jui/wv3LILqpX/uxV4Cw3PbqgtU2
	 RCAgojWghJ4ND0v6Gp5wU3UgC5irVphXe+4exDxemyTYdAOxlYGfbD41grKkHhzpgsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244809;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=zibnovdKZGnYV5b7ihw1y7xTK5LDzoYmuN5/8aSTqbU=;
	b=y1YDjYEIraSY9uDeGWgOUSfQ8WTIOEWhX3iqullHL1mLj4q0LtQ77T+QsWLhGo7Wulb1
	 BLgEukUaVuyj6GPzdTrVjxkLWN+/7TMuEWf44AsMYQlwD9WcAEKAl7T6WpGoZrNxP83vu
	 uc0VWf3GweXqUUCqOlCpkrUHwf3es/nGjGx5T+Q3TzpS6dvoh2T1hUH1VSd3HDLqhIYxe
	 vKlI+cRWMd2titJO4Io6tPE8FoQUH8+14PeVFxpn+T2UIVXutQQ/6UiGRrpUSGcQ7y7JV
	 VbULQTUm/6tAzoozdvt8xw1HFDJw7Nydzn6IQFwcK5sIMBQyApyAeKH+m31twvta03A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rFqaZ6cM;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC0CC606A31D;
	Mon, 14 Dec 2026 10:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC0CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rFqaZ6cM
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 3137E1A19EB;
	Mon, 14 Dec 2026 10:40:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F0F5060223;
	Mon, 14 Dec 2026 10:40:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AFEB611ED2C68;
	Mon, 14 Dec 2026 11:40:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797244806; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=zibnovdKZGnYV5b7ihw1y7xTK5LDzoYmuN5/8aSTqbU=;
	b=rFqaZ6cMuRrmmjuTA717aW7eMp4L0qIMZRosIutQLKR8/oX2+XiWIr5djV2FWXIsQKQpFD
	8Ou8G4Ob3CtAaFYDHmgE1rlpHXc2IFcbAiydnUw1H91sETyzKZJLyOP+uQxJy9mba4D5z9
	k66RuEvTsP0Jnn5gYBNS0G2MZS8jmlL+qtq6+iccyaZoEWLZAJzbZRlOaU1eH1sq3NUnDY
	z1yI/LSKjzV/csf56/5271s9XMYbDwlRbvhM4FaUba+M2q4JhfdnXAIKHWeLTyRALhv1a2
	3yjKG+ifflp9Nq7i0y1TRxN6+eUK3w/3H2vqUWbO4uZedwi9TnIqyUG9HxP2kA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: "Xinyu Wang" <xywang2018@pku.edu.cn>
Cc: "Richard Weinberger" <richard@nod.at>,  "Vignesh Raghavendra"
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  stable@vger.kernel.org,
  yuanfuxie@stu.pku.edu.cn
Subject: Re: [PATCH] mtd: nand: mtk-ecc: disable the IRQ before gating the
 clock
In-Reply-To: <7a9fd12a.412d4.1a26a6d9c34.Coremail.xywang2018@pku.edu.cn>
	(Xinyu Wang's message of "Sat, 12 Dec 2026 21:24:58 +0800
	(GMT+08:00)")
References: <7a9fd12a.412d4.1a26a6d9c34.Coremail.xywang2018@pku.edu.cn>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Mon, 14 Dec 2026 11:39:59 +0100
Message-ID: <878q1sgn7k.fsf@bootlin.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

On 12/12/2026 at 21:24:58 +08, "Xinyu Wang" <xywang2018@pku.edu.cn> wrote:

> mtk_ecc_release() disables the ECC clock without disabling or synchronizi=
ng
> the interrupt that the ECC platform device requested in mtk_ecc_probe().
> A pending ECC interrupt from the last operation can therefore run
> mtk_ecc_irq() after the clock has been gated and read the ECC registers.

Please group all the identical contributions in a single per-subsystem
series.

Thanks,
Miqu=C3=A8l
