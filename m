Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797803715;
	b=v5RtyPbdZPfLGn0e5USdeDGZ138FvVqMuptsMrwVSS/GoWYAeulxFfzvueCI50jq6LfM
	 P8oGPeV4VC1bod5kECLTypHIQbsKgpzl3sZvk+4WddCX0cgHjLdGNcOwYGJF++Ofa409Z
	 2kfbTnJnHptWJTVndo7XFDej8rEGScsKgzJ3Rru9+i0yFBWn9eOdnMQanHsGIaqc/9jFJ
	 PIUzZnCp3KTZLpRGf0kodnevhMYx1aO5bakz1BrSfLXRYltLyYSCAf0j2POVSzr7c/fRC
	 XLv22Fekxwd6AVBp86y/jl1SMLdmHufzAt3MFlmqxPF0s/0dFo9ta0sTO7C+pLK068w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797803715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=jDqDg9MykjNiuEluCRF97jAI9NyJUm3Ec9wQsjnInbY=;
	b=EtWW93fAFWUTXpYZSg9C8nXli0xTN0WdVOwP5dCcuCvEqlHJ6ZSukR/s6o/AgLurry0h
	 kgAls1LSQPqExh/F+5MU8G1t/hQHUM6k6mCtUlS727+Q4Sr+K2OLYlgWAIoO9K9DRuEZj
	 9n9PIg4SnAjsgfdnNHsyLB2pnst+ZcS5U56b+r4ZdyamDAgZ6jWyqpywkabUqcEchvb1J
	 67Uwn9RaxrSR9xAL0FLEcMloTGrgkdmaUEPjI1U/vHvqcbVLcMNgga3uF35odGAXeUXNq
	 paWLhaPYUgpqk0EHzPKPzDTXf50yhqdo238Ly4MWeRHrFzGGOpcLJ3QhUILdp82t2Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0RZY/EfR";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2575606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 21:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2575606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RZY/EfR
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so31479605e9.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 13:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797803713; x=1798408513; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jDqDg9MykjNiuEluCRF97jAI9NyJUm3Ec9wQsjnInbY=;
        b=0RZY/EfRamcoPPuWakfbliS9II/ktX7a9Vh3Ssj5ed4evhzr63wrJUEfV7rNk8broo
         EVh4K3uYbu4sKVhlNSQejZQ3JETmGrrhEBHg5OnXBzdR+TwPdF8USVT4uGoSuwJ6ZV+X
         lQdoJEtzi5VVVuAUa5voxDGf4fzConWLD7d9a4yfS5r3XWn7ch8lbxNLul+A61f049HX
         mztjv+z4I0vFu8Tvzjr6kY7w35Msv8wgRBZapCsullKz/H867f1+h/5wuZutJZMTYKRJ
         eN4kne43NKiLRqrGGmDvaqj+RtZ5M1DZDQYGGeagUz+jz0WDdteaaZ2M26hO+USlUuK4
         V1iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797803713; x=1798408513;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jDqDg9MykjNiuEluCRF97jAI9NyJUm3Ec9wQsjnInbY=;
        b=nQsWhIi9n3AfOX7FZjr5tBZTm89Rr+xJv3e+xWOC8Ih/W5CzYK33/Vk6qP3RzqGldy
         qPcqQBskTvHct07Fvo9P5xJo6eoFTNcORWRiF95VnC3XuBCkM0wn3eJX9lNNIDbfIITK
         PnSsM99JEv4Z5Xpt8Pwp8gfCkNK8IxZgNgNR0mi2GoAHh2jT9P7nVYhgsmmuji+M+MRP
         ygsE+fShQiRowJmWwRMfypv9DjxdQyFUK7xVnqc8ExfWzuBz8v3byCjoyxrc4DykCDkj
         GcJ1IlFp6uzDjWMFxjleyH24mIYgALxQkDNoEkqzfTd99ZQfgj2p4wnj+WPDMI+5Jdrn
         i1/A==
X-Forwarded-Encrypted: i=1; AL+hErGufuqXeMOXAMRQNYQmZg8mQ7VrAGWB44J4YvQeGaFELu0hzL6f6PxVZf/1iO2Jezpm+2OF+1s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEL/ed/834PDSMtIvtR7jl0xiwcaLaM3+S1/VDSbUU/6Ldt9CeO
	xdi5DPQYPa0LkQUP4n+UOd+bgY7fZsqRwhmVsv+ef9sHwp2yqNSsogQw
X-Gm-Gg: AZFdTZeV0ms2CAAzY2NVDHzg4/3yARM+PhUpdc7vO920Qgtqov/DV4MqUtGp65Ee3js
	6ixdDZd/cEGsF1TlNH7ILwg+jFr1z6B0uaFCjxAQYOJFpMYeapMVR7cld7zlZch8viQThDXCdKh
	fRT6aAne8CNWK7AcG4gduNfFCzA1Ok261Y1LPF9EZRtUrPIvLpFA1z1fSkPQuYgAww5n5CC/2Af
	ZVu87IEi4+K3EZoX5I27Qo5iM9G7i7ys5fWbs3DnKHcI+riA28iXUvGlp4TH31U9cMiRHjrxcYM
	zJ241+dcqfTDPwG67Oe9XtSGZKsrF7z1Cfl9hFpi+tnSnqIL5FJOIqCuEhkgIaJWOs6QVs/mAte
	BUAOSnKvBgUSIoIJyzBxQ7JyEnTTqWwLY3j6dgOfPwKaeivkihM8RpjEnNxAdA7H6NYheVyHMaR
	Ixc90fhPHTyp9TN+Zpuh9vvfD63gUpKjmi7XbsddycdoUojIcJo0K24knebYOW+cpEhuUnAFHy4
	3mQtm1HiMqQrUQiWKwWwSn929IFBOXYVc3CxldnZCnowuDalJTUdm0EajKb4YLkFYA4TLwL1FM1
	0WCaQC+2aYYv38tNvkjSeWP1aQfwSrYquA==
X-Received: by 2002:a05:600c:e551:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bdb2590182mr66828715e9.27.1797803713118;
        Sun, 20 Dec 2026 13:55:13 -0800 (PST)
Received: from [127.0.1.1] ([2a09:bac1:72a0:20::150:5b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm93902175e9.8.2026.12.20.13.55.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:55:12 -0800 (PST)
From: Bartu Alev <bartualev@gmail.com>
Date: Mon, 21 Dec 2026 00:55:01 +0300
Subject: [PATCH] platform/asus: asus-wmi: Move TUF kbd RGB state check out
 of deprecated attrs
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-asus-wmi-kbd-rgb-state-fix-v1-1-3c2a02f99c7e@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6DMAxA0asgz7VEAmXoVVCHODjUrQooDi0S4
 u4EGN8f/grKUVjhUawQ+Scq45BhbgX4lxt6RumywZa2MdYadDor/r+CH+ow9oSaXGIMsqCncA9
 UB3IVQx5MkXM+5+3zss70Zp+OI2zbDoWJwSJ+AAAA
X-Change-ID: 20261221-asus-wmi-kbd-rgb-state-fix-cbf5fb4fba3e
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Ahmed Yaseen <yaseen@ghoul.dev>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Mario Limonciello <mario.limonciello@amd.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Bartu Alev <bartualev@gmail.com>
X-Mailer: b4 0.15.2

kbd_rgb_state_available was left inside the deprecated #ifdef block,
which causes the kbd_rgb_state and kbd_rgb_state_index sysfs attributes
to disappear when CONFIG_ASUS_WMI_DEPRECATED_ATTRS is disabled.

Move the kbd_rgb_state_available detection outside
the #ifdef block, next to kbd_rgb_dev.

Fixes: c683651b6791 ("platform/x86: asus-wmi: deprecate bios features")
Cc: stable@vger.kernel.org
Signed-off-by: Bartu Alev <bartualev@gmail.com>
---
Hi all,

A few days ago, while I was scanning the codebase with AI,
it reported that there was an issue like this, and since it was a simple
change, I did it without AI. I hope I didn't do anything wrong :-)
---
 drivers/platform/asus/asus-wmi.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
index 8b969115c1335..20329c463b7d4 100644
--- a/drivers/platform/asus/asus-wmi.c
+++ b/drivers/platform/asus/asus-wmi.c
@@ -5254,7 +5254,6 @@ static int asus_wmi_add(struct platform_device *pdev)
 
 	asus->egpu_enable_available = asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_EGPU);
 	asus->dgpu_disable_available = asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_DGPU);
-	asus->kbd_rgb_state_available = asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_TUF_RGB_CMD);
 
 	if (asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_MINI_LED_MODE))
 		asus->mini_led_dev_id = ASUS_WMI_DEVID_MINI_LED_MODE;
@@ -5279,6 +5278,8 @@ static int asus_wmi_add(struct platform_device *pdev)
 	else if (asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_TUF_RGB_MODE2))
 		asus->kbd_rgb_dev = ASUS_WMI_DEVID_TUF_RGB_MODE2;
 
+	asus->kbd_rgb_state_available = asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_TUF_RGB_CMD);
+
 	err = fan_boost_mode_check_present(asus);
 	if (err)
 		goto fail_fan_boost_mode;

---
base-commit: eab8db4c8fd6cf14372469c2103d80e13bb2327b
change-id: 20261221-asus-wmi-kbd-rgb-state-fix-cbf5fb4fba3e

Best regards,
--  
Bartu Alev <bartualev@gmail.com>

