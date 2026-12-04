Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390477;
	b=bizwCiPFbtF6B77PGBVVep0QpocjdWOrvCCFio9MzFKIl45MVM5L44z4AOchvk9SotLv
	 c3CTQXZBBO4A2j+uTIDaB1dH+pRFWmGV3QRghWG78tuud2eWV6o6uhiewN5CZVu/UioNo
	 PeameMO+rJ26/2AvR91vKr7yIbC1R2xHjOVGwWyhhEMRvdexK+ARr6BzVIDAI6u/8SueR
	 n/pjilkJR5a8SshJZazC+qBzZAWtCwu02dQXy3Rs4/hdyiNaB7D1kZxWsZMr7tzCuRbRV
	 ygwYCqnOe/L6fErfEkEjW0oQc5jWbACIJnxElzhBKpEzh23rev5qlpVT8bjYHkzHgyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390477;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ifo3S/+P6SDY3riCNuP2kt9o39kIcwkfYyPOFWt47z8=;
	b=K7XzLwrQZSS4WDU5arC/oy9mOqivYwX64oh7IysX9bOLzAMjOisRD4c+36vzJ5Km6tAh
	 GnhHmacpQ9qWFeNjF9FrqdSLE1yO3XVErbxpGqQ7lpm/72w7K5ZCDfmqngixBjT1DJWG0
	 BXX1BvuZ+XZ8G0sFVe+gGMy04b5xo6l2opu5PQ/xDZ87cOWcMSh4o1sbueyNsYvDtAvvX
	 bWlw30yyoFBhIPgzP8JMerVsbTyBQaPyCNSVkVBxcYAjwmJQmnB/PDoSlvMy3JHlm9ct1
	 VMbBJAYIEke6kXU7q/DbzEZ/YPGAgSQJr8Xxkq08q1nV2oLkm8RJfkoUJUTzc0kKKag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WerJiyHB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84249606A336
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 13:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WerJiyHB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F3A11F000CE;
	Fri,  4 Dec 2026 13:21:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390477;
	bh=ifo3S/+P6SDY3riCNuP2kt9o39kIcwkfYyPOFWt47z8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WerJiyHBYCQmi4Wutm1XkCM4Hyc9m1cM5df2+7nF8RaOdUzAHERtl6Lv4C0rSkTOw
	 uVTNs3BoJ+ChX7wX8WS7cQyS5gVN6f4AAimqvFT+/CFiDFjfqUJCspfFPbbg/vL1BG
	 gIW+bArEBOGkrLyZPPZAVySMIHvk06CQyuvB/CX3jP0+bznZm3BdYNca5TxXEHneJs
	 zrFoTE3l3jcc+vTfVSB/k5N5TBPAg361KUqZ82l6U17UtmvEToeS1JlxUMAVCts2mK
	 5MvuzydDTPw4cXTevqjKq4IGQB6eQervgfToLfUCzIeu7+UvXkuYMtIRjujUacVAi0
	 yDYFzDvy/VLzQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Jens Wiklander <jens.wiklander@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 3/5] KEYS: trusted: Migrate to use tee specific driver registration function
Date: Fri,  4 Dec 2026 08:21:10 -0500
Message-ID: <20261204132104.3150260-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204132104.3150260-1-sashal@kernel.org>
References: <2026120350-nape-five-95c1@gregkh>
 <20261204132104.3150260-1-sashal@kernel.org>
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

From: Uwe Kleine-König <u.kleine-koenig@baylibre.com>

[ Upstream commit 7b7e532b58e89b3318242bfcb57f3f2b3b384855 ]

The tee subsystem recently got a set of dedicated functions to register
(and unregister) a tee driver. Make use of them. These care for setting the
driver's bus (so the explicit assignment can be dropped) and the driver
owner (which is an improvement this driver benefits from).

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Stable-dep-of: b8d381d5ed79 ("KEYS: trusted: TEE: Synchronize session lifetime")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 security/keys/trusted-keys/trusted_tee.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_tee.c b/security/keys/trusted-keys/trusted_tee.c
index aa3d477de6db5..3cea9a3779558 100644
--- a/security/keys/trusted-keys/trusted_tee.c
+++ b/security/keys/trusted-keys/trusted_tee.c
@@ -264,7 +264,6 @@ static struct tee_client_driver trusted_key_driver = {
 	.id_table	= trusted_key_id_table,
 	.driver		= {
 		.name		= DRIVER_NAME,
-		.bus		= &tee_bus_type,
 		.probe		= trusted_key_probe,
 		.remove		= trusted_key_remove,
 	},
@@ -272,12 +271,12 @@ static struct tee_client_driver trusted_key_driver = {
 
 static int trusted_tee_init(void)
 {
-	return driver_register(&trusted_key_driver.driver);
+	return tee_client_driver_register(&trusted_key_driver);
 }
 
 static void trusted_tee_exit(void)
 {
-	driver_unregister(&trusted_key_driver.driver);
+	tee_client_driver_unregister(&trusted_key_driver);
 }
 
 struct trusted_key_ops trusted_key_tee_ops = {
-- 
2.53.0

