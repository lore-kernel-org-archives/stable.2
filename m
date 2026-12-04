Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390174;
	b=xylkX7OaVsO0oBOQUIDptdlzMCnCD9E/j8taukMSdt8tF5ZmiIU0hmwpgzUnum+fp2ai
	 gP/lOFrPEWIudEVPPCC9mjDT138/fcCWhXL+MdhNAPbuj37YqMMGTEb2IgGjKtCm21dIQ
	 jIiR8dH4U3QveOhnsr9WDC/pLIxuNTk6aOAjfSW5CFmSfv/gWfIL4X9suFcofjbbHhcWY
	 mU4oF5UFRh6QPuO8CDPgBhvcNY+scvcIPXqDap9+Q0ZcttKYnP+Eui2wXFhKyzyCMnpv6
	 p2kzGOXrR9IQvLtldwFt88ItAiwRHNO2WNHAV6mccZ5IUlssRtEYgvZypTYMG9KRWow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390174;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ifo3S/+P6SDY3riCNuP2kt9o39kIcwkfYyPOFWt47z8=;
	b=jENOFjX4Zfle4O+vxPV2UTJhky/i1hvQKJ9R+jMnv7kdfoLjz2OC8VAUbHlY44UnmH/p
	 ZOqd34VaIern6NLOuOIJAf0axVTYbILc/jCCMsfuOObMSn+ldxXYNR/CxC6C/YSQWqQ+Z
	 u4Ysmtg77FpV+t+vuEHVOhihoW4/3jwl5PIq61VXaEYvEAdUE8pzjKKg2oM3GJwwfUG1q
	 wnpvtOjjg0idZDCj7uDYfzl1y9Gm/+pcPTi8B+dtJJnCduIX7piA3Unr5H0LcG6IX+fMP
	 QUy816Lw8FbEmEf3Rb2Ewg3dKZKTkor2/M0lG4BoK4z6oUb9d4kzWM5zxzHgNKMAR1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvCCkOwM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3AE6606A335
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 13:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvCCkOwM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C009C1F000CE;
	Fri,  4 Dec 2026 13:16:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390174;
	bh=ifo3S/+P6SDY3riCNuP2kt9o39kIcwkfYyPOFWt47z8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nvCCkOwMaNU+UV4G4qUYoapkpeMqgoHvFyQq5Af/TCSePsVoUFzp8Rz6c+00lmrd0
	 UA5+9onOWdmuwivfPae/0zqUShda3wMyBEpcVADSTt4OTUiPcMRmqT/E/cpu2MftbT
	 7xJ/tVPHy2TJODpoaNK3nocY/2U1AxW8MA0X9JOCQ4XAdDldac+1cGHLC4g/ciDAgd
	 MtvowtfeYrRfEdtUV56fPh2Xmmb/N49yVDnK7LVVpGKJqeP4L3ssBRFZcf26x1EhQH
	 65Svc8ZGglnQ7rNvVuMWwvSReS7tsPT+TtRWj1Q6rNo34MB8H/9xI3ZCNU33EZRZbC
	 aNuVcXIgjbuOw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Jens Wiklander <jens.wiklander@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 3/5] KEYS: trusted: Migrate to use tee specific driver registration function
Date: Fri,  4 Dec 2026 08:16:08 -0500
Message-ID: <20261204131603.3126555-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204131603.3126555-1-sashal@kernel.org>
References: <2026120349-ivy-angling-cb79@gregkh>
 <20261204131603.3126555-1-sashal@kernel.org>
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

