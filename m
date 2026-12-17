Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513544;
	b=brfTLBepaChQHU9B0dKgYbOxOdU4WK+6MIaOpHAA5IBQgXgl0dLz4iESmu4OEIaAAqI+
	 W6cicupWZoysyv2dZufWSWBUgM3tmx8plhh6pItN21unHbd1cJ1laoE+7Vc9KT7aOZ54K
	 kKb4gFR0i69yRTM33TwiATyBuPx4NXA6F8atRv1enEgXM/XqXjjCJxODsN62F8rGXdpV7
	 Hr/RAG4mAyHNTjsj4T0pGETrGBKiWjgp+nuV9rFgBKfj8bbzWBGiNHtplt5e71VwJshn7
	 l7QaaFIedRgWQVZXwUQyiHsq2d/D6sJtxbHWqC5oQEhtRgMtcS65NF+ODwhrjKwn8JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513544;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dp1Tj4UynuVjJ0SU6sb9z5B2qg0XGJz0wDkTlGhDWVc=;
	b=o+CA1eakd6lN6+lY9t25MAHUMZIvoyEsbZO/c7nhLJH4dRBHSkUkE9PnM7E7wlM3mblB
	 1ZC1uQ4NUdgenoUzozMWk9rhXEYhL2YHRygK50+H/OQYrxplTpj7/J9MNigXWuf+yLmg5
	 dci99wGpwMPbKbiaXdDu7ujzgsBUfi2hA3K3FAH6+zH8Fi1wlliTRAA9yA10rXTgTIro5
	 RDnx81tXIdIc1RyqbOxXXBaVwvuLbcjNZMI0r4xUofBUNfwE6WkkiOTrrxhrSvtEKyJfN
	 jyj8MV9I/ZRr8QqywO6cxcAz8DbE3yrj12LEIqIjHB7HtIU9mWFz20lc+yKrhNhPGdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpACWsSS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C88BC606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpACWsSS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07DBD1F01565;
	Thu, 17 Dec 2026 13:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513544;
	bh=dp1Tj4UynuVjJ0SU6sb9z5B2qg0XGJz0wDkTlGhDWVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cpACWsSSX9d3sRYBt8G6Qv8CZuaN3NgZKwdgBfuCEzoTqzEIL5i6NDZlj8H1K2+st
	 scVwhdliYxoyHal2+riPaCOWiBPcLuZriER7B3Wfla5vKvMgDrO7J9AJqaOVET7ASK
	 qOhztzbHtDyF//wVZc/CifiCmc0eFaUi3+1TPbIiHcj+r2SOoBaLWZgbwo2cGXoAj7
	 kAWBAMEff1YwUnnjGg3vodNPqCMl2l8sjZwO6/Y/YlncXeJTpGgox45r4HcVof+C0s
	 BQ7iaqXwwidSvotmVFyTPfp6pLoVX0setM5H6OHBy897xGl8GixcdBKBhbB9Sjr2W4
	 BSC/bBl+a+FFQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Luca Leonardo Scorcia <l.scorcia@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] Input: goodix - sync the irq controller while starting firmware
Date: Thu, 17 Dec 2026 08:19:02 -0500
Message-ID: <20261217131849.2756994-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217131849.2756994-1-sashal@kernel.org>
References: <2026121659-cabbage-fedora-0dce@gregkh>
 <20261217131849.2756994-1-sashal@kernel.org>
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

