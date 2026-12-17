Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511951;
	b=mARv6X2cIdtOmzCbWktEwLMHFRvkl59wCJD7ggDmqGjrzrYa3gfCJadefek7cjBeEJmF
	 6WUXNgBYyF5gJGwwHRsiGHrqhzzdEQ8wIjUaMB9nKhMJPOSx8JFhH1FQYUQeTWu9w9w/+
	 HefV0y+4KRTuhNMgBhH9rVcLeeaHlGonRe0xRlKsk5PA3yAGBLszHm3O1PPXMfiC0JQnr
	 2h8bmooSgH01mRP9Qs0UJqu3xVSrNqLtw8zSL7hZTg+TsDpTeOdnvW6pz2tGnKGGMMMbK
	 HNcJUg/+TqCAioY2ueKDjp0qcvYYe1/Abp3A1EurLHRlyOB0nmLBtsZ2rqzqCsdZY1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511951;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dp1Tj4UynuVjJ0SU6sb9z5B2qg0XGJz0wDkTlGhDWVc=;
	b=1cLkWrSI8b8jEie797mihsFqjxT0N4jYOJJpzJ7rJMaAXz9Fe4/A0ipsVVKRRbDUNGSO
	 XtssV7JAdjMjzeg5r6Yfgl2zhQAujR4HlL6NenBrheC/wv5iOWNsfvF4iFpbW7vuhFkCu
	 OTRs3swe1IRZzR7CXGnBrl15kcR13xtuGlJT2cVjmr2yQ9WTjH31vSnr0MjFADm9DDfNP
	 DsN4qUGO6MKaiSjJLeJ9Wt1aNN0yxsro1ICTVs3k5xniDMyrMNrYf83aRXYciYY1XCfhV
	 QUUNMOZNl/3Y4JoIFX1URRf0OSLcUP03f0uCUDUhG/BSzlsV5vvl9xn3UyFw+UPPQ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SmT3wXZZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7A0606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SmT3wXZZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B7821F01564;
	Thu, 17 Dec 2026 12:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511950;
	bh=dp1Tj4UynuVjJ0SU6sb9z5B2qg0XGJz0wDkTlGhDWVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SmT3wXZZW2djuOh2o/dBumD0EtcZraeeYAEZxnavGdYR9y8oMfkSeVaiGBIuMTHY/
	 Q+iipLeeLzUgI7BxXh0xRAG82WXR21mc2stGvp9OGa2S1krsOLtQJEdCKJvtpuE+9M
	 VxAHl6XJ2sZw9rNfxIUID/XkyoBCoGQsRhMz8OQS9dhU0Z6Rx45JCoVgg60uHimLfV
	 12pgQNS9vyXoigz7mTno9xVS/vSNzHGz+PpFFfsmWqD6j/vAk6aggSck5WhdctV/pi
	 YOG6rmHcN0P3aFzhJ/eEWzvGEqnba2sNLRGiSDcW82cUL93IFVS5IXZii+ZiQBqRRn
	 looF2BT2eb10A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Luca Leonardo Scorcia <l.scorcia@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] Input: goodix - sync the irq controller while starting firmware
Date: Thu, 17 Dec 2026 07:52:28 -0500
Message-ID: <20261217125215.2646340-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217125215.2646340-1-sashal@kernel.org>
References: <2026121658-cope-quill-9179@gregkh>
 <20261217125215.2646340-1-sashal@kernel.org>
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

From: Luca Leonardo Scorcia <l.scorcia@gmail.com>

[ Upstream commit a74c1c7406d06839d0eb15b69bca344e62e729fc ]

On the Lenovo Tab E7 (TB-7104F), which has a Goodix GT-912 touch screen,
the touch screen fails to come online after loading firmware, printing
the error "Error reading 1 bytes from 0x8041: -6".

Comparing the upstream code with the Android stock sources, the existing
call to goodix_int_sync should be moved between the upload of the firmware
and the watchdog restart. With this change the touchscreen is correctly
detected and working.

Signed-off-by: Luca Leonardo Scorcia <l.scorcia@gmail.com>
Fixes: 09182ed20c04 ("Input: goodix - add support for controllers without flash")
Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Link: https://patch.msgid.link/20261124085058.128173-1-l.scorcia@gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/touchscreen/goodix_fwupload.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/input/touchscreen/goodix_fwupload.c b/drivers/input/touchscreen/goodix_fwupload.c
index 888da7538c065..642a632d363c5 100644
--- a/drivers/input/touchscreen/goodix_fwupload.c
+++ b/drivers/input/touchscreen/goodix_fwupload.c
@@ -153,8 +153,9 @@ static int goodix_enter_upload_mode(struct i2c_client *client)
 	return 0;
 }
 
-static int goodix_start_firmware(struct i2c_client *client)
+static int goodix_start_firmware(struct goodix_ts_data *ts)
 {
+	struct i2c_client *client = ts->client;
 	int error;
 	u8 val;
 
@@ -168,6 +169,10 @@ static int goodix_start_firmware(struct i2c_client *client)
 	if (error)
 		return error;
 
+	error = goodix_int_sync(ts);
+	if (error)
+		return error;
+
 	error = goodix_i2c_read(client, GOODIX_REG_SW_WDT, &val, 1);
 	if (error)
 		return error;
@@ -249,11 +254,7 @@ static int goodix_firmware_upload(struct goodix_ts_data *ts)
 	if (error)
 		return error;
 
-	error = goodix_start_firmware(ts->client);
-	if (error)
-		return error;
-
-	error = goodix_int_sync(ts);
+	error = goodix_start_firmware(ts);
 	if (error)
 		return error;
 
-- 
2.53.0

