Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798570;
	b=iAtahRDGuB0LczIyogR9dwMcH0cQTD8oLFLHX5EwovDdSUyzrwW0IV7cetAaHJRpF91Y
	 pp/SdSwOOmmn9i54yfH3Nt/Us+3irAvPVPaDmrwRjeKGg8ZJK5qf7ijOHJO3Jes3i33eW
	 5quIspBs9UcRfYiCqHg8A6PHKWLUOgdpgsy9Co+Zbif/Q6Ojc/eHrms0ZN3h67KH7eNch
	 UX4X+Hn08zX1YLtpgdRR7q5zZZ5qqiHeOUdeBRUD2s6ekC0DLzgyeKbFPDX9UKUZUWRJb
	 XtZS+U7i/kyRLGN5A7wmbAkpgBCmWSMT2r/fH0ekVGNfBncCgUH+jEf/CxAPa3iTbPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798570;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=M4dM4olX3tZO+akt+ohVgK/7PqAWEio+GMjskoTyyJw=;
	b=jlLwkvx11oIdAQs7+PkFTPNNN7I2MhbHdVCMnqexlNygFYW9cfFKYehSrz4SXgqaaWSe
	 GTi8VbtsZIEz1nX0cwdMt2kE++Ow2/YqPD+aIR5k/ysz7s7MLoeRgXc45vXsewKznQKYE
	 xG3O97cCDCre88JPV1BfrFdlK1qX6lHQQ1tBC/Ya7kzKyTzZiLIz97Zq5gG5DiN0KbCa+
	 KYaMYYl9qQKAngJsyzNFfXktadmG9vtjl3KP9x7V2ihEPBqnfVGcxxe/WqEBIVCbJNfQ5
	 Cz7ac/MksXJnVezcPMHhk99ilCVUK19F/EPyU/sU4UXjl5e7K7i5E41m25MKBy7FMFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bur4g/WQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8369F606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bur4g/WQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1C1B1F000D9;
	Sun, 20 Dec 2026 20:29:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797798570;
	bh=M4dM4olX3tZO+akt+ohVgK/7PqAWEio+GMjskoTyyJw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bur4g/WQlwQAWzN2+XHHdj2AhJRjXkmXujOgnZde0UO8TOUBvvh+L8KJseUJStsvf
	 kX9Xev2TkxxU08vgN5N84mHR0feuS4eLipjcS9VlvvmcNAix+6VX9DCmtE452ivjWd
	 JN3pRTeEdN5Pew43rhSzZV0B4QSCOK0VzvBB+dnfFaKdkXbT1esF4vLbN9p+GJ3RD9
	 x9YBenI1Ln7CaSZaAhbmiZHWo4nwGB4gvupCTrPvcy9AsgQSCuyNwuT80RnGH54H6u
	 LCX+MtYrQcViI3gULq+JEOI82Z/eYQYvT2SQQL9HB1hMcgZa8TSxmBAl+cwQIBnk0Q
	 6CA3oEcRlQsjQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: bui duc phuc <phucduc.bui@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] watchdog: orion_wdt: Propagate errors from optional IRQ lookup
Date: Sun, 20 Dec 2026 15:29:27 -0500
Message-ID: <20261220202904.925762-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122002-buckwheat-distrust-85a7@gregkh>
References: <2026122002-buckwheat-distrust-85a7@gregkh>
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

From: bui duc phuc <phucduc.bui@gmail.com>

[ Upstream commit 3bbbeb7fddf54a7d7116b2defe0a63a9b583c84e ]

platform_get_irq_optional() returns a positive IRQ number on success or
a negative error code on failure. For an optional IRQ, -ENXIO indicates
that no IRQ is available, while other errors should be propagated.

Propagate errors such as -EPROBE_DEFER and -EINVAL instead of continuing
probe without the IRQ.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
Link: https://lore.kernel.org/r/20260810082606.42623-1-phucduc.bui@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Stable-dep-of: 196df36d1e82 ("watchdog: orion: clear pending timer events when stopping on Armada")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/orion_wdt.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
index c96e03f54f230..917db35599959 100644
--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -624,6 +624,10 @@ static int orion_wdt_probe(struct platform_device *pdev)
 
 	/* Request the IRQ only after the watchdog is disabled */
 	irq = platform_get_irq_optional(pdev, 0);
+	if (irq < 0 && irq != -ENXIO) {
+		ret = irq;
+		goto disable_clk;
+	}
 	if (irq > 0) {
 		/*
 		 * Not all supported platforms specify an interrupt for the
@@ -639,6 +643,10 @@ static int orion_wdt_probe(struct platform_device *pdev)
 
 	/* Optional 2nd interrupt for pretimeout */
 	irq = platform_get_irq_optional(pdev, 1);
+	if (irq < 0 && irq != -ENXIO) {
+		ret = irq;
+		goto disable_clk;
+	}
 	if (irq > 0) {
 		orion_wdt_info.options |= WDIOF_PRETIMEOUT;
 		ret = devm_request_irq(&pdev->dev, irq, orion_wdt_pre_irq,
-- 
2.53.0

