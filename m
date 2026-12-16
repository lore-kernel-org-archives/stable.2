Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427629;
	b=cJxBr2Lq2vNaPdURvOxJMmr2fJQEXQOY6Ymgg7Bl6uKYrWRyvOQ+Fv8hpsb8OD8yfCit
	 M+/3+zeaqXe/EMr+KWJUl5e8w0wxvTSeVmJboxhp87UScotHgLjHq6ifg1RgyFoGs2x+L
	 tjbtnK2UKF+sWLfJims9YHZkE7L34Hwew8apj9x/kKwz0NvEYRnCXHjYCVYMW47+mZzhx
	 3zma629Z2WsFPI0P39EZcs5f4OhpS+cpSrusmhMJjjsZNHrZPUeeHIXPdmcXY3+c/5JQA
	 GbhCp/QAeXouDfFtosbfXiPl3yQw8Vt2KdGxM0xYOoBSE+HA4tO3NtcqR5vFXwP9Kjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427629;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=v876psnyWWeu1OKD5RSbtgUkJ6EbKhPpZ3muNnSQbiI=;
	b=nlvQf+FmvHQBIlzfONCuTXDgYNWxINkzc0IdyK9def7hiEL7eVLGXXXJbUwKLZsRoqLf
	 c/JjoG8n7ZU4W6atkbFo2YOt3xmM74p3mpRhR6smUEweN2ML07fNgpnN94gTwjShT1myU
	 7CajuU7tuRGWFRwAKAa+eWs7vP9VueZhRmCISafNRoRfzDjTjLqXXWfP/QbGuad7RqnGp
	 rD+xsI/7Itqf9+osJebUaqed4ahRJDsqmFaA4IaTNPNQzRHmbe9IunsHG32gmaM9YkEqg
	 ori4yZ9kX40D/ytLuFpZgbOjiH+NLjqU4PtkYvME+QTQahPL+sVpY93T2INWyd9p4UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsJfvn1t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC24606A320;
	Wed, 16 Dec 2026 13:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsJfvn1t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC01A1F00936;
	Wed, 16 Dec 2026 13:27:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427628;
	bh=v876psnyWWeu1OKD5RSbtgUkJ6EbKhPpZ3muNnSQbiI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=EsJfvn1t/AK2Ad1iY8w76Z4ud1kwC1pCXsR66lMArqYdW6X5MWnBrhuMsMkphGTj8
	 AZ6yhS0zrzxYZLDjs/zQ15pjAltxfdhOc6ZkqPtqaVnngZWpQcgDKS/x8nGN11n2fV
	 JUPeoZu3Xn/7NfVZsPvTVz8EGutSL0qPYG/LEz11nz4zYtkL6RkMn2bvIW+7pTuJt3
	 Mn9Nw0FJDjpLxM/BEM+hhv2QwHGWV9wgY30AlKBMJcO5Dor80cQ9XYuLQ9iAQEdJab
	 QKYT7khSaK3JRjV5FJuIdpY8JkibS+B/Q8QYdy/AKHw4g+cKHYpW6nADvxX5J5g45r
	 kyIWaWWrO21+w==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Runyu Xiao <runyu.xiao@seu.edu.cn>
Cc: mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Samuel Ortiz <sameo@linux.intel.com>, Milo Kim <Milo.Kim@ti.com>, 
 jianhao.xu@seu.edu.cn, stable@vger.kernel.org, 
 Siying Cheng <chengsiying@seu.edu.cn>, Xiaohan Li <xiaohan-li@foxmail.com>
In-Reply-To: <20261210032111.360429-1-runyu.xiao@seu.edu.cn>
References: <20261210032111.360429-1-runyu.xiao@seu.edu.cn>
Subject: Re: (subset) [PATCH] mfd: lp8788: Free IRQ with the registered
 dev_id
Message-Id: <179742762497.66793.12425435893777735241.b4-ty@b4>
Date: Wed, 16 Dec 2026 13:27:04 +0000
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
X-Mailer: b4 0.17-dev-80538

On Thu, 10 Dec 2026 12:21:11 +0900, Runyu Xiao wrote:
> lp8788_irq_init() passes the struct lp8788_irq_data pointer (irqd) as
> the dev_id cookie to request_threaded_irq() and stores it as host_data
> on the IRQ domain. However, lp8788_irq_exit() calls free_irq(lp->irq,
> lp->irqdm), passing the struct irq_domain pointer instead of irqd.
> 
> Because the dev_id cookie does not match, free_irq() warns about freeing
> an already-free IRQ and leaves the threaded IRQ handler active while
> lp8788_remove() or the mfd_add_devices() error path in lp8788_probe()
> destroys the IRQ domain and devres frees irqd, regmap, and lp. A
> subsequent interrupt can then cause a use-after-free in
> lp8788_irq_handler().
> 
> [...]

Applied, thanks!

[1/1] mfd: lp8788: Free IRQ with the registered dev_id
      https://git.kernel.org/lee/mfd/c/c2ac68a5914e

--
Lee Jones [李琼斯]

