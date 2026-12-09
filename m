Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780750;
	b=AwtkNfW8sJ/Aj44gPUD0cdWznjYxP9xHeEI4xbvhGMpoV8qPNioPuyaK7TLvt2PU4Z3e
	 jLT/mcq+z+1h+BpHrEqKXPqbI64ovQWgfbZrHkz3764+isaqk75F0+ueuyKVmUZgcqbk6
	 xsUfr47B+vAalZpd3jWWJLXIrTOvNODZ2sv0DPHK1QrJAnXgwYGvpG04xUEXaWWxlcpjG
	 GQ5gJ7hECZifYBTwd8Y1XWfkrYc6jD0b5flNMLanIh/3lO2Z8/MUpKznsn2A1GEGbeC/9
	 w6epyJY0fBp8bisSqexej+NI9u/O4F/adt8cJmjmwNtWM04Xw6rB/A0K/s68AxFAv6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9oNTgvN+608Ft5y4Ik3KT3629sr6uoJKS5sJoYVK2GE=;
	b=shQd2yqeBL5ZcSuAmJGAAnnIJU/UoqHLaUvLYdbBKV2zHdLTHBP7erRkSMIgKiTbIRkq
	 tPjcGxo90zYXlmddLg+LcgcXMvCGl+t7xMuKnewXFJ2d08Yx9E5Rfyq2cVoN1O/MDXz+f
	 +reZ3A4zBuTW8vdzL7F4F4k594Sy1EK4tOpKNmojDYHHGXQR/QvTT1b9FmLLLojLm3pYE
	 tdO51LIolooJU2Ya7Wu0gCjocKPs1miP8V939sHL4JwNcfFYz2nJjne6KG378Q9HnNGfE
	 hz3whvWFH2S94VChBdCnLpbQ6TRBCXnHvH8HcEwV0uHH5JHIf0OmGNtEGpNovsZFw2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjkzVGn6;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBF6606A334
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 01:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EBF6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjkzVGn6
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5df1f13so385001c88.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 17:45:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796780749; x=1797385549; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9oNTgvN+608Ft5y4Ik3KT3629sr6uoJKS5sJoYVK2GE=;
        b=jjkzVGn6mX96KfW0qjot7lcLKkQuqi439RN1zsR06oOVklUTc491TqP+GHn2UJb4uY
         yq9ItiVXjqin7bQJjvz7qwmnnHh7BBgMvgo4DCN4FT4VhLmuZMTjAzYr7/yhmKk43fmn
         0/HB91WTHlR3fFY27FpUOD0XgpdLSP1JzPT4RkbnUhcnF0kgmCYCcm7Fpk45tQB2addY
         Rfo049djBEcQWiPqkgeaW04jXNk4Gll7Y55HWry3PI7IfuxfttKOTez1ukGIqUn2nExV
         Jbnv7fyQ2M/SthbuPkn3zicu7GRseCFkj4RqbURLf3YpQllvIJqo7KBparZXziF9IHok
         xL0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796780749; x=1797385549;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9oNTgvN+608Ft5y4Ik3KT3629sr6uoJKS5sJoYVK2GE=;
        b=z7xrfbdeAvFcDD/ymG3YTf5JuFmPoglexfcl6f+KpXHgoArF1c3l6KIaGIZ7VF53zU
         JsGvGfLAyPE0FEXJX9lcfhX64qkQSIKaQlyexzUjTAj8y+CDM8rKllv7nmriXwIAs4K1
         gogeNJ5oCh8KRzudLqmsZ2PnzTuLNlVoVHQLhD/NGHBJ2+aEx17zV6/swsxzuF8j0Z5P
         8rnZ+fFDuK2DPHkramkv8VR1O18bSGB56jeKGBqJmfeYzE8ubUhOiNhFDAs4xMU/MDkE
         Y47BuFAT7yqkR4nfJqU0EabapMewz1lq/Nr7YOIXeCGIMRTsPPEi7hlDCcyCibN5IE2f
         S00w==
X-Forwarded-Encrypted: i=1; AL+hErE8rToNC8bu7526C9CthOJfvEc+P0Ip8+nDvb/1vNc5+buLnvzMxOyx56Qjhybk6IaE80lxY8g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pGT/cPXDdqJQ7f5TAp1rDjAaqqF+GUI8pC215f8UyEluOPAcf
	SKdTmHUc7q2bwYFzjUwBlXqugOBcFnWst5wc2ilm7HOV4oyfV/V4fk6S4krJDg==
X-Gm-Gg: AZFdTZfdZcYW7k2fsjeAOme8YqOoLzQ3yzA1pdDthiiYi+BOy9omYrFpLPOD3F3zlCp
	02JEPf56U9W0rCoaB5DRQtvykO7ARGF3ifzrHlolMhwBELIrpqD6Cy0RBTI+WNC0fOCBh28ZMKC
	CyvvcGM+E0ZRpvw6h96dxzS/eCWZVABhWGikEnpDceWxw6gchBkJwk9wB4OVdgjYPCSpfVKsRxd
	P7W7LSLbBDEunyZNRkB3O3q7Ah15s3t+LY3OqIJrTSU4IKgggxlX9f8BSUTygwSJ+sBdIsChf4U
	Pblr7J0s+/59/4FIKSgeUgtIirbXASHTV0tjmNm8w+Rq7qSpyj6r8lrSX6gr1pYBy+ruZzTGBb8
	QRFMsMSNxS/ML7ZxNjQ7DsfukOWa9kSWIrEiVTa8kRt/mOJU/GNjZuwr4tGYDCUPg3m5TmTqnFL
	Pu8ZkswoewjA07y7gLbgc4UzIGrqahZnHC4dWSg0OxkPevRlSeHc1vIv5gw/7A1RqTav2feJueA
	nP5ZweSNy/Yrvhk8qHW/H7lQ0om88V53WQVwKDa0Jpt3l+hGZwCiDuU9/7Q8i6rISLuA+bvb7yS
	zDQg0miPeRXEJi2eCY045G8=
X-Received: by 2002:a05:701b:4516:20b0:1b2:4c54:d976 with SMTP id a92af1059eb24-1b5fe8791bdmr826431c88.31.1796780749265;
        Tue, 08 Dec 2026 17:45:49 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm3338429c88.10.2026.12.08.17.45.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:45:48 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-usb@vger.kernel.org
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Huang Wei <huangwei@kylinos.cn>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 1/1] usb: typec: ucsi: acpi: fix use-after-free on remove
Date: Tue,  8 Dec 2026 22:45:42 -0300
Message-ID: <20261209014542.1358377-2-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209014542.1358377-1-ivanrwcm25@gmail.com>
References: <20261209014542.1358377-1-ivanrwcm25@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ucsi_acpi_remove() frees the UCSI instance before the ACPI notify
handler is gone, so a late notify uses freed memory. Removing the
handler first does not work: ucsi_unregister() waits for command
completions that only the handler signals.

ucsi->ntfy cannot gate that. ucsi_unregister() waits for ucsi_init()
via cancel_delayed_work_sync(), and ucsi_init() assigns ucsi->ntfy
before the wait returns, so a cleared connector-change bit comes
back. quiescing is private to this driver. init does not write it.

remove() sets the flag under notify_lock and drops the lock before
ucsi_unregister(). The handler stays up: completions still run, and
the connector number is masked off so ucsi_connector_change() is not
reached. The handler is removed next, which flushes kacpi_notify_wq,
and only then is the instance destroyed.

notify_lock publishes the flag to a handler already running. Holding
it across ucsi_unregister() deadlocks: that wait is completed by the
handler.

Fixes: f56de278e8ec ("usb: typec: ucsi: acpi: Move to the new API")
Cc: stable@vger.kernel.org
Reported-by: Fan Wu <fanwu01@zju.edu.cn>
Link: https://lore.kernel.org/all/20260718021142.3146566-1-fanwu01@zju.edu.cn/
Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
---
Changes in v4:
  - Gate on quiescing. ucsi_init() restores ucsi->ntfy (v3).
  - Do not write ucsi->ntfy from the ACPI driver.

v3: https://lore.kernel.org/linux-usb/20261208233109.1134380-1-ivanrwcm25@gmail.com/
v2: https://lore.kernel.org/linux-usb/20260903232121.271776-1-ivanrwcm25@gmail.com/

diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
index 9c14f93a9340..9529613d1389 100644
--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
 #include <linux/acpi.h>
 #include <linux/dmi.h>
+#include <linux/mutex.h>
 
 #include "ucsi.h"
 
@@ -24,6 +25,14 @@ struct ucsi_acpi {
 	bool check_bogus_event;
 	guid_t guid;
 	u64 cmd;
+	/*
+	 * notify_lock publishes @quiescing to a handler already in progress.
+	 * Do not hold it across ucsi_unregister(): that waits for completions
+	 * this handler signals. @quiescing itself has to stay set afterwards:
+	 * ucsi_init() assigns ucsi->ntfy while that wait runs.
+	 */
+	struct mutex notify_lock;
+	bool quiescing;
 };
 
 static int ucsi_acpi_dsm(struct ucsi_acpi *ua, int func)
@@ -289,10 +298,20 @@ static void ucsi_acpi_notify(acpi_handle handle, u32 event, void *data)
 	u32 cci;
 	int ret;
 
+	guard(mutex)(&ua->notify_lock);
+
 	ret = ua->ucsi->ops->read_cci(ua->ucsi, &cci);
 	if (ret)
 		return;
 
+	/*
+	 * Keep command completions. Drop the connector number so
+	 * ucsi_connector_change() is not reached.
+	 */
+	if (ua->quiescing)
+		cci &= UCSI_CCI_BUSY | UCSI_CCI_ACK_COMPLETE |
+		       UCSI_CCI_COMMAND_COMPLETE;
+
 	ucsi_notify_common(ua->ucsi, cci);
 }
 
@@ -328,6 +347,7 @@ static int ucsi_acpi_probe(struct platform_device *pdev)
 		return ret;
 
 	ua->dev = &pdev->dev;
+	mutex_init(&ua->notify_lock);
 
 	id = dmi_first_match(ucsi_acpi_quirks);
 	if (id)
@@ -366,11 +386,14 @@ static void ucsi_acpi_remove(struct platform_device *pdev)
 {
 	struct ucsi_acpi *ua = platform_get_drvdata(pdev);
 
-	ucsi_unregister(ua->ucsi);
-	ucsi_destroy(ua->ucsi);
+	/* Leave the handler installed: unregister waits for its completions. */
+	scoped_guard(mutex, &ua->notify_lock)
+		ua->quiescing = true;
 
+	ucsi_unregister(ua->ucsi);
 	acpi_remove_notify_handler(ACPI_HANDLE(&pdev->dev), ACPI_DEVICE_NOTIFY,
 				   ucsi_acpi_notify);
+	ucsi_destroy(ua->ucsi);
 }
 
 static int ucsi_acpi_suspend(struct device *dev)

-- 
2.43.0
