Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041228;
	b=PCY7Pp+nDfJA+3gQitat9pHuwS23UMuc1gAupOBZznuOFbRRzo2Lanr6PixanEMd36cy
	 rJWuV5TBx1DoqK/hW4+C8rZUQPNU3gqfKaHHy93LYOTQcI2EeuBMqYYYFdwfNZNZZJU4G
	 6nj4sEaiBqVGK1iIPwQdV0sTQJM7k3+958GMYuaQHHQRU8MHVCnk2zJV1tRvyHdy+9NHK
	 vN0lWG602xfH6VLRrnH+eEP4ZlG3u+zmjgxdCUzBvAH3v89O6l/XjvFk5rFEsziguKwgP
	 xMUtdpFdI1e8wr1QhEy51RMDpYvDrHVO5AglrmuGSrLp+97hJIJv1GgBxvTSjNeHvPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ewjTcMo75OQ+WLIDU6Y2p7kLCmagqtdmZ9ktinuyqHw=;
	b=DV15W5zAwspDilwDSIvEzjw1qevC4bNZw+/mmN93RYfL1+FERGsFBra/4TCKGpMqHR7j
	 jebUo6HiOBJvDuOKRtfDyqpUXscxOngxoRHZqAODt052/jR1rFD8JZ3Pxp7JUdGHN5e6Q
	 UqdAPWQJaiteSTV41OMbaYpmnr1T3f52/2w2V8CL7fBg8Fp7B3Ya6U8AaYcACOLf46/Ha
	 eqivW1OXagUgTsHffF9Dw0ofTwbsc4tWlY73TNKPT8n6V/WAGbmox4rgopdNUwb4ibjMo
	 XJIdKJlOJvgwFHcMZ3/HVtK7yFk1vi06J4bC5/1Ag7A764bOWYIoHW/yRd3X/jaWcPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tt4jS5rL;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD8C606A325
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 02:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DD8C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tt4jS5rL
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f07a960666so14276375ad.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 18:07:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797041228; x=1797646028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ewjTcMo75OQ+WLIDU6Y2p7kLCmagqtdmZ9ktinuyqHw=;
        b=tt4jS5rLCHyIDX5d+mSGTcG8pPVxQks6debX1kzjuKCY3UejjOLPWHVDeq0xJd34Ob
         xtYmH17woligQqRA5P2AnbR/3krwC1yoiS7A16XTkNijhVdWJYbVu4jlOIGhLh4RovwR
         ZS46ECR+9rgRY4kNqwFx0Rl7yAqnNYnz8iX575THJoE/rmWuqQgVQBtEHkCwr2pT5QU2
         7xBttKr8A66cOgOjr9DigEXQm/UZn91UXPpDrGt5wtT4ZNKCAUFPsmA5Z1+cislQMIwj
         YoDsB3fqel+SZtkW+NgIVJChXCVS/9zb2tqDxrAoAivrwoQwJ58dljJztDwHtlZ2Gg98
         +13Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797041228; x=1797646028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ewjTcMo75OQ+WLIDU6Y2p7kLCmagqtdmZ9ktinuyqHw=;
        b=sEgRkJVdl1mXE1DAmCnLwW8TWT0buxDypy8v5CNmxMEyuHvvBsksVDs81nft0rMNcN
         H6JPzU01xL8m/vsn0mt88suKDv9BC8WarHcH7WV+wNMdtxg2td6W9TmaNm+dB4YzklVC
         uhIlHcIT+7WM4/ZStHJwdZ+7gEeYjm/f6dp4yN3Gvk3hAiAfqdyv3/Nf5jOSuYHi9Vro
         l7KyOmZG1x6whuEFH+OcsQVPqs/8yq8CkR1gBB1Qimz87sD3Dc0OGKwW5+2MDrMcCcLL
         /cFEQ8NoRYO1jPGoYI2Vr09x2StTzGikYP0BW938zomQG1BFeQLd26QZR4jNyFUnZSvl
         XPKA==
X-Forwarded-Encrypted: i=1; AL+hErHxttJyzJmql0XjP1uJR5G9YSpi3OMCxUL6bado02mdmmPGfqNOjrq7ebRsSigoTLb99VMcLvI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHn9xMAldq68x7FuAciPRTG/h2QBiMw1zBQIjw67RTr0/QJZkX5
	Usu+MZbhwT20jtmjqpFVy8Yvi/KdEYIFD5Tw2eoE5sXaG8NIc+0uZfKX
X-Gm-Gg: AZFdTZeF7JMXsn4u2K4+Un9Q7KH6hILXmTIdTKxE/WVew+gKLvqNn4msZG7Y/oJwkxM
	dUgaZRaWfL/toClvr1yteC3+ntuiPT6wkR+tTwr9nkB37fFSeVKG8mkEUi8M0cRSoEcXd3I0PK7
	QEjJK81cZbPVN8L9b8xe/9ERHmue64B7DkcQ2otsrIYu6IhUPhTCcWTbOkF2adwa8bTjEfy/QxS
	a+sG8vFdtwlWcDtsAxy3rtzj/gM+5i0PpvNnKryWOeZqff7+63SyJS+ChfOV2p3sCP5CCoYL3BA
	IV9Vq70I0rvvm5Aa9HqeTWL6OWhg/HYgmS6z9FOrUYtSn/3AnAP7Duouvhu3S+3Wx3Xhf3hoFCG
	+hJOu8FKuuPpqyusWgbmqiOtvGlIssdWlwuFlt0kOym3icEfNwLCEdhz+E8iPuA7DPsHMomnFtt
	X6U8trP2DzLl8L9yzR8/UH/TJioLhAd0CRprrWWi3jy3RBLP0Zk2D4qPTEQIc5oYQsuRW4o2/9s
	hp65rEpl7Fa75LYdmEjaetDl7V1Wls7ITY99bvalKtPiLG8HexzMyRh6+ZtIDZMQq5RsV1QLmeB
	l0Hg3LMvC6gECO0+pYw9wkVUoNV+7q1b0xsP4C1Wj5oP3bzYsXDpQrIbn03uRXVHqsSrwRH+FuK
	wwCu3I20UCppXvThsJvpX4NErtT0XVZUVt7GEG6UyrzFhZbULwV+d3H4vjcozgXoX3kM/Eb766G
	EdqAV/K8gF93u1igK/2wIxveOdaGhDBhh3Iq8mUBz1lZfiByfJitwZM1S9+mQ=
X-Received: by 2002:a17:902:da88:b0:2ef:d54b:fb64 with SMTP id d9443c01a7336-2f47ba0d740mr41614145ad.47.1797041227531;
        Fri, 11 Dec 2026 18:07:07 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9760e5sm28989415ad.12.2026.12.11.18.07.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:07:07 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Timur Tabi <timur@freescale.com>
Cc: linux-watchdog@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v1 1/5] watchdog: booke_wdt: do not reset 4xx boards when stopping the watchdog
Date: Fri, 11 Dec 2026 18:06:48 -0800
Message-ID: <20261212020652.777628-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212020652.777628-1-rosenp@gmail.com>
References: <20261212020652.777628-1-rosenp@gmail.com>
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

TCR[WRC] cannot be cleared once it is set, so booke_wdt_stop() "disables"
the watchdog by setting its period to 0. On e500 that selects the most
significant time base bit, which practically never toggles. On 4xx, WP 0
is the shortest period, 2^21 time base clocks, 2.6 ms on an 800 MHz
APM82181. Stopping the watchdog therefore resets the board right away.

On a Meraki MX60 (APM82181), a magic close from userspace

  ubus call system watchdog '{"magicclose": true, "stop": true}'

resets the board at once, and TSR[WRS] reports a chip reset forced by the
watchdog after the reboot.

The 4xx watchdog cannot be stopped once it is started. Leave it running
and set WDOG_HW_RUNNING, so the watchdog core keeps pinging it.

Fixes: fbdd7144cead ("powerpc/watchdog: Allow the Book-E driver to be compiled as a module")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/booke_wdt.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 1224d1737e87..b3e889b6c959 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -154,8 +154,9 @@ static void __booke_wdt_enable(void *data)
  *
  * This function is called on each CPU.  It disables the watchdog on that CPU.
  *
- * TCR[WRC] cannot be changed once it has been set to non-zero, but we can
- * effectively disable the watchdog by setting its period to the maximum value.
+ * TCR[WRC] cannot be changed once it has been set to non-zero, but on e500
+ * we can effectively disable the watchdog by setting its period to the
+ * maximum value, which is period 0.
  */
 static void __booke_wdt_disable(void *data)
 {
@@ -180,6 +181,17 @@ static int booke_wdt_start(struct watchdog_device *wdog)
 
 static int booke_wdt_stop(struct watchdog_device *wdog)
 {
+	/*
+	 * On 4xx, period 0 is the shortest period (2^21 time base clocks), so
+	 * the disable sequence resets the board within milliseconds. The
+	 * watchdog cannot be stopped there once TCR[WRC] is set: keep it
+	 * running and let the watchdog core ping it.
+	 */
+	if (!IS_ENABLED(CONFIG_PPC_E500)) {
+		set_bit(WDOG_HW_RUNNING, &wdog->status);
+		return 0;
+	}
+
 	on_each_cpu(__booke_wdt_disable, NULL, 0);
 	pr_debug("watchdog disabled\n");
 
-- 
2.56.1

