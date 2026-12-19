Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720891;
	b=ZSrBW271iObaTTopl6AiRe5kapccGjspviEr/5UoLX1DsDzk+OZSsimEE7Mn4Sp0sHJU
	 U26+EvXBmaxeann1ZMpjsdOQt77RefwezZdHGRZVEMJ2KavLhjG2VGUZ1RKMGAVCzbMUh
	 YN1il/d1xs0MDtwbvAU4sg0qjaaA8rqjdZ2TBUme/Yb4UbsJp6/N/IAlUblybdPwBmSeO
	 RMoZc90MmL5uZkjaVZOUOynYnfu4/xpzGnMnFeIGNfV0mFi9LnUgyYZjCP7JPySFfLHoz
	 uPF8BwZJIIh92kxex+J7Mm1QIIPvFSOETfBaGjLWf2bnFCJ+rT79MBJItWjyy5lSGqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IdB1RY7XsoqutlzZ3O9OCPu/r6jwtPUoHNVXeo9Hbnk=;
	b=oL7PAojDWCr4z19jqSoeP2vE0V8p1TskvQ5gGoIvRw8iKKyITzGJxEnoW62MhkClFuby
	 cyX10qzbky99NViiJr7fEK/zDzxIcEJd3LgVyOG7cSdHfmr/n59FMx8mvmfZ/cbUJHFyZ
	 t9Oy4fTiR118w0aqnh0Lys2QxKbhVxHynaYDOaCoE+59cfU7wSTm2hrV9WgVTsbfkFZtz
	 nad8Z8QfqSKw7ENTfY3+kB3k8bf4nUidql5jXTlEYE/S5SpDOvr7v1LSo0Jw1TlJM/2fn
	 gIkDQDEGURtzFZo0c2kswm8ZfAs4gvEjFXE2RcQE+ZZTunhy/4dWJYEW1ulTEfCPZiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l6S2g2Md;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC2E606A33A
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 22:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AC2E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l6S2g2Md
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-865d82bfaecso1978749a34.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 14:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720890; x=1798325690; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IdB1RY7XsoqutlzZ3O9OCPu/r6jwtPUoHNVXeo9Hbnk=;
        b=l6S2g2MdxG4rVckItHtcoUsq2wSbcBLG6+wsEqa66Ez+oVaXaCfQ6wJHrmuqOK631U
         H3dCiLAANXYfP3v69rGvGL8U9gRw4g4T4AhqpQ2Wx8YnNJTHoqZXOCF9BLNMUWSqFZNP
         TaAgXq5Y2pFfyiwzmURz7wq5DerSkey+j639NA2eH3nZ60wUVWWf/FUUKfweX3kOqLrf
         fVHtkm6F4Q7sP6T7ZzJrUH2nKm1mNJGIuoTkORA3jnElcbqD5N319wJ/po3RvFiLbC+V
         vUW5hvpqJtEhACn0/jfpcLpyotV+kehKpAVCOnDI6Z+0kvVHKy452pKH/EjRj+vI2sgb
         WlWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720890; x=1798325690;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IdB1RY7XsoqutlzZ3O9OCPu/r6jwtPUoHNVXeo9Hbnk=;
        b=ghbeK718hgNYM0UfM6ucVuQoEeet/Eeqnit0YsyzOWpqEPUWkxFZUNvAF3AqlGhngR
         KsUruQyan4ARGU5yamg1TY+QI364naFHCtM+x3umFedkxXDxIHKwojbm5XDzru8z+hDx
         YXXcGUGvrbc6KiZiw8ZkhgPL8eI0R+TS11lJSPyLcmUwqn7pLqR/A0QsZxoLT07+koOn
         P6kta2JY4X2tXkN0oWH1k4uAKu+vg6veeyfJ6bKFSdG1n50T4jSsTeTrliA1FIjy0Ny0
         AK08ufORAROIjOVyi207Iw+/dNoIRvMF1x5LQqUtMvf78EyIgVvxTHU6EcWAWcgyeHz/
         49Eg==
X-Forwarded-Encrypted: i=1; AL+hErFUGUHwWwJzKTGqZGUD2sHlevFTiARZMGutG5UKJYb2Vl7TIZKK0hUd5k9fXtw6NM+BaeqLUmQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRmlZ0qQtSgAvZft6XtbUJJINfme0XjE7ucwMKoMTrhHTdtFdi
	ukKMY2VCAieT8Rg9r6wNOaFCeDGGrkEDFFgLe+oEITrdBXto4SinADp9
X-Gm-Gg: AZFdTZeu2/THmMMP/Mx2DMV4pG8nQJTVhAfUe/xpxU2mUBHS7owDKAiPxPKtiH5fCzA
	rY4soRa0fEdXzTl44jbJLNDXaBpKTy9esEIvAYKYuT+5crXjNfvk/7AVyfBq0+RfC7GcZLxeYWt
	aHIAwNEUzT9B72GBerbHR1CcFwNNl7fyagvfC9IR6QsBTaEhhQX2VyQW97fDKT2HYCbT35EG0J0
	XpAFVy0m3zvDO6Vrdd16n3Q3KrUn892sjBrYzfK9FnNo9D/317Hu7Q5EMVmfijydGn9cvqNZLT2
	A+yVbPN9UfHR88vCSixl9po1+gZ5Z47YT97LRhrFKnI0VKg8CddYYK1XpgW2ElCrsAyDfswNpwy
	q+O/+A+VMI+qmZBPOH4WY+desQNO2twRZzBnN0gkoaemzSbYW1b7gJR9tgfYqwQ1ydRmUlEcB09
	+u/leSF+0SMXAl45w8f6VLqI3kNr2NGCGGP9a+JJ4DMa0WZxdUJxytrHe1T7KI9PI06dutuPUrJ
	Hb3hsTShIetnE85E+y75izqsCfe27EE8IhwpX6b7KlrMecV7Y/LWHm3rqFUtijV58hOAj7lRPRc
	yFE+OVaLA0VDN11Y385jDLi+RI+GY1btLIhbpQ6ntNUAbK21M1w4dnxH31WSURRyZA4gnp70MFy
	vqtQfIw5P70OcubbyPBUMEWQgGCToOrTdk1rxA/EnCBOiRi0q11q9iWI18qlI2M3+zpR4afCDnr
	jXzFjf7itx6MraBSyU3c4mVFi9GFFobsyh1AKtMYWXohbXVFeTYm70CVj/lBtAytJ8b/eD3AVp1
	Bc=
X-Received: by 2002:a05:6830:640d:b0:862:c9e8:5776 with SMTP id 46e09a7af769-8664ba69edbmr2341922a34.9.1797720890043;
        Sat, 19 Dec 2026 14:54:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe76sm3278501a34.3.2026.12.19.14.54.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:54:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:54:41 -0700
Subject: [PATCH v8 1/6] nvmem: disconnect published devices before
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
Message-Id: <20261219-submit-nvmem-provider-lifetime-v1-v8-1-fefead5f6833@gmail.com>
References: <20261219-submit-nvmem-provider-lifetime-v1-v8-0-fefead5f6833@gmail.com>
In-Reply-To: <20261219-submit-nvmem-provider-lifetime-v1-v8-0-fefead5f6833@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>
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
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/nvmem/core.c           | 21 ++++++++++++---------
 drivers/nvmem/layouts.c        |  1 +
 include/linux/nvmem-provider.h |  3 +++
 3 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 0da4c509ad40..a6b558f22231 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -26,6 +26,7 @@
 #define to_nvmem_device(d) container_of(d, struct nvmem_device, dev)
 
 #define FLAG_COMPAT		BIT(0)
+#define FLAG_REGISTERED		BIT(1)
 struct nvmem_cell_entry {
 	const char		*name;
 	int			offset;
@@ -1100,7 +1101,7 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 
 	rval = nvmem_populate_layout(nvmem);
 	if (rval)
-		goto err_remove_dev;
+		goto err_unregister;
 
 	/* If the device has WP GPIO, default to read-only */
 	if (nvmem->wp_gpio)
@@ -1109,19 +1110,17 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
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
@@ -1136,6 +1135,9 @@ EXPORT_SYMBOL_GPL(nvmem_register);
  * nvmem_unregister() - Unregister previously registered nvmem device
  *
  * @nvmem: Pointer to previously registered nvmem device.
+ *
+ * Disconnect the provider and wait for in-flight I/O, including cell
+ * post-processing, to finish before tearing down the layout.
  */
 void nvmem_unregister(struct nvmem_device *nvmem)
 {
@@ -1143,7 +1145,8 @@ void nvmem_unregister(struct nvmem_device *nvmem)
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

