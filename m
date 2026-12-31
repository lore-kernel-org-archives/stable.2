Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749093;
	b=aI5IIR8f5R7b6WYN6mw34/8YNuvSxR4rG+awZhbys0u60zyXKrQqcmyQxMtIzifrkXwA
	 Z2tqXsYppE4oPmCU+4yfPwcxGNFP2ZYjwsZP3y4I5EEyCwnjbrmxlqb42AT9K9pEMoDy/
	 G9M8NVjggX43hPOzgKyLGjuuqsYyGoy1GHbnec7L1ThM3Qc7OaU7cvq/w0f/ivdia/15/
	 aghx6sw4tdAzqkjNlAsJY38xRpP6zyipiM5VfTw8zXhHYSGdLmj26U42yBVcsJ6W8pf//
	 /ok3QjdrcpxfDL2I2hAwk9XPaa3eXfgHlV+Dnqon2uooPJbsVtrwK/PXH3GkDnbizoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vn/gvZrO317QU3m/vBdE/V71kLrEv9CYVxS6e6r6bD0=;
	b=VxRKufdvlXTAT7xaFlbu4wkNoQVjSrtYBA7mTmdWOUawnCrimYL3WBOgChuIcsLXb3Cz
	 JhBjV5NthUUy2RC9rOJpoagUa/aVjAsoTHWOH3Yq01f0gLgSyNrmSCw0UZoyLpE9iwU7b
	 TipPdTOdiswRBHbraIb36sFpDzxjVv0lWH7nu6ifbIl9I5XuA6jkdCaKA1YaPwQpokNeu
	 yhcUTOZiir/Mr58usEp2XA8Vs7Ms8RGDbQiQXwt45Zp9oKK3p+hYXQCpjc/5DpTvzUaFF
	 Zy2ubdt35zAD91pDP5Usl1FAHNuq2JQsEPsGgp7e8l4Rb0u943cqCdAIb1WfTT0q9RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zDCfUa5J;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78AED606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78AED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zDCfUa5J
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-15ea896ddc8so10057752c88.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:31:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749093; x=1799353893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vn/gvZrO317QU3m/vBdE/V71kLrEv9CYVxS6e6r6bD0=;
        b=zDCfUa5JnXMOMthb4DKdo0BVhG4GFW0VC0qdYhYiS6l+wV3yeT+lsY/6u1P0q3pJpp
         8jsp1JkqQT27h/4i2C/WxqvrENxvpQlL82EK2ZTDw23wn196+GeZ/60eAyGDyAf9dtGQ
         Xvl6EzsJMOi0yUanUeHk8PWM8xojC49tlCOd77H7oY8BGWA5hgbzzehtjEIubpPXyPY8
         MSdK1UaRJRwfxXy3fu0yLCsc+va8eXbS4ehARMptNt2RvV8lk8YeOuP/lycc4m/8Ah4l
         o0QSfS4Kk3iSIk1cVf0npGIE8IYpZY52hcAGMiTMnbByfjSkgi16UKn4efchfceZDTKu
         OqZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749093; x=1799353893;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vn/gvZrO317QU3m/vBdE/V71kLrEv9CYVxS6e6r6bD0=;
        b=ifwyqUZsYOaUpG7F8yyRyATAeQtjPKBYCS4supasP/QjO9VS3SSiV6xAXAPIEZogiv
         8kww7WSfVnrJfguNRUFImb5OXejcC0ju63/X7rMSQPUv8/NlF+4untl/uObBl1yOxMwr
         zHIE/GiKORC9aGmEAPPlhKo0pWapRoJvaGP5CcEjVf9ITpmJWo0Y+Sc5RdsT7dM0QEPy
         ngrLXXGy7PQQRx/5UBLicU3KjkboONPZGkt/iZYxOthzEZpGPx3NHWS3zq/lJ8b985D/
         2iMgAPYPl8zSXEKohq0ZEr6Mu2BSRttVvacR0GhcaHY/HHAkOEK2kiV5qTx+FVEzT1ii
         6sNQ==
X-Forwarded-Encrypted: i=1; AL+hErEflhBJS2CjIE2W0UIarRz4suWmwVNPkyqiG7IGcUg1G9/2p3r3ojg2xyadaK2Z17Upc6qdZRM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOnrr14gLHTf4Ab30cZOdDQ9k3zLKZ8UGcDWUb/qileNmfWoLw
	rUho9IiKZUDmrU7Y/h5msCWXc/kqhntbKpvIN4I5sIg6veVkyOHgzElv
X-Gm-Gg: AZFdTZcGI+HcAzvQkphA9LtdAMiSmyheaZSRX3xj5Ew9lXJfQR+zjTgE6W2i0pmUH7m
	I2qXrMqOg8iVhYp0gt8d3o+NBffYYeL4DTB3lCG0WeFfIm1Lflsx5T7rRwsY7RqiP4nkl3Pldn9
	vm6ikBEHdM4V56pIOGlH0hzAAvguVNwVJ31XOrQBmScN03N18Q3bqhU5Y1Zlc3kq0ew7g/7jT5y
	fEd9dXZT3uH/Cv1vQF/PwPPGTKI9s6QEiaTNYEDVl0cOax2BI32hIwqYc+2eXdpYK2LT3SO1nqR
	LFOQgG4DsVlPSwUroCwVRwN6nwvL2+hBiN3z3Xjk8UYxgWCagdgkn6hSoRhtMGdrWCMLQhlPMph
	S+bH4zVMAZZH1IOqx+7jRGg2gYFKrDVGa7wuY9/OHCZrNLSeQ0eLS9H/G1UUOM1LkMK5n+fUOus
	XMsOcd7b1gK7zd0pH6zbW1LST8v4Jp2e42aYmyd/Nrf3d6c6Z6mkmHt4uMMS0OCuPwTwV/LkqU6
	zNz4yj42MuhiKudk+7M7QOkHKhvd5KA3n95+0dmtmF5zZqungm9L1YE8jg88+rCZW/EPWzbwhO2
	hkb4ZGQ+i+9OVrhWpW3wpQd7D61kUlZx2MQ=
X-Received: by 2002:a05:701a:8144:20b0:1b5:4401:9d69 with SMTP id a92af1059eb24-1c9b874dbe0mr26617756c88.25.1798749092616;
        Thu, 31 Dec 2026 12:31:32 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm122351752c88.8.2026.12.31.12.31.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:32 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Corey Minyard <corey@minyard.net>
Cc: openipmi-developer@lists.sourceforge.net,
	stable@vger.kernel.org
Subject: [PATCH] ipmi: ssif_bmc: stop I2C slave before cancelling timer
Date: Fri,  1 Jan 2027 04:31:28 +0800
Message-ID: <20261231203128.3228524-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

ssif_bmc_remove() calls timer_delete_sync() before i2c_slave_unregister().
A concurrent I2C STOP callback can re-arm response_timer through
handle_request() after the delete, so the timer fires after ssif_bmc_ctx
is freed.  Also, the timer may never have been initialized if no request
arrived.

Unregister the I2C slave first, then shut down the timer if it was
initialized.

Fixes: 7fc3e2546cf3 ("ipmi: ssif_bmc: cancel response timer on remove")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/char/ipmi/ssif_bmc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/char/ipmi/ssif_bmc.c b/drivers/char/ipmi/ssif_bmc.c
index 83037fb..c77601d 100644
--- a/drivers/char/ipmi/ssif_bmc.c
+++ b/drivers/char/ipmi/ssif_bmc.c
@@ -873,8 +873,9 @@ static void ssif_bmc_remove(struct i2c_client *client)
 {
 	struct ssif_bmc_ctx *ssif_bmc = i2c_get_clientdata(client);
 
-	timer_delete_sync(&ssif_bmc->response_timer);
 	i2c_slave_unregister(client);
+	if (ssif_bmc->response_timer_inited)
+		timer_shutdown_sync(&ssif_bmc->response_timer);
 	misc_deregister(&ssif_bmc->miscdev);
 }
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

