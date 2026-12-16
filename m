Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431296;
	b=lInOsGR7Cnm8JfI7soCcpQYPzVQfyu3FbVKvfpgFCFMryjWnefFqbCIiqXkQ5fmMaaYU
	 6vH1eD+o4pt86mFo+s1DT3wIfZV1cbk3zUlHq18mEBP+wtm0638lnTnJXSdSvmv3abnAD
	 Sky4XLugx8tPL0osnp1T+j/ZJXbLtMTCqQK6EoAEngXhp9MAktjr4PM2JLLKn/m2WIVeY
	 PeY2bOKTUyRe6Dw5ZUSyjHD7/bwxYvN9RsOmN/iTlZRS+fwpuDs7AU69dYeZQXb0nKoxf
	 8c7m4ljcpjRRv+cAVO1Ypfr68C0hjWjGrBKeI0MOarH2GllTolcwDPrqMXQhipHP+AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RHDcOdCfTO0h8Y5dtKnu5MUteLqmWAPMWpL+RrV0des=;
	b=yldeNXX8DAXiWtfiiEIHzhitH6mW9j1foOikW+uAh6fGbXOLGPJnl7t5Z6vF+ogH8I1t
	 BjERWUKzKh+SE30oHly3Ir0o49ShQlkysksibMTCkHQaEBFlDHdzYKpXnHH8s9nUJZnh8
	 lHNcx88IjRaFQgHAFBzhek92UYmGyKZoTm6xGTObIi1U5KptrJs9Qwf1EcZisSEWrVHUV
	 MvB39HIw9+ZJGAlKUK2FgzsLYv/hxOHPsVcnpO4nRijNjLfp7+KmYCwuorexIIFhtfAgn
	 ETJQbbU9a4d5xKrVADWnM1mv0CIoXUwgxbYqESHS58ZrdErSB0WvhoZexzEaRSDVWTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ky0780+a;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59314606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59314606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ky0780+a
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f52b18e6d0so3451535ad.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797431295; x=1798036095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RHDcOdCfTO0h8Y5dtKnu5MUteLqmWAPMWpL+RrV0des=;
        b=ky0780+aZiOiWQLYKiQdo4XcAZsZeXLjcULVbdaN21u6mruhANj0eoCjlC8bXtIr5O
         H8DnLjiaUvM1Rnh61dLAbxgytHsvHaYvCXMVI8xrrbPLCz4JhjyNJFgdnzdySbF5SDh9
         /BqZcs+aqjOWEAM10/GPHPiBFdAqxFp2LCkOzZgdGFLwVlyAmQlUfGJOMPQniRsXJM5e
         hZHpbr4OoJR3+K8FyACjPnFxZy5hPezboS/kTglej7FAHd3D0t6WKhty043Ccdn/zFcM
         Hg9HcfDcWeZlByp42gW9qlGsl9X9f0RbjJhvf7rjnApcsuPPWCbtdrirZhCXPWIfZX8X
         WbRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431295; x=1798036095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RHDcOdCfTO0h8Y5dtKnu5MUteLqmWAPMWpL+RrV0des=;
        b=V2G+wGGHoSbEWOBrYb+b5oi2O4j9hE5YiIL3VGOKA8YAHOxpST3XDAG6Nq2ABIlz4x
         SmXQAdMs6XyfHzz/+0ROxL3kKCNljriiTtyBM/gUD26+tdIKqeD2yT1bMcgg/TRyTsZg
         NfD/43SMgp2z8n7iiUoLLdhsk6XEBlbrOvJ/vIyrKCkJWtrUu13haC6HkonwxD89h0fb
         2uzNNnrexdVOzGBZjpMoheKdtYOanBrqSREHanXTDE26g3ULw9nsnLbaWZkcxwkyfp/W
         VlVY2R5kCGgCgNcIfWvoSQkK6i6FFSA18oN+n8L9rL1u/JKN5zL8rSW6XR8/tf1QEH1S
         RNfQ==
X-Forwarded-Encrypted: i=1; AL+hErEtdcBLDOCMPzMevv64sNiI3G10iOZtL67eglzyQrm8y11m1r6rF5KU3Ldn+8PGIUSIABCkiMo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1bl9WtWD9qUdd00XEIySka5oINYSO32d6X5C/VQ3CbtuaRkjh
	5dG9i/YFmfdW/6GjEcL+TaHH9CkKlybkE8YiEMmthms8EfilhFQ58c56
X-Gm-Gg: AZFdTZeK9a3cqe56nEKNSLuPUiOwH4JbQdS22orkjjdWQNA/Qns1eCfDrVN5qyTMjM9
	0FeiX4OZ5uNNcH0E6FRb20f1wh29kjhGKgIlcizVjHc0DR0OAVjA7frYScyxwTeEpeYvtRfQzH/
	ReXfywUt49e4ekXHoMrMObAlX8IiICtiW0UbLZkKPrOmNa9JftXOC7k4LyXrh6JXIb/xFUsOjoj
	o+SP0mNuwzpy2ZPQBqKCqbYca7wcZZ8FnbTM+QDCXcL5EBOn4+7NGU8+UzQXb7RNOxn4kvphQnb
	a3iTnhQxHeKpcsF7oHaDsDRk30gOySOL98/wjwh+A/dQhWlJn3tnU9cL+ZGoBbh3n1TW2gDaJv+
	rKftQux698jbQzN7aXPjFHqBUA/I9TNAfFyHljVX+aYyydaztySU1Ptwz2buqN3je03gxL2QrY0
	Wj9XuGQDHGP0EpKKoWJXx7y05I27xLdnVr1uXVvJ/ZSHKZVHOYRmOGst2jCy1jQyN5fV9N5wzhF
	2giIThYkocXhbsyEqKxY6/jNW69jcvypWxmpT8ynS/zDUPRfqc8B7zBCXQRkE3iQ652BDqABbJj
	KMKwH3oIHMgQCUwlRWGKC5VqDohCm8aoHENp2XeGFs+zfORTlFwnG0ejvn3ZE5AQNh+bOIeYyG1
	gvu8Gog==
X-Received: by 2002:a17:902:ef01:b0:2ef:e864:e0fd with SMTP id d9443c01a7336-2f5211daba8mr24280975ad.5.1797431294345;
        Wed, 16 Dec 2026 06:28:14 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:8842:f437:1e12:8a3c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm50071985ad.13.2026.12.16.06.28.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:28:13 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: ramonjesusmiranda@gmail.com
Cc: abhinav.kumar@linux.dev,
	bod@kernel.org,
	dikshita.agarwal@oss.qualcomm.com,
	dmitry.baryshkov@oss.qualcomm.com,
	hverkuil@kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	mchehab@kernel.org,
	stable@vger.kernel.org,
	vikash.garodia@oss.qualcomm.com,
	Shigeaki Asai <asai.6265@gmail.com>
Subject: Re: [PATCH 1/7] media: iris: return pre-queued buffers as QUEUED when the instance is in error
Date: Wed, 16 Dec 2026 23:27:53 +0900
Message-ID: <20261216142753.59936-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208184253.3579777-2-ramonjesusmiranda@gmail.com>
References: <20261208184253.3579777-2-ramonjesusmiranda@gmail.com>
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

On 12/8/26 18:42, Ramon Jesus Miranda wrote:
> Give the buffer back as QUEUED when streaming has not been started.

Tested on a Radxa Dragon Q6A (QCS6490), kernel 7.4-rc6 + the Radxa Dragon
Q6A DTS series v3, BOOT.MXF.1.0.1-00549-KODIAKWP-1 version boot firmware.
Video firmware: qcom/vpu/vpu20_p1_gen2_s6.mbn (Gen2),
                QC_IMAGE_VERSION_STRING=vfw-3.4:rel0059-6b205d3781e0dbd192a3ba6fb1ef00733bac58a8
Also applied: Vishnu Reddy's "media: iris: Fix issues exposed during
decoder seek" v3.

- Without this patch:
  When interlaced H.264 (MBAFF) content was passed to iris, iris
  reported "unsupported content" and the session went into the error
  state; meanwhile, each time Kodi (via FFmpeg) attempted to re-issue
  the STREAMON command, a large number of "WARNING" messages from
  vb2_start_streaming were triggered.
- With this patch:
  - Following the same procedure, no WARNINGs related to
    vb2_start_streaming appeared.
  - Since iris remains in an error state, Kodi does not switch to
    the playback screen and instead remains waiting. However, it was
    possible to return to the menu by selecting "Back."
- Note:
  - For this test, I removed a patch from the Kodi build in LibreELEC
    that forces interlaced H.264 content to be processed via software
    (normally, such content is not passed to the iris component).
  - With this patch applied and the Kodi patch restored, there are no
    issues with the playback, seeking, or full-length playback of
    standard H.264, VP9, or 10-bit HEVC content.

I used Claude (AI) to help check my English.

Tested-by: Shigeaki Asai <asai.6265@gmail.com>

Thanks,
Shigeaki
