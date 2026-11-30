Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796070029;
	b=dNtFjXLiy0m+BvaoyurhnlNvEgj+V2iL64mQrj+ngk9mVdUWxTxa0NUhGYBc+EFPMXhf
	 zTXSrLlZ6jzUlkrNdBpYkRxF4mQ5issXw+KN+DO5JiLs2/qXDo2EeWyjhLKGXNE5BvOJM
	 8taKeWHi8FDTO8jWDu+svtfiTLTmSSMKs6YoFnW50YbQbbNO0oT35Cm9wtmhhlvk78qmG
	 L2dhhCR0TAW/R5Q0rMl9jBUERUzuGIJaPCCB17GWRK9fb++eqede9AWJeDw10zXBrIKyJ
	 gYGJcg7yYs2evMX6wCNXt4XGFpeJhzrCNdGpblxQ8n8fSO9NQt9Vsc7K5f51ICclfMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070029;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=acm/26kD7YbVOIpZVNupQQoLLmNcwvMdWvcrcKEaWnA=;
	b=wSKTOIBR0r2lL0SKY6mDXMnw+FQSWKTbtJNNf8ah02snFeEdRQe554PjmtbnaiWG3nsf
	 PflqvvBb6BNAjzdrwvX8PcGZHiRtXSEIZkFwcmSBC5COVtn6Zj50FcZlu5ATDPIhEKwKy
	 /saIneG0B+txe8fqGU86NcsDMdK2CrhlD7fUAxwUITxwXPpjJWS9l2oZsl/P1+gu7rM36
	 T33ByMBvqQTCFXhoA7x6qr+S8igpl7iFyH2nGzHVRuwMLdM2xBW8F3ZA0+zc9POVArjNU
	 ArpYcswqWq30tw/uOMLiOhraGfM4rFH6V26xdJ8SoX/zLDWBpaWWACtmZ/dP7g79XqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8CPuUUv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F0B606A31A;
	Mon, 30 Nov 2026 20:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8CPuUUv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796070028;
	b=X6Uw0lwgRj5P7H4pnZNAvzhcO1TFTod82NlI1kvKxYOprAbDSAhsgOL6irH97N3Vhd9d
	 dWsI63JDtktazTuYl2ojQ+sw8dBd9tPB7Q+Cv2a53u8td5OM3gH06izML4IfsGD+lUsbz
	 uWdnjorW6off7UjDtqMjmlTX7BEI9/qOIaj9JYzpIV2Q9mSMO/haHvUHWzuPXuugO3PR9
	 7gF1gSKmUsJdlG8LuGCl7v/k50e7EbdKrlaORn5+4E/y+lhjpWM43oTsocMKO0OolXJKH
	 KN4IXbte8yBr5gbuIN5RwbBsJAjCqnD1kb8O3ShEeUSJnQBmvsZmF6ofgsaMlI46D2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796070028;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=acm/26kD7YbVOIpZVNupQQoLLmNcwvMdWvcrcKEaWnA=;
	b=QT289allkX2fVs+zBqvXpW8TDsHKIAZ6Zs9yoBrNJXtZkVftwvKAC+DNVYhobu6omacC
	 IuNFLa3GthU7rFU11uiVj+m1OyxCqRE8B4NIPDMNNFV1y8CHV+oKdNeuOilidoRPCnTj5
	 jWhPnGZvQ8opt3fZoZs96iUTQKuxb8r9usUvfZQPlOXZVfdAPtORjWpEGPDZjiQNCL1cQ
	 E6vvM79OOYTkw47pjG3ESA3N3TK1spKioUsYrr7/NbdQ2m3tRwPI6ieqBLKPDz9wYdsJl
	 4Sg5h3sCK0si9lQwsktmz5dAgPtW8zrKODex2e8EUcBnJxCCnr9pYdCb/9SObjBHwwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1BF341F00896;
	Mon, 30 Nov 2026 20:20:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796070028;
	bh=acm/26kD7YbVOIpZVNupQQoLLmNcwvMdWvcrcKEaWnA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Y8CPuUUvbXZ5w4507XhQdjBgOjGi5Ip5mTKs+UwHbA1ASQIlVf8ZncQLEHq/D8Xnf
	 lpd/aEn1hzCHVvOoU/CiEood9/sU+hZHkGXpKPS+pDO9VmZXQb33Kw8CpYTYpXYFFA
	 bzeREu1tJuFfZAJ/TOdSDWcM/Q/D9h04DgX79BBKX/40/5bIz/aWjZwfVUPdXEP/Gn
	 avShRmHDI+VvpDbjzdMPZ4qAxV7Ijx6mHCN2iAXCbwpI6l+YvXfy3/ODF9CQRgE4IA
	 9+vLpXJQZlhhiwwon24WKp16RR80F487dBmhEYFLVvVA3sjnykmPgfS0J96Q08og2P
	 nRvNLUxzg6kgw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A21574E99F;
	Mon, 30 Nov 2026 20:20:18 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 20:20:19 +0000
Subject: [PATCH] gpio: sysfs: free the chip attribute group name on
 unexport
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
Message-Id: <20261130-gpio-sysfs-unexport-leak-v1-1-cbee5951fb00@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTuJrQRSr2JctGXAAdM2HSAYw
 t2tsnyL/3cQykwC92qHTCsLx1CgLhX4lw0DIXfFoK+6UUobHBJHlI/0gkugLcU845vshDU5f3P
 Gtqo1UPKUqeftv348T8viRvLz7wfH8QUA2pwwfAAAAA==
X-Change-ID: 20261129-gpio-sysfs-unexport-leak-4ebc3b9a7179
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796070018; l=1239;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=AMMLckPDs4vIkE2bddDeBmcic6F+b2Cd9B8WNU8B8gQ=;
 b=JEP00bDupVp+xDqRABgXN1om6KFLu56eLdj3o1KXJYLtPCVYbRv9GF53OcQ5SVLE/J4o2xaoj
 4ZQ9Hb1ipBRCmuQpU1Cioj1QAkgr+dPOUsCenRRhaMbA2JPVPblqZYN
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

gpiod_export() allocates chip_attr_group.name but gpiod_unexport()
never frees it, leaking it on every unexport.

Fixes: 4fa93223e03e ("gpio: sysfs: export the GPIO directory locally in the gpiochip<id> directory")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Found with kmemleak on an Orange Pi 5. 1000 sysfs export/unexport
cycles: 809 leaked names before, 0 after.

Developed with Claude (Anthropic), which wrote the code and the commit
message. I reviewed the change.
---
 drivers/gpio/gpiolib-sysfs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpiolib-sysfs.c b/drivers/gpio/gpiolib-sysfs.c
index 08f514992569..d0798b3f5383 100644
--- a/drivers/gpio/gpiolib-sysfs.c
+++ b/drivers/gpio/gpiolib-sysfs.c
@@ -958,6 +958,7 @@ static void gpiod_unexport_unlocked(struct gpio_desc *desc)
 
 	sysfs_remove_groups(desc_data->parent,
 			    desc_data->chip_attr_groups);
+	kfree(desc_data->chip_attr_group.name);
 
 	mutex_destroy(&desc_data->mutex);
 	kfree(desc_data);

---
base-commit: 838e2af4fde3f180abdd0e4755be078be7e132a1
change-id: 20261129-gpio-sysfs-unexport-leak-4ebc3b9a7179

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


