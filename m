Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214193;
	b=OKAILcqFgQp58t3kV2VOJyXF0p+sY0UVE3PtdG0oVaSeJvAAUisk5XuH/faKMCGMwibc
	 QVaNXMVawowol9T8OaD8omaOQqqn/W1Jd7SkRmdUwpWQnqUl56LclUy5CaYbYWmH4d2EW
	 jq7OIKXTxVH+/AE/H2BRe0BFAAopg5Np0T2yKy5nltS7s9Rxrq10+2/MZ95feczbXgdYU
	 T4qtwW41GdlC/iemvtQFpy1Eos7E+LnFBSTURkJBWqZzfA7g032nfscleTMz/wr4SaAvU
	 UJSEPHLjCKknEO/X/ps+yPqzUgFzSOemTQlLDtQaUgkhXvFHeAzjQBXEgs5jMnVZacg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3CQP1ST7+qlbkMFFRH1wBfB8Wgc21RgfD5G8e6SB2EE=;
	b=dNWShL0fF7iP9JwHnvNQC2erV/3TLibN7GZoFLU3xCr+zH1FFBJdUyC3gbR9WX4fq3X7
	 X99sfubVDfPcJirm7pbrVuwAiRzbPlbbjRg9eIJ8UTJL8LY22REME/CBEZRCN3jxiF/qs
	 skv8k06R6k+wULJh/P8RmYh6MkJM5YuLI14eYf0+jPvV55dpTaTbRHkSOoeccCes9M7d6
	 XI+qKonl/qkmHUTLHR6zl5ttK2pdcYUGjqcXgKUOMC9qfBR5MMk1Q7jx9nFo0ORhdUgpi
	 7dgMCeqhWQLuTrsOskW2XyEUioVBU7ZMSArNCmnFIINAKkK7INevA4ycrlnkVmRKynw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddXONH2X;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B25E606A32F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 02:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B25E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddXONH2X
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71b47eede22so1760821eaf.2
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 18:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214192; x=1797818992; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3CQP1ST7+qlbkMFFRH1wBfB8Wgc21RgfD5G8e6SB2EE=;
        b=ddXONH2X38jARHdTaqsME7yxQ1BmDTZJ1Pk4NCsjbY8J3SoMjoyTpbEY03B9iAWa1x
         AhmFcBdqXZQfJkZ1bmtYVTCixZL+UI+Gq0r4l7dBO1pk9HL8l30Xv7bwp+GSlixhqRo6
         mdM8L317R9VWMu4jFnOG6G9u4iuLznvZcxCqLY8m4ZU6duWt6y/ohaSgKO6RHfRk4rp4
         PQfUIcKYcfalA30Yoenncch0+w0xRSrldhbqu+trSjwh+XoXAiXBVJxQuFtXxL5SFG85
         cFEqfBUkZiMLWe+3S5yHkLb3Z9Zf02zYNF2AkRVOT2AX0S4OsW+uRDnOcpG9jKZZDjLl
         V/Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214192; x=1797818992;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3CQP1ST7+qlbkMFFRH1wBfB8Wgc21RgfD5G8e6SB2EE=;
        b=jKamJLWWCBKxPs7HVQ6O9ZWc1sUvLfXkNGBp75FVj9CBYvMxrg++bktNHalqFknj1b
         O0JNISib4bzNEDXQE0i6I6CQw3dSEtJGiUqaqhthcMHSGJuscgZReEmVsWDBlUB9Z/dH
         aBn3AOUNdhOyBPiIs0ssqDDPtoeRYIzunEa/68AqxSQxTwUa4R9tAof94g3BZDO3dn6m
         hAtG2okMoHuq4QXj+IPlxRw/Hbg4oNddyhySOZ6uYWZDo/nIgxjJ+Mq9lBVFH8UtSD6y
         23txMZRvzrbbW3YZQS2eSxw9YhPkdtwotj2O+P1hTqxY5wegMXvW5rurCdRHR8k5DOUk
         lscg==
X-Forwarded-Encrypted: i=1; AL+hErFSLAD8UP8jBxXIzNNYf8UEXW1tdqcYYOi8JNAFxNZFeDyQY/sehf10aqI/AdZTvsRnnNrA+SI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JXehbi043zHeynx6Sh0JBTGcy0wU1YwoBJbwYat0jnTqQc+py
	QGY+vU0RS5ywInGPxFERceZuO6K+i8RzLyIYm+fNfpNFzjiJCXbGcwc7
X-Gm-Gg: AZFdTZfFi+grYCl3FDbWKPpePn27X3VRFBpA6ZYpCKmdIOQ96S+cXKCthLPCc75PqDP
	MbUTg1laI2uwCSH33GqsRM4B683pfaAzM6JFy3D0G4djR1gJBVeNLo/EMkIHlmnAlOs3tSF3iNd
	VfxIDW/G6vBKT0KnJcVU2IIDIBFlED081kzt77GrWS1vfVBPmxGWG2OhvsA2fAEtU2Swj4Bf/Fd
	3E3oI5azniRTsNZVAgRoX73eqkY5fBdYODZ8gztBaHxeh4AyS6gd7bKxVDOZBrNMYoECmgpO3Nk
	PnCojg9iebeT0EP9A9vbRa4124TLiBy7ixbXyPfQabpfnYJQq+pHCSXISedfVLr2xKCxzY7EOvL
	ONoQl/TP3vcqrUgX0jcNoCpWwKIwQc77tNfu4fXv8/DGHAyaMGaZba1Jc+N9q3iPbT1MZ/SGIY0
	CiiF4NDAFi6lfx5hUMnx9OCWrY1mUk2Zi/GRdVh/hUafNc9Wh2YO5CXqUGkVvO2LMv6lQ6s/hro
	qvQlL5CVJ3tWp1bRTQecnZKDkJJOQB00835fhzRwWEhECEzTQR3aoPfo6zBKHfHv8EQ2DfTtK5X
	g1SKrtbInNeA3ndBtbbzi+IQOc5Mp37GRZFn19KfUyryIiVcIHrlMUJwy4srzvGrB2v6ebJXT8s
	TH4ZiCmn5IghISpbPqaLE/4lj/pDXvA==
X-Received: by 2002:a05:6820:2d0c:b0:71b:e442:ad56 with SMTP id 006d021491bc7-71c623b4655mr4394444eaf.55.1797214192287;
        Sun, 13 Dec 2026 18:09:52 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dc61ae8sm6604208eaf.12.2026.12.13.18.09.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:09:51 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Breno Leitao <leitao@debian.org>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	stable@vger.kernel.org,
	Michael van der Westhuizen <rmikey@meta.com>
Subject: Re: [PATCH v2] mailbox: pcc: Complete the transfer when the platform flags an error
Date: Sun, 13 Dec 2026 21:09:48 -0500
Message-ID: <20261214020949.2367218-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261028-pcc_error_txdone-v2-1-4ca7ba3e45c9@debian.org>
References: <20261028-pcc_error_txdone-v2-1-4ca7ba3e45c9@debian.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[1/1] mailbox: pcc: Complete the transfer when the platform flags an error
      commit: b40df44943c8

Best regards,
Jassi
