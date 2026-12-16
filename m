Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405705;
	b=AszIkxsGFdHPswuHeIEQtdyerkVKTjRI+pm8kBKK2h354jLPf33Teu4dPvT7LHvrTcZu
	 CiTzy9eDJFEsV8p1gvwksQPw/Ktyg6IpOr551pu82dQw/7nQqmO+xjgoXDJuWsV/yl2o/
	 G6oHgl79CKYRfDCZMhwRNuikfxm/EFJStsLrs8D3CsUJzqgxZy7wWmVkyier4h8LxnqdC
	 cMrgKAi9QUP/HhoHU9FIvBHAR7UV2zJDzg2PXTnB+M7oKZjD3pakGsZCOUhi7H6Bk9PbL
	 h8b2Zlpdy4tBOYPpVS5Dn8NnY9SgordxSGg/fYGEvAvhkMyJ69wV/oLMY1uf6BKDvsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405705;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fS2v4t3S/+o/vPiD6xVLff//mJ/GKxBqqt11KZo8HVo=;
	b=z9BybS+JnNCL4U3RdjHmHPdiqHdI6u3jrwdW9rIEiaRMT+bm+AWQ6Vduee3yKzMNBtFT
	 NHE0nrAfvzm3UH0K5tBUZpuAB8QzwXH5fCpYFqZ+uKXxFMEaDUsXJIrsMu6cOMmuKZ1xR
	 v/ATN/9LYDqgcfKAs9WOpKkUExyShjsXVIA9VZYQqe6GAPB1fLfI0eQ7nrC1V8o5BUdFI
	 SfTz3CfSPFJt2MeBLkmE4rQUJJNjqlpMFPUBAwfL+tf2MOTQjKMVtrQUBDACCpncBMCdd
	 3+h7NMPBC44VWD3ZieOZL4PCGgYdib27gFuG7VxnPSoJ/yZDD8FWcck6whkA+C/qT7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Q6Uf4UKD;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56394606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56394606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Q6Uf4UKD
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 7E4523F864
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797405697;
	bh=fS2v4t3S/+o/vPiD6xVLff//mJ/GKxBqqt11KZo8HVo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=Q6Uf4UKDAO2sk6ZUzYcRylH4+d/sS/NXoUaNBB5IEFsUmsKfQPbs/e/ArdzfJ+6P3
	 M5SL1H3lQ8Gah3Ku1Dmw1CzJyaS84Lyk9jqIhBb/De2ybgWKK0QaSQZL+GcgE9xuP7
	 ZA2iZCB1QBiZkVel/z4XwAHKKZaygTFH/Yl4gPSnAi8ugGGLjMCVLkKtmdxl0gEDM9
	 48/EUhO1nffQio8to5YUwPt8uuC7BslG0KxujI9ZZxhT58YRqUoCTH+AwEw0TJNyaZ
	 48+h4vIPVoocP9cmeyFU0X2U6FWIQubNZ9ZF47Y1xHWtt3ZlmQSfeZzCVmBppLrx+K
	 7eyS7y6ndyEB0GrnWH8rmSAaawLa2ylIEg8HsakbVmp3MEycR2WBvNnz6+3llRg28s
	 72WsoVZhrhcEWmII+d9ia5QF44UhBZdpIVuE/4YiCYaLnLI/aoPGkexkd9yd5w2FzB
	 gk/oAWiSDoNOXvnr6yXmkEqz4GUPIhRNPcjUqkulkhLaqwZioRqmlKE1KsHFFFesde
	 95QHhoYttNFrOWOLTqTGku29CPYF87wngP7SD5R3CcpfmPad4jXEx4x2CbVXRzZ62G
	 ZRanndfLZ6oJqPkYjhVaFibQ0XfGlk+9sx5vDedEg024u6OhJ5tIQDtu9GlKh1zzCG
	 UUeM5D59BMn6GCOlLqJ6ch0w=
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso1928531a91.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:21:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405696; x=1798010496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fS2v4t3S/+o/vPiD6xVLff//mJ/GKxBqqt11KZo8HVo=;
        b=qmf533SNMjRRQ70NKn4d+Zm7KyYBxln2S1OoUJvnX1GrXsFH701tDo+pTVgHnXWO2K
         dQ94bslAEbQ8r8xOnrVSSr+efnbAk1fkkKb90ROeNtiW7NHeE3F5HnwRoHsVKJ1rBieu
         Qkf7LisymrDs1gPQ35BhWCgRP/hlEFVa7ELwmEDxroGGy8ae7XFgN/AzTBHgjlIQFEQJ
         e+CAc6Co9JgYkMS38pAf+xUfXyt/5TPMHFVWpDcMk4hddhbKLmcTJeN+7JRH2MUL5MnP
         tom4QlLDOcvYlEQBL9hmq3DhNOkCznkNpV/kcp1W34K1lQr7NwBpkHbAhk2ULd7Hyrin
         lZFQ==
X-Forwarded-Encrypted: i=1; AL+hErGRAV19Yj1UBrN20V8dVCmEWnTTdp7PXRv6C0GvkuGZ+jielsTafiLBh5kp/GUHRExzYzYh1j0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyPC8zkGZfeJHKCaXHynApIEZ35iWBfEGPwvYJg5ducG1B5/4l
	JE6vnFb/2XTaVL8r4iwvRA+lyABsegwBOwn+t4tCCFglIchWaydwplPT9XYCBQOgky2QRp5OyYC
	+c4kTNXs/Gr8I9Ysj4bApCxtHtNAFyDQsutxMIN7tvmDxsCg4HLOEtL3SzPOfmkxzX8ne73W7HQ
	==
X-Gm-Gg: AZFdTZekSpIPAwS5XReACp/5Wp0UYpIGrCEQLPtWgQB/WTiZsmAEv+ATFow1GOC3//1
	doKzUtJymDSrre2yYXh7c5BAT5JMXa9brresvYuNOJjjooJlELATJw5OZkS0xbx1sIDJ4VrcqIY
	Q8ykZyrZNNLykJs6ibwUJw8QAhKBRzfF4lcBCJfi46awqWRA/NXb+FHJ/iLZO4T7sQFJNEHrkI7
	BpBlAJPTtkQjJQmYV76BhiCyRdC0169RXv/I/Poe9+VouMg34HXb0h+KS6XUt4OkBWFsT9v4VCf
	cYf8hPgy0KHtga6uKj+odRR+0GGgWnIMbCM72WkFbcjBz7wI8nXx3D8CM4Fs8bXXykP/Rz5MfvM
	Shhr6pPrX5wVeLFH51rNk6MbjnRs/hu4SrccmC1JwyXnTHtaZdHR9OvZhfg6vPP5qoySDNQ==
X-Received: by 2002:a17:90b:398f:b0:3b8:b407:3e2 with SMTP id 98e67ed59e1d1-3b94c9d3383mr1037446a91.56.1797405695992;
        Tue, 15 Dec 2026 23:21:35 -0800 (PST)
X-Received: by 2002:a17:90b:398f:b0:3b8:b407:3e2 with SMTP id 98e67ed59e1d1-3b94c9d3383mr1037414a91.56.1797405695564;
        Tue, 15 Dec 2026 23:21:35 -0800 (PST)
Received: from ZBook.gateway ([123.208.39.53])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59fe63sm4045020b3a.51.2026.12.15.23.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:21:35 -0800 (PST)
From: Changwei Zou <changwei.zou@canonical.com>
To: cminyard@mvista.com
Cc: alexandre.belloni@bootlin.com,
	changwei.zou@canonical.com,
	linux-kernel@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	nmydeen@mvista.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v1] rtc: m41t80: Fix the time written when kickstarting the oscillator
Date: Wed, 16 Dec 2026 18:21:28 +1100
Message-ID: <20261216072128.1787446-1-changwei.zou@canonical.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayFK6BB9Hbd8AN2u@mail.minyard.net>
References: <ayFK6BB9Hbd8AN2u@mail.minyard.net>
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

Hi Corey,

Thank you for your review.

I have sent v2, which writes the time after the oscillator has been
restarted and OF has been cleared, as you suggested:

https://lore.kernel.org/all/20261216064220.1777049-1-changwei.zou@canonical.com/

Kind regards,
Changwei

