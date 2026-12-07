Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682084;
	b=2VQrggchO8NmegtOu19aBMsi7tcR4uOIRxN7AhrgapBJREzP4Rj++yxYlQx3LMBnhcF1
	 lFiGMI9hMviy7qdQvA2bVaR5EyT7xKHBONaTSnSQvy48IlilsNIVwwRmd+AQ/YN/cjx+8
	 KQoXOH5YlMXezI7X1Bb2jHU2IgJ21ODfPM3tTGVXnv3vi23G99+LxUCMOnjF9rRadP7r6
	 PeAPWd/5v6JTgYCiwckxzh65X3EKlCqo2Lz0ECMdkuD1Hl5kxLpcn0ZRhRv6bw09jkC3Y
	 4P5Me90igfn++Fj6NREhgbPFk3zVpVgwPlom69ceIaM5C5BL42m3HcEfipIMgR/Wn6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682084;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=sC/XSUA7PWhRcmRaaWszrGmMBWHh+HXNiXsRiISR4SI=;
	b=y3Tf1TaRCLUxTZlUMEn20GdTG+jNIxWUhhqo6xY+JsIO7L1DgdcodBckhvOXNv/rtDqM
	 tsHcJiRr3v2B+U5b/DweluMaFsJ/Ss26UfkxFhPBuwGr/YR883KFY5z8vp6cdjeBpBl/Q
	 TcYg2cSFCfx2eOZ+pfXgIrQ16oo3jQZttUYZ8c71Tzj08g+njv75Bl/MnpFB8CuVn00kb
	 i81u5TO1XEGa2KDBAkz+8HmFMioacsqJhl28+JIiS7JDdAprvXTgQ2yx9/MkserqvoNCY
	 mfD5oKKgjJhd4H3Jol4wwAJKGU5ZwECyBy26Hwdv+1pIwrRbKux5h/qoXfQclYHgn3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJVfSXN2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F11606A69A;
	Mon,  7 Dec 2026 22:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJVfSXN2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45A3F1F00936;
	Mon,  7 Dec 2026 22:21:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682084;
	bh=sC/XSUA7PWhRcmRaaWszrGmMBWHh+HXNiXsRiISR4SI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=LJVfSXN277m6PaQNqDX82c4AxFny/d+7Lq3ExLYiCYfb2fCff618mGlxWEerKn70L
	 VHYYww+DZnKAMQEdLMU+hOcE36aCwiLeaMhandy7KysxNgWMT/d/xn/1ivp8x0nIAV
	 HK/N5AF4V5S+nwVNrV8FXB5tRzolFuTV9wzPyfavvu+qDvP744Jj3Jv/znOmWeT9TN
	 3uB0JMHrDNZdM8nMQ5Xiv1RmBOeieKV3w8gOytYWwmi50ys+cEW2ROG4o5iEgwetAn
	 qqjAxvf6kJyrGfzLwVpEiF1U+S88XPUK8dMsA7bD/qQt0g7Nh0ClK+vamdlR+UoQdV
	 jOOBsbN9U/YNA==
From: Brian Masney <masneyb@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>
Cc: linux-mips@vger.kernel.org, linux-clk@vger.kernel.org, 
 stable@vger.kernel.org, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261127-clk-loongson1-fix-v1-1-fccdb30ae60d@gmail.com>
References: <20261127-clk-loongson1-fix-v1-1-fccdb30ae60d@gmail.com>
Subject: Re: [PATCH] clk: loongson1: Fix PLL bitfield definitions
Message-Id: <179668207065.43109.4378613184017837206.b4-ty@b4>
Date: Mon, 07 Dec 2026 17:21:10 -0500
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=292; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=qWHoPjqtOddCCFqwMslNdzHc1708od/2PHKWDw9s7cU=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFDSPqWbd9etpUsuXKyRdRCwoWr2vLPOUVs67oxBJTh
 hA5l38sHaUsDGJcDLJiiixLco0KIlJX2d67o8kCM4eVCWQIAxenAEwk0IyRYW31/7czL3zaH69Z
 kbn2RpTSdOfVexyNjJv3XRY6s8nmhT7DX+FV729xM4vnM87+8mVauTO3jJXlrb+7NSIY7z3evma
 VPRsA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087


On Fri, 27 Nov 2026 21:09:29 +0800, Keguang Zhang wrote:
> clk: loongson1: Fix PLL bitfield definitions

Applied, thanks!

[1/1] clk: loongson1: Fix PLL bitfield definitions
      https://git.kernel.org/clk/linux/c/6959b4124dcc

Best regards,
-- 
Brian Masney <masneyb@kernel.org>

