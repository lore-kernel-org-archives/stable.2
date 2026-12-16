Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382211;
	b=GOCd+9ob/cSG7y0WUpIne4/Nyr0NNwUiW9bA5WURIpU901j+HvM3JwPTK4qhI9uv3wPH
	 t5JQUpqVDfD6KOSMUSlChlCD/I+3V15/3rXZti2uk9VI7fTSZWIC8yLIof6UdrAr9pBlQ
	 PprfwftUnFLmzv6zdwtNtCtHvS0UJn9zS9fx7HtToLn2xljpYAqIBrgYj0aKyOOpe6r/6
	 3Bp/EqT6Z4gV9o4dJfpQVDZ8bKIkYo53yykbErAkgS1mVS9gfhK6Jj5AifQRr27rUkiBn
	 5cUlQxTdD6kQ8Boqt2B81f2dTGotP4G8rNRQcyItMWhj9Tw/qZ3cGICIW3ItwU31o3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4x8HLdPfdPXEtxqLWRdgng3u74MfcmROOQqCJhV5u6A=;
	b=claHMpseR7LV+Iw3VVAuLLtZCMXhK4uuvumB6kyvg4s1dnsHXdCaIsQvbyLm0FOLdFQW
	 a/eRBuRA2hEkjGubWdU6amUGTOFeMLt/spqm1+KMiCITNncESftefZifJan6CA/BrCRJp
	 a67Udos/RghUL99Pn1kYvUH2Qo+WO09fMsCBTP0iO8BGxcAaSUVh+zccJFB5NYohw8mBm
	 DwFCIY4ezaKQgV8c8tugmdDQR2fvJMkIzfuK4eat+4YfOE+Y0t4Nc3CAkA4H8k18A+faP
	 2Yab11+OFuCs87AVlZDrViSK97Wbu0QCgusC82FYZDjtWnyyfDBFHMeID+1vDlh4Abw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzw6zmep;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8966A606A332
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8966A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzw6zmep
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-4911df1e196so783811fac.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797382210; x=1797987010; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4x8HLdPfdPXEtxqLWRdgng3u74MfcmROOQqCJhV5u6A=;
        b=mzw6zmepR9fZ01eGVThzgJbhztTz92hcDz/enuJiTRKcwT1iJVE7jljMw8F5pIrnWE
         TTs5wlc4MHhaPXMLKYLSI6FR0eEdOtg0mvknyms7pe7ZKF4/FilD8pVeRE8cBM6OR9ky
         csk63gZavC1C2q4ZmZUtg6x7rEqcOI/klMaS58mxGwXndkn9YnsB8qENEfklhxRuPKxd
         kiz+jVLggKSm+j1CycvByeEndGQS9pHTTfuqNohCExous6QVt+GMXBselxK/dDuj6pua
         eDbyQYjacDEaqwh77yPnfqrUgj1IfR95bR03Q/dIZOFktTz/MCrStGvhZjZFbyy5oNfp
         C/bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797382210; x=1797987010;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4x8HLdPfdPXEtxqLWRdgng3u74MfcmROOQqCJhV5u6A=;
        b=ulq8iBkERQtipoDF3Rs/KN+HtCl3DDowkyRFYq0qxo+uT0J0qb+SY/fX1/aaVpYmcu
         fadR/s0NGTJhP6wBvhQxzQ8phjnfsRq5vYUZIeojZrJgL/oYT0///aBCoonbXTZRetqC
         RZGuGc18daEBW3THmHA3alJsphs6G4W8C3sHNgNC0O/GeccNq/rCGCNaYb1GFg7oxnl5
         QK9y1n2lgq8kcjkYCidifa1N+ieIJxcdoWoQ5voglSX0xeg28vNvwUgi7zKZZ77UzV2S
         GgFdgOsZsdgtqyqbd5razAJcB+2TTLkyrCNr7+wOU3a6oRgzwcyRScsCoD/4hyBsYbma
         KmoA==
X-Forwarded-Encrypted: i=1; AL+hErEsBX/4NUsEQD+kJqDKIOd9D2YPNJjoG4BCdKPWyRaw/ZFKbVFhs3KWLZtF4v4O/uWif7B6B5k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcurO5nxKGdS7kIMwBL/vao3bfkyLFSFOOBp6XoCqchfElFwGW
	CeBLGX+2V0p6A7sHMUbWHY2N9ZHUCKD/e84ZTQfvK2MzRyLfEV7plEad
X-Gm-Gg: AZFdTZeeDUwXn30Ewjw1088rVD8ydJLtiVTjGvV5sLxE/6HteK9hQzH3jsd9GnEeIxv
	m0DhbYcvrdVAXcXZ+4P02iRTUZQa38NksGejCYA6/tIEcLEO7lkJTqGi+RkchgBvq4zX6urQSZx
	VTNiwAcGbTnlNbzPeXUy5OqSebaL/F3wG0lLtS8Zi2Ig2iW2CBRIfGxqZuUDPrG+zPB0uf3Zyte
	ndW7XY1sIHnPNlVTHz7rQG/Q8qsowEVF5swmYL8rDFgxeFvDnrDJ+DUjQeSnbc30itFA9IlxLOF
	E38P4ehQD1Aqo+c/zGJ0uI7FDubF06PwhNdCgxLbeUy5hze/d93O02t5Z7z7xxCyh6ZUyNcTmTe
	g0PwxAtIcxAoET3fPTZaqUzs3EIc69oadWkLwP5PQ07osHoobmghY7CsqJ5caMsyOM2gOCARr+9
	NfdlwZhQysQWGsfPZXbvWOZGq2Om6/GNOoqsc9te8XO6OaYzagf6Q7n8hoVmC3mKQ1qbby9JYoj
	C+4Nt42+f/kt2jZPeTxCMj4r29hGQ93hzSJIaoIXwuY+XXzbichVJj12gUOVhTSYkPmiGHkIoFK
	m/TkuLmTJkBS6KC7WoBGV5DBK0qr3ssgVNKAxRlrq31wThcDJNR+UPcIDbfkIU9mleI1Rm1mOhY
	OTmQ0jImHHROMxsQTs96QwcnkZt1VY0iUWtSov1g6rUIrnI0v/EiQ9yLThccsDmXBO7gRUd6Vwp
	c+H4SFPfHxg7xiBsIcr0bhY1w+ub/qf3DSfG2r9Am2Ab7vS9/0a13CbRdMv6VGCmCVlun/dJGFt
	5yx
X-Received: by 2002:a05:6870:288f:b0:4d3:723b:72e4 with SMTP id 586e51a60fabf-50925e83181mr783627fac.62.1797382210472;
        Tue, 15 Dec 2026 16:50:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc013686sm3045723fac.11.2026.12.15.16.50.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:50:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:50:02 -0700
Subject: [PATCH v7 1/6] nvmem: disconnect published devices before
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
Message-Id: <20261215-submit-nvmem-provider-lifetime-v1-v7-1-091482ce6831@gmail.com>
References: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
In-Reply-To: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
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

