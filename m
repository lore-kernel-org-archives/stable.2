Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357500;
	b=z2+cpWBOtWGnSEC5F7pPMSOJmXFy12YCDUhO+mpOPGKOMh56+ZQcWp9tCxWXO1seTcrs
	 Y7CfcsJyTZi+yfF2Pxw4pr0U6mQdBrLFrp/ALOHQ0fT1k9RisELmfBH0msp4jAV7dtvI1
	 TvGzsSNH+aEgOU/mb9ij5vzC0lkF1BoSQ4ROP3FwYFOHU6xRxbybZwWOZkpVB4MM00t4f
	 fHmwaW7bl6wMIQtlWiil4wjytXnzvlCd0vi7p7L5G5sI69QVYYL0gfh+hfzqKYHBocNLc
	 3mNkyTYJGkOaa4v3SJqSK7qMt048HOV9IHCTGaURrAYkIdodzo9e6XefSFjqGDLDzTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357500;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HszSEQ0/e39mGZUHZtgypt0OugTSeTZI2Rb+X/ecbCw=;
	b=J/r116oAV1GFdLBSjSU0L4a3U3tV3VQ+QZnuDEidO6BJI4CPZZxJiDJPElk7klWkNL3m
	 MnUbTv8B9JsT4kHrKBZwvFOJSOCc3Khkn6t0QjK7AewvT3O1M3zjN5gVSmT70YO/C1H7z
	 FoRy6Y9tSRP88GLy1MAB9znLC++Fp7LoUVUG8Bzh2yHimmX6ijxI7Wgv91j2zgJKdZhUU
	 Y5+vZ1xaMW12W+26ZdT/YoGlLO/+fN27K1yOJ4cXVNb289Zrd4mGCLMagrm4vtBTWk5HD
	 cdj7VSZBhRao4iFRlRr2dDDD7aGzD1K6oOtLabRgWi8NWGXdkgLO5hpp7Dm4Za8K1sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzU3UcnF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D6F5606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzU3UcnF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A59541F00936;
	Tue, 15 Dec 2026 17:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357500;
	bh=HszSEQ0/e39mGZUHZtgypt0OugTSeTZI2Rb+X/ecbCw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bzU3UcnFeco2ZX02JcfXxQjrFwtLwxlIZrowBKWGcNblJEmz6gDAT1o2E1KQed+Pf
	 H4eMJwdWR1PugrvZC/IWSBPNHmKRp/xk2IgOp5a+imls3g4qZFcykgPkYFPHc1tzPy
	 6FD87JmnopsxRybMsC6Wx7xspex8CjJtmE5M/Wrh/qV4A2YhHmF6jUqJen+G/JT1YT
	 eY8/w6GaJGqXkg55QVZE02jVA4ZQJaAwRhyVeWXQa02JEkLj631F1WT5Ywndrl5RzP
	 kIPH2cYWPUQKl4f6bbF5N+3qj2kE6ID6K/ezPFDxMg+KlxehJkdedf7jldJdUV0ZSj
	 8blSjZQIXOY0w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/5] memory: atmel-ebi: Use of_property_present() for testing DT property presence
Date: Tue, 15 Dec 2026 12:58:14 -0500
Message-ID: <20261215175809.1265490-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121534-stalling-manual-d3c3@gregkh>
References: <2026121534-stalling-manual-d3c3@gregkh>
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

From: Rob Herring <robh@kernel.org>

[ Upstream commit 538c7b5b5d8b5364454494e5fe4125b0b47195f1 ]

It is preferred to use typed property access functions (i.e.
of_property_read_<type> functions) rather than low-level
of_get_property/of_find_property functions for reading properties. As
part of this, convert of_get_property/of_find_property calls to the
recently added of_property_present() helper when we just want to test
for presence of a property and nothing more.

Signed-off-by: Rob Herring <robh@kernel.org>
Link: https://lore.kernel.org/r/20230310144711.1543295-1-robh@kernel.org
Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
Stable-dep-of: c3cc990de568 ("memory: atmel-ebi: Disable SMC clock on probe failure")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/memory/atmel-ebi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/memory/atmel-ebi.c b/drivers/memory/atmel-ebi.c
index e749dcb3ddea9..635966d705cbb 100644
--- a/drivers/memory/atmel-ebi.c
+++ b/drivers/memory/atmel-ebi.c
@@ -598,7 +598,7 @@ static int atmel_ebi_probe(struct platform_device *pdev)
 	reg_cells += val;
 
 	for_each_available_child_of_node(np, child) {
-		if (!of_find_property(child, "reg", NULL))
+		if (!of_property_present(child, "reg"))
 			continue;
 
 		ret = atmel_ebi_dev_setup(ebi, child, reg_cells);
-- 
2.53.0

