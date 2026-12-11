Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950756;
	b=E8Q0FpOPFxbuuQGWtqjeYg0SOU2oq5pj2LcXhsZBpvx4yb36Q8zZn1L9O7WZ912OfP5N
	 wlE5YfIMND3H098IZrT0cgilbRb0qW9D5Zo00ZcCOZwRSr7ZBnuhQDkzYlgYqf4mtSwlR
	 h/hNZ6qCv4EczKtChRZzOZG09Wd1A8g8QSV4+ylk7UZA1Xs3+Zum8IN+rtM3Kp8zBA/NR
	 4bEywE4O1i3YjYvGYEiQjQHicAcDjBADOV8P6OkI1bUwBjn2KbpSLihBhqyIAKf5yob8X
	 x/BSend2Koja1mfz/GBrH4rnIEpC7dZ4n/QSY77y8NoDr4hv37glohocwhslpHEKH9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VDCwqn2CDb2I9G7lkC1sLAOjK6Ql2qhluuXnU6TUf7s=;
	b=YEUUuCcKeC1PG/4ML2K2+bLma9jaUAeaeSGLUm+G2lcrBLXAKdE6fNjibrtZqtPFMCX/
	 ZzciuFFTN6UWN+LAqCYdPi+TJ6pakrtTqwOeyUVMTo547tHuDQ8bnT0yaUMHmYyquz1wJ
	 2Wu0KFODVW8FHugST0bV3EgPMNHyzHuU0m2xiR/EUf/gelhQe/VKtO9dc1csmzFwfyHAc
	 3rerOCd8nwbC93U/oxX/nVCeduFlMdZ7epzmq8dtpq31UbyQWmYtOj/dA5b7ui2kmQPb5
	 3z4j44Y6ow+nFrpXST6FyyOqBljbJonfxEpMSYRIyIQHMCUoPzdPafw4rm9ZIsjqb3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4OP7zs4;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BB060A2606
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62BB060A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4OP7zs4
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2af4c8d00so969367c88.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:59:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950756; x=1797555556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDCwqn2CDb2I9G7lkC1sLAOjK6Ql2qhluuXnU6TUf7s=;
        b=K4OP7zs4M4JKsqHeW9Nh2YXh8+fD/J9q0YPZhtf/pg+hisnPUvp51Y3AIgAqqLDM8I
         mJ1GLVzwdJ1P5QeluKncMCvBLLSWt87IdcZeWXWXmm4efXXTPYQKJgIFk0Fgx1KpDmdO
         efFIdP+ksQV0ApCbUNw8DNpmAVCWqki0A/6uP9UdLOhVi7CJTCWCDk3P3csxX4daVreW
         fDOe/w3PEkwbAqt2jcjGGyGaFC37YHl5KiBSJe/A5MfcoGfpRGGhX2cYzMJ8TWZjGFyE
         fSDseNOEecOUGfPReQ0S+xyx1WlkVnyXdSy08rY7TLg1TUsgoajAMbrqCx/Vr9OG8TkM
         FuHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950756; x=1797555556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VDCwqn2CDb2I9G7lkC1sLAOjK6Ql2qhluuXnU6TUf7s=;
        b=oZuSkmc5OP6APIfmSHIglAZldduSjigvw9YoJe73piQzPT6yNtWK4geCz2xTvGDhYC
         KM9PhgE4CdRag6abCMnhDFVjJDatcWCYNN8eRwRXU8sf09U8h210dc0ruSYhhuWR27iV
         9M+wSy6WiT9Gvt+MIM/zWEX/SEYHVZ8fGsAiPeqP3VMDrR8D/f8BT98dfZ6XFS1GjWrC
         4j67+qg2B8t/2Tp5xtGG4/SIms08cufQBIYtLTo3HAhdorLz2+x6O16pDWj+Hg8VX3sF
         7lEfxmVLvMGRrptmQXAXrb2M/8u/1w48TRO2KTsu9/MRH/xm7xWTKdHcJHNCFfeTf4Ur
         8gYQ==
X-Forwarded-Encrypted: i=1; AL+hErE/sOJeVNkUxCFPuzGTVFpjndjWf6VOG7RMSqPvzoLkmAUxUW/vkUI8/wNx0rKMh1XiuG2oYPY=@vger.kernel.org
X-Gm-Message-State: APuU4Z90ftwpd5QX4k6ntRf66MjgM2MyIopikWiL2VdojZmL/1gEW5vD
	HdRfzgAF2NQYM+AEICtdjccKqtLR+/O0mP6GDhoYyo0hdfC+7yWJ4qCR
X-Gm-Gg: AZFdTZfUhUT4wQaMGa9fFSDWu0vuhxxyhGYYyzLnLIoLvBTDhJckJZmF5bSXEa3R+m/
	tEqy0USFcSLO7RGU14TVsp7V2DNyBP1fQR9x2BFX+YfEcXtkMjBUilJQUkxo8FGtFDqdtYR2g89
	Y7gVx3ZQBwh0m14eYVvb0dUsS0dfzsspdsqrboWWgQrRYEqHct13EzO482yHg5xQ+YMw7ErKkfD
	cVnbtP7UVn8ubtSt+94lS9oQIolPrmwTIBr4CNJjw+btDe79Y1Hm3LalQPkxM/b2yCwX9o17VJn
	q0hgk3gXvF9UZosm8EDdxLAbwKIaIq8FnM5AiSuTCTvcaTBg+0VJXUf2wdbIWNVnBbvHYUX5cQm
	6lV6efCu4JUYvS6Ci7vIP5y9lc+qNVGR+hWoG28R03dKrna7I7Mr3NquKcnntuD7Z+/IQciqva1
	lfba7c9qi+ypESBbR4MqOPoaJPhMi7+EgSuTcVonunY+SrOu4+Pq3etFwkpYlNBqDGghFKR4bvG
	vFcwesNn/cQoKBcjDncB0YhJWQh5g9asrxE7NxdO8UUHmlifWXk1SCDkqdwJLGV85dDSB2+u917
	N75fKo5MujdcQ+GaKdQ5cvxQ9yg2237wYFsP2y+GNt4nlyYhiE8lUK9hi41qCx+Jd38pqbTMbOy
	DsTV8z+ER3SX8F1JOvyIflZ97TYnaWxBPCdKYWoNT1UJRd7pgVyk=
X-Received: by 2002:a05:701a:cc9b:20b0:1b5:888a:a1a7 with SMTP id a92af1059eb24-1b614da1f36mr1052094c88.19.1796950755492;
        Thu, 10 Dec 2026 16:59:15 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm99542c88.13.2026.12.10.16.59.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:59:15 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: "Pierre-Loup A . Griffais" <pgriffais@valvesoftware.com>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	stable@vger.kernel.org
Subject: [PATCH 6/6] HID: hid-lenovo-go-s: Retry the device query when setup fails
Date: Thu, 10 Dec 2026 16:59:08 -0800
Message-ID: <20261211005908.1162868-7-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
References: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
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

cfg_setup() queries the MCU ID, the MCU version, the touchpad
manufacturer, the touchpad firmware version, the IMU manufacturer and
the OS mode. If any of them fails, the work item returns and
registration never runs. The gamepad configuration attributes and the
RGB LED then stay missing for as long as the device is bound.

The MCU is not ready the moment probe ends. hid_gos_cfg_probe() defers
the first query for that reason, and a query can still fail on the
first attempt.

Move the queries to cfg_query_device() so they return an error code and
let cfg_setup() re-queue the work item up to GO_S_MAX_SETUP_RETRIES
times with a growing delay, 75 ms multiplied by the attempt number. The
existing per-query log names the query that failed on each attempt, and
one more log reports that setup gave up. A successful sequence clears
the count, and the count survives suspend, so a resume spends one more
attempt on a dead MCU instead of a fresh set of five.

Fixes: 8f456881ba40 ("HID: hid-lenovo-go-s: Move attribute init to after device query")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 52 ++++++++++++++++++++++++++---------
 1 file changed, 39 insertions(+), 13 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 6069007a6c6a..c40516f198f2 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -32,6 +32,7 @@
 
 #define GO_S_CFG_INTF_IN	0x84
 #define GO_S_PACKET_SIZE	64
+#define GO_S_MAX_SETUP_RETRIES	5
 
 struct gos_cfg_drvdata {
 	/* MCU General Variables */
@@ -41,6 +42,7 @@ struct gos_cfg_drvdata {
 	bool orphan_ack_pending;
 	struct mutex cfg_mutex; /*ensure single synchronous output report*/
 	int cmd_status;
+	int setup_attempts;
 
 	/* Gamepad Variables */
 	u8 gp_auto_sleep_time;
@@ -1515,50 +1517,43 @@ static struct mc_subled gos_rgb_subled_info[] = {
 	},
 };
 
-static void cfg_setup(struct work_struct *work)
+static int cfg_query_device(struct gos_cfg_drvdata *drvdata)
 {
-	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
-	struct gos_cfg_drvdata *drvdata = container_of(dwork, struct gos_cfg_drvdata,
-						       gos_cfg_setup);
-	bool gp_registered, rgb_registered;
 	int ret;
 
-	if (!drvdata)
-		return;
-
 	/* MCU */
 	ret = mcu_property_out(drvdata->hdev, GET_MCU_ID, FEATURE_NONE, NULL, 0);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev, "Failed to retrieve MCU ID: %i\n",
 			ret);
-		return;
+		return ret;
 	}
 
 	ret = mcu_property_out(drvdata->hdev, GET_VERSION, FEATURE_NONE, NULL, 0);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev, "Failed to retrieve MCU Version: %i\n", ret);
-		return;
+		return ret;
 	}
 
 	ret = mcu_property_out(drvdata->hdev, GET_PL_TEST, TEST_TP_MFR, NULL, 0);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to retrieve Touchpad Manufacturer: %i\n", ret);
-		return;
+		return ret;
 	}
 
 	ret = mcu_property_out(drvdata->hdev, GET_PL_TEST, TEST_TP_VER, NULL, 0);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to retrieve Touchpad Firmware Version: %i\n", ret);
-		return;
+		return ret;
 	}
 
 	ret = mcu_property_out(drvdata->hdev, GET_PL_TEST, TEST_IMU_MFR, NULL, 0);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to retrieve IMU Manufacturer: %i\n", ret);
-		return;
+		return ret;
 	}
 
 	ret = mcu_property_out(drvdata->hdev, GET_GAMEPAD_CFG, FEATURE_OS_MODE,
@@ -1566,9 +1561,40 @@ static void cfg_setup(struct work_struct *work)
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to retrieve OS Mode: %i\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static void cfg_setup(struct work_struct *work)
+{
+	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
+	struct gos_cfg_drvdata *drvdata = container_of(dwork, struct gos_cfg_drvdata,
+						       gos_cfg_setup);
+	bool gp_registered, rgb_registered;
+	int ret;
+
+	if (!drvdata)
+		return;
+
+	ret = cfg_query_device(drvdata);
+	if (ret) {
+		/* The MCU may answer late right after enumeration. */
+		drvdata->setup_attempts++;
+		if (drvdata->setup_attempts < GO_S_MAX_SETUP_RETRIES) {
+			schedule_delayed_work(&drvdata->gos_cfg_setup,
+					      msecs_to_jiffies(75 * drvdata->setup_attempts));
+			return;
+		}
+
+		dev_err(&drvdata->hdev->dev, "Giving up on device setup after %d attempts\n",
+			drvdata->setup_attempts);
 		return;
 	}
 
+	drvdata->setup_attempts = 0;
+
 /* Pairs with smp_store_release from below */
 	gp_registered = smp_load_acquire(&drvdata->gp_registered);
 	if (gp_registered)
-- 
2.56.1

