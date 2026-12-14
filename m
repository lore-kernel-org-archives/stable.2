Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243298;
	b=Fz4cg0aG6LZT7YV457CZ/gWyzwwNaIGfzWUnT1FdmrMr7OSjdwRoBJ3db1cGZb9A1qpG
	 keDnLAijmNIJGHQrrxSXz4zZ+LZOmbGYMb3oNlGJZ6Z+E44HqMfd9qXziAq+DtGrH9eK2
	 RVAtoPekePuSkO5gqW3ppih6lC6es/EBTl8RS0d3hAqVn1mA9CBV5+/bJ75vWLakmfQWM
	 ig+NKxAzgxzUY8bLn44axGRr3P4jL5jbympU+K7iTqo7lkPwX4wbgs97L+cTjoeNfpf59
	 3kpRHvzgwIY0XijMYSIXoMZIKscCgnZFokMiFavlAzJhvXXgLphXIsAw0lRUsAVSOGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Xansr4tZ8rlEqAgY5GAjFteiMVrDZ0w/XPUKY57mhek=;
	b=2gsqzEaKz93L73cjcjJZzwAkebO7mkaCZa45ha+qMdTn+oKLgblrb0ezAlg45Lv17Fj/
	 soNFTbbF/iq/Y3NaE4ANqP/ayAKy/dJDllyAi+iAhOVYVrL1Bemz7lZA3MVzL5WHguTCW
	 X5Ed4AI0mtehZ4Q+HNTNbY+sTrI7U0nP2Y7gSrJwzE4FnjxxQ8vqVfLYy7ye8TVOuZeQh
	 tDP6w2rooaioLLgaSbh1c2kDlXHtjyfkvZSvFPZFEAqmuMb00SgXrmNRoxMrpgZrq/INn
	 OXibL1LXoW4DhA7pfhQW3Nkw6KZ1rgvXJdBhiVPaTCPe0K0WobvGRzzWMoSJKOVXPdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ve7HPUOg;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E3D606A33A
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56E3D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ve7HPUOg
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-862aca1ed4dso1166588a34.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 02:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243297; x=1797848097; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xansr4tZ8rlEqAgY5GAjFteiMVrDZ0w/XPUKY57mhek=;
        b=ve7HPUOgO4X18jUUgr7tWlJ1XoByTVznDgXLz8heXPiaRwMP0Ro8KXUP1IApWlQ10d
         822bhWXK4XuorL6ZyGYO5zu+x/vjid1clsYPr1R3oAToUfYF7iMbsM0jWYdKNWkNR6mI
         IieINtfHECLNF7cBcplsR2Z6oARAg9S7j8MpSyUqOWQVTuJE7RCxl/MlVcVu3Er6EqcJ
         zrgE2MLq+6p9Qv6rcO2Y/K732joAd+ACtRGVVl/prjbot4ZmM5iIUNtiFKRKCWZyJZho
         /bBsKyNHfHCpIimHO84ZQDa+pcuB2P2VStZnZXAL+BqTGtch0K8GRWcZvQlhy3/cppOX
         eTvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243297; x=1797848097;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xansr4tZ8rlEqAgY5GAjFteiMVrDZ0w/XPUKY57mhek=;
        b=2Xs2tLjEKic6yHz/L9f7XIxUM4JLQ3jaPM49etduPawhtpcf2QA9AyiVXEjuwK5eJ6
         8vmA9JrxlEXOHQWqTZNeqs27ZSsAK2ZmkuEILM7sXseQ2Me9llyNryz1TYtAxhuRV6Xw
         m4ZMzHNmwmfbR5u0zQOtI2YL1DqAIS0En85XcNMqmVEE7cPtUYfMvGn4ntFSJZv93utb
         OJKhIckbCJdLQuVLUzaVKI3NTn4IFZ2Dph+FF2QONjK7mCVrhSdMaVUDmoPRMobk/Jkw
         AZxNqAh0f6g2w9XmF9jejYi1OGb6oLS0fnV8QkMFATtISZU8iBupZTcaBCMR4c4+lv5x
         yH9w==
X-Forwarded-Encrypted: i=1; AL+hErEXs1ijurjUQOwgP3kxCzL/Qwg+H/tGDkaVYYYt7ZA8Z7dkl5X52wnIGJCDWroB+AhUxXK0yCY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dKOCdQkjASIhKWH/R4Z5I86TZex+mnakzNEkBOzrqHoza7Azq
	2EpV0SK67WRNnNvJJgcJ6wht8J/ZLJaWobv5E3Y7SfyCnSY8R/gzFdAF
X-Gm-Gg: AZFdTZe8YvaL9U2cDVCls8nV0rDX1DGXs47gWgJL5ASuMV6g949jsP/cMm6AFlZDwsG
	CsoawamJBybzrC9bP+5S+CevS/mhAvgyvN4vX52kvWD/KJ/++GOMMVWd/ukRMM9O8iTbyIVdI15
	b7uyfvwOOiRytWzbMZJbzQfLszTIybVg5VG6QROOjUGEY86xVO+q4IFGnrkuH1Wr8dzN9EQBD+G
	IQY4yfogbuMAUOJj3XzR47mY/b7sWGkL7untXQrakgtu5UgoP+iJ72tCXtyh1TrDYtWw3hxrnWn
	lPaELJWAiNe9VAPi46OUFSHoLkfzX8s6eRCzEQbsqqrD1zS5+8OiI7NoAyHZ+PHpfdTPU1JaYBf
	JiIkm4ctHUg4xxEXqsBmMdN0oJBdXiiEd5BfB2qNloqjIu4v/AtwmxEwWAS0u6BNutY/LLwA0Ay
	57z8Un6LoPZmBUAYIzoyg/tlRWYvLiqXfGT4YRvtRzr0U5VlCmrohoOua+r1WBi9pbJR5tnzB1E
	2dcp85qxggYjmt+e78UtthCpsZIbe6QsirupRygJxRIXu4mVP7WD0JZ8XZByawS+I8nzk3Obz4F
	CA2nfJw0F96GMo8mPnXgtt1JbCmq1+Q4ILElBgE97sRtzIcjnSU9zqe6HcgoQVrT8JWqmCBb5Zi
	OVGo5hGPYfMa1sqrKE3Vw80d/M5fhu0Pst1BjV/Y0DQaY0X72caesA2M6zA3wU91SESs/Ecl9G9
	7tiytokI7DV6fq1zfvZHHEHT8FEJxjcD1Oal6Bd5N2q7CbC8oTfbFOajwdw3trt5wYqDDrCujUq
	xza
X-Received: by 2002:a05:6830:254a:b0:864:4f11:4e35 with SMTP id 46e09a7af769-8646f72d15cmr8837384a34.14.1797243297008;
        Mon, 14 Dec 2026 02:14:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm4999495a34.11.2026.12.14.02.14.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:14:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 03:14:48 -0700
Subject: [PATCH v6 1/7] nvmem: disconnect published devices before
 registration rollback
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
Message-Id: <20261214-submit-nvmem-provider-lifetime-v1-v6-1-6d0b64fc971f@gmail.com>
References: <20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com>
In-Reply-To: <20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Khouloud Touil <ktouil@baylibre.com>, Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, 
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A consumer can acquire an NVMEM device as soon as device_add()
succeeds. If sysfs setup then fails, registration can tear down the
layout while a cell read is still running its post-processing callback.
Normal unregister disconnects the provider and drains I/O first.

Use the unregister path if layout or sysfs setup fails after the device
has been published. Clear the layout pointer if adding the layout
device failed, and send a removal notification only if registration
sent the matching add event.

Draining I/O protects callbacks in progress. It does not pin the layout
device for a consumer that releases a retained cell after unbind.

Fixes: fc29fd821d9a ("nvmem: core: Rework layouts to become regular devices")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/core.c           | 21 ++++++++++++---------
 drivers/nvmem/layouts.c        |  1 +
 include/linux/nvmem-provider.h |  3 +++
 3 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 1b09f5ee27ca..0ac27a13b43e 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -26,6 +26,7 @@
 #define to_nvmem_device(d) container_of(d, struct nvmem_device, dev)
 
 #define FLAG_COMPAT		BIT(0)
+#define FLAG_REGISTERED		BIT(1)
 struct nvmem_cell_entry {
 	const char		*name;
 	int			offset;
@@ -1096,7 +1097,7 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 
 	rval = nvmem_populate_layout(nvmem);
 	if (rval)
-		goto err_remove_dev;
+		goto err_unregister;
 
 	/* If the device has WP GPIO, default to read-only */
 	if (nvmem->wp_gpio)
@@ -1105,19 +1106,17 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 #ifdef CONFIG_NVMEM_SYSFS
 	rval = nvmem_populate_sysfs_cells(nvmem);
 	if (rval)
-		goto err_destroy_layout;
+		goto err_unregister;
 #endif
 
+	nvmem->flags |= FLAG_REGISTERED;
 	srcu_notifier_call_chain(&nvmem_notifier, NVMEM_ADD, nvmem);
 
 	return nvmem;
 
-#ifdef CONFIG_NVMEM_SYSFS
-err_destroy_layout:
-	nvmem_destroy_layout(nvmem);
-#endif
-err_remove_dev:
-	device_del(&nvmem->dev);
+err_unregister:
+	nvmem_unregister(nvmem);
+	return ERR_PTR(rval);
 err_remove_compat:
 	nvmem_sysfs_remove_compat(nvmem);
 err_put_device:
@@ -1132,6 +1131,9 @@ EXPORT_SYMBOL_GPL(nvmem_register);
  * nvmem_unregister() - Unregister previously registered nvmem device
  *
  * @nvmem: Pointer to previously registered nvmem device.
+ *
+ * Disconnect the provider and wait for in-flight I/O, including cell
+ * post-processing, to finish before tearing down the layout.
  */
 void nvmem_unregister(struct nvmem_device *nvmem)
 {
@@ -1139,7 +1141,8 @@ void nvmem_unregister(struct nvmem_device *nvmem)
 		return;
 
 	nvmem_disconnect(nvmem);
-	srcu_notifier_call_chain(&nvmem_notifier, NVMEM_REMOVE, nvmem);
+	if (nvmem->flags & FLAG_REGISTERED)
+		srcu_notifier_call_chain(&nvmem_notifier, NVMEM_REMOVE, nvmem);
 
 	nvmem_sysfs_remove_compat(nvmem);
 	nvmem_destroy_layout(nvmem);
diff --git a/drivers/nvmem/layouts.c b/drivers/nvmem/layouts.c
index 409909e3244f..74cb4e59760d 100644
--- a/drivers/nvmem/layouts.c
+++ b/drivers/nvmem/layouts.c
@@ -118,6 +118,7 @@ static int nvmem_layout_create_device(struct nvmem_device *nvmem,
 
 	ret = device_add(dev);
 	if (ret) {
+		nvmem->layout = NULL;
 		put_device(dev);
 		return ret;
 	}
diff --git a/include/linux/nvmem-provider.h b/include/linux/nvmem-provider.h
index 6063fe5b7784..dcf4c52b62c6 100644
--- a/include/linux/nvmem-provider.h
+++ b/include/linux/nvmem-provider.h
@@ -107,6 +107,9 @@ struct nvmem_cell_info {
  *
  * Note: Specifying name and setting id to -1 implies a unique device
  * whose name is provided as-is (kept unaltered).
+ *
+ * Provider callbacks and @priv must remain valid until nvmem_unregister()
+ * returns, or until a failed nvmem_register() returns.
  */
 struct nvmem_config {
 	struct device		*dev;

-- 
2.53.0

