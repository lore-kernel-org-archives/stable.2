Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617356;
	b=0kcA2tQKeDS+HTpGAd77Xt7wbPUFlpUNOPySrUR7ErPWyZZR+DdD4n+WGTQxX40T97Ct
	 xeY7ZQOeqLKTGvQTaFWGcI1yxlMxaI6ZtFMwBzW3s7js4uH2DhAXnE9RoYIA4tNUoFl+x
	 N1lwj8L5fGPZEB5dU1/BCt4Q3TE4WX+biu7XWQxOMFYecsWd03aFscQwfaG69iZFjih3F
	 +QHSFUYWW43Qy95QcPKQ/J+v4j13vERL8lbcgZfgVotAJjTbngkuEt7Pgu+0IgyBjnQ8P
	 1DtRm98zhgki5EANFJDbLLPOaJR0UpIWPscjuoACDVeV4GA4akziaM9if5qS4ora7dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617356;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=LycUgwk+IfnYmmAaaiDe9ZMswZnOsQBFllSxVfiR+X0=;
	b=dZeGhqZyI8oAQFoIy53Wt5YASzqA/kpF1O2Pz5y07LsQse6kv8H8fmShk6lBfwC/a1xg
	 Rj3dS+vzlO0dFHcBiWeujTZP6rxHGa+gG/4NrYyq++3nhdoube7tiM0BkpxR71yuDgwuy
	 b9ZqYE2sec0NGXvLmTkP7IDGYf1u4YE5NnkJzwBKBGQYRH+3BD1J3t8L90U+3JqXlWGPO
	 l8+V0pCB+EnxAvdiW9UC3SZ4o/ml9gI41m/1nzx8EBnc4J6yrpl/FSycrb1jXLoSk9iIq
	 1IfN+59OFln85WbFuMydQvHB+S5jlJN8LkWJs+KiG0jqPcDu1+zdYDXrWN2w53ulsAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iNxODRdE;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EF0606A31F;
	Wed, 30 Dec 2026 07:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8EF0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iNxODRdE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=LycUgwk+IfnYmmAaaiDe9ZMswZnOsQBFllSxVfiR+X0=;
	b=iNxODRdEPfVVTud/u8Nfe5rXokAD7SExvG8cnvPqT2mMNV/+igwLjrwSj1afyC
	glz5LoZVJCRP5QiQyWULt7tkTZpKxOuGqtlbYHRwc2aHeKmdpDHN2FDsGLjxU63S
	dI6O6Iv11UYZWlvkh90t2jbpR2msvG5I+MqS5F3Dugb6c=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDXH4X1uDRrWjn3Sg--.4651S2;
	Wed, 30 Dec 2026 15:55:34 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: vikash.garodia@oss.qualcomm.com, dikshita.agarwal@oss.qualcomm.com,
 abhinav.kumar@linux.dev, bod@kernel.org, mchehab@kernel.org,
 linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject:
 Re: [PATCH v2 1/1] media: iris: fix SM8250 HFI Gen1 decode EOS and add VA-API
Date: Wed, 30 Dec 2026 15:55:33 +0800
Message-ID: <179861733356.3996.13053039499174144597@163.com>
In-Reply-To: <lvbrzf4dhbqshivswqyc2j3rleyutcntxcvlpyjrs2kjwwkefs@okt7yzzfwqqb>
References: <river-v2-08-media-cover-20261228@163.com>
 <20261228162350.6602-1-riverzhou2000@163.com>
 <lvbrzf4dhbqshivswqyc2j3rleyutcntxcvlpyjrs2kjwwkefs@okt7yzzfwqqb>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wDXH4X1uDRrWjn3Sg--.4651S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUOzVbDUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xZTV2s0uPYhfAAA31

Hi Dmitry,

Thanks for the review. I'll add a proper commit message and split the iris
patch into logical changes (the SM8250 HFI Gen1 EOS fix and the VA-API
support) and resend.

River

