Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772677;
	b=jjjiA5/mIhm/wRdsM+6HAdsnQPrLj3TTyY7TMeMe8ul7gdtHTOsNSDdeEKGdBepm5GKx
	 b5b5Y40zVHygHimeCsDEmjxrvJSXf1XPBHtbadsP15Ex2KwBlAXQIkYVpwuwyDO/BdYDN
	 n48Bua+C5juYnXeQXSZCAees44smr+o00pXm+9MlEhGR8qE7HFGBoN9vWYi59/ku1W46/
	 XdXpEQJ1LLXEdFnRcfjtTHL2AiCg2Ks1e1TEK2uDc2/fPGV/ty2/N2pac9+SzUGR8udiY
	 XvkgwN32pF6FHbS69kfpsPxPHoxPBIPMDS9+sUYn2a1yKdKJByyHHpAj2tbWrNYU+qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=z+1J3NdfWgTfIvAR19NpfVyEa7oWLMemUIp4vVmVLmE=;
	b=YVbGpCPYYecDuaXqYcMaP/uBVdu96bj93YeQsgSnlM7ay8A+zG5JxsEJ/IUc5DCCSJy6
	 w3s3cGVXiCQ9HY6+G5PLxWPPqSw6vkiiTpv9OQ4DJx72mRUDys2xw9QGioIkPZ7Vww2io
	 E1TGPD4Vo4y+/9MG+qq2RwJ8gpJV6YVXJdHK3CR8OBepGvZdroq23ZMiTXBDSdBZpLWe6
	 SgYm3yNIKZpn5yBlacVGQJ2wK1Q838OF0Hh4xzcXN13DCEt0+hy3uzl59dFuQ0+bOlgn2
	 DRcg1X36WbpMwbGYhsLJt9KzordVbraBJ6tyx0yH4LWhGaDY+AJ3OC9DGZC/coylmIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OrZFW+1S;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7CA2606A333
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 23:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7CA2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OrZFW+1S
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b589050416so440433c88.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 15:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772676; x=1797377476; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z+1J3NdfWgTfIvAR19NpfVyEa7oWLMemUIp4vVmVLmE=;
        b=OrZFW+1Skl+BLslzlimIS9m+YVO0btGZJg6jKYGmhjSqjVMjvbk5j7DiYvX/zdrc9t
         R3wKLdjhCY5ogOnxpg+wtgCYSANCT8GxWYMFs2rXXcR76Sbe+jcGp5EiNhUwfSHW/Q8p
         AfmOvqGJGPD9Zo7SGZiEMRToNjSHCcMgBpV2ax0V1Y4j1fhPVKjYysyuWDgIDNMx7vsN
         Qfm8irG9z9VaJIowP2azN5nVa/XnrKC/hHkPHVhIhmdiYoo82/E1rPkKelyGNNOl3uFr
         sWnB1FVGpsuktcCfAS8NcE9dVM1+WVrQ46VQIWxLi5eZLsCYkoyz2gTpxKLiQnBUaqGy
         ATzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772676; x=1797377476;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z+1J3NdfWgTfIvAR19NpfVyEa7oWLMemUIp4vVmVLmE=;
        b=z7JA8LrL8IPpoKy9w58XpC2GsNwFrvkgyvO0odYvkw14J6aEgZdNtZdqnJkfyg9KM4
         t1Zv24dZC9or8AWh33FS0yJ3LA35lz23L6XXlgw0exCsKfhww2/vmYpAA4URNFzOMrS+
         qvGw2p/7ErfflN+Mq8R5e2RWmmJxfgoYaMhs4P6uZ7tzllptbqB5DltlV78fqijVi7Yo
         Pg3fGVwHJz2M5tgRsZK4lSa/ZVLbZv0oPVRDiCC0CPk4r2Ekzq0H0lReQxvAvj1A1ANP
         rWp65mLxbLBst4FiOeZAFEtua1Hp/gC18jZfJCIUnUxFd2yX+YSPkt1Z6piG4l2ImVbY
         AB8w==
X-Forwarded-Encrypted: i=1; AL+hErGoF30up3lbWl/m+QBdxom0iX4BmXEYsh3RHUn5Qdp5WIzSqQNJYCxbsIbUxsupFlzA9dmnJZY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jPj5kV024VpqFYac94gsBkZIyUG0xuCqOXlat2YZGDrBdz7sL
	9cqg6KIzyYLZM18xXr11bJ35e21yXOc5DwR6FJURpTVrd2cV2Nx381cb
X-Gm-Gg: AZFdTZd68DOeJKKFawP8ud2uXZyd8VgF3qnFid4N6N605/gk0MJndex2PP/PgnReqWJ
	uWWfwe30y97GDvHxYBXMH3L/1/ILXs8gGq+0Iwu/hBuUX/YbU7dqNzKrwUgWB/cdxVe6tO5MVLw
	s26oxJWGmvSEertqVU/3yBC/iJHP1/5OQq63nvWaDno1h619MTmk+QZX6UdgAlYri5xp9bxEui1
	Z79inP6HRVqzDZGFAhEHeNB6iSGJiu+AJP/RaYD/uJFuw95mhH/h3n9Ot0n+SGT3trDqyJPv9/R
	SsFS/pj5jJ6miyI+9/iQPC4DHj9cqWI7XAwThNFIDqXL5CFy2dGnFiTnvCNwT1Lr6tjKZgfkCZS
	ezceX/xxGkrAR81eUGfG/RoHQbET75oP3o6DQsA6OIUKRRhCqB6p08CGfunJnUQwoCIgbrTvj11
	yvZhwwTohjyD1GSEzWOZkGwzGqGxS0fxo+MUY1X1q1DzVoWm6H/6TYCuGa2bwQXJ6RTsXgSAb5o
	NItDzRaCx13ua4//Kne3mAljy1tnc+DeBDs+6DSC+AEi52uD0w8MhyfROmujg7giWVxkbc62JBT
	mQincdqI2ABIEjrFlDNpH8WKlW7NQ1QedJ2qrMbPP7/z
X-Received: by 2002:a05:7022:b047:10b0:14a:8df8:56c5 with SMTP id a92af1059eb24-1b5fe846b10mr570674c88.26.1796772675934;
        Tue, 08 Dec 2026 15:31:15 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66d5c8sm1898030c88.8.2026.12.08.15.31.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:31:15 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-usb@vger.kernel.org
Cc: heikki.krogerus@linux.intel.com,
	gregkh@linuxfoundation.org,
	fanwu01@zju.edu.cn,
	huangwei@kylinos.cn,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/1] usb: typec: ucsi: acpi: fix use-after-free on remove
Date: Tue,  8 Dec 2026 20:31:09 -0300
Message-ID: <20261208233109.1134380-2-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208233109.1134380-1-ivanrwcm25@gmail.com>
References: <20261208233109.1134380-1-ivanrwcm25@gmail.com>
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
handler first is not enough either: ucsi_unregister() waits for
command completions that only the handler signals.

Clear UCSI_ENABLE_NTFY_CONNECTOR_CHANGE before unregister.
ucsi_connector_change() then returns without touching the connector
array, and command completions still run. The handler is removed
after unregister, which flushes kacpi_notify_wq, and only then is
the instance destroyed. The mutex is not held across
ucsi_unregister(): that wait is fulfilled by the handler, so holding
the lock there deadlocks.

Fixes: f56de278e8ec ("usb: typec: ucsi: acpi: Move to the new API")
Cc: stable@vger.kernel.org
Reported-by: Fan Wu <fanwu01@zju.edu.cn>
Link: https://lore.kernel.org/all/20260718021142.3146566-1-fanwu01@zju.edu.cn/
Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
---
Changes in v3:
  - Drop the quiescing boolean. ucsi->ntfy is the gate.
  - Take the mutex with guard() / scoped_guard().
  - Cut the comments.

v2: <20260903232121.271776-1-ivanrwcm25@gmail.com>

 drivers/usb/typec/ucsi/ucsi_acpi.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
index 9c14f93a9340..0b6602ce5aed 100644
--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
 #include <linux/acpi.h>
 #include <linux/dmi.h>
+#include <linux/mutex.h>
 
 #include "ucsi.h"
 
@@ -24,6 +25,12 @@ struct ucsi_acpi {
 	bool check_bogus_event;
 	guid_t guid;
 	u64 cmd;
+	/*
+	 * Orders notify against clearing UCSI_ENABLE_NTFY_CONNECTOR_CHANGE.
+	 * Do not hold it across ucsi_unregister(): that waits for completions
+	 * this handler signals.
+	 */
+	struct mutex notify_lock;
 };
 
 static int ucsi_acpi_dsm(struct ucsi_acpi *ua, int func)
@@ -289,6 +296,8 @@ static void ucsi_acpi_notify(acpi_handle handle, u32 event, void *data)
 	u32 cci;
 	int ret;
 
+	guard(mutex)(&ua->notify_lock);
+
 	ret = ua->ucsi->ops->read_cci(ua->ucsi, &cci);
 	if (ret)
 		return;
@@ -328,6 +337,7 @@ static int ucsi_acpi_probe(struct platform_device *pdev)
 		return ret;
 
 	ua->dev = &pdev->dev;
+	mutex_init(&ua->notify_lock);
 
 	id = dmi_first_match(ucsi_acpi_quirks);
 	if (id)
@@ -366,11 +376,18 @@ static void ucsi_acpi_remove(struct platform_device *pdev)
 {
 	struct ucsi_acpi *ua = platform_get_drvdata(pdev);
 
-	ucsi_unregister(ua->ucsi);
-	ucsi_destroy(ua->ucsi);
+	/*
+	 * ucsi_connector_change() bails out without touching the connector
+	 * array when this bit is clear. Leave the handler installed so
+	 * command completions still reach ucsi_unregister().
+	 */
+	scoped_guard(mutex, &ua->notify_lock)
+		ua->ucsi->ntfy &= ~UCSI_ENABLE_NTFY_CONNECTOR_CHANGE;
 
+	ucsi_unregister(ua->ucsi);
 	acpi_remove_notify_handler(ACPI_HANDLE(&pdev->dev), ACPI_DEVICE_NOTIFY,
 				   ucsi_acpi_notify);
+	ucsi_destroy(ua->ucsi);
 }
 
 static int ucsi_acpi_suspend(struct device *dev)
-- 
2.43.0

