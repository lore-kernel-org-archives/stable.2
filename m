Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397896;
	b=PIL3qe8LlqAmW1hrRVD6V0cgqYKgGmnG23ovGeM/xPxBA4IoQXC3O+rRCS8t4saT58mK
	 34MDARZvciaLpTbJ2VWY7cYZUt1OwpYVJNvBbuEYxiE9n84tnVfNSZEdUnxotpL5L9+CQ
	 XarnQcj9eLiYPoJLPAplLJgot2RxKypd48NzHaYI7RNC/zl7N2MNwr/HlePo28sMjpE7e
	 XCrtYj6rst4l6N7yC8ZMAybBANL1EsmEGk8dTZIGHlI3nda9PEwgwf38C20m1Dv85W6rU
	 3hxuq0pc1EdBX2Rpe3QcqjRkJf9ZvWgCW6VEoVv0YMeCb7exCZKk8kngBN7t7whtvlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E5ijstKZxIv/azDiZirdPHzYPX2Lh7XcTP63WACxZro=;
	b=b+hxtdVph6exetSSX8vd9eBPIHNrPrOXR3WlrZLd1z+ZjIp0jxuRQcxpcDK4U+ntA8nZ
	 CwoMEYA0Y34tDi3Rj0KmVNnPLWwzb8QC+53mNYOx5Vm3LFU3do3qEqflP/7gRZgKLE9Ee
	 R5AP6Vw/A8VRbKHcQbA1GaMWIEJwOEHn4gzIxzzT/QrymvQ5+Ye2EUoXhJ+31bZzcB457
	 mG3PS9zBaJ0YQMd5U9dbUXQ6R13D1CpTKwkSG3myLWhkceExt6xbpTw20EygJr/zjtCuc
	 1ujWlZAgH6ABpB482+Nf78Z2TrlRHbDpBXAVyyHbnUTEINDov6SFSri4iakBKxxomCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNdF5y1l;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BC6606A31F
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 18:58:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1BC6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNdF5y1l
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so162852f8f.3
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 10:58:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798397894; x=1799002694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E5ijstKZxIv/azDiZirdPHzYPX2Lh7XcTP63WACxZro=;
        b=rNdF5y1lkyn2wGHVt10XXTd2w50YreRjXeAkxFTZ5wkFj+5J97hlNuDQ/249n+X56q
         L/GEb2vcra6Nu3pfM8xd0UvlHypY1nRMnIAU3j4OnYdudrDYxL2K9R4P7svp+PEVN0hK
         oq3L8HfVdRJgKFqNDZhzV5Zgmm0SzAzHEIz0lyfegh8Gai3tSCaIoOQylYSvyvTt2O5j
         xnjExteHDwSuUqA2dbltW756RER2CtJhpz3cEf2Wpw3SewPEpWHnvqPLAu6933mfs8iI
         ASzSEqQHm0bS8nKUaS3UnItuG0moejDvBNe7bfoeWt3Eh3MnhazC7rxu39rZcwJdI7st
         /dBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397894; x=1799002694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E5ijstKZxIv/azDiZirdPHzYPX2Lh7XcTP63WACxZro=;
        b=ZRi4HPLDzII3HrTgVXrX6P4Z4cuYuHfjAEbK7kK9GMYwHlc1becaAyqrlCHlpiTJqB
         fs8+7SlfewbGjmNH+99Twsv4B9xaWSCkiYAe+B/1MfecmhoMmDNMm5kIhy8xbf2zjwMR
         oTTOaN3LQNmG7sGavey02XwXG/9QltrrtGpVicy6MaK6u8sxnrNr3bs8atZIjDhQuXsN
         p0mBa6flVyiVzkbsiraAc8rF2PsjbpQ7zglPJChbLUm4v4FgJHSasnjMD9TeZpJxmTX1
         NxkbihA35H1SmsB4MF54dI5Nm78+0xpQtV7iWmw64SDQIBu09EiHhCr0iphGHDEvUKF1
         iXAQ==
X-Forwarded-Encrypted: i=1; AL+hErEEVSjyh/WkcUUuLoKAJYhwlT1XxF6jS1Wu8qpvvAgmzYIxLYmAKp25uQAqAuBmkHgj+NKjo98=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3Rdv2hVJrgKFqZWyn0qLvEXyP4Y0OC4Y4lM/2Obiwx1+6r9Ya
	c+FAvd3j3XAGBRePSSIqi/Q+2pkFYTHnVEQwJad5xwrVlCpP9qElUR+3OeqVap09
X-Gm-Gg: AZFdTZci8wNjYM6DpIJu7VQlU7Odx/dESo1/w0veUypwhCWmut873xptIy+ARaEFBnv
	YZBELtTsbnpEFvfmATajHYyLhc1rsfJSS5iE15RASXFeVUvWLwSoT0zP9Mc3TcVRlpQknlpavFz
	RmxrmVKHbJKenfDmfpO74EjDoeqkL9QAg2NtRRpOOfWHdw7OByZ29fzQDx+zodwFgnYl8m4yOgu
	y/xcC3z268O8SEf+/pEdVmdz5N04hUSUIGOFezihReoiBec3iJTVCFXUvEQ/6hOBxeHu85Uf69I
	8kRjEjioZBt6zyZa47198PIh8kpDEW9+N1NE9y1lKl4GQK47gpgRflC3EDGIIXq4s1Uzo4RYmrT
	zIaBWixBlr1R3FEoPWNNYYP+9WBbLKRphAjffZdg8GmXbRKvcrYfmC3iTh4TMFAfA+3wIm8k+1y
	YW1v4Q0mpqVzuG1Ua8m4F+he2YX5GTnbQtCrKsykMsOME9SG8u0NKqEOCmqr2fl+HUoi7lTc9YA
	EDbS499IQFSoZuZ1AasL2pU2hruDr5WuLJfwNRxqQn5nF0a3qVaUzNTaa6GjSu30axPzbAyQxKI
	/ZtgIfafxaJgsfcxQzHeW9L/K3W+llsqOSXgr355ppB9YlsESY4ILedu
X-Received: by 2002:a05:6000:1a8a:b0:4f1:44e6:54b with SMTP id ffacd0b85a97d-4f144e60665mr19956439f8f.0.1798397893939;
        Sun, 27 Dec 2026 10:58:13 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13f133095sm23671159f8f.14.2026.12.27.10.58.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:58:13 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Josef Schlehofer <pepe.schlehofer@gmail.com>,
	stable@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	Ping-Ke Shih <pkshih@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>
Subject: Re: [PATCH 6.12.y 0/4] wifi: rtw88: usb: fix a permanent RX stall
Date: Sun, 27 Dec 2026 19:58:12 +0100
Message-ID: <20261227185812.1792911-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <2026-12-26-1-daily-reply-0007@kernel.org>
References: <20261225143813.23176-1-pepe.schlehofer@gmail.com> <2026-12-26-1-daily-reply-0007@kernel.org>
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

> What is still missing is a run of the series as posted on a 6.12.y
> kernel, or an ack from Ping-Ke Shih or Bitterblue Smith.

I ran the series as posted now: rtw88 from v6.12.123 plus the four
patches, built as modules for our 6.12.123 kernel on i.MX8MP (arm64,
PREEMPT_RT).

Same test as before, AP mode with an RTL8822BU and two RTL8821CU, 2.4 and
5 GHz each: 10 rounds of connect, ping, iperf3 both ways and disconnect,
a hostapd restart and a USB rebind. All passed, no kernel warning.

Tested-by: Mehmet Fide <mehmet.fide@screeningeagle.com> # RTL8822BU, RTL8821CU

Mehmet
