Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645398;
	b=UPtqnYNOZJijYny2j0hzcHBfIvVUQACs6vwZyJOKzwfaj5y5z91JhdxiXv0mwwgejUB7
	 JS+Kk0e8mMsJgmOUzRm1S9M2RPtNVK6Xn1w+5oTGi3hDUjbMockwiXZRmUIeeDSQDw2Lq
	 IhE6cDDeByQhnHCWJ5lHISPdjNiZVTV3A9jNaFCHEmcoBCs6xiRUEnWlTABB2+0Kx5YZ0
	 odQ/dqT15mdeGZJxU7adFAjA9ehZuBnyqODIAhlWWUByhTuFWLiOn3pX20vpGlBGmvcyR
	 Kxt6YQjW3p/3wY1P1Eiw/9nODbPiScoiOM+WXPDT7zfT7R22bJvdm3vDp4TbUHW5ebg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XGzXbBpdP6/ZsIOJ+Z2+PPRA5QZ86I6UpCrjnQw94DI=;
	b=DkzULuJRFNrpj4e4y142h6GUfGMryhpOnYip6vkBr3gQiQH6+aSPd2DLQRvo8aKOJ3fP
	 cRWJ5uG0mGWkrayN8wa3gkWyMGhD5wRFhTAo9o9luK2vUEbsJnbwRHf43XT5/jcikatZm
	 P1Q3VPXJuIWHxcDEhCbFnIfelMh0IwfiOg9EPO1Pey6PBWTHOqyrEq5OY2lr2ByrAlhyP
	 ltQxP7di0eK/c0EDMf/vnj93Mz7JXnWy1fEn0Bmmlnxnzkgd5omwoCy/W73QHQ17gqN+t
	 Nb/PPrf8A6jA0As3CKWqwKy9puOrTJ90RRTgK0upO2V4FxuEAllSkJxm9N5FvGA8Jqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEQjbrQN;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B92E1606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 15:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B92E1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEQjbrQN
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so2005241a12.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645397; x=1799250197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XGzXbBpdP6/ZsIOJ+Z2+PPRA5QZ86I6UpCrjnQw94DI=;
        b=gEQjbrQNMY74y7zhVDXJiudE8odNKtpkDSaUpOVUQjryEvJ5SHrm8D5NfhqQG11bLs
         udq1QbHNaf2svRIpMDFxs7WPS6jam8wPH46dmgZa/m7O7T+3gPP1F0JEEbr93hl2nxV6
         3f6gMcxdze9zy5mleMRgDIqmAXXnClrG+HAhT3B2dJlhgQR71UALAeZK4XQI3jHq3XgJ
         zf5PSngUMcxfu+PoVvBiG1eRs4qQztSmT7GuUiKcRXTbYSdkM6a9XL9zFZQd1L0LXiSU
         W9Ms7H4eE97B+psrazckV8m4W/UDTJudwz9isemlsIc0xsdEkOnXk6ibvCDy+2wOv2o6
         BLdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645397; x=1799250197;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XGzXbBpdP6/ZsIOJ+Z2+PPRA5QZ86I6UpCrjnQw94DI=;
        b=wBakEzdAgWsGdKetCRlo9508Thsjy2n9h5ViLxBoVAdUmqPzPnCYMfheQsiFjZXxcz
         TSObvAzwxgq9ZUmkLObo63QnwVRvPfmUkIpJI89IhPLTQpT8V0JNs9W34o+Rn0bERhzv
         0J4RjjqBwwY6H2eDl7LiVsAE/mqU9T3G3og7BhjUsEm55Xgs731+6KCQQ5h6bK2n+oz2
         4xG5hCwyQ6TzkFjKiEOxi1QVP1SZ4QCvIwSQtaPubibctM2v6d1xF8KrmlPvbyAysFqm
         PMSDCum6xqKWYDgAi3U6Y6wJtD3PZtbn42qNwAY464wtypvkx3KjZWZsD4raEybgqF4v
         gJUQ==
X-Forwarded-Encrypted: i=1; AL+hErHNSnqN2W726HAQqwCrqUYhYr9bZ+5NKfZWaafup9IOAnd4VycUp13gZ9gT1cb+xtsvnmYQXvw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpjlRAj1hz4rLqipaBUqQhoue0Ao1mTexeuDLjzZfNJBRiWl+B
	KEnU2tmz1iDK902YhVtCN28PApUb4Ztwo8zDfLJN5jedrNp+18/iRBJR
X-Gm-Gg: AZFdTZdW9fBS9Iu9C71HdSvqqYGCcp1KJ9fXbHGVNsfP/vsHLJOP/JuVjIpAgVbvJbi
	nWI1qTSmdDaD5UuPUX4d/A94OujSe2FWJsEYqlSzoQ6OHy3MkwElMFUya2F0GDtJMVCxrsI0Ad7
	0jDAEC94luLHmY2EcxrDFxshr43L517/Da6lXPHNwfZVBhVSSNarSzfm+muTlQq4uWVqYxoBE+m
	hHBdhxk4QJN1RXfZZlWcBRfG+zV/mYb+AnuGRX+30dF7yqFA+IMDCvO8RVjA1YuPLd6l9+yV0wM
	l4+OGCHi+m+kWse5bli57XsB+AShgLlH3MpDQ1MnVPRaxAPlUQHaooSUwYiM7LCFH9T7j2Uojb7
	H21ugzx8ISdHeBkpkThYOEHbUdwER2Mqlt+PglEnmpltCbwYYrjtPNi6UGzwfdX8+QH8dz8e3td
	BVUk/5RZXPIbF1oRWCNuGANKRxOpQvU5aZq3cebDz5n06Rv1ZuaTzSIZ7Z1VPO6xt3g0h8tZbXO
	6IdbYSchbe9CASWEGu3rtsnY9GHBghNfHUya1o0oFiupC4g11dcX+kcsKIB/mjoEwU/EN8MbmV3
	EkQWW996R7x/fKLRPK3Cj4mqasbw7T9ljy0+TpSjYibd5ATcqwVpXHfWADg3gqU63vELc3C4/iC
	s30BCFCJLfvWYiILu
X-Received: by 2002:a17:90a:741:b0:3b9:c8da:d017 with SMTP id 98e67ed59e1d1-3bceeef754bmr1049564a91.24.1798645396825;
        Wed, 30 Dec 2026 07:43:16 -0800 (PST)
Received: from localhost ([2401:4900:1c70:74bf:43cd:5a20:384d:3b08])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm35366255a91.9.2026.12.30.07.43.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:43:16 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Punnay Sharma <punnaysharma805@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] platform/x86: lenovo-wmi-gamezone: Keep the selected mode on events
Date: Wed, 30 Dec 2026 21:12:56 +0530
Message-ID: <20261230-lwmi-gz-selected-mode-v1-1-e51df87e7bf9@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230-lwmi-gz-selected-mode-v1-0-e51df87e7bf9@gmail.com>
References: <20261230-lwmi-gz-selected-mode-v1-0-e51df87e7bf9@gmail.com>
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

A thermal mode event has the mode that the firmware is running, and that
is not always the selected one. On my LOQ 15IRX10 with custom selected, it
runs balanced on battery. So after I unplug the charger, the driver saves
balanced, and every write to a power limit gives -EBUSY until something
reads the platform profile. tuned-ppd and power-profiles-daemon do that
after an event, so they usually hide it. Selecting custom on battery has
the same problem.

Don't save the mode from the event, read the selected one instead.

Fixes: 22024ac5366f ("platform/x86: Add Lenovo Gamezone WMI Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---
If the read fails, the old mode stays and the error is logged.

This is one more read per event, also when tuned-ppd or
power-profiles-daemon already reads the profile. I think that's fine, but
on the LOQ 15APH8 (82XT) every read also notifies the NVIDIA GPU [1], and
maybe on the Legion Slim 7 16APH8 [2] too.

Limit reads use the saved mode too, so with custom selected on battery
they now ask for the custom value. On my laptop the numbers were the same.

On battery my firmware probably uses a new CPU limit right away, I didn't
try that. The Legion Slim 7 16APH8 [2] just ignores it there. And the
Legion Pro 7 16IRX8H [3] sends custom in the event when extreme is
selected, so limit writes in extreme now give -EBUSY, which is right
anyway.

[1] https://github.com/NVIDIA/open-gpu-kernel-modules/issues/1549#issuecomment-7183994592
[2] https://github.com/hhd-dev/hwinfo/tree/master/devices/Legion_Slim_7_16APH8
[3] https://github.com/linuxhw/ACPI/blob/master/Notebook/Lenovo/Legion/Legion%20Pro%207%2016IRX8H%2082WQ/AD748CA8B13D

 drivers/platform/x86/lenovo/wmi-gamezone.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/platform/x86/lenovo/wmi-gamezone.c b/drivers/platform/x86/lenovo/wmi-gamezone.c
index c2d64f5265d8..644410ce279a 100644
--- a/drivers/platform/x86/lenovo/wmi-gamezone.c
+++ b/drivers/platform/x86/lenovo/wmi-gamezone.c
@@ -47,6 +47,9 @@ static struct quirk_entry quirk_no_extreme_bug = {
 	.extreme_supported = false,
 };
 
+static int lwmi_gz_profile_get(struct device *dev,
+			       enum platform_profile_option *profile);
+
 /**
  * lwmi_gz_mode_call() - Call method for lenovo-wmi-other driver notifier.
  *
@@ -82,28 +85,29 @@ static int lwmi_gz_mode_call(struct notifier_block *nb, unsigned long cmd,
  * block call chain.
  * @nb: The notifier_block registered to lenovo-wmi-events driver.
  * @cmd: The event type.
- * @data: The data to be updated by the event.
+ * @data: The event data, not used.
  *
- * For LWMI_EVENT_THERMAL_MODE, set current_mode and notify platform_profile
- * of a change.
+ * For LWMI_EVENT_THERMAL_MODE, read the selected thermal mode into current_mode
+ * and notify platform_profile of a change. The event has the mode the firmware
+ * is running, which can differ from the selected one.
  *
  * Return: notifier_block status.
  */
 static int lwmi_gz_event_call(struct notifier_block *nb, unsigned long cmd,
 			      void *data)
 {
-	enum thermal_mode *mode = data;
+	enum platform_profile_option profile;
 	struct lwmi_gz_priv *priv;
+	int ret;
 
 	priv = container_of(nb, struct lwmi_gz_priv, event_nb);
 
 	switch (cmd) {
 	case LWMI_EVENT_THERMAL_MODE:
-		scoped_guard(spinlock, &priv->gz_mode_lock) {
-			priv->current_mode = *mode;
-		}
+		/* Called only to update current_mode. */
+		ret = lwmi_gz_profile_get(priv->ppdev, &profile);
 		platform_profile_notify(priv->ppdev);
-		return NOTIFY_STOP;
+		return ret ? NOTIFY_BAD : NOTIFY_STOP;
 	default:
 		return NOTIFY_DONE;
 	}
@@ -144,7 +148,8 @@ static int lwmi_gz_thermal_mode_get(struct wmi_device *wdev,
  * @profile: Pointer to provide the current platform profile with.
  *
  * Call lwmi_gz_thermal_mode_get and convert the thermal mode into a platform
- * profile based on the support level of the interface.
+ * profile based on the support level of the interface. Then save the thermal
+ * mode in current_mode.
  *
  * Return: 0 on success, or an error code.
  */

-- 
2.98.0
