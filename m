Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845445;
	b=hi31WOl1625pOjXesMnFd0bWV3I+6PnehWTC9cvkhdw4SBfq8NYz1x0WGMHCPhQo34/+
	 qUTGWc2FG/Gw8Eh/h9fJTOCt04woMcc+b7uzfpwCEmR8oSgOt6sPahR4Hvqyuj4qEvaYk
	 rW5zhKC9kjTvpzX8fpZ0baDgmJSmQtTEik8Yjwh40xsIIi8tDY9AhD7ULBOCqFKnm0mO8
	 2PxQx29CJqPItJ/Rl/9ihPpGD4AdCBi/rAKM+v9tTMys9XG3mSwQMwCmtqYm/YwiOL54U
	 NjyNxnvfaV9TgPztdtIecIZ5iPQYDD08Oo6b2VsiD8gx17ITD0qbn+AGbhfHdNmwAPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845445;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=RYc7lRlOoBcO2mSwOXMiohdHtDqbMzZ4rV0uiBCGurU=;
	b=GXPTKp16bhWAINkAMb7mfGKviqdNr6g8grnOaKXO14fDQOyxz52WCORqRee6DcVrChBM
	 2CGZzNq+6CBpVL4Djj1McWL9ui9B2EEyB7DrFLvOvt8usxTMOQhExnjivjMp5ZmG60jls
	 9gdxFWgZnOFAUX6LQbLOZxcTwn3aCKX6e7p7xOjLcZI8NyFxO/32TV5sFqlclJmgzVH9r
	 Kezid9x2dbbzDLDyvFesNBGWPSZl/+tPAxV1m2Fh86u9WeXTqgfwxt1nTMYt2YkIG+ctI
	 qgGpRPfYypl2tc9nRjpQbrP9sufCmRgk7DC/yQjnKopLxpeF1d81dxx17g9sxst7Nig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=PuSDLDqT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
Received: from sender6-pp-e108.zoho.com (sender6-pp-e108.zoho.com [165.173.180.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F31A606A33A;
	Mon, 21 Dec 2026 09:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F31A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=PuSDLDqT
ARC-Seal: i=1; a=rsa-sha256; t=1797845381; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=PYIMjEwjTuQDUrrTrhSk/QQGyW1Ix4Chd+GioQXGmsi3lSku5aLI7g537k+HU7DjPf1D0AjyGluqmNefyjFU0DYSaEjmd3sSvzFc1EkyauZQt7HfFMx8VeZJ6RAJt7jTsh/CtAOntf/er1borWczI7uVNRS0/c2121Z1b6z/s6U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797845381; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=RYc7lRlOoBcO2mSwOXMiohdHtDqbMzZ4rV0uiBCGurU=; 
	b=PUIR6UFW4Pa4zQIU6ItEKYY78MMxA3tU3BfyEaW5DLAMoI2QHR+/kecaD8NlZfyqm5xnYPx+Stn4HBQIXSBp0OXWtTCbRIsOUrysWPVDK8YoYTdWny9Nvc7FNl1Cj7Hrt49Gx62CeUbYHylLtiJs/OQqM9rhiCmbdjK2oA95LXo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=PuSDLDqTvjPdCrR+O+GXVMMYxkfC42fu3OiY0lkkBungteh7zGFtGGrlyccce+5McZrSfQfW5euNXAe2NgpwkTWWt7osldx17fd3VzfBXtRapwrHnhwRHr1+oSUfjHe89JTrPPnDSDEi3ulNAv6tRC69mJ8/pFXMcFMmVrIZZw4=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=RYc7lRlOoBcO2mSwOXMiohdHtDqbMzZ4rV0uiBCGurU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797845380155403.6555860873242;
	Mon, 21 Dec 2026 01:29:40 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Guenter Roeck <linux@roeck-us.net>,
	Jean Delvare <jdelvare@suse.com>
Cc: linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Frank Crawford <frank@crawford.emu.id.au>,
	Brian Mak <brian@bmak.me>,
	stable@vger.kernel.org
Subject: [PATCH 1/9] hwmon: (it87) Restore start pwm value when leaving manual mode
Date: Mon, 21 Dec 2026 01:28:21 -0800
Message-ID: <20261221092829.1053733-2-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221092829.1053733-1-brian@bmak.me>
References: <20261221092829.1053733-1-brian@bmak.me>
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
X-ZohoMailClient: External

On chips with the newer automatic fan control, the start pwm value of the
fan curve and the manual duty cycle share a register. Setting a manual duty
cycle overwrites the start value. When switching back to automatic mode,
the last manual duty cycle is then used as the start value of the curve.

This was found while adding support for the IT8696E. A fan which was set to
full speed in manual mode kept running at full speed after switching back
to automatic mode.

Remember the start value while the channel is in manual mode, and write it
back when automatic mode is selected.

For the same reason, writing pwmN_auto_start in manual mode changes the
current fan speed, and reading it returns the manual duty cycle. Report the
remembered value instead, and apply a new value when automatic mode is
selected.

If a channel has been in manual mode since the driver was loaded, the start
value is not known, and the behavior does not change unless the user sets
pwmN_auto_start.

Fixes: 6229cdb23648 ("hwmon: (it87) Fix manual fan speed control on IT8721F")
Fixes: 2cbb9c370fe3 ("hwmon: (it87) Support automatic pwm control on newer chips")
Cc: stable@vger.kernel.org
Signed-off-by: Brian Mak <brian@bmak.me>
---
 drivers/hwmon/it87.c | 42 +++++++++++++++++++++++++++++++++++++-----
 1 file changed, 37 insertions(+), 5 deletions(-)

diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
index d0bfc8e3fa08..e72271800f7f 100644
--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -735,6 +735,7 @@ struct it87_data {
 
 	/* Automatic fan speed control registers */
 	u8 auto_pwm[NUM_AUTO_PWM][4];	/* [nr][3] is hard-coded */
+	u8 has_auto_start;	/* Bitfield, auto_pwm[nr][0] is known */
 	s8 auto_temp[NUM_AUTO_PWM][5];	/* [nr][0] is point1_temp_hyst */
 };
 
@@ -1035,9 +1036,17 @@ static void it87_update_pwm_ctrl(struct it87_data *data, int nr)
 		/*
 		 * 0: start pwm value (base + 3)
 		 * 1: pwm slope (base + 4, 1/8th pwm)
+		 *
+		 * The start pwm value and the manual duty cycle share a
+		 * register. In manual mode, keep the last known start value.
 		 */
-		data->auto_pwm[nr][0] =
-			it87_read_value(data, IT87_REG_AUTO_TEMP(nr, 3));
+		if (data->pwm_ctrl[nr] & 0x80) {
+			data->auto_pwm[nr][0] = data->pwm_duty[nr];
+			data->has_auto_start |= BIT(nr);
+		} else if (!(data->has_auto_start & BIT(nr))) {
+			/* Not known yet, use the manual duty cycle */
+			data->auto_pwm[nr][0] = data->pwm_duty[nr];
+		}
 		data->auto_pwm[nr][1] =
 			it87_read_value(data, IT87_REG_AUTO_TEMP(nr, 4));
 	}
@@ -1739,6 +1748,10 @@ static ssize_t set_pwm_enable(struct device *dev, struct device_attribute *attr,
 	if (err)
 		return err;
 
+	/* Get the start pwm value before it is overwritten in manual mode */
+	if (has_newer_autopwm(data))
+		it87_update_pwm_ctrl(data, nr);
+
 	if (val == 0) {
 		if (nr < 3 && has_fanctl_onoff(data)) {
 			int tmp;
@@ -1775,8 +1788,13 @@ static ssize_t set_pwm_enable(struct device *dev, struct device_attribute *attr,
 			ctrl = pwm_temp_map_set(data,
 						data->pwm_ctrl[nr] & ~0x80,
 						data->pwm_temp_map[nr]);
-			if (val != 1)
+			if (val != 1) {
 				ctrl |= 0x80;
+				/* Replace manual duty cycle with start value */
+				data->pwm_duty[nr] = data->auto_pwm[nr][0];
+				it87_write_value(data, IT87_REG_PWM_DUTY[nr],
+						 data->pwm_duty[nr]);
+			}
 		} else {
 			ctrl = val == 1 ? data->pwm_duty[nr] :
 				pwm_temp_map_set(data, 0x80,
@@ -1975,12 +1993,26 @@ static ssize_t set_auto_pwm(struct device *dev, struct device_attribute *attr,
 	if (err)
 		return err;
 
-	data->auto_pwm[nr][point] = pwm_to_reg(data, val);
+	/* Get the current mode, this can overwrite the start pwm value */
 	if (has_newer_autopwm(data))
+		it87_update_pwm_ctrl(data, nr);
+
+	data->auto_pwm[nr][point] = pwm_to_reg(data, val);
+	if (has_newer_autopwm(data)) {
+		data->has_auto_start |= BIT(nr);
+		/*
+		 * In manual mode, the register holds the duty cycle. Write
+		 * the start value when switching to automatic mode.
+		 */
+		if (!(data->pwm_ctrl[nr] & 0x80))
+			goto unlock;
+		data->pwm_duty[nr] = data->auto_pwm[nr][point];
 		regaddr = IT87_REG_AUTO_TEMP(nr, 3);
-	else
+	} else {
 		regaddr = IT87_REG_AUTO_PWM(nr, point);
+	}
 	it87_write_value(data, regaddr, data->auto_pwm[nr][point]);
+unlock:
 	it87_unlock(data);
 	return count;
 }
-- 
2.56.1

