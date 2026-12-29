Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554120;
	b=FtdTKXijhwNG2gT9bk6kCqLhq2OepTzyskyFySHjpoeFq8j7fnVU7GzH2V+qbA7H2w9r
	 GH8IZaZgTAgunp50OhXSvHek4vP2bfHzcaQWn2UwvSOw1mrpTCPB2M+gLZl0nxfTaaR45
	 cIrho2ZCEFO6Otd2D55K/PS6orxU66nMOiI4obZr4AbrBcffKM2AnzVDdu9RJ5UvmLJIV
	 zxASaq4fNKPYUMPqZKXryD8tL4OpJpmJ/bufjO4MoJuvftmbvJ9zHIFnxz+jCcxsDK56O
	 2H+Nb2xLEwr87+pGbzlSpx/sP0Jd7OnR+jOIh83MRzqOB8lLtCZDXomxqfqcmuJG5XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i4N204wVLSKH7AyXYQ3rCM36behqn6MQYFi/7u7sag8=;
	b=ypyBKEM83XQv6ykqjmxJsj/olYeygG3L7+P/B68XFUsC93jZWPrPmwF3EySG0+38FeR7
	 WIMT3+pKERZ4JhD2rCT4WhPjBx5RQEEQa8HeZ9g0jGv2Y6VwdcqpLA4HNIaEoWCAjWGWX
	 ELuG/3Cj1dVlhERYTNqogiY59kOezpOALlwXcb/OjfslCj8CV0/VmPpBm6S3imEhcMOl+
	 4RLdXpAhyhLljJQQTMrriIbWHefBuzmhpTC4qj6I/WspVHm15P0OUZtIw05a1ZMmTGoW3
	 8cEOtyi7cb7jS2DDHnEw0yC98u+t2BzHTOkkFnLDZtcgxlXTCh6/HD9E1tqDylnPIjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sCKJaLe9;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C227606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C227606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sCKJaLe9
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd84544573so41796265e9.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 06:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798554119; x=1799158919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i4N204wVLSKH7AyXYQ3rCM36behqn6MQYFi/7u7sag8=;
        b=sCKJaLe9poOFMS0YznguhgG4rslxMf/nOUJRH72HZpmizIE3PAbgC6yYXJ9pdlS4CG
         RvQJk/tX67J7aVSKTSbX/8hR7SLM0RidRCuzDZB0Rzr81DemL6jNRaZlhJpLYjPB6Et2
         hU+QNv7X3MNL81Jtx4XH211HVpiG7SR5459xP1v57mCSZGRMNqGZb1YMkId7EO6X8liC
         tCLjULx9h6R378M2scy896EO70J9QOMYQkALWqyFGSvK8l4RkYz3UNGmMSvVPkISiMqU
         cTNc3uKFFXBMEDd7KZBiGtjeWK+1tNu2qK3KtLL9+wf9eaSdAlsJO7Z0B425TDpN56Sy
         bR6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554119; x=1799158919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i4N204wVLSKH7AyXYQ3rCM36behqn6MQYFi/7u7sag8=;
        b=dUYhLHAwW1QF/ECAa2D2deqVoa1nG1g9NaUqa4bIZK6JNzg9C4AGB4kfKEtIOKJ9xS
         2X8fZQ6ZFaXP8t+mMc8dS2O3HVN9Sm5MuELst5OFvETarV7zuZRWDzjawoRo2M9dNNcf
         XbyZbJrKE7zLbReXHEtNpf1YpSQHoz+JenNY1ESz2wyMa/sHM+oPjBIbY92GFpBlCnY0
         2KragZTIeuNVlGaedlQ92oomc7FoDLJl8eYY9//lllfdhtPyVFRGITuQMkRLU7BpEH4m
         MApbLFBYNz9716TXsS0Z4TyzXANEW61Hf2Ly+t0x+la9346HJ3pMCmqCcz+GdikOfXYC
         xnMQ==
X-Forwarded-Encrypted: i=1; AL+hErEZvaxItFcbHs7WCpHfAEITjpqYO+bCeOzNfpcxzfM3GpwI2K/RZHpcrKcokT9iwr8tWuei/p8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnRSuCQy8GjPSKyBNiHSZvoBWAyxbrfACfQSe1uSGDC4bGEYYk
	ERw2FatByKWfrlNssbpg5WNpA34K6gHDjXZ/KUA+nTTbx5eC9AJjELrK
X-Gm-Gg: AZFdTZcqqEy2WBj4yehwklu6kXbAdeG8DSQsQdylNpdxU4VzXzkNr4+0lkCDZxImW/4
	SuWYRlX8pTFttiet3ZJ6m6JjMX2aDyKYjFeXpMGDWF6QEmJZJ+USAqG5xECRMkmPIRMNSnpKa/Z
	Xp9tiwVBwuIZZQU2lSq3vKArTvNlh0U/0tcdRYD7dM30D59GspPFPIr5Vj8AH2PF2lwKVA0tyoN
	IWcHma4/El2VB8ZdAoMSBw72mOYx+vtoGOoEHIY9DxKsQEnR8nHEcVKdV0mxgMbe6nh9NVZPWI8
	9rQnXmTIkIRnj1Vq6bxIHnMYlUFmyBUq5ibhlgF/3UeZxDajz7VKyJvmK27p3VfpyQqm5GeRtDm
	5uaIS39VDp3CUCwxeCC1b2cVbta6/l7E4tgd1EYv5y+0W1yIslbzpzFPmvwI53NxJYnrKSbwMPf
	Magz9k4u+jPvUAxaEDCnQDZkZ6vbkQ3b4oRjOvROob/v7PuNUYX6yjKnuWCvGwXXvL4IyfFc9pt
	NficrNpwhxCWWEBi1rq5ZYtk1+1AAM6UXyuC4vCwOIgc/W4+XhvpYb8LACwValUnYsg4+2b8ybM
	gCs0/1biu0RzksQ5z2Y9WxzE1Fcq+VdYSuTvtL+owdkSre4yZO9jR40KK99iy4N1PvqTvoWdOSp
	XCqD0DJh14TemEJ+fGJvlSjDHCDoJ0ICZo4V2u/KwLByMf7R04PqEbzrRy5rKz8BYXkgKRMUA7P
	sCixdUZ1MMgGLFABytYTLeScPGtIS/B2QsAcZr
X-Received: by 2002:a05:600c:8709:b0:4bd:cf90:1525 with SMTP id 5b1f17b1804b1-4bdcf9018eamr375336325e9.13.1798554118757;
        Tue, 29 Dec 2026 06:21:58 -0800 (PST)
Received: from MYL150-3871.blob.core.windows.net (57.11.28.93.rev.sfr.net. [93.28.11.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm40947614f8f.39.2026.12.29.06.21.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:21:57 -0800 (PST)
From: Nicolas Thibert <nithibert@gmail.com>
To: Michael Uray <code@uray.io>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Heiko Schocher <hs@denx.de>,
	stable@vger.kernel.org
Subject: Re: [PATCH v4] serial: 8250_of: set UART_CAP_NOTEMT for the RS485 emulation
Date: Tue, 29 Dec 2026 15:21:47 +0100
Message-Id: <20261229142147.941313-1-nithibert@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261220212704.5dc4517e43a9@uray.io>
References: <20261208152059.1280771-1-nithibert@gmail.com> <20261220212704.5dc4517e43a9@uray.io>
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

Hi Michael,

Thank you for testing v4 and for the detailed report.

The Sashiko review is right: serial8250_rpm_get() reads up->capabilities
without the port lock, so v4 must not change it on a live port. I have
sent a v5 that sets UART_CAP_NOTEMT in the probe, before the port is
registered, as in your variant. Instead of setting UART_CAP_FIFO for
PORT_16550A only, it starts from the defaults of the port type through a
new helper, serial8250_type_capabilities(), so other port types keep
their defaults too. You are in Cc of v5 [1]. As the code changed, I did
not carry your Tested-by: a test of v5 on your board would be very
welcome.

On the missed deadlines with a console on the UART: I could not
reproduce them with the console on ttynull. With v5, 15000 requests out
of 15000 at 9600 8N1 were answered within 180 ms, the longest write plus
tcdrain() took 31 ms, and the direction GPIO was low after every
transaction. Your 256 ms write plus tcdrain() looks like the request
itself was held back before it left the UART, rather than a late release
of the direction line.

Thanks,
Nicolas

[1] https://lore.kernel.org/r/20261229141946.941129-1-nithibert@gmail.com
