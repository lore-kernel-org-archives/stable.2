Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843609;
	b=jD3XoKqBnRVY/EiUNDWKm8HIpj4l/AYJteZy/rTyXLbiVYuQ/E62VeIeEMFCJFLWDhFP
	 9YNAhFRJFo4xKAi2QKEoG8dituKV70jEhmcFpYA6rHkoJ4flSCk2weDmt9mYu4f06rI5z
	 x3Z+9KXj9NOMFrt0itrcbizKEpD1MeS5WOMOhLmHFFwAzC9gBxpNx0QqrojMTGgNt3dJM
	 Ibel7AZ2v4k/1XMNY7RYFNy+LQD7QNffVbC6SwA5m7JmE5TMnqs8viMQa/uanwB7Lk4In
	 nUi/B7OIHXqummSWR6Xzo9M2mMbqHhpJ8exJGz91n4d03y8bv9OejduEF/+v/AWT4yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843609;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KWg/UUHMdzwDOg7zt4vWk4zEPl6SpsYStmD0cREg/oI=;
	b=OH32uJy7Qk/7qba2Ti1EzraSBsF6cxPrC//9PwQPtwWyErZgZSGOKeAE9YQQdainLypc
	 lSp5yyybQLONZp9JffsdI1heLLaXgzH+dfdS7bEEeUBPDqh4qaZnxEGj63iGk8PGS76JM
	 575iy+s3XTjQ20ANLxIr6oXin9LU3iHnJAk83D12pErMwncRxLzUgfl5biTvZrxhCVlL9
	 /i5S1YMnItvgDQlx7LdRti3TH4MTWuSO3BwT4150fu7tduIYlF5esWA4x3nJ2iYlbhk2u
	 jl4IRgT1V8vTIGP2RpyA1eQaXcpZWP+xqNYeve4qz5GZ+WTNBfZZ7TfVeQ5iuvn7D6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IhWx4KCq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1AAA606A31A;
	Wed,  9 Dec 2026 19:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IhWx4KCq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A644C1F00A06;
	Wed,  9 Dec 2026 19:13:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843609;
	bh=KWg/UUHMdzwDOg7zt4vWk4zEPl6SpsYStmD0cREg/oI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IhWx4KCqTpC9tAgIt1NfXdwlsGTXOQlJhgzLW7tSrx1FoC/x+a+UoYGbIFpSYBq0S
	 R9xha2D056Siylh2s8sBjosOrFThdYdqp2WiriJS1YRGgVJjp0s0ufmmANLCpkqxvv
	 pVND6LyLBcDv9S2xB4WfpCTINPWbdz35MXgPeamIK0cyIstYYP+4D2c9Yo8n3+mm00
	 uJrlRtzswPNbCMkcVgz90PydldbM4Q+ZdOUBcchnvGhEXn0jF3nTDB3dJGx3P/HHvn
	 tJAla3NPFzRgNIb7b/WugKcc/oveUhzRQz8aNmQWcHoGRadti/Ir795MFTUHc1rUt8
	 8Gx8r5GDK2+nw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Elkin Cruz <elkin@google.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	llvm@lists.linux.dev,
	irogers@google.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: llcc-qcom: reset global drv_data on IRQ lookup failure
Date: Wed,  9 Dec 2026 13:13:15 -0600
Message-ID: <179684360148.665079.18213249214194611093.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208234604.1914264-1-elkin@google.com>
References: <20261208234604.1914264-1-elkin@google.com>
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


On Tue, 08 Dec 2026 23:46:04 +0000, Elkin Cruz wrote:
> In qcom_llcc_probe(), if platform_get_irq_optional() fails with an error
> other than -ENXIO (for example -EPROBE_DEFER), probe returns directly
> instead of jumping to the err label. Because devres frees the allocated
> llcc_drv_data on probe failure, the global drv_data pointer is left
> dangling at freed memory: subsequent llcc_slice_getd() calls hit a
> use-after-free, and deferred probe retries fail immediately with -EBUSY
> at the if (!IS_ERR(drv_data)) guard.
> 
> [...]

Applied, thanks!

[1/1] soc: qcom: llcc-qcom: reset global drv_data on IRQ lookup failure
      commit: cd268117c86b229b7519dda04840a992ca2a122e

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
