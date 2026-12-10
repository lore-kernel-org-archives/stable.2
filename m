Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899066;
	b=Apxf/bFnxvh948Xxf1BktHT59nu0mKSECIDgdnUadIl5LDnq+FoGGF992uF1toAHNdbz
	 sYmIXCcdSEJjT2Oj1kyuKoYQLCDDAgPxvmK4t1hDa6htRvEuFCaVhTgoys32HJjsakGSO
	 qFcpemMlt/ZrJrW3gusc1Gsa4QSbo8LhpsaRavRk8mJSBwJiENyqYWAAYvevRnlJ8FTK3
	 KceWCyGy3mXKLrhU4jy3wMzCTDRw0gbIguA1yX8Bs9SQ4eoEI3P1k6hZESRbLXvzWBbLO
	 YNWmQlgpQ836MoIrkOvnpRF+ttqgzeEpjrNcCyVY+tiRO2H1TzDbfYTySNhRcNlxGQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Xansr4tZ8rlEqAgY5GAjFteiMVrDZ0w/XPUKY57mhek=;
	b=O8UK4fJBYTFQkINBLK9nfyN7uTgF4WFRMEiGDieQOMK1lKOtH6nrlZlUKZvgRN3jxceI
	 aSVDsGfJD0SYtlWkvyti1s9xWfm7hhtucQ5K6yXT3XfY2EtOedb2IDhqCVgdHAkzf7amr
	 QSk7tnHCL9myBNztDKXX8WmO20GMC66V14na9y9vJLdERrvxgrt0nO4syVPrlGDFKyUli
	 i83wApMUbiHHKEGqGlDR8GLuortwyVsIZ6TFT+Wzk83xaCCbajsx3LO+FcRG7BSwvd8vP
	 d2/klbfNEZDh9tdPX1a1KCkFzlLCI0rF3NPt00Y9t8YI6cFVqIZ65DMxisaA5PoyWfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yPVYpnBK;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F714606A686
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F714606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yPVYpnBK
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-85a5455bd3cso245107a34.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899063; x=1797503863; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xansr4tZ8rlEqAgY5GAjFteiMVrDZ0w/XPUKY57mhek=;
        b=yPVYpnBK/5kFqBR+nOTrnQVQMLkSLls48t1sQH8Eq9FNIhon4hneudHt/Qy1OUz2K4
         HwcXLlU3qp7mQg7C+CxmxpMtM0b9cJH5562MqwJmvXoosvKUOopso+Emo/2ko8AOPkYT
         Rp9xQ9BBhSqUmm8cbT+q/Qr+PmXfmbkW5Hl+jIMjC0xWQ6MLlbk5ZEPFpRQPDEfyJm6n
         6kC6rUn44BrizShqEcqogvK9UBuQ1RVwk2TjNiTxprDTvmdvJj0ssNtpxhZQoinLFrO/
         eEjDl1o1bUZByZMPMrLBLYgddpimevv5r/r72eBOK7ai8K4o5QDG9RcArl0KFM9Xn93Z
         ScZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899063; x=1797503863;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xansr4tZ8rlEqAgY5GAjFteiMVrDZ0w/XPUKY57mhek=;
        b=ZSoF5gia+653oA7a5EJMdSD06SzoiJKXnck+Xlf5JkZMPaVIg8n+onDNrKeem7bjKZ
         GZom9OAPmVaUUQuBZJLkURntQ/o2L9JT9kJlGl8j83fi7P3O6uR9WNKV4oZpn2P+tJEJ
         Pgx/cRBJTnE+gaoVjFORJgkdtRlpzWAzNOaZWvNHThhSBm1G6fIy4/LHn5XFyC6pWuv4
         vzBeGdDY5SsparETeOtCy3sQplXJBVCOVpB3Alh/IpfwyJeaN7+7GtthivKS50yRIS6k
         pqDp8EMhhONR3CgRmYXoaLeu233C+w2RTixZyGKM4iWjamzV6bUrdC1quFrX+k7SbTyv
         a/PQ==
X-Forwarded-Encrypted: i=1; AL+hErEu8OoAILpRN2h9XQK151gMltzHEGjQY11P7kAA6JCO5/J+f8Uga8nQe+QG/a0x1nCfZb3vIU4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3TM8WDkqr1G55TP3vxE/C4nEsak4TKHVd63OsC/XXGzuWQcXx
	WqKPaOAYcDP3aZ+0QEmUFZvv00lz8ApubzwJ2JrIHIa7kYjEnvwIkpA3
X-Gm-Gg: AZFdTZdVBb50oUm/r0E/B77TrN6OTmaBmSP+U8Pz28LhXi1yn0T4I7x88yQS49scDLY
	JG05DSjsDBTsRtWDQnRXAqNqdrYEZe7GYqyH2sbYQOD91GWc0ozmKe3VUegY+o7gCzY5Qp0LlPF
	tuOjCawfbjD68+PwNCEFxNgqKRloHLFVxCugGqsZXaytsck+m/LY8BGYQixpFbWvIPcW+B/MtKv
	jRbVFQHmH19DtZOnG4Ilrh3CmIO0cnPnwXKfyWsYoXOn2ADwHOcL4VbFGSGiYHt56qETSZdUyA9
	8ZoM1vsXxOzcMFAjtQi6IKlRZE4HPGp68weimBsTBJShT1eCCWvnWOBzm4+0dLEClrnLOMorAzl
	ku+YdyTP7XbMOPC1VgeDSUKVqex+eQtb0W2SJm509uu4kAFI4UIr+Z3fOJtII076RtV7WrAjcju
	Uhfyf5oXOTuBal8iPO0L+tYX4KIrOZF113CKnN3qHNE1m2p/MFUPDyaRjputpYswwAZFpX4b1ni
	UUO45gJI+SBMrl8So0R8WasF+wCY2ag1kdGtWfZEK8i4gN5HN28dFCJsTvaJVpgPhNdVYyPXBF+
	ILyg7tKMRwmvRklpMv58RUTb7cxYi/P7Hf0WH1+zqyvTP7SvTZdKWTEjZQ51GNVxMornKi8VLcw
	smihuIN8X2wM9t1osBj2tASf+tJpKYHxJX12M1BZRaE7rB/wuuaEheHlok+TZIr4lwH2HLOSnXY
	plLlc34To2ps9VJcY4jk92KuPLUlgJ8Q+HWczYYJLHosYa9sYsNrvwn4oU6PceijjXSzAMQ84P1
	WgJ6fVzYGmwvTPjxL5E/7Kb
X-Received: by 2002:a05:6830:3149:b0:864:5334:70e7 with SMTP id 46e09a7af769-864533474bcmr762936a34.21.1796899063305;
        Thu, 10 Dec 2026 02:37:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86450c4c6cesm1270269a34.6.2026.12.10.02.37.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:37:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 03:37:35 -0700
Subject: [PATCH v5 1/7] nvmem: disconnect published devices before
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
Message-Id: <20261210-submit-nvmem-provider-lifetime-v1-v5-1-6cf034d74f35@gmail.com>
References: <20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com>
In-Reply-To: <20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com>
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

