Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798057857;
	b=oZvsL/tM2jPaePQubWTHRAnveRsjQOaN2sXJm6ih49RmvoinSMun9osEtaC03I/LW55f
	 BOCnMiwgHti99blIn9+yjZeANXoPlGvN/qGIfnRnq0USbfqisUDy5ctV0BntQExjpNJDb
	 Lx7aCgzTIzf0PCjwrNIjO6V85atSndbg584xvZoBbTL53xO3iEhutKXAwy1od8nAUYZYV
	 I9SZRwKoCDZZl/jKRL0DZiwi+BTb2eeFvlPgSTy/HIgB6Smf91S4+ojyWy1tEnyOipktn
	 gQ8uTvvcw8tMJAy95QDP45+6JkokRAe4ejDb+qMPuU8iAGZFWZwLK7RwpZwTbj7D6FQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057857;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=/m4e5ueT1cCK47fwqrBYsBwm6B6ihXY2jkzQES/8HVw=;
	b=Gb3FzHi5dgFzbY0Slj1Xelc+jhnsDu9Xxj4+766P6R89Ww6OkFujs5eR4g9tjsSQ0kLg
	 j5rpt3Xa8/WjYbazvzrExOBkhG2zShNiPG4OlJlSMOo8tL4EoDWbUGozPcosxy2tj7ST8
	 xEum0zA2s6K81pDEAT1i7SI92oP/n4QOs30ijNgZ9WcFGNS76T38pZo/WNR/Gzu/5dE0U
	 X9WB/XA6WypegKiAx8EjQ+uVvFz3mMXlelc/Qnj3RLOFcdsnJ2eh7Gqpo2kZ0LQD0S0Zy
	 jQocFBU/zptj/Vzu2Hdt5StIT9Hv/WxQdMYdW32vaQPcLpirxJSt6sqaDLymyHprhgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=OJ1ubWTR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.109
Received: from sender5-pp-e109.zoho.com (sender5-pp-e109.zoho.com [165.173.182.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57745606A31A;
	Wed, 23 Dec 2026 20:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57745606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=OJ1ubWTR
ARC-Seal: i=1; a=rsa-sha256; t=1798057818; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=ahWdjXhVu1MdnA4W4MugQRSNuJ8xqQlojQB5+V51oDJEX54WyDbx+f4V3Y43ehZxR/HuLQqmxRmhBVvrwEqVvCjwFE4i984gDfzmESo+uEAib2DoU5qP1iktLYhtDyZ/W+aE5cMlUmAzyCMAJzOckJO58MyGmQZaizr90zjM9tg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798057818; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=/m4e5ueT1cCK47fwqrBYsBwm6B6ihXY2jkzQES/8HVw=; 
	b=cUoF7JB8/PimZTlU90RTlUGwXgs+KAVGQ8fxEivRyFgIml7ZYNpDfb93UwB7BrzjpfdApvRSp0CCrhqzKO+KiX/OW6vSWVdvg3AjdSbf0L9FOqi1E1iOifRTk3u9UkFIr7XvZAi/MLbRytcG3zSuTVBxosMCYKnwCrGnqInUfn0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=OJ1ubWTRP6Vt4eZemHKtMqyYbnuFcluwAYW1EqTuq9bLUFmGs22ozg+WM0HmUvVKrdhwkt7/fyJ+LG76OoTlUG+G/Zl5s9GkMhmDVQJJj3Ld87H2ZJfE+V7DyC3O8+6CM1q3cqbTpMrFjcJqgtg2tnWdtLF2Af9IV0jXx5ahGyQ=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=/m4e5ueT1cCK47fwqrBYsBwm6B6ihXY2jkzQES/8HVw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798057817615786.6617001121447;
	Wed, 23 Dec 2026 12:30:17 -0800 (PST)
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
Subject: [PATCH v3 1/9] hwmon: (it87) Restore start pwm value when leaving manual mode
Date: Wed, 23 Dec 2026 12:29:14 -0800
Message-ID: <20261223202922.1968227-2-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223202922.1968227-1-brian@bmak.me>
References: <20261223202922.1968227-1-brian@bmak.me>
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
 drivers/hwmon/it87.c | 41 ++++++++++++++++++++++++++++++++++++-----
 1 file changed, 36 insertions(+), 5 deletions(-)

diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
index d0bfc8e3fa08..f05fbc8e2f3d 100644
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
@@ -1775,8 +1788,12 @@ static ssize_t set_pwm_enable(struct device *dev, struct device_attribute *attr,
 			ctrl = pwm_temp_map_set(data,
 						data->pwm_ctrl[nr] & ~0x80,
 						data->pwm_temp_map[nr]);
-			if (val != 1)
+			if (val != 1) {
 				ctrl |= 0x80;
+				/* Replace manual duty cycle with start value */
+				it87_write_value(data, IT87_REG_PWM_DUTY[nr],
+						 data->auto_pwm[nr][0]);
+			}
 		} else {
 			ctrl = val == 1 ? data->pwm_duty[nr] :
 				pwm_temp_map_set(data, 0x80,
@@ -1975,12 +1992,26 @@ static ssize_t set_auto_pwm(struct device *dev, struct device_attribute *attr,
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

