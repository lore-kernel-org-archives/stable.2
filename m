Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421060;
	b=NAAtKVXZusRbbtPr7i/6DVu3aHV6RrSlpfBELUoaT/3d5agrM2V2du8jBJBZCKOi7alK
	 CxSB7+jLhStRwxiPsiVPG1uQ+DpQTREmcG3rik2q+btUCpYttJ4XGJpH7Wi/tRWqlrCa9
	 2xvc7FvN+PfsNe04ps9aog78bFYihjah/PhDr7u+MHMULDuassKNzVdCyOnaid3GT/+OF
	 Mwvsq6XkgXwdebUSLh5QGROOVAaoKTnXlWetHHEb0mSqTIbkdRvbysCpM117OX1KfGC88
	 XAQ6jYJPleByXCzzmxAj5trj5AJGH9oVT729MfZorpdlWSCfO1V/5V8cTLQLz9eQwMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421060;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=2REPrtaHrROb2JZWSDzM/4bvNORZkfJ9xkotZ9FWfhg=;
	b=QKfWcv+r6ulPua+H5qfVXiLqgNUgtk+EwWSvLKbC2BLs0ySDyIIJPDMejPqqTeHQbRy8
	 myeJ6L2O1+D5TdHdXvtAJ66sH6R3lmwMjwzASvTnH0IXBlc+b19v1phMv3fT9agftjqTS
	 A5QYWe9O3Sox7vD7rsYgRuwKQcfVHZtOoPSO7KhlNm3nJWghaVaOc1K2bDSPqkFYThcec
	 aBhCnzdNsVLdn1LwPNPH0rAqlYmzoHW764OcyMcHg+q1jd1nsaZOR906216haSBcuc3Ku
	 W1roab5OE1qqO4A6/Z6zaPLOoQGW0edLhz8lHsRwBBM4QdtwAUOvCdILBaFRILoQu4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=amQ01+c0;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5E6606A687
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 21:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B5E6606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=amQ01+c0
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 2FEF31A1969;
	Fri,  4 Dec 2026 21:50:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0478F603C4;
	Fri,  4 Dec 2026 21:50:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E287011EA17E9;
	Fri, 04 Dec 2026 22:50:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796421058; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=2REPrtaHrROb2JZWSDzM/4bvNORZkfJ9xkotZ9FWfhg=;
	b=amQ01+c00ZrhFEvRBAtM7sLvGqjaUXvh1hQrcMyss0WG3KjWYUacq0dQqNdI9l3GgTYp/q
	zOq+zKFPpxLMgk9rXjAZtE6SGBZADhrk1UagPOLDQ9iFD+ahM6LF8xkCCyaXZNd+GoYVgV
	xcFxtkBBvc7trgJkGthYLxfF73AHY+D/1vU86kk2cB+SYLCYpezlR1eJbhOg/OFn76UcQB
	qsRXuZAlPMwNtVAtNZsSEeppQnXzXNT94SUWv3b1XXt/iuf0BSlpubIM23JmJsCnfhzziE
	f0bRooOtwAvHFhjM/kARx9gchxVbhWBy6ooQ35XIY07ot5NpQzYKHn+8oNb8/g==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Ziheng Wei <zihengw03@163.com>
Cc: stable@vger.kernel.org, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261204091047.1768390-1-zihengw03@163.com>
References: <20261204091047.1768390-1-zihengw03@163.com>
Subject: Re: [PATCH] mtd: nand: ecc: release OF node reference when
 platform device is not ready
Message-Id: <179642105784.1389060.861806694813060245.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:50:57 +0100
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

Applied to mtd/next, thanks!

[1/1] mtd: nand: ecc: release OF node reference when platform device is not ready
      commit: 27d2c7bfe0667f439baffb9f057405df82c6819d

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

