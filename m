Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798845751;
	b=L4XCDIvkCwdXdEm9dammbVfL96VwYmkk0OT2wCMdCxYTsK3xe/Hw6kCec/s2uPNt415g
	 EHwDUDadl/2kdAQyPDVScgJrNrQAWJJGBvTvS6OWdg6j4K8pFv7u/7hGP8WCRJv2Zvz1J
	 KgAQ2/+8R85BQBHXMOnKKj3CWKROh6KDoBkVcjWDUd6WP438BRP2Wma0J/S1D8ic0MfxZ
	 5ZFkUytq4SjwRUsLDODcSKUwY59Kab46nyrhFSRRV8KL/sLRR9YiqJHVB+ntQOOT6ThnQ
	 m3Ff9hM6Hdbg6z6qrknZHSJ1hVT+hdpaC+Qb5A2BfIYxiG1A5p5C11qRYkk8xheaHxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798845751;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=Tt39+fcu3F8Jcjuh1CRF+uXXNlyhQwWYyVIAL2DQ+T0=;
	b=V2yjE8bJORaCPyXgq5fLwGjn40J6C5qaJ54Ld4niM+rc5wNAGvLR5d3ye8ltc+y3JJsL
	 nYkWK1e+NWXXZxn7UCDzXHnhcQRcZFhAfPmPnGfpTEqmcff7N0Ss4Kp5xAkA3JrzxZjpc
	 RtQnz2K8Y4RYFmWaIGC7BkQtoTycg3iisZ5SqeHskmReeN9uRDdq9Rk8TSfXHhEotmeD+
	 y3uHRDttK3d4tFwF4aQxWr2l05FQESek2YHqgndj5kCifIMT3UsOdrqHz2V2cdkRVEmsV
	 iKsfUW4rDQy/pjcjLXgV/Oi7rLMRZOMIROmcdQQ/zRz2vCeKP70Gbpwj8wLclqmyJHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LljdcSDB;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2031E606A685
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 23:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2031E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LljdcSDB
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 44232C63450
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 23:22:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 45D15608D0;
	Fri,  1 Jan 2027 23:22:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F265C11550051;
	Sat, 02 Jan 2027 00:22:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798845748; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=Tt39+fcu3F8Jcjuh1CRF+uXXNlyhQwWYyVIAL2DQ+T0=;
	b=LljdcSDBjvB9J/lkwLl+ACjaUAYRTnpyRTCG62wEnTU5+6or4jdW7czgF862EzDq2hWw9n
	ZHKdd6FU0r0hTF1Rgxdb8ng2FioWUJ8s4sTC5Dm875anq51EypUgxLi7vaZoaXzZab5VtG
	qhWGdH9Ziy3uy6X2wtbEulXhKl5qQf5aSYBLtOtcyr/ex47SICt33s6J6EGCHuC8rm+2lP
	N03oOZM4MgxZ++TpOgcbtsfSPbSyO51EiBT+EOk6ikeAUqqimHtmoSlevGXEzxrLxCp1zI
	9blrLDAW6F7ptkjFlBvQzCG5PsZkL1wPPIG7PM6owoaLCKZZYPS/PDuTOtB1/Q==
Date: Sat, 2 Jan 2027 00:22:25 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Zhao Gongyi <zhaogongyi@bytedance.com>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] rtc: test: avoid adding a pending alarm timer
Message-ID: <179884571395.3054512.10218606974044781678.b4-ty@b4>
References: <20261210082458.34924-1-zhaogongyi@bytedance.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210082458.34924-1-zhaogongyi@bytedance.com>
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 10 Dec 2026 16:24:58 +0800, Zhao Gongyi wrote:
> test_rtc_set_alarm() arms the alarm timer when RTC_WKALM_SET enables
> an alarm. A subsequent RTC_AIE_ON calls test_rtc_alarm_irq_enable(),
> which adds the pending timer again and triggers a warning in
> add_timer():
> 
>   add_timer
>   test_rtc_alarm_irq_enable
>   rtc_alarm_irq_enable
>   rtc_dev_ioctl
> 
> [...]

Applied, thanks!

[1/1] rtc: test: avoid adding a pending alarm timer
      https://git.kernel.org/abelloni/c/84856983b9ec

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
