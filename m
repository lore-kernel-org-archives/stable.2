Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390800;
	b=A8lZ9UYIYIjD4z/KtvM9KG1N3Gs4S5GDyWT48HHmg4ZRspwA0JRFw3M25vTLI+BJ08QI
	 +f4O400XIIDkKPcUTPaWlZSQ/orz7Us5/uDhj6jaUc7qjqcoCVFNZ+tuZYGZ41cUvFE3P
	 zYGKVY157+Fzptzvismj0k935vlIkPEa9OCYUjhcmRfFZMQw4bAWKzwhP56S5lftxNL+6
	 nxi4LI8RY+lmpcbIw2+cHLJu0oVEG7r1WgZ1xSbM7nlxwz4ZAL0Pz8el1v1bx5449+vxn
	 y4mlnmd0cgcFw8f8h25SYqI3XLh9e1xLtvsA8T5j7ITH/xnYhM5uBkDmI+s/swzkmvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390800;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ifo3S/+P6SDY3riCNuP2kt9o39kIcwkfYyPOFWt47z8=;
	b=uPX4R+TxGjLfbjlPnT76zPd/Ii2SsKs53ORUgXTHo/Yp8j2wV/5yy3VDLh1WJXBAK/WF
	 r8k4qTqJwIyhu43Z4JsV8Rw7VsZNSY6PTny41FwW5Cp5S+qabpCGKwNZfdO7BudSvGGXi
	 pZFihAOyblawEVs/wqrJhnTFFPsg0UssUSWngQS0w5/UtoAlEipVSdH4D+eBvBYkvlG2J
	 OEMP5YaRwMOJJGIxGnm/ywt1gULMgNK+hd9hudLJne49ZMaj8On2En0+ObI4LTuLyQir4
	 bpdpHn4weG4bl+CAnUCN2dp1d10PGSifDxPS69kyH/lKNMCiqXP01mz9j1vxrx88dGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UR2n1Acs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2D2606A332
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 13:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UR2n1Acs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C0011F000C2;
	Fri,  4 Dec 2026 13:26:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390800;
	bh=ifo3S/+P6SDY3riCNuP2kt9o39kIcwkfYyPOFWt47z8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UR2n1Acstb3kxYbZ8nN0PBxXECtEvt5hyUcP8EBRa3Q9Yi+8X7TMVB30Q8J9N73xJ
	 W9SJ6QsOwek4XZpr0m0dypHbMQI4B0rc2pqM+lv/y+UwJFFrEcDwED6Qkl0ZYEE9Dk
	 kRKhS/TL+4e4ZVCEEsvRmXBxsBWTlyTPuyxOHbzNJw607RP6W271fpuZA49Twmw9QW
	 IYmqKibGZLVNDABePgZpZ6cv6JhzKstru1OjZzR7bjeOwmpKd72CYYokrt2VBplssf
	 qz6jIvyoWZwzCtRwr90cdlblSap1qh9a16I7G63D95u+/0f+yvGFJJbJpsYM/Roxf7
	 +kSyknW8L0gHQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Jens Wiklander <jens.wiklander@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 4/6] KEYS: trusted: Migrate to use tee specific driver registration function
Date: Fri,  4 Dec 2026 08:26:31 -0500
Message-ID: <20261204132625.3155943-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204132625.3155943-1-sashal@kernel.org>
References: <2026120350-catnip-lumpish-9043@gregkh>
 <20261204132625.3155943-1-sashal@kernel.org>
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

