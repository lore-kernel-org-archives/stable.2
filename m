Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377803;
	b=oxQwkhnKCXvxdzjNpqs9SLaaAqZtEFXqq3DS833y51xQYp0f4psbCfPwANmLG0lhgFWJ
	 AoFmTpTIUp+vs6+Yv6RRo0i+tJxLC9rEl13psCZSJPzGbjOxVWu9v52o4LGEX2F9JuI/A
	 L6l4HMwi0xyPAEGmzS9XACEO+DybosqHCRENy+VLg/qwV/J1y/CihqjyVePj39kV/ZP46
	 HH8eqoJocizcA3eOOjv1OcCxMUzvf2jUczO7SP69XhpzJwE4ZN5n21GYZVQjE6sUdFcZA
	 JBbbCeFedR2fsdC0wRJFcdpKAtqwzZ4kwYD0wYEAphgdNoSS4m2rBjuYEhIrdXozJFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+o4mXzk5de4Z0N6oSQZBkiWb1gUPAeqo3xhGW46NV7M=;
	b=S2jnZqMtxEkOPWDk76pYjTbDpj9h9ppk4aF3gdnKmDM3eJ4PG8Jso0epv9YfiET6DHzI
	 p39h/Eog3ivFdgc1fnm0sdc/bA6fIZmPfdCuTlPKS0tmk96akgHOm/d2QNPrO1K/nKSAR
	 YASMtA+V2sJ0Ip+7IJKXXKlKh9wxSnYYo0m6JdEAONFpoOc56WtIuRJGQm6VSNY4smROY
	 H1Nui4rkjcJkgznBzBTKeitUyFLuB8hy85Oujg1fjT3x26bZK6Z5FJJmnY6Hsh2SHjvFa
	 aqxy1ZVMVJo4gPwJWbb+HgMkBhEeEEStCdtFKWF1Ozao+XK5YCvjO/uwMq7kHeDAyvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XG3lHh7G;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF2CC606A33D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF2CC606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XG3lHh7G
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a2a394335so1948482eec.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377802; x=1797982602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+o4mXzk5de4Z0N6oSQZBkiWb1gUPAeqo3xhGW46NV7M=;
        b=XG3lHh7GoxdLOSK72jnujF26eNIC15QtVcFEy2nnv0QtoUPg6zwKmf5MnIyb6yBI+k
         rBjZgg2sKqYzodEiGYqk5dtwGihH6o1ZAiKP81S7Q2wvvYflkpwo3AvMk5WUFJJ1MHcR
         RiaW4AbVyqIlTj4MdUvBy00LpJFk3A2HfKpYJlRPTEoEPtGPXPPuXS8Rh2unN3/4xRCe
         pLa7uIi4cTKfTTOqoaPq2YDmT+i9+wnLkWjOCM59baeit4RvBaSmrjkhXgLlHq0aad5c
         AmkqKERkupWuni2YSnKvakYM4ci9S/CiQ4OP6zbCewWC2M4cWQbD2kjM9fhu2fzI8eTO
         qqIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377802; x=1797982602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+o4mXzk5de4Z0N6oSQZBkiWb1gUPAeqo3xhGW46NV7M=;
        b=N8/rutW+reoPsYnfH3eDj00dwPkv3CIAIz9CvEEt/IS67HEw1fQOA7ldDRzANTdTe1
         m0gugiO/HxcvrR1ImQFTPVdOegoDkWY42lMmfomzfP2gf8OhgSVeywJIpfsvG2ygNBrm
         V/elu9/oe0WyAfEePpSfiRivpAi4n1fZNfAvd7IbpGh/b/45Vv6QyT4BWNXvaThjRz2u
         yYm7NFALW1H5JVkhKNUR4+wb8jY43lavzny5i8A/P2J+87gmZpMEfgehx/24fza2XCyc
         SITbHHdSi9un3cWY/ETIRuApB8YUH7GqhtMhQi3jCQ01htNWDfz14pIcUlA39rjVK/2G
         5rxg==
X-Forwarded-Encrypted: i=1; AL+hErFqcJo0xWWXvx/YFg/GkKoeyIW6SKtTBUzR9Wf88UUy0KeiK3Db+uem98KRKD0gTXdaJZF0D+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPjs+2IEeCj2k/5eyqPF++VS8n8Y5j7Q1HwRhq7ux9r4gK7XQv
	DLQkZuMboHimUk82jVoBZMNjsjr8ofrZEHedZCc+nVsZpWWN6LNgcchv
X-Gm-Gg: AZFdTZc/d9ZrhKrY4cBjJpOzOoZvQxHszehZL2i43hYnEOCNjrO3eOSXvCf+jkVatXF
	tYir8H0KBHu3SLA062ctIhmC5KXxJiCwaN4qHDeNOH7iug9HVM9HLgtPkth9sPbB96lPDCkdg3M
	4krw6WF0nh/Of6KNR1Yn4ngHujBeesqjjdoGj+reo0GukHVq7MCrpQqHqirpZe2U/iCqxMvf/MZ
	6vcABvgJ8iGJdgQZAChCdy3Bcxwx2qql83RNQC4/GgjSCJIihZbtqFZ4q62ri5pM/J8NCPygE/L
	9eACydlBlRMM6m4Uzo2JmADGVKLPdnhiY2lN648KMxrZIoO3B2P67JjYYl3dXZpRAfwHABbut1L
	beGoWe0z4WyGglPQNWi1rY4MRYnf+72GGUT7Q9NSfn5xPgKJHLIDsS7fYiig+jswiJKcxXKfOMU
	BFdz5lT6jgK2IGgRqLhURwVB/HgAJBXcEnFfvQ3IkhSLpCwcxnoG0AFgelXSbFaZxvDX0FneUcg
	MzK7jyUC+ld+OI3L3E/VWLwnpoIv9+TT2OyLDsPcgxDEEDC16MDGMsGfOfIzFmGIUuMQ5idXvXd
	mTcVQpsjKdqJBWPQeZSE2xWhgCnX1jRIKrpqQAKL4lxz3KLrr+iTNN/S46BT3kC4CLSZdGoJPGJ
	DQJyVg0F3GY15A8vcdlrZqUPSHVh5Wg==
X-Received: by 2002:a05:7300:5b95:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-38a576588c9mr285735eec.13.1797377801384;
        Tue, 15 Dec 2026 15:36:41 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm7088865c88.11.2026.12.15.15.36.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:36:41 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2 3/6] HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend
Date: Tue, 15 Dec 2026 15:36:31 -0800
Message-ID: <20261215233634.1433248-4-derekjohn.clark@gmail.com>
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

hid_gos_cfg_suspend() calls disable_delayed_work_sync() on gos_cfg_setup,
and the driver never re-enables it. Every later attempt to queue the
work item fails, so hid_gos_cfg_reset_resume() fails the resume with
-ENODEV when setup had not finished before a suspend, and the
configuration attributes and the RGB LED never come back.

Cancel the work item instead of disabling it. Teardown in
hid_gos_cfg_remove() keeps disable_delayed_work_sync() because that work
item is never queued again.

A re-queued setup can reach the RGB path with the classdev already
registered and the attribute group missing. It would register the
classdev a second time, corrupting the led list and re-initializing
live locks. Unregister the classdev when devm_device_add_group()
fails so the next attempt registers fresh.

Fixes: e69b64d3d75eb10177f75d3d4947e032cb46eeb9 ("HID: hid-lenovo-go-s: Add suspend function and gate access under bool.")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index cbcd3c7622b5..53974522783c 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1606,6 +1606,9 @@ static void cfg_setup(struct work_struct *work)
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to create RGB configuration attributes: %i\n", ret);
+		/* Roll the classdev back so a re-queued setup registers it fresh. */
+		devm_led_classdev_multicolor_unregister(&drvdata->hdev->dev,
+							&drvdata->led_mc);
 		goto update_kobjects;
 	}
 
@@ -1800,7 +1803,7 @@ static int hid_gos_cfg_suspend(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
-	disable_delayed_work_sync(&drvdata->gos_cfg_setup);
+	cancel_delayed_work_sync(&drvdata->gos_cfg_setup);
 
 	return 0;
 }
-- 
2.56.1

