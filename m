Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618121;
	b=fb4iQfqBD7jhpPBshG9+2ret/Qv6Q1qe9/CpE0TNBKE84NLrp+tsKfAXSW8cloJuUGEg
	 kO/a3Tcf9SUD7mOjuOJg2o/7HHkqJMI0YHHlSrJI9kpQk1y0vZnOheHQjvAo6zi9/ANlS
	 H30h8v2QUhfJI5CchJnScWlGOqbDCT08fAuSxZ9jyfIgw9sjm/eOs69TpPVbeyisIP2zu
	 DgSe0d22m1UsxFmcLQxkvxJL4MsnuIEPWkPk1d6ZjSWHIg6WIKkP1eBRjH9LpvoXuRBJL
	 1A4vjt7E61RHfJY2mE4AWfot7+b6Ncx6xvmYeq5we6QxcPOfaLtlst7s+OVsEdpGPLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618121;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=9wEOGPG8QSqaWvgS3vXdKgh8SIO4kSVHwY+Dxx5qhvw=;
	b=WwAqck7v68Zo8P/5Z6uhTLsFMqmvhTaP4JGGcfWayliYDl6fPNiueo3rYSscMb7NVbZD
	 QjhNnjD68WrtQhri6EUFZpNE5yZi5Gt5PiCzgKE20IA1JtF4kZFWtyLb7ChLF9jBRK8rQ
	 gawNosGKAGKaLWZeWR4MXjOG0z7lUPfG9inHEqpZ1+AAJTL3DiJsFfUv9HQAOlr+Hj5ae
	 pnh5t76KMyfKg9LOmbl7a/UbZw2YvtXKrgDDL7CXb4WJ923UIHNJyn/lamqtjiA8/kXej
	 Dor4V0sNE3jeFaz4FTg7Uyif8ardGi+68WdE5lfkxCN4GXAbmdZqOXpJdImEEMkc2WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=198.54.127.153
Received: from out-2z4y-a153.jellyfish.systems (out-2z4y-a153.jellyfish.systems [198.54.127.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF54B606A687
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 08:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF54B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [185.220.236.198])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jzjPc5bznz2x99;
	Wed, 30 Dec 2026 08:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1798618106;
	bh=9wEOGPG8QSqaWvgS3vXdKgh8SIO4kSVHwY+Dxx5qhvw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=HgYqJ4Ias1eKh5tJ4zQ0wXwjvZKCLw6tboUurXB0CUCwW2cvYQDts8lZOQwO93/5n
	 5O2ocvB0yPZfuOH9uQ/YqVahZAw0NTjKEXJTEnEcP2lfQp9rVkCTCAq9UaZAgbm+oS
	 2yQhedLYXEgxjJe6jhrXdtdhzhluBEZOUOKQyFUva2y/WwCmF5I1bQf5U3oUcLQSz3
	 Yng1/8xXwVgu6qISAa40vmUrb6c6KPaekR0hrTKvAZ304dtJRW6ieIV6JuIxL8aGuB
	 pRNHpbqUzc5ZR8vizcb2c/VXR0o78SyUam7UuFdFi3xZmcRsuFzJZzQqi+37S+LPAm
	 mT3nI6jwd08BA==
From: eltavine <me@eltavine.com>
To: linux-mtd@lists.infradead.org,
	Shuai Liu <847807867@qq.com>
Cc: dwmw2@infradead.org,
	richard@nod.at,
	linux-kernel@vger.kernel.org,
	syzbot+0727f46a0571de01bf93@syzkaller.appspotmail.com,
	syzbot+48f2d47f83a4c223ad14@syzkaller.appspotmail.com,
	syzbot+e4484dcf0982d86ca2e1@syzkaller.appspotmail.com,
	sashiko-bot@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] jffs2: fix kernel BUG in jffs2_sum_write_sumnode on empty summary
Date: Wed, 30 Dec 2026 16:07:22 +0800
Message-ID: <179861779121.49196.5061084126336969837@eltavine.com>
In-Reply-To: <tencent_9EF27B4D21B82E623513AEEE6ED2F92C7D08@qq.com>
References: <179393007518.5660.257036208046697688@eltavine.com> <tencent_9EF27B4D21B82E623513AEEE6ED2F92C7D08@qq.com>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-Envelope-From: me@eltavine.com

Hi David, Richard and Shuai,

Shuai, thanks for testing and posting v2. David and Richard, could you
take a look when you have a chance? I'd be happy to help with any
further testing of the empty summary case.

Thanks,
eltavine
