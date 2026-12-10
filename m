Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914527;
	b=Zgi94AVMz1//Of4ZSwxiecBye17xzR9/XgSJj3VE0Ux8inxa6aojgYmYfjtCHzKueJY6
	 XLNnrj0rhg37ZyWwdPi1Z7k82ABrMZhgozCI9UUUeYx+8I2Ddpe1llWQbsBqjdZI6jLkx
	 hLzgxeIA9h7kE3qzoJzxvnxMQrJwkGNICJ3lWNbmSs4+x9olcIGkg2mJggsZqGjqlvrgc
	 z0r8H6YglEv6VR6VWH11C2M5kHU31p7t10pkfDj01Ry07xMZ2/3Dq+bbdkseSbHkEbsJL
	 T8imEfklXuu8k18sWphcR+F3PCz/0yfs4RXm9JsBzhQ4uTGjWKpCmrgCFmFQO5dovXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914527;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EtrhyhXbuGqeMqNWB0kUS70KJS78TuSvfYztIAzXDJM=;
	b=SVgsWhdYNs2n9eXceJCtEE/wHbT8OXHD78GVSW3J28iueimMRofUtE+dlJAvdSM5lhhB
	 e24Ta70hoAjmrW8qSUHESoBzqjfPtwjUCwV1e1iilxn+OaBBDGbYiHwUZXIHZ+tU5MJhU
	 qP/OwCOAwkypykYAy72AMjaeY6hFRqO1DWwVMm+CkIdh3vQPfEbc/7vcDzmp3UmcFv42W
	 hsPYixzCMkTVfPGA5xISfnbNC2avnTZQ3hdDnWrRtxAuY8IZbJ4lZM2vuOWxRXTM3K19A
	 4tBays151OI7YtV5XEVD/ZEOjwdyBJ5aIs6AgAaFDFRRcZc33lDkhUhK0LF8UD8xBYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=To15ovW2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE8A606A327;
	Thu, 10 Dec 2026 14:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=To15ovW2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41AAA1F00936;
	Thu, 10 Dec 2026 14:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914527;
	bh=EtrhyhXbuGqeMqNWB0kUS70KJS78TuSvfYztIAzXDJM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=To15ovW2VvpYgnB30044mzv5WsLXQYXiH5xR4j6V9pkySWqYHyVN3WhFBigiYM68A
	 guf6Xh10ObUAKBiwdf98Eqqme5A2LRpv35rtJc+OVYl0U9B5WTwDS3Ue0jAxDu0DcZ
	 Wsd0r30139cu6CJUs/9hxUbLqK9qaclRliJgaRHGspOz9+rtHRIcWy5oDNdTFLyIY+
	 lnSSMR0LiaftbQHipZDCoJ9GO/fFnaCkRpHJq5ldrpGRMu/szOH8ClxAthVYOH5+0s
	 FvZme+65JXLbaCcisdjTzt5PrBTpXmZ2zSdIN3scyOa7304YpUApmQGsIIae/4lNhZ
	 BfxJtryyufylg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 1/9] regulator: core: Unregister event forwarding on regulator_register() error
Date: Thu, 10 Dec 2026 14:54:16 +0000
Message-ID: <20261210145513.2606807-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210145513.2606807-1-lee@kernel.org>
References: <20261210145513.2606807-1-lee@kernel.org>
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

In regulator_register(), the wash error path releases rdev->supply and
drops the device reference without calling
unregister_regulator_event_forwarding().  If event forwarding was
registered when the supply was resolved, a dangling notifier remains
attached to the supply chain after rdev is freed.

Call unregister_regulator_event_forwarding() before regulator_put() on
the wash error path whenever rdev->supply is set.

Fixes: 433e294c3c5b ("regulator: core: forward undervoltage events downstream by default")
Closes: https://sashiko.dev/#/bug/linux-c298f465-43b5-4d9a-a205-248c300f31e2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Split out from v1 patch 1/8 into its own bisect-safe commit per Doug Anderson
 drivers/regulator/core.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
index 8b734c2d9c84..bdcb95009470 100644
--- a/drivers/regulator/core.c
+++ b/drivers/regulator/core.c
@@ -6392,7 +6392,10 @@ regulator_register(struct device *dev,
 	regulator_remove_coupling(rdev);
 	mutex_unlock(&regulator_list_mutex);
 wash:
-	regulator_put(rdev->supply);
+	if (rdev->supply) {
+		unregister_regulator_event_forwarding(rdev);
+		regulator_put(rdev->supply);
+	}
 	kfree(rdev->coupling_desc.coupled_rdevs);
 	mutex_lock(&regulator_list_mutex);
 	regulator_ena_gpio_free(rdev);
-- 
2.56.1.987.g2ec0ab4260-goog

