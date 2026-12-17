Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512949;
	b=g9zRcmx+iTuxMzzFzuyFmpjMIO9uLG1PtxkTF2kldiSlhZQzJjZRTF1P7wiMdIp5FIAl
	 TH+bBxjbeWfvI+FuZdc1xmRBOwuAp3t3xudjwktH1KMEB4GIBHt4OhTc4ZciFtXvV8Qis
	 IyQuPcAnPI4v7hJAN1IPm//I8kGfeetMklxO8ij6CcNOc1ILbEH8vHs7PNc8nNDWN0wkn
	 tASbjyyp3UDZCFAWzPKnhXSOqbB1L7+S7MXkJi/FXpQozLKHDMOKQe3mheaSUUf5Lfx5t
	 DMcch4UyMq86ZRp2tfgFucftGFtX4jYoI7sBZ8yB2aopYoELK5Zwevbq7QpCS1AsTpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512949;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dp1Tj4UynuVjJ0SU6sb9z5B2qg0XGJz0wDkTlGhDWVc=;
	b=QxKOXiQkWMe+PDHRd3f3drqUUM5kBwM6EunwawrixZ4VdDzErLu2XOmpx73BwqloQFdq
	 Qe7atmczP3vL6wYdT6O+gHQyEkFNbqP4h/lUt5vxQSHN0cyX33VT93LyoOXjOwuJSDNNq
	 tkc3ZHii7p8BuqZfyfKH2dJgRHGhLsUZu7UrXy8noUu+zic0yV3ESpghxrIFMBoYKnD2V
	 8NTjD3M3v0JUw4+e2kzWny4HtDaAScgO00eUG8eEYfZmHH/gZNCX61wOUeDHFWzlgCyaq
	 mjppB10GQqPLomiG7NjC8EbC324WHpRToq3XEoU5hXv48BAKW+5f4XGfmPUODt3h3SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+Djq+IW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA9AB60A380A
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+Djq+IW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFFB01F01568;
	Thu, 17 Dec 2026 13:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512949;
	bh=dp1Tj4UynuVjJ0SU6sb9z5B2qg0XGJz0wDkTlGhDWVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j+Djq+IW/d3D3YtyTFBjj4TboxZDWTbIxnqbhN9ku36a0b8QBaweZN5TQ9Ya9++D2
	 O46P4aE/Z2ZJsGj6Ne1WD+7GhygjCBIQmhFQrzlEhdbogK4bCB5EA+HnfKgAkhFn4A
	 5De/TqC8Kx1mbNxCP/HpjgCmZJrUVHKIVwI2ZsSMCaQif3UVLS/FQLmL+5WSMUIpj7
	 +nKZWO80Ucv0Bcmc6ojAOqhKwppv5cUC5ejyAN91rRpQvqHEKl0nN5lvBbGvjfQ9mI
	 sfe61N0amdovhC0O3RH2RCELnwF19xgDWdbNQzSvK3iRp3KYFN2WiNQp8xO4fIhHZQ
	 g6qZ7+udkMG5g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Luca Leonardo Scorcia <l.scorcia@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/2] Input: goodix - sync the irq controller while starting firmware
Date: Thu, 17 Dec 2026 08:09:07 -0500
Message-ID: <20261217130855.2715747-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217130855.2715747-1-sashal@kernel.org>
References: <2026121658-favorable-subtitle-35a0@gregkh>
 <20261217130855.2715747-1-sashal@kernel.org>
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

