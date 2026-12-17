Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512317;
	b=4GXcZOXAC6M0I5IJG+rKrCdeTcsmJNuS8tvRhg8WZPPXkvKyycXrfEcNrHzQcVlGVNNv
	 5aJhR+vsnJsxTO1ByZm3hSuYmmgW2xRXVYUJrlKaRqz1lOzUQAVqQNP6UknIcr90cNAKG
	 Zkid2/k22GMjnjTvbbYSi2Mb3ZwUCzcVPRxfHxIae0x4Y3ggIjhfCLsduIFnZhoqDoZmP
	 3cdQh1I6RL9mEahmEGLQK2nBJBTDkCvX3fofxc3ZdVGxc/b1WR1Xuo1GRzuyJfr6BZwUH
	 on+x4gQoE2qMcg+6L2EdyE087Ps3Bt5cmQO8JJ4VJ44A0LYlXzc/L+Dqaee66URz19A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512317;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dp1Tj4UynuVjJ0SU6sb9z5B2qg0XGJz0wDkTlGhDWVc=;
	b=TDd0pHSzSK3UubgWxkBBNGkJ+hEFPo0Vg70H3iIQrNNP14g5Acd/RM7/oEUh16PmVkwh
	 4iqutwe2IFfNnHJlw1/hp+bHtkLwVxYR72aLDBkJoHjBEeQDDfUx7bB3FcPT4fUQVoJLE
	 3aq6pdZap3ewXCJsXrxyX8SQt4fzG6mGct4ubie2o6x3/MdiDawceHnuV2FlOhkLOFfKu
	 Ze3BNunMSkAwyk2t/kPypfDvgUakDq4rLljV5+caD5+s0qPsERi9hi44Vzzm8U7Dm+pOx
	 ggvMH6EpEEDfGouUI4ny4wkuIKsZBzNuWqoMFvs/3ecokac55oFr4+wIg1geipi+Yqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYmaS8Uy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA587606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYmaS8Uy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17EBE1F01564;
	Thu, 17 Dec 2026 12:58:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512317;
	bh=dp1Tj4UynuVjJ0SU6sb9z5B2qg0XGJz0wDkTlGhDWVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nYmaS8UyxOv7dCCXuEd8689tQrHVC8SXfaLND3hq36PdAkRQgr0r3xAT4MqzTqLzj
	 q2Y4ayBA6oRDZkM8VEdkQr4CRMitCXbIH74ABhunJC8PTQHaVPxzq6mN1pjkUgHUH0
	 pcN+xq90oNQH6W8o93kphysLUGhoKJbWZE6SkTba/g+cQR+5cizB7hFewMhdQ/XIC8
	 k4PS0C3R/A6gnK3YKPMayCJqOYwecr3vJvEKMBx/txgu2xRi5ntGym4x+N1yC21p5+
	 agBuXRyPIfIJA/OpWH7tnX5wa3gZWrpa1ZXqlXpbzo/KaasVvXHN6byoDP9mpACcF2
	 CmLZP7BFZQKRQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Luca Leonardo Scorcia <l.scorcia@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] Input: goodix - sync the irq controller while starting firmware
Date: Thu, 17 Dec 2026 07:58:35 -0500
Message-ID: <20261217125823.2695491-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217125823.2695491-1-sashal@kernel.org>
References: <2026121658-lagoon-thespian-837a@gregkh>
 <20261217125823.2695491-1-sashal@kernel.org>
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

