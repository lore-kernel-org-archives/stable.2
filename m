Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249174;
	b=1v2uhWxubDJlMToD67E90KpgtoxHmyLF5PeGIWdXyH1z/XxYt9DHa46Ht8ggf/SvkOsw
	 H2Cvnn49pfS1grz/emmDY+wVbTz/3OzU6UFE6UR3Wf4Z3ZCkF1sWENrr945aaAOnGAWcL
	 MCeDn29IxaEDjrFbefzcL3MckvOsIIcTXc1d5VjiYfzimzR6RQNjhBk7OwX3wDmI2Bsvz
	 JW0GjOsENsg4r9w+jSbw1fVjn+boY/0c27wj4XrdHulmBrPHs3MybnlxQOVndHShk+MH0
	 jPZv855CyNwEZ+bydXGmKwbQK4xzsBdsc01GcZl7kSU4dCENOlUGi69kOjgPo8gxnIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249174;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vQJTXa9PbzosjA8V8htmqztlc1CZpsk5pFmmLf+N+vw=;
	b=3jtlBp6hpYQXtqzJnkXBy0B1paHNEVYQQFMz64LNxFnPsiDGAwyPXUXpmbwvf7cnIm9t
	 Vi3RHU5EtDcR2HMsS6Tqi7h5qgQ151tFaYuCxdZf5zc9HeWzAwCC2fu0dBWrWDt8W9Sua
	 Y7sxRzGRueUrCh6kvv6ubijH0ke3UdR1d5DAnir2XmBNi+S3tSXb6HkYTS1R6qnrTEc+t
	 NUB6veuYEKcqzjbCf8agoEmHYz4aczO35s1nBA9DE1ZF9jDS0IRff2K2CXcfxGfTGVUUT
	 z2KCdUP1h8JSHzQ48CiM2jw1Kqx8mnXvoAttaehpjzIr7ncRLzecGM9pXpqjmS58tUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIz6tGTu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 817BD606A32F;
	Wed,  2 Dec 2026 22:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIz6tGTu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E5001F0092B;
	Wed,  2 Dec 2026 22:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796249174;
	bh=vQJTXa9PbzosjA8V8htmqztlc1CZpsk5pFmmLf+N+vw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KIz6tGTu/uTqp7/TuFjjYXpKgcvc+ONwCBBunh1IUkiPDL8Qhbmi8SyXMzy8Wzjoe
	 eog1auTFEpfFX6WFgppEzTh1tx5xuzqoyZhg8ZDt6EcPO/fKHh9bLH6WmtmfMAQsSj
	 qIW2a22zvpk8F+/ZUFZOuKb/m1USlnjQxkVq7IqQFNDKX9kxHxSkZ2ZFb8UgnhKG39
	 rGB9lVtbDj0y5y3j3zdqp1idjuBTE91r+rZp9i6v/ICKmArj1l+gD5iOT5T1NFj476
	 1sEZFMT7hTAVjO9qugKAoOe1iGKIWthpgjl7tnyEiLN7bTd89NV4JMzfHugL+zAxwq
	 kFqffvgxk9rnw==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rajendra Nayak <quic_rjendra@quicinc.com>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] clk: qcom: camcc-x1e80100: Use clk_rcg2_shared_ops for PLL sourced RCGs
Date: Wed,  2 Dec 2026 16:05:57 -0600
Message-ID: <179624915622.215017.9068123503346770751.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-hamoa-clk-fix-v1-1-5d38c3cdfa16@oss.qualcomm.com>
References: <20261201-hamoa-clk-fix-v1-1-5d38c3cdfa16@oss.qualcomm.com>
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


On Tue, 01 Dec 2026 17:24:52 +0800, Wenmeng Liu wrote:
> The camera RCGs fed by the camera PLLs use clk_rcg2_ops, so they stay
> parented to their PLL after being disabled. Once that PLL is off and the
> clock controller has runtime suspended, they are not restored on the
> next use.
> 
> Use clk_rcg2_shared_ops for them, so they are parked on XO while
> disabled, matching the other PLL sourced RCGs in this driver and the
> same clocks in the X1P42100 camcc driver.
> 
> [...]

Applied, thanks!

[1/1] clk: qcom: camcc-x1e80100: Use clk_rcg2_shared_ops for PLL sourced RCGs
      commit: 9cbf9c980900855c2fa44375002fbdfeeeb32c48

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
