Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798845742;
	b=OSPHms11mbNy3T2VNDv7OiD+MqRvbOBfkLehStqgXrLhcQC2B/14ePVI/3NYaA5th+Pf
	 57PtYsdV7GV3dUh4EYZISIPaCIxtrBu1+Xrpb77n/ojRiRpHj+s1w0OGeSrFJdO02xjDB
	 76gCkDKVe98vCHDopKIjcrX5IXDn7/7Nf13Hw0UfM79672og1ZohouHX9agVUjEYl8vUT
	 Wle9SMjO9tlbh8fgog6gOjdKWTIkXEDBwixX8KBdi1Q0xV9cSTPWXAAqc5rxZvLoeC+tD
	 OqoaOfDeIzaqBntYvpXQp0PATNtyqTc6cqSR8qSGplP538suI5QOriEV6ezHFKYobbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798845742;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=H6SodgQ2/azfNjFe7yX2eyghF2DeybNH+Ac/1kpLXWY=;
	b=RsdEATiaIqma9AqEGBBBnyx4itv2MoX6jY6ykUxvJX5jSOokalXw+j9EgRJpyTwF1aaP
	 N7JqS6VBh8MG+LMeOhtZTXRpzoH+Awqocet+vjanbiCwiFVzMI4JFr9WmCqjckZDnodQL
	 IFMRNh8qPSuobSSO6HCoLXzkpgswkrt7qKamrCrfb91dyC6TcLK8o+MlFIEIvaTSl5wnp
	 JdlwROllg2jQmLdhZKMNwtpHmEuUIQsf+LauQLA4DN+b2Ro5E8MZdaaUps09lyrWKjlHJ
	 blMehQ2eY/JR9QHXKPJtVsycykSaScDwqKtAq9wBy9nwcFYFSwb34YJsL0uCPpQR1gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zVzjN4vx;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19FB5606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 23:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19FB5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zVzjN4vx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 247A6C6344F;
	Fri,  1 Jan 2027 23:22:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0A29C608D0;
	Fri,  1 Jan 2027 23:22:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9D1F21155006C;
	Sat, 02 Jan 2027 00:22:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798845739; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=H6SodgQ2/azfNjFe7yX2eyghF2DeybNH+Ac/1kpLXWY=;
	b=zVzjN4vxD1eUAPupqj7eoDvQk5A+QtY4bOgYujhKML0RPUI5Rqwxkljw3eZ0jfMiRQn2za
	VsiWJb2BAkq8TOAN6wAvon+XeOXF4qf46VTxWBjr4FD2/K7GXOd4P5ZxAQ6THu8L56MO0Y
	HfO/gRygzjA4ayLEdbW2wmFDXK6tcchmLgb7Q70Bf18YjuCBC9DI4vGM8QCUgPrc6aNBUB
	R/C2C5+Lxy8xW88U7lqenY+kBv+SHfMWISdRb74d4C1tJs3J5gNehGrsX4I9urk+x2Imqg
	Ys5vH5kh9rVt5L7PidLx1DvlVzrjGYc5Q/MNR2tfxQh1s6IUCHuwtMJcfZZZpg==
Date: Sat, 2 Jan 2027 00:22:14 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: CL Wang <cl634@andestech.com>, linux-rtc@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] rtc: atcrtc100: fix probe ordering and alarm work
 teardown
Message-ID: <179884571393.3054512.331729814844053875.b4-ty@b4>
References: <20261211102909.714942-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211102909.714942-1-yuanfuxie@stu.pku.edu.cn>
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 11 Dec 2026 18:29:06 +0800, Yuanfu Xie wrote:
> This series fixes two issues in the atcrtc100 RTC driver's probe and
> teardown paths:
> 
> 1/2 initializes the RTC device, the alarm work and rtc_dev->ops before
> the alarm interrupt is requested, so a pending alarm interrupt cannot
> schedule uninitialized work or race with the ops assignment.
> 
> [...]

Applied, thanks!

[1/2] rtc: atcrtc100: initialize the alarm work and ops before requesting the IRQ
      https://git.kernel.org/abelloni/c/51bd1653f1b7
[2/2] rtc: atcrtc100: cancel the alarm work on teardown
      https://git.kernel.org/abelloni/c/008b7c1804f5

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
