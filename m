Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796101217;
	b=DdFlF1j7PPTBeOqPq5Qf4vnVVvDyGrX3soy5SASn/1fqjUVt+Wc7KAedau+iAu5AwDM5
	 XBecNpp/RnH2rr34RKvQ9yn/dIg73w0qkKIGgynuhDrPg2l8earO+kPQqzyrqvFXe57Ep
	 9dH8JOyGB2eAf1fhN2PSelzjB+Mb0JLvoSJUSBMxI0kn5iGZAboxNQf6mj7yZci94K3SG
	 rnaGGK9x9chy4CHZgLJJPnsjkl6hEWk2bX8ZpQD3zMMLdx4U6YjLpjstEwUls5glXsa38
	 TBVxkonXe9Vyg9aVqMBVIaSYezGD/gvErgxqYRuSCyBQJmmumdB9qEcofUwvFVEM+jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796101217;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=W952jAAA1mdGisEsKZUvmXPagDHxDZZoXIheGoBiamw=;
	b=XkZUJKWRC+yltBPzhLIaox4MkzlwAecuY23J98mUE2wcaLSA6eozLA/y6s+/AKROM21l
	 95H79i7JKxkZeiE5UhbbQDrjKHGFjf5QtaNdpT4oEyz2wT24q3RGVhTsoojWRCWlnc8hO
	 GgQSeiMmzAMIYf3peyHE2OrIqQjwy+wxcAFYr7LcGis6EFpvLCAF5wuxtz/kMckIdzyhP
	 SE7SD+dBSQzzNa5JpJENLEqlBZaXIZutpsBTKr5dEcX4s/hfeEjb2zykhwBqCkzBNVz2+
	 zt66fzmceIDZKYrBx+5XAc5cKFWGla46ank2TeeaWUvlOwFNP9/G0IGbW5xJYLR/4TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyAcNghZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31356606A31A;
	Tue,  1 Dec 2026 05:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyAcNghZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECAFB1F000C1;
	Tue,  1 Dec 2026 05:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796101216;
	bh=W952jAAA1mdGisEsKZUvmXPagDHxDZZoXIheGoBiamw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=FyAcNghZugYjwLtqZTkB/9mGVN8qgn4J7HOzlPRtIT9qJpLNyBDrrofoPrIyDIg5H
	 ybJYr3URUw66Tq7wB9UG53uLTNkpmg9rfYQiUxCzyUtFxvspCMbqR8fhlAMlp23MRI
	 PtATsnb9HGYByoBciKVyPynF86n2iEe5UbRu5kIBQjj4pGKgbhNiKSEczAFZQFSRm0
	 0KtT2gYBaRAQWxGD7RDpZHmrdz58Z4GaXo7b1XM6m0Bt27dSPjhAUDWTO8q8JUP9Tu
	 51aLRe5ZV4YUt2jRaAjknvrHXkV3YslvWo/BQuzenLxKKyYp2uPyPOKmF3Z/EGMn/J
	 X6W6hmMXTcziA==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Linus Walleij <linusw@kernel.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261130-samsung-pinctrl-busclk-v2-1-52e7897cd54e@linaro.org>
References: <20261130-samsung-pinctrl-busclk-v2-1-52e7897cd54e@linaro.org>
Subject: Re: [PATCH v2] pinctrl: samsung: keep bus clock enabled
Message-Id: <179610121199.59657.2239886737034593176.b4-ty@b4>
Date: Tue, 01 Dec 2026 06:00:11 +0100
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
X-Mailer: b4 0.17-dev


On Mon, 30 Nov 2026 16:31:31 +0000, André Draszik wrote:
> pinctrl: samsung: keep bus clock enabled

Applied, thanks!

[1/1] pinctrl: samsung: keep bus clock enabled
      https://git.kernel.org/pinctrl/samsung/c/d795f062a8d693600b8bda45ad820ac39ef2b9e9

Best regards,
-- 
Krzysztof Kozlowski <krzk@kernel.org>

