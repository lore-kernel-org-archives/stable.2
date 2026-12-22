Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935189;
	b=U0dG5K/AHgrW0PPO3WS6exm6roYrVzl1EP/R4Zd90Hw2vTrr4PVZ7j7zwDzhnhMrcoZR
	 PBG7srZJ7rHG4Wk5tJOgSkEDQayX3bndUeqfTyPDDzVmhWTnHCTE+BOO6M3bQzbqKe0g6
	 Qeg72IjTKWC2jzriTmpz87676G2H9U/0NnvfYMvx9MZuI+OMCLpD+mTbWA01tII9XsBj3
	 Ol0oG/WoRqSP5l7DkrVGuYMjAv0TM+4NJ/Ki5LTVCPnMsCAhqDIyFaKw5Z8kwYeyETvX5
	 qOvvHnHWUTJcyrSAGMkbIGA8xW2M1qEExgfTGE7gbJ0uvjGSEADgq1Y5hPErNw+UQ5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a1aBA82nSxaaW+CdkY8bs6xcOUJNfypvTtJVk+EOYIw=;
	b=qxzzH/e+VZej48cGOI/cZj6d2A+/rXzBNBRPP+URUAd1MaypHC73JLMwz1tOx5J3/tJt
	 hFj0e6aF5Q2+eA3y4fEe0SdsdLXvuvcDOtjTiDH/dzoHkPS9cM6PipdrCDRVzf953I864
	 CEXQlO011juHjSyUHv2UFSj/G1VZ4/xJZBoKpfuibZyHFlehSS6fzuX8RY7agfW7NAt7A
	 KRrBHeaZRH+lcqt0k/UR9NTEKR6pN88mr+3jnMadWdvsTfcjUAgz0N/FOd/vx1EkqqP26
	 rXRst8pRvAr5B6xtYYUwR17goduTdI3nMZ8TPA1/xwdVyCjA+AAZkIZAtTADCrhUvRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UoO8HqVW;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF6D606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 10:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAF6D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UoO8HqVW
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce3f051738eso409744a12.2
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 02:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935187; x=1798539987; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a1aBA82nSxaaW+CdkY8bs6xcOUJNfypvTtJVk+EOYIw=;
        b=UoO8HqVWXeNFKf5UDLnghVvqMSUKFCuSfyfi020gVRTXIU+AscFrfQJYj3vAbg5wFW
         gWJIPnKf8HEiq/uNI/II/rLBiNceFFDfcdz19OPnpbERWk3VE5awoI8OAqVwd1cWwQRc
         Fq6SW2hG7yuV8YkqWJMw/1SwlQmAIVz1NK9/E59629NosyGcDl3Nne8TMpa6so2rjrYv
         kCGaA2JMo6Eb9SxYoYwDXfgsrq8GSmfyuIL9nINT0bQiBzQc5V6HrRGx9y55ghf/OR69
         qfQ+MkRo5KbqIun9hUWueHUctL3peDFeoYDL8Isrq6DPvTCo72QcM/5PSHVTbZGGf1ZK
         4ejg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935187; x=1798539987;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a1aBA82nSxaaW+CdkY8bs6xcOUJNfypvTtJVk+EOYIw=;
        b=sNN6jrvLrbo2e2wwqhGwJ2uKlHQdd9mCnGG7U1+WMCFeOEpk0QVVo9WJIvl6zhp+Mw
         xPpYstYJvPBqtGDFKFg6+Gt0Zff3BCgGwLz7/1w2MPDlMabivXz93YPAN4Lbhdo3mrKd
         ZPNlgC2qrqD5t/roxcI77HZ8vG8A0cm1Ojs6LIo2VCCmXmBx05rJD98B2OllgHlO7Ib4
         Lq9yG4Cvw69eGCHVV/Y8s49N9esJakT3p0Fej1CTaLPNH8z9gZxX/wxIRve7HSWzZpia
         IBBL83i33J5UYZU+aznzpFtJrwPJ4LK/S5QjvQXadnbZ9aw0TweaqriDeUkbKmaDD8/w
         EThQ==
X-Forwarded-Encrypted: i=1; AL+hErF0P+aOcBMa++rDXnB3YEb6HER93yaUhoN7dRXiA3YMoHrTnc48VG8bRWRGkgiUtzdGAVR8DwQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvRCy8iF+KPSi1C3eP544eeulUI+L0hKahVO3Zhrqollo7dWcV
	TOVU82UF+eRTa5E9GU4sayp0Fs2WLLaH3v8v9TePr4HlQ0S87TPee2I1BWP/
X-Gm-Gg: AZFdTZf5gzQysLMTmueTj5liQ1kylXVfl7eCexZFmcnSeaVod6O7RutKU/HqBMl1XN7
	aVY6OOhAoelgjwJ90sV/hKJhDpk3+TwvcH7DH3/WDeeiprroI7pH3TncGhzYRBz57EF5B5Q3Q4R
	ixOuNEUlqmiu6kJ9IAFTrjrIXTAjvpMUniHWGMON9k7eeaQTtA2gqJxt9OK5nz2e9qK3K7PRNyU
	U8ZFr7aGBlvvA4oAKZzHm1gQ0QwHHAE5pAdyO3+vGI1bFbbjo/dZikzvgJyRL2iONSITJo38KUb
	vIWEvnJqczfjTxZ0iaZ1AEETKI/w9udEYDbqPhjTOjyjolBfdu+f9KL5v8D3UDhTWdZZuFOdyHU
	b1rlT3h+OEq2p8LOxwAoWVurn8dDRL/h+EPs+89q355XeOArxjaA3EORj46mxWuedkrZlAuoXze
	1G0YCWqp/COMf7ogfbkYleZTlia3DthciShXbpNydCjTpbV1BPPzvZwFSaMQG746RJ4SDP9YbMM
	kr/G0+QvoAwyMpu0FQuE+4eMPuCz8fqCe/fOJmdyipms9RW03H2ZpAajYGt+aHqKMYSDmDH+tLv
	ymgZov/grS7zgfX0kGXUbgEDzTlgnhnSGNdClkLlFXtjiy5skLDo5jTU+Ok4mf4ZyeXVNPAduxm
	tYqffzmgKeXzo2xLzzKPBFXtqidV0AE4A
X-Received: by 2002:a17:90a:e7d0:b0:3b9:b5d0:5eca with SMTP id 98e67ed59e1d1-3bbbbad05e1mr1358991a91.60.1797935187105;
        Tue, 22 Dec 2026 02:26:27 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:2dc7:b03b:1671:e534])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm14927042a91.12.2026.12.22.02.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:26:26 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Maximilian Luz <luzmaximilian@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] platform/surface: aggregator: Unregister platform hub device on remove
Date: Tue, 22 Dec 2026 18:26:21 +0800
Message-ID: <rc-900-20261201-vc-479-3e62a7b3ea7c@gmail.com>
X-Mailer: git-send-email 2.50.1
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

On DT systems, ssam_serial_hub_probe() registers the
"surface_aggregator_platform_hub" platform device but does not keep a
pointer to it, and neither ssam_serial_hub_remove() nor the module exit
path unregisters it. The device stays registered after the serdev is
unbound, so when root rebinds the serdev or reloads the module, the next
probe fails to register the same device name with -EEXIST, and the
driver cannot bind again until reboot.

Keep the pointer in a static variable, as only one controller can be set
up at a time, and unregister the hub device in ssam_serial_hub_remove().

Fixes: b27622f13172 ("platform/surface: Add OF support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_ACPI=y, CONFIG_OF=y, CONFIG_SERIAL_DEV_BUS=y, CONFIG_SURFACE_AGGREGATOR=y (object only, no new warnings).
Not runtime-tested.
Trigger: on a DT-booted Surface, root unbinds and rebinds the surface_serial_hub serdev or reloads surface_aggregator.
Found by our LLM-integrated static analysis tool under development.

 drivers/platform/surface/aggregator/core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/platform/surface/aggregator/core.c b/drivers/platform/surface/aggregator/core.c
index 43d5988fb964..69b516312e25 100644
--- a/drivers/platform/surface/aggregator/core.c
+++ b/drivers/platform/surface/aggregator/core.c
@@ -634,6 +634,9 @@ static const struct acpi_gpio_mapping ssam_acpi_gpios[] = {
 	{ },
 };
 
+/* Platform hub device registered by probe on DT systems. */
+static struct platform_device *ssam_platform_hub_pdev;
+
 static int ssam_serial_hub_probe(struct serdev_device *serdev)
 {
 	struct device *dev = &serdev->dev;
@@ -749,6 +752,8 @@ static int ssam_serial_hub_probe(struct serdev_device *serdev)
 		if (IS_ERR(ph_pdev))
 			return dev_err_probe(dev, PTR_ERR(ph_pdev),
 					     "Failed to register the platform hub driver\n");
+
+		ssam_platform_hub_pdev = ph_pdev;
 	}
 
 	if (ssh)
@@ -778,6 +783,10 @@ static void ssam_serial_hub_remove(struct serdev_device *serdev)
 	struct ssam_controller *ctrl = serdev_device_get_drvdata(serdev);
 	int status;
 
+	/* Remove the platform hub device registered by probe on DT systems. */
+	platform_device_unregister(ssam_platform_hub_pdev);
+	ssam_platform_hub_pdev = NULL;
+
 	/* Clear static reference so that no one else can get a new one. */
 	ssam_clear_controller();
 

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
