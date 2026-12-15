Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377803;
	b=xp5M3jP7B4EHfiLmBtWv5Y5tzNQiLgPUBxUE1Z1M+uTGVrKg9wpVqZG/vfTMkwfvuO6B
	 ox0wrRFFvTu8byhQbBr1ZkxndTqQ+45hVlKO6+8l4COqnJ5jQQGxgpA4RHUlcMzAhGcZj
	 9IG34Wd0/9nvRa9ueKWBalZzF5WdbK+sBEcjrB5gf4U8Gmq4FZpDOsdTnqfg03HLIO+9i
	 JtaIWhxCbdtp2S2rB5hNoYvf0FyRvuXDC2Hyv7tXk807ZAVvb5PxbeJI9KPtOke7h+BII
	 7MI8tWFOvIQADXskgOuYfevHFe8vIyWj6UKXWIH+VddXfmLTL1hchtnAWiUWGt7oGjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nbs5Ove7Mji0D6AOak0iuR909k20165RKUHyL2zXmUI=;
	b=2LNrdUQ7jSJjFtGEyV0gEljKP3XHRGqcpMuYyDmBzlfB0ZkOZe71aaTQzmVXV0ZRErsc
	 JLYo3K/5onjQGyUpQ7TXDCD4A9Krs2J7PXhhq/6Kdg4muQvsfEDBQzxKsusLBAh/WBt9E
	 BHyLetjd1xLSOOlJvtKJKq6OeCAdBqRao64/e93fyByS5RZNg/bjcu7vAFhQYC58vX+7r
	 mi8eGXICTZ3tN+mVRhVGMsXy8tizTLs79u6p3juISFsibD1JozZkNSyv5UzlRra80/y5k
	 VDHHUuzinWJHwizOzgP5OFN8SR25DdYWIL1sOTk22Cjb5lV66aDC5NJQ9tUxdbwkulA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kgUL1sk/";
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F1C606A329
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F1C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kgUL1sk/
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a3c08d6928so2067136c88.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377800; x=1797982600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nbs5Ove7Mji0D6AOak0iuR909k20165RKUHyL2zXmUI=;
        b=kgUL1sk/Pb+wP+CLMHH6lAlgcla4KFdTvuUcCBnw2fg6ljalMP1Oq0cRNMLuG/fZXH
         VtRWK0qajIg3bUUwNadgBYLPj8XeLOGeJAFNSJQx2Yo4T75mTZBWA7S/8IOAMabWmdBD
         Op6CfCRGTD9Osrj3CeAu7NrthCXNU9XWieWCwBfO74KCgctxAlegne5hUl5foLbdlL5/
         XamU6uIJ++cvjt9DLFTwtXmcKTm/brOE97LKQK9qeoHzUCUs5+HIjdwNL+w2gCDp8BCm
         WoiZRGE5fCqKZXv62hVEHe8e+FFishMUwso+PcrTUeHeR6vVbVO3p/Dobks368du1Xb5
         At0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377800; x=1797982600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nbs5Ove7Mji0D6AOak0iuR909k20165RKUHyL2zXmUI=;
        b=zBhkyG4YeIm6HNF2+M8Fjwgyxi3ruyuQ9K5UyAsF+LCoizMzQW9AA+P7FNsN2Ea9kg
         4yLGVsdVLrf0wZZpA011M2Csad8VozbHJ79p9tK/UQ/kTG8msAiISiE4uo8j44h98qi8
         zXIa9QmobNkNvu+kBVX+/5K165DAgVr6XPm+TGMurhcFsWWkWQvdiR+7kQoYiwDeEP+G
         5VeB0/V0a+qAVNoZO4tuLIzDwg6FDVWG2aB84f3kpKySg8xp14EBWYS78/lRRaAuE0ud
         VAKu8exLb6hg5bpj+Wpu67Uf8KQ/oaQn65KZkdMGsyBT2QgBA/qNe7qV9+k2xL3Vvi9F
         GT9Q==
X-Forwarded-Encrypted: i=1; AL+hErEt8CaqmF09BAPqF9TzTfZHfnjz8UL4pvPTzlP2Hpq/zwq5fUgK2JmojzWtNkBmHITCNiLO0LI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsRosHzLihBCmLN59rX4orYkx8+dTuZzqQhWwghZepepblblib
	Ytyf5suKC5KFfYeVXpwDC3gXUMuOCM21BICjyPRjrdlUEsAPsr0klRUM
X-Gm-Gg: AZFdTZdSgaWurBJge54T8rodpYpegFYH8Pt2HX6kIMyPwcJWxXaTmFng6YZYq++KHx4
	w2ms/sNQb7kwIJ3i/zgx1EgX2t9sQ858LpCaV7+AtIiLLe5mZMspZpd7ZYOpAzK7QmWdPSEDDF4
	JIXR9UCapcSdTfax4mO0wbvjb1WE417p7zkLkkuW3crbMsETYUUSjHCGuVFDkQoDtpSGHtcRyz1
	WZKYGFcgQ68IryqFCE8m7724iEcdDA0F7BlKfgwxb47DaBw3WyCsLwKDlN5gSOfb6q+tKICqMJ9
	Lcm5S1yD8VmYS6jY+vHwXIPVnleiyVdUYoIGV0Z6jVJr56eTQAY//2+8u3VhOf0P5k1a0V9LxsH
	Jp9nLOQG0LRHOHgCR0usrvYwp8PQC4y9OZMb/MMUOm3Ul4vvFTrZRmy4d2aFpYwIkLVk6wqjSqx
	EBMJIKj2WxEvYzyAO1Oupp/LBQYGjKGAOI7KFyPL/o8Y9RlJbNHqLsYY222QHKgvW9AxEpHwmBY
	dUiyfpAfz7na/L7HNWdaNyAotjkKZqc8xio8UJrBe3m2q1aBx/cVA0B7pJqqra4SYKbUPj4H/rT
	TLfnJLGvHXIvKQS/At4ziRbuHU9SuFkBm5dOePTza2TEplCwTP8tFIBUzu3XukyN5L7iOcq33ZA
	hV98xB6coktjzO4kWRxMxCDMzdHx4gA==
X-Received: by 2002:a05:7023:e56:10b0:1b6:2c3a:ad25 with SMTP id a92af1059eb24-1b858987fd4mr1039962c88.8.1797377799898;
        Tue, 15 Dec 2026 15:36:39 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm7088865c88.11.2026.12.15.15.36.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:36:39 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2 1/6] HID: hid-lenovo-go-s: Stop and close device on probe failure
Date: Tue, 15 Dec 2026 15:36:29 -0800
Message-ID: <20261215233634.1433248-2-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
References: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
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

If hid_gos_cfg_probe() fails, the HID device has already been started
and opened. Probe failure does not trigger the driver's remove
function, so the device is left open and running.

Close and stop the device on this error path.

Fixes: a23f3497bf208c59ad ("HID: hid-lenovo-go-s: Add Lenovo Legion Go S Series HID Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index c922ed6ef83f..e77c55fb22dd 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1749,11 +1749,16 @@ static int hid_gos_probe(struct hid_device *hdev,
 	}
 
 	ret = hid_gos_cfg_probe(hdev, id);
-	if (ret)
+	if (ret) {
 		dev_err_probe(&hdev->dev, ret, "Failed to start configuration interface");
+		hid_hw_close(hdev);
+		hid_hw_stop(hdev);
+		hid_set_drvdata(hdev, NULL);
+		return ret;
+	}
 
 	dev_dbg(&hdev->dev, "Started interface %x as Go S configuration interface\n", ep);
-	return ret;
+	return 0;
 }
 
 static void hid_gos_remove(struct hid_device *hdev)
-- 
2.56.1

