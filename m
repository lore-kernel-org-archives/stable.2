Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.101.131.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590399;
	b=lMOpKweP+anZl26ECier5IeL8yqJ9m5heIQJ978k7QBmR0EHSzauG/wHvZ9myoldgE3z
	 847GdAv5YfGrY80jL5RpWTk8cfjDJWZaGy1mkEwzRvgH+gpTIOfXbB6mrSArNyoSjJKY1
	 qfw+szIVfKD7x07m7GgqauA7wiBv6TFgpMCGo/CmwoLe7zaqU/lwRh+TbKa3EYM+SZbVl
	 8DjYLZaZULb/WnXr5n5Si7WlRmDqlnfHSKWiy8HeQXadgp7gMTUzD1gnAfdEjI1FFFPCD
	 /US2HA76JYP/W5f1XMOOhXN9ARMZdnS1GOoYErVN6QnM8EtCtAhiAoROmUoalKEHmaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590399;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NI7iYwZF6N+CEC2ReN3MaKiH8rFNZoQrx/jEi9yxDVo=;
	b=uJHqjFMIM4kG9xnwLHQah4wn2JW0ToLbQcsYs9flOfSnYfMBlKvG4yHKLIm3fGqT+BFO
	 MinMsJjCdfLEpsjJ1wiiboVAQhkQvzPTP1+5grnxIiNvQB823ML2WS7UD2fNGY+UWZqtT
	 dTBEucoXlmGD2lVlY8nV2ECSrGr7s5Re1IisW44lyb0EPD6KWNxR8BxMc7gfT2tV/AFw0
	 ++yOIDtD7oedETDd8wz3nUaKaYc5v+B+Qv8mXI896BV3swvJe57bhNNCYSSf+4rvX6PSI
	 i/7+4ZkDxNfDFdn379INyjmHIaxhHe3os4kqZMWthc7xnTMPym0pJJmElhH7DZ73cmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrix.com;
	spf=pass smtp.mailfrom=citrix.com;
	arc=none smtp.remote-ip=160.101.131.9
Received: from na1pdmzitismtp02.tibco.com (unknown [160.101.131.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D784B606A32D;
	Fri, 18 Dec 2026 10:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D784B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=citrix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrix.com
Received: from cdev-nkg (unknown [10.113.40.46])
	by na1pdmzitismtp02.tibco.com (Postfix) with ESMTP id A2972896FE91;
	Fri, 18 Dec 2026 05:37:42 -0500 (EST)
From: Lin Liu <lin.liu01@citrix.com>
To: xen-devel@lists.xenproject.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	jgross@suse.com,
	sstabellini@kernel.org,
	oleksandr_tyshchenko@epam.com,
	boris.ostrovsky@oracle.com
Subject: Re: [PATCH] xenbus: Avoid shutdown deadlock on requests to a stopped xenstored
Date: Fri, 18 Dec 2026 10:39:52 +0000
Message-ID: <20261218103952.1226795-1-lin.liu01@citrix.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <7e7d9e58ef7404cdf6e582bd3ca2091a394e9bd7.1797588454.git.lin.liu01@citrix.com>
References: <7e7d9e58ef7404cdf6e582bd3ca2091a394e9bd7.1797588454.git.lin.liu01@citrix.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Please ignore this version, I missed the Signed-off-by.

Resent here:
https://lore.kernel.org/xen-devel/a368cd6b9650eef4012311007ca9ca2b706ed6f0.1797589060.git.lin.liu01@citrix.com/T/#u

Thanks,
Lin
