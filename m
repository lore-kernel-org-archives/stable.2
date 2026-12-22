Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958329;
	b=d/MIo3lPGH8X7lD2/qJuKQUiP9PNaDgJ6qgAput74XPsC2f8F4DC28Zrooo4ZWp9zIQV
	 qjVK5A61ePSoJynfPrIs+Ye214uIWpMvhAMUb0eDrvU3iMr0w0fBtftAY4qNYxuoxKHDt
	 udzqMRqtMtX0htsKqXbu4LywrWelQqfy9KDENr6Jr6gZLWN+Rqne5O/W00QlfaJTvv5vo
	 ZbYVXtDEAWb4OsXAVplEuYxGBkZU+XxTdQJWgvzF+9dwqOFzw01oJq+p722+V5Petoybx
	 HQ1E+yBGcMKu446n5flAixjQE2ET6RAniqClItPAAG5Z0Kb+ghc3dVr0GvUQszxxiTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UpiYj2d9kj6HoyRq0ppOTgRW5YC5FQmzxDrYJ9WDcO0=;
	b=IYvq6dfXhO7DxUye4SKKGBK7rZjEV9XACs59aEH0Qnjx0SNhw0iYbr5h50/NJRm6wzCT
	 B+vQifuk9bPqaxj9EJ3z9vTzDH44P7YDidTF2LV7RHjTK7712H/uP8jm6n8SfRWhuMvpg
	 7EDapkmeAjyfBO86HO1fJyRvR83PnWrhYBN55MLA8GJK4YX7Ok6ypcwGf5DjQsriB6F0p
	 kVAtZMFlQ5bvw6UgVoobvpwrUXZUcVk08DG14GOcnQWlxxF23EstgTc3xYTHjteJwExic
	 zs5bV7FP2OqBcGwIwHTO7ggkb3Pc+LZWPoKHf9lBj2WrZEjr+XzteQErau3rs7gN/iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yo5tVmAN;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B10C1606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 16:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B10C1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yo5tVmAN
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so726279a12.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 08:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958328; x=1798563128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UpiYj2d9kj6HoyRq0ppOTgRW5YC5FQmzxDrYJ9WDcO0=;
        b=Yo5tVmANn/R4rjAgU++ZWfni2T8Y6o3e5l8ujEEUUSOvhkksfNDrSWf8rEVb/rXAVV
         PIw7Om6kS3THBBmk1It/cwUZG9PwD8lDSJ/+IL3mFjtrjEsV+4+bw2GIB8V+kIuRTWf6
         qdsFeqN7oTTzT3i3Ds3SwDDRiMpY8cu6bJtVbAUI1DyuScSg5tNNiQlo6wpQv7cFNGJS
         l/VOneGUhcY2Rox3LcVzkhS/NWQ8p33uh1iFUrKG5EPLkfM3RYBtP/GH2c8URZEBgOUp
         UHElNJ/eFOsYsgSsiDrffTDKFMtc1VHF3XiQO5+ldRYj1C8I4CBDcjuJEA3PQian2ksS
         KBSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958328; x=1798563128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UpiYj2d9kj6HoyRq0ppOTgRW5YC5FQmzxDrYJ9WDcO0=;
        b=l++gN7aEQlsakbdaN31kV22BO5knZKRP5CvuVWoUBRGtgCt/mNT6PPBif8fhal37ic
         6SQ//YrIUOSv/aSXCSPxRaDbTIqDu8DHoK0rhnDc0hRmrR55s7m4cm8EIVmHdX8qVGjD
         Pop/WYVQO7mUjqv01b/RoeyLPsyo7w92KR5uR9AOcYBlZYnwxDxR6R3/gZ422DkXEB40
         ynJbQCKVu13AOJ4QZKGGlx9+0kg0Qi057v4CBMAGdEnTvTsRfgYATYMqWO7Ni0b635Pn
         CP/+S7wFlFthQFz+LiMA6y8sWyhK7FDr7f4p9e08wm6+K4BlLb6t1eKhQJU/73JUG5La
         zCCg==
X-Forwarded-Encrypted: i=1; AL+hErEJpYT12G8OAS/AJvbrXHiDgmo5ptEVT4JBRkwqD0kWbN5TZ1WvK03T99H88mvYqxixsqtYQU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBZJIod+DZtuw6frvkRmghOgwckv00gKlwiSD5FuJgulJORBOr
	GyUcxO+uu3e8UwCZMA5UVYDxqlShibkiMCf21HimXEdbcuyDrE1HtngQ
X-Gm-Gg: AZFdTZfguQDHpDyZWBNfGGIuBSoaB5AuEFzeVgcxUr8M0bC4Y/cCEBt78QaoEXxUwVT
	dLED12QPMUTv+Gl/BG0IDEsM2OvXKrnqOMyu2EhCCBEwh6uA6LSz9XUtkG9zhxm31G3LppRZzcd
	wmPlQ8RR5yQ1KZJRtpsTopEDFfEIEYN7kw5ZqBDjVwK9883/ayJyWBD/DY5Ic5t9XgtNPxL5CG3
	Fr16jUnkDoPTPu6oSjbvO6B0CSsL9BaPaxN/vIh7Llti3r/bMa+1DIr26Kz7/D8yuWXQ9I2xXwC
	vSizMltD7zdS2/y26YCQtItvqWyPe3HOlTFeto/jK85X1q0AFr9+re8VQ68t2U4YMF046qXqvZo
	/Byi6uNRV7WUpLc0mq2xg3CiJq+fUmrmry2aE5scLulAkcewEATJSzAyNNlGwL04oqgWPEo3f7c
	b1VI9ZcPw9gcpqsSUWmNNZPfpYS6lfBQ8qBdkMzdwEHDjGSKxWwwOGE07KlZ62C0iCyScP7cTXY
	iPiI2DUmVP8Iwzmx6wSRpyN77LvoPVA9aGVWwcsY/+dUQWa53Xc1Y/5IND0bWMOjxjonOS5URwo
	CVbTkx4LbxtC3hMPNa3l1oTzM0WRNS01C4U47q5HRmtjjKSyFAHZqaJ8nqc6DP6iqw5X+CR3DxQ
	obDWRQ5zLwwA6Wr/P
X-Received: by 2002:a05:6372:45b0:b0:400:d0ef:1d3a with SMTP id adf61e73a8af0-430dd41b7a7mr2916386637.32.1797958328049;
        Tue, 22 Dec 2026 08:52:08 -0800 (PST)
Received: from localhost ([2401:4900:1c2a:7122:b8eb:5770:4481:42a7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c716caasm3720861a12.16.2026.12.22.08.52.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:52:07 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	endrigo.pinheiro@hp.com,
	filipe.rodrigues@hp.com
Cc: zhenwenliang@google.com,
	meatuni001@gmail.com,
	linux@weissschuh.net,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/4] platform/x86: hp-bioscfg: Fix races on auth token and password
Date: Tue, 22 Dec 2026 22:20:38 +0530
Message-ID: <20261222165040.276740-3-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222165040.276740-1-punnaysharma805@gmail.com>
References: <20261222165040.276740-1-punnaysharma805@gmail.com>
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

hp_set_attribute() uses the token or the password under bioscfg_drv.mutex,
but the code that changes them does not take it. So one write can free the
token while another one is still using it. The password can also get
longer after its length was read, and then it overflows the buffer.

Take the mutex there too. Module unload no longer holds it while it waits
for writes, so rmmod does not hang.

One rare hang is left. If creating a sysfs file fails during module load,
the driver waits for running writes with the mutex held. Writes to
current_value can already hang this way, and now password writes can too.

Fixes: 8646a3b5ee3a ("platform/x86: hp-bioscfg: passwdobj-attributes")
Fixes: b2715aa2e135 ("platform/x86: hp-bioscfg: spmobj-attributes")
Cc: stable@vger.kernel.org
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c    |  6 ++++++
 .../x86/hp/hp-bioscfg/spmobj-attributes.c       | 17 ++++++-----------
 2 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
index 42fc1a8246cd..02c1f7bc9d5e 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
@@ -6,6 +6,8 @@
  * Copyright (c) 2022 HP Development Company, L.P.
  */
 
+#include <linux/cleanup.h>
+#include <linux/mutex.h>
 #include "bioscfg.h"
 
 GET_INSTANCE_ID(password);
@@ -37,6 +39,8 @@ int hp_clear_all_credentials(void)
 	int count = bioscfg_drv.password_instances_count;
 	int instance;
 
+	guard(mutex)(&bioscfg_drv.mutex);
+
 	/* clear all passwords */
 	for (instance = 0; instance < count; instance++)
 		clear_passwords(instance);
@@ -108,6 +112,8 @@ static int store_password_instance(struct kobject *kobj, const char *buf,
 	if (ret)
 		return ret;
 
+	guard(mutex)(&bioscfg_drv.mutex);
+
 	if (is_current)
 		strscpy(bioscfg_drv.password_data[id].current_password, buf_cp);
 	else
diff --git a/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
index 721185714ecb..80cca4eb3b4e 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
@@ -7,6 +7,8 @@
  */
 
 #include <linux/array_size.h>
+#include <linux/cleanup.h>
+#include <linux/mutex.h>
 #include "bioscfg.h"
 
 static const char * const spm_state_types[] = {
@@ -306,27 +308,20 @@ static ssize_t auth_token_store(struct kobject *kobj,
 				struct kobj_attribute *attr,
 				const char *buf, size_t count)
 {
-	int ret = 0;
 	int length;
 
 	length = count;
 	if (buf[length - 1] == '\n')
 		length--;
 
+	guard(mutex)(&bioscfg_drv.mutex);
+
 	/* allocate space and copy current auth token */
 	bioscfg_drv.spm_data.auth_token = kstrndup(buf, length, GFP_KERNEL);
-	if (!bioscfg_drv.spm_data.auth_token) {
-		ret = -ENOMEM;
-		goto exit_token;
-	}
+	if (!bioscfg_drv.spm_data.auth_token)
+		return -ENOMEM;
 
 	return count;
-
-exit_token:
-	kfree(bioscfg_drv.spm_data.auth_token);
-	bioscfg_drv.spm_data.auth_token = NULL;
-
-	return ret;
 }
 
 static struct kobj_attribute password_spm_auth_token = __ATTR_WO(auth_token);
-- 
2.56.1

