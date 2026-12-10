Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933503;
	b=2rTO4P9qq92GWr7WsDzYW4g+vyb2pOx2O0x4fPR/O5qQbhYexwMD3e3IKPOmukYCjddu
	 n9heRbPXrQeEVabvts41iytVa8w+y87Qq1AXDfGidJnI+NjFywFLVT+FqniKuqSZm9yQU
	 KfU0wpbxoBJ0rz2BLcD0N+keTzaLkdnfLpgs2U8bQFzw9lbDZzK28gDW8uny0dljzrQ5f
	 HF2w8kAdiwkgw5V9XOAwusl2XImM6N6TdLhNQet742vpsRHa3hhVTwydn7YyFH02/Ei0Y
	 b8zNZCrioZm7NlUIHPHXmSvjQs0aXLnGdbeYs4Z+5LHtZ5ZCsQCrrgBuo5ARrvRdexw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933503;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YNBwFvchNG7eWAq4FkieEr31OdGNid9vUfY/el7Ldtw=;
	b=e6gw5hDxwbVdOg4IjfwmM/Ulid63BsO+cxdGZm0LMOefS/C92fEWDS65SKp5GTEzG0f+
	 yZido4gmYNZGtZ5RE5n2oczUcjOnfyFod52zIYnsssncbQ1hkOvDrAZGvJLaHdN2IpTHL
	 02QYH1/nRVlT/XlVj4Z+8nb/rpPDVhICkUI/DbvJ1puAKXx8tRkHJr86WuPu26Hy4osye
	 3JwII1lIdUw3kMeMMfmUbwWx/StnT9LheyzTZbARuETn4gqUZuISNANTQkurFArkbMyNM
	 8Z5Di9oNFlkA1R8Zubr+13fbHygBhA86MbLTiuY5eSuVWHqOY3ZlakgFpArcJhCYnjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7NZPxbi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6298460A2614;
	Thu, 10 Dec 2026 20:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7NZPxbi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69E151F00936;
	Thu, 10 Dec 2026 20:11:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933503;
	bh=YNBwFvchNG7eWAq4FkieEr31OdGNid9vUfY/el7Ldtw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k7NZPxbiRFBJ8YPCZnAHv0ykbD1tuCRRJTVam5F6M4aydbgZFIB/8B7hqRzSQWAUF
	 mQ/VLFV3Zh9wcAjFiFV3Tl0cxp8LGJdvzktn/BMyB9Jier+jz/vT2CNJ9eD827q+HT
	 CF9aoE+aOMOYbwc0rlq8c+7fxpKtMZ/N6nyfp1JtWicqj5g+HKj+hESe3+X6KQzUZV
	 3ak3iPVOc8PvSg2EJj3mLeIGyiFki2/D55IHU1DmLNx/0vIFjUjJVlD4n75ubaI2Sc
	 T4h4AfBkDYOSH0ijOUV9pzNdqPf28ilpZjWEmRASA8xk30wdaEXtj/+oBjRLoYewNM
	 ic/iZt4XMAb1A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Joachim Eastwood <manabian@gmail.com>,
	NeilBrown <neil@brown.name>,
	Grant Erickson <marathon96@gmail.com>,
	Thierry Reding <thierry.reding@gmail.com>,
	Lokesh Vutla <lokeshvutla@ti.com>,
	linux-pwm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 3/5] pwm: omap-dmtimer: Propagate get_pwm_status() errors in apply()
Date: Thu, 10 Dec 2026 20:10:45 +0000
Message-ID: <20261210201114.3564859-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210201114.3564859-1-lee@kernel.org>
References: <20261210201114.3564859-1-lee@kernel.org>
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

omap->pdata->get_pwm_status() returns a signed int that can be a
negative error code on runtime PM failure or invalid timer cookie.
pwm_omap_dmtimer_is_enabled() and pwm_omap_dmtimer_polarity() store the
return value in an unsigned u32 and test OMAP_TIMER_CTRL_ST (BIT(0)) and
OMAP_TIMER_CTRL_SCPWM (BIT(7)), misinterpreting negative error codes
(such as -EINVAL or -EACCES) as an enabled or inverted timer.

Store the return value in a signed int and propagate negative error
codes through to pwm_omap_dmtimer_apply().

Fixes: 6b28fb6f3ca3 ("pwm: omap-dmtimer: Implement .apply callback")
Closes: https://sashiko.dev/#/bug/linux-f4782faa-466d-43a8-85d8-6d6181ee2243
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/pwm/pwm-omap-dmtimer.c | 54 +++++++++++++++++++++++++---------
 1 file changed, 40 insertions(+), 14 deletions(-)

diff --git a/drivers/pwm/pwm-omap-dmtimer.c b/drivers/pwm/pwm-omap-dmtimer.c
index 51830a87275c..08d444b3928e 100644
--- a/drivers/pwm/pwm-omap-dmtimer.c
+++ b/drivers/pwm/pwm-omap-dmtimer.c
@@ -107,13 +107,15 @@ static void pwm_omap_dmtimer_start(struct pwm_omap_dmtimer_chip *omap)
  * pwm_omap_dmtimer_is_enabled() -  Detect if the pwm is enabled.
  * @omap:	Pointer to pwm omap dm timer chip
  *
- * Return true if pwm is enabled else false.
+ * Return: 1 if pwm is enabled, 0 if disabled, or negative error code.
  */
-static bool pwm_omap_dmtimer_is_enabled(struct pwm_omap_dmtimer_chip *omap)
+static int pwm_omap_dmtimer_is_enabled(struct pwm_omap_dmtimer_chip *omap)
 {
-	u32 status;
+	int status;
 
 	status = omap->pdata->get_pwm_status(omap->dm_timer);
+	if (status < 0)
+		return status;
 
 	return !!(status & OMAP_TIMER_CTRL_ST);
 }
@@ -122,13 +124,15 @@ static bool pwm_omap_dmtimer_is_enabled(struct pwm_omap_dmtimer_chip *omap)
  * pwm_omap_dmtimer_polarity() -  Detect the polarity of pwm.
  * @omap:	Pointer to pwm omap dm timer chip
  *
- * Return the polarity of pwm.
+ * Return: Polarity of pwm, or negative error code.
  */
 static int pwm_omap_dmtimer_polarity(struct pwm_omap_dmtimer_chip *omap)
 {
-	u32 status;
+	int status;
 
 	status = omap->pdata->get_pwm_status(omap->dm_timer);
+	if (status < 0)
+		return status;
 
 	return !!(status & OMAP_TIMER_CTRL_SCPWM);
 }
@@ -237,16 +241,21 @@ static int pwm_omap_dmtimer_config(struct pwm_chip *chip,
  * @chip:	Pointer to PWM controller
  * @pwm:	Pointer to PWM channel
  * @polarity:	New pwm polarity to be set
+ *
+ * Return: 0 if successfully changed the polarity else appropriate error.
  */
-static void pwm_omap_dmtimer_set_polarity(struct pwm_chip *chip,
-					  struct pwm_device *pwm,
-					  enum pwm_polarity polarity)
+static int pwm_omap_dmtimer_set_polarity(struct pwm_chip *chip,
+					 struct pwm_device *pwm,
+					 enum pwm_polarity polarity)
 {
 	struct pwm_omap_dmtimer_chip *omap = to_pwm_omap_dmtimer_chip(chip);
-	bool enabled;
+	int enabled;
 
 	/* Disable the PWM before changing the polarity. */
 	enabled = pwm_omap_dmtimer_is_enabled(omap);
+	if (enabled < 0)
+		return enabled;
+
 	if (enabled)
 		omap->pdata->stop(omap->dm_timer);
 
@@ -257,6 +266,8 @@ static void pwm_omap_dmtimer_set_polarity(struct pwm_chip *chip,
 
 	if (enabled)
 		pwm_omap_dmtimer_start(omap);
+
+	return 0;
 }
 
 /**
@@ -272,22 +283,37 @@ static int pwm_omap_dmtimer_apply(struct pwm_chip *chip,
 				  const struct pwm_state *state)
 {
 	struct pwm_omap_dmtimer_chip *omap = to_pwm_omap_dmtimer_chip(chip);
-	int ret;
+	int enabled, polarity, ret;
 
-	if (pwm_omap_dmtimer_is_enabled(omap) && !state->enabled) {
+	enabled = pwm_omap_dmtimer_is_enabled(omap);
+	if (enabled < 0)
+		return enabled;
+
+	if (enabled && !state->enabled) {
 		omap->pdata->stop(omap->dm_timer);
 		return 0;
 	}
 
-	if (pwm_omap_dmtimer_polarity(omap) != state->polarity)
-		pwm_omap_dmtimer_set_polarity(chip, pwm, state->polarity);
+	polarity = pwm_omap_dmtimer_polarity(omap);
+	if (polarity < 0)
+		return polarity;
+
+	if (polarity != state->polarity) {
+		ret = pwm_omap_dmtimer_set_polarity(chip, pwm, state->polarity);
+		if (ret)
+			return ret;
+	}
 
 	ret = pwm_omap_dmtimer_config(chip, pwm, state->duty_cycle,
 				      state->period);
 	if (ret)
 		return ret;
 
-	if (!pwm_omap_dmtimer_is_enabled(omap) && state->enabled) {
+	enabled = pwm_omap_dmtimer_is_enabled(omap);
+	if (enabled < 0)
+		return enabled;
+
+	if (!enabled && state->enabled) {
 		omap->pdata->set_pwm(omap->dm_timer,
 				     state->polarity == PWM_POLARITY_INVERSED,
 				     true,
-- 
2.56.1.987.g2ec0ab4260-goog

