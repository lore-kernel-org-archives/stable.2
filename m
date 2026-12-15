Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357077;
	b=Ux/tQxYkE2wReBseBzsAMhS4a0rBVkYH/j9JPtzBPo9RszBHprRFL1Hmy5ebb9SCStb/
	 WvJ7tK0ZlnXz4QC6UILGqHRvsVsnzlXajST4KKyhO7Jcn6F+UT5Y4tg0619/Mb9UzQcTP
	 owJuWDaT8fSs/MwLlDjXraTGUxlPVhYDhZw04/XqBWJ4EW1jxwXqGvY2a67vIxJIoM0qJ
	 yWwDa1TkoY0oOZOX52nKvOAwCdy2HBPPQBkIatMJJ9TPbS6yqsOEq53y6OwLo2Eekl22F
	 nZy4WSiQLxEQ5GeCxM8EauW9xA3ytz9yX8NXLLHcW9KNBA/mRTQ299MQyBnJjXBsLnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357077;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Nk4I6XW6YAuO47uNj9cYZEnc8J/33r6ihE3eDY6Od34=;
	b=p/faFDVjgbyMxY4qucri2ihTlvVgmuVi42grExKpwWSx4nRo+WmmHhUgfsHedQRcuqr2
	 h7ZpshR/QW7lXu8vJy//F5o6wWIINWUwxbsXOGP6UuIRYor22zuEAWthVT2PYq2sS6oAD
	 x5oHmV81YD4RBEH930TXDxm16a7+KGrjCrQa9FepmgKcGOtH1ilk4KCfN+/uJ9sFqIzMU
	 1Ci7xuXeNDJX1MYWc91h++PnIrpSlKYcPhwDtjGiXJey/hpdAA75GbmG/J227ReNc6qNn
	 SE1fqEKhWCz+fq1jywR7W9bPbLjO5V577UZKXOZA1RHpUGC+W87IFQ070m7rVmo7paQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSRssrsG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253F3606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSRssrsG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 437E71F00936;
	Tue, 15 Dec 2026 17:51:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357076;
	bh=Nk4I6XW6YAuO47uNj9cYZEnc8J/33r6ihE3eDY6Od34=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VSRssrsGkSz2dIAYDF/DfEok5UewKKQm9uKQ408cheAD/7+XERNnDcFrTVHqtSsQf
	 sku13HAaO9Ys8N5L2YoFrqg5llj+8xoqmHBTmhnfb22kDD0FhexDpojUfA9TpEFTFQ
	 MB8py2hnQ4i/1thaMlwwRZeBp1G2pUoG9WCxQ+R/GNWu0T0jX97QLFLGKWcEKo306Z
	 u1OdE+PJ14QFZqcfHs+EiHqLfXKSbE77Os7R+OyXf2y+8VsJsosuiXLX6ZL8VaxhKs
	 3fKtO9uF285OXUVBkt2F3LsYvcUYbhiIDEA3P/929PszfA3VIVERkNoaVtrmSi518d
	 Z8bMQOtwHa1pg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>,
	Jonathan Cameron <Jonathan.Cameron@huawei.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 3/4] memory: atmel-ebi: simplify with scoped for each OF child loop
Date: Tue, 15 Dec 2026 12:51:12 -0500
Message-ID: <20261215175100.1230161-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215175100.1230161-1-sashal@kernel.org>
References: <2026121533-sandpit-contently-d72d@gregkh>
 <20261215175100.1230161-1-sashal@kernel.org>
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

From: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>

[ Upstream commit 50e40b71598cd19d59683c989bc5b89140e70d28 ]

Use scoped for_each_available_child_of_node_scoped() when iterating over
device nodes to make code a bit simpler.

Reviewed-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
Link: https://lore.kernel.org/r/20240816-cleanup-h-of-node-put-memory-v2-2-9eed0ee16b78@linaro.org
Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
Stable-dep-of: c3cc990de568 ("memory: atmel-ebi: Disable SMC clock on probe failure")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/memory/atmel-ebi.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/memory/atmel-ebi.c b/drivers/memory/atmel-ebi.c
index 50f474abed527..00ea70214b00c 100644
--- a/drivers/memory/atmel-ebi.c
+++ b/drivers/memory/atmel-ebi.c
@@ -518,7 +518,7 @@ static int atmel_ebi_dev_disable(struct atmel_ebi *ebi, struct device_node *np)
 static int atmel_ebi_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
-	struct device_node *child, *np = dev->of_node;
+	struct device_node *np = dev->of_node;
 	struct atmel_ebi *ebi;
 	int ret, reg_cells;
 	struct clk *clk;
@@ -592,7 +592,7 @@ static int atmel_ebi_probe(struct platform_device *pdev)
 
 	reg_cells += val;
 
-	for_each_available_child_of_node(np, child) {
+	for_each_available_child_of_node_scoped(np, child) {
 		if (!of_property_present(child, "reg"))
 			continue;
 
@@ -602,10 +602,8 @@ static int atmel_ebi_probe(struct platform_device *pdev)
 				child);
 
 			ret = atmel_ebi_dev_disable(ebi, child);
-			if (ret) {
-				of_node_put(child);
+			if (ret)
 				return ret;
-			}
 		}
 	}
 
-- 
2.53.0

