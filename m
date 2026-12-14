Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264900;
	b=F5i25Z+1kgQCj4mdFCGamm3IulBg9/DNphBxb42ItICAsvGOlj/6JSWEptb+gWtCJ0p3
	 jlDDSwmp5dEQPGQjG7awriVkcLZb2Xf+juzbjy0JGzbFmdVYBBNHKUQQNf6CKjg7izYin
	 LrdibW/nLSeLbdpnxMqzWyqmM4oqB9ef1urPuJ/fIPeAWpWSkjIFgQjFe+gjq+PCmJS4a
	 6Mg+GY/y91gUVQWQZTJkP5//EOgU6L0oKGNA0mAXELG6SRoC13pDDlfx8JNhxtagdrHxl
	 SPTPL5JmN3BXxAmlWI57BvRwFwym0HPBYGKRhtL09LOEJzMjNKjvaWhaPDzaYSgZDng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=2iePVs7W/UFbek5YzPTPzW18MzlfAS9mI0C1QZEPF1A=;
	b=UxH6JirnO0/6NtdV9QGvKqJAm83VpOkpRHkIAsDucwTAWhZ1wd11hngarsG/EKbrcHTX
	 hPl2nL/ZrnlPNlew12yc5M52HXjz8jaYRw3EjE1iWzSSl7PwCzEjzLG/swsujnXRvM0b1
	 sAQBj/TLe0bxPQYRvMsmT5sJ2J1d38mSjOuRbmA0YaRHwgK0CfL5Rf5heDPRQfaIkdmXs
	 Ev+5j7M1eiwDHr/wwD17AHvgoos6uWxnmdDKpWYp5EfWiVUHxU8Hw//BI5DH3NlN9wkvB
	 oc8AFXOL1GnsHnlzcTeUA4npfe22OOuFzWchjyajEpiM3r2lI8v84Ia5H2kTuCXYLBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aeHspYaX;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D40CC606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 16:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D40CC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aeHspYaX
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c530a7692bcso484134566b.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 08:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797264898; x=1797869698; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2iePVs7W/UFbek5YzPTPzW18MzlfAS9mI0C1QZEPF1A=;
        b=aeHspYaXXiYNL3OFG6YjtVgNGwpIQjFH1uSad5Ltejg21QV3EbM2xR7AyE8/JZN5vh
         22b4YqkbCN3tdkiZmK3ShoUV9on+YM0m2f0TBTx80u9llcb4ERBTTmIlcjKEtYo5mnTU
         rHiE4sapzDbiJUH7iaTjrf/KbZFy1vF6vNOzDg8ATYLM9aWrWHgi38mCtK/FPpmESlKx
         Y9E++Y+9U8COwKgpLnq3mkyKh+3BR26Uszoo7z75oxV5Fw7EUIgfvFJ0YDED1hnzokQx
         oRt2hQr/xXEkyf9JjE96yG30S1SHp4qyvXX4sTsxOAcBzUQ5SQF9K8Zxy1wngc/pwwbb
         v73A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264898; x=1797869698;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2iePVs7W/UFbek5YzPTPzW18MzlfAS9mI0C1QZEPF1A=;
        b=2I7+7HFKKgtl7a5ssg/N99nNFY3+6ry/JyQxm5hb7OhCgfAjgKhKL6nin8ub1fYELS
         bSGsaBrOZbAs4mEqQ7+Kv5feUmLhMeXV7g+97VgVPTZ2E8HiLzfyfqLW/tk1dgeYdc96
         Vmt/zT/bf2bQSprZw1ZhOjecp1TLKbMIPHXQVTFb77PqjomehcBUk1+O1pWpnrEr9G3U
         +XY7/qoPxsplgmWlOQXiV8P+yRoEZtYmruihBMd3dIcqz1PGaMSsGPVusJ4+FF/QRBpw
         WeO1XzJgun+ZSzbBb6V5zJj8MmXv07bR1O8uUPrBJuwhs+vWiLAJR0T5TYVd+BgJjlab
         1mNA==
X-Forwarded-Encrypted: i=1; AL+hErEOJwh4+oVGAqJXBzOJf/elTw2VN6DSnG1wEz6s6OJ9KETqJlYVdwuHqxH617gCvNhqaWi1BzY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Bq5tGOFhYBqCBC6AizbkA8nqZpsbg4H9c92D4n7cruqb/l20I
	sWmlbKSzR1oVHSo9xFB1TlYhMPCnKnYVS3ENqKaE/Qlda7GhrGpF4uXsWp/ruquFA+8=
X-Gm-Gg: AZFdTZdCK54aIOAAbmTQNr3bJvNHiRo4IdiItr6PMX+Tz8D5Ah+GcBP7jUME6Dap9B/
	7M76K3mXJf+1sOkxGrZrbRRXTZ3tiBJdDm+yQZw2P5dBsUvBILNE643joFV1nQwSdIOeMGmT4ZN
	E7gwDUGi0/yxT1oQpFsu6jpfDd1Sm+J7lumjfpaYkpIMZbwBL/TwEu5cvYmfdfR6rZY6086Zili
	drhqcmJXhUVe6hDPhdnceroKjw7zTH7YJHs3eWWIKGBUsWTtxYTWBs3bohJfOvoxequES0io6FU
	n0QkntrOXRDIspJIeKd/IavrKry9tSMxmL5ScvgwrCTmNBEifrx/TxxRGCsIYrN/fU5MvoEqFas
	QdqVXFDc8LhmIZUfgPkG5pKwgWt5TB0rMh/ynmokpQtUdgOCi3wfO/nZjdrgN3KuF+rAsJpxAmq
	U55o4QFgQ3d7M1bFMsTjSOAx7ZK0B4FZFkF79Hby71KPeGBetKhbvRDO01pVpuiGaxbCY3zZQDD
	+cImrKdxb1/ztHji/77YZT/bwCzMl3Yaw78luCXTYE7f9S7hPsbZQhiAw+EL/55oyGfoYwIb4Zp
	5xvKDbu7twPhljLXCf7FDJRTVstIw4o3UCSlc7O5Q62L/pr6WYWCnMV4+7LhOrU+cxs9bHQyABV
	hdybzELott29WnlHjQg==
X-Received: by 2002:a17:907:3d89:b0:c55:5609:405d with SMTP id a640c23a62f3a-c55f3bede6emr418913366b.40.1797264898163;
        Mon, 14 Dec 2026 08:14:58 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56016814absm197006866b.7.2026.12.14.08.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:14:57 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 14 Dec 2026 16:14:56 +0000
Subject: [PATCH] thermal: gov_step_wise: avoid cur_state underflow
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261214-b4-thermal-step-wise-underflow-v1-1-c2b546bb29bc@linaro.org>
X-B4-Tracking: v=1; b=H4sIAAAWIGsC/0WNSw7CIBQAr9KwlgQoYJ9XMS74PCxJfwK1Jk3vL
 urC5cxiZicZU8RMLs1OEj5jjvNUgZ8a4noz3ZFGX5kIJjQXDKiVtPSYRjPQXHChW8xI18ljCsO
 8UYXibDsvHQdGamRJGOLrO7jefpzwsdZP+UtrasPN4xjL5wWKaVBgfWdbDkKjAI8g0Ur0xgcZg
 rBcq5Ycxxtk+j5GwAAAAA==
X-Change-ID: 20261209-b4-thermal-step-wise-underflow-5e27b8d4c190
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

When a thermal zone is at or above a trip threshold with a cooling
device still at state 0 (throttle == true, cur_state == 0), reducing
the cooling level on THERMAL_TREND_DROPPING jumps the cooling device
straight to instance->upper (maximum throttling).

cur_state is an unsigned long, so evaluating cur_state - 1 in
get_target_state() when cur_state == 0 underflows to ULONG_MAX, which
clamp(..., min(instance->lower + 1, instance->upper), instance->upper)
then clamps to instance->upper instead of the lower bound.

An already-initialized thermal instance can reach the
THERMAL_TREND_DROPPING branch with cur_state == 0 when a trip is entered
on THERMAL_TREND_STABLE (leaving instance->target inactive) and a later
update reports THERMAL_TREND_DROPPING while the zone temperature stays
at or above the trip's hysteresis threshold, or when a trip threshold is
lowered while the zone is cooling.

Only decrement cur_state when it is non-zero before passing it to
clamp().

Fixes: 2e82368359f6 ("thermal: gov_step_wise: Allow cooling level to be reduced earlier")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Seen on Pixel 6 with a .get_trend() callback that reports
THERMAL_TREND_STABLE at the trip temperature: with all eight cores
loaded for 60 s and 250 ms polling, the cooling device of the mid
cluster spent about 11 s and 14 s of two runs at its highest state
(400 MHz).

Based on next-20261208.
---
 drivers/thermal/gov_step_wise.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/gov_step_wise.c b/drivers/thermal/gov_step_wise.c
index 4fa4377f0d42..8723a2724188 100644
--- a/drivers/thermal/gov_step_wise.c
+++ b/drivers/thermal/gov_step_wise.c
@@ -60,10 +60,14 @@ static unsigned long get_target_state(struct thermal_instance *instance,
 		 * the given thermal instance to pull the temperature further
 		 * down.
 		 */
-		if (trend == THERMAL_TREND_DROPPING)
-			return clamp(cur_state - 1,
+		if (trend == THERMAL_TREND_DROPPING) {
+			if (cur_state)
+				cur_state--;
+
+			return clamp(cur_state,
 				     min(instance->lower + 1, instance->upper),
 				     instance->upper);
+		}
 	} else if (trend == THERMAL_TREND_DROPPING) {
 		/*
 		 * If 'throttle' is false, no mitigation is necessary and

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-b4-thermal-step-wise-underflow-5e27b8d4c190

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>

