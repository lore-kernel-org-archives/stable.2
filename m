Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797891430;
	b=m0+6cI7bAXYlUb4BLCN68ZHJJL7Dm5WHwo7Ylwy8YAXhhzUDxQYXTHWuM8ZVMGW/YzyJ
	 ii6xj5T5nKNXeHcR4V9f4Aahg4wOYTEgRqXWYIRE7QdczG3NvCZee3abdtpHDhL3kydGw
	 8zMEqe5Ee825/UbY7RJWTsEfMG+zidvE5HbGqwezwShF2yPJCn8dKEhsieViRwWAGVYIk
	 2CUPGz20gZp/GUkTAjQsUUbfleD1xNaOSUKE7psHNHxCwXIOwhKFwW5FKvbhWjqipShDq
	 eEYT5CQ2+fZFkLn7UsC1+QvWheb9lTnFj+4/nNSY+ZX8zHUY7LGJTgf7SfrFKC2MOpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891430;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=RYc7lRlOoBcO2mSwOXMiohdHtDqbMzZ4rV0uiBCGurU=;
	b=xkh3F5uN354rGeXRZ2x2LIcqT5CAyvHP85JWMVf94t+l1StV4l9LOYFo4qURSTqggN26
	 rH1Q4bD6EGjt+HH7dWNhNR6a7+PrWCt6rHsi0jhhD5Skr9wVftomLr3fr1ZE/KTh/2F0k
	 fAJIykObbckOarNRBWQCQuD1RDnvlLc6QRx8vrzxkwKN5FpY4k2CVdwWZREjF3rF/mOAM
	 qjLGj7DePbi4vtbkqmJJbKjImutKpPNKgXgshvcMT5RFZywYNT7yRsB3OZd4NXZLZfXAj
	 kSDTlWYwHNNH3+t68157esNkY4jTqfLgOBGkuNeCHLdzfT+nzKNsFmnXor7TTEKAq7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=EQNP1qzE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.119
Received: from sender6-pp-f119.zoho.com (sender6-pp-f119.zoho.com [165.173.180.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E74606A31A;
	Mon, 21 Dec 2026 22:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E74606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=EQNP1qzE
ARC-Seal: i=1; a=rsa-sha256; t=1797891365; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=ZC+pTVOg3qb6mk4kcMkQQaE3Zxb6z0cl1hsD5pB0ocJnTE8zRYHA5dmXTnCQkFJSxBoFns15Wr1GwxIiyHB8cCndRZcVDsTPIChPqBZe9hPyTVL52jkq1WYdVvBWLrjrH7ytCjRwyd57P10dX2hM49TS4rCTTIbsigyL92Mq4Yc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797891365; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=RYc7lRlOoBcO2mSwOXMiohdHtDqbMzZ4rV0uiBCGurU=; 
	b=dsicGAjSJEeI6kcNgFLJgzbf+0293V6ehtey31o6kk3+9awcuA0H230gNjeRrKv+vHbBpq0nyOUH6r0QPq78nC2tFbtVy1OAcVUezIhxSRjX7rJcmc5UUhBdp7hGvtxi+9K82nZPfZAswEgaShGYi1XHG2QfdnPf4vs+NDkAwJo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=EQNP1qzE0x1Xp6sc11YpswHthm5Y0oPCvaseQr5QOeqcmbdnpLdU/PWXg80fhkxZPl3RT2WzV9KwKYBXRfqtDBqnOnuwC27poPVD/0NdgVq67nnJgo1VfDoLz4ZdsGeyQsetECc2OJNTBfm7sQIKNzNR9A85Oyp4RgY9f2J595A=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=RYc7lRlOoBcO2mSwOXMiohdHtDqbMzZ4rV0uiBCGurU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797891364623686.441061690848;
	Mon, 21 Dec 2026 14:16:04 -0800 (PST)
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
Subject: [PATCH v2 1/9] hwmon: (it87) Restore start pwm value when leaving manual mode
Date: Mon, 21 Dec 2026 14:15:34 -0800
Message-ID: <20261221221542.12374-2-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221221542.12374-1-brian@bmak.me>
References: <20261221221542.12374-1-brian@bmak.me>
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

