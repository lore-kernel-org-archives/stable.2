Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331446;
	b=L1F2MEgiDjPHwDtMkCIJBQDxHEnptD4Yjs+eaV8OqAauazQWer82UzxO9LrTeIxjXsNU
	 bn0pC3BOH/CCM4tHA7gC69pqCoVCJSCwHRzGcshMAKjDWk+PGy6bIdeL1xdSLtkHaejl4
	 JZ3N/u91N+ddkxGpUg9iNzV+91SUcZYz25GgzFRTG/b75dWyrOrdtncOfpYl2nheiaKao
	 x/8PG26ruGX/6M9OKcBO7uBJNEBdEU4Zui9jwtmIGOj9fbxz5Vli5HLqebWMleuy7UL46
	 vWfrfHRVzo7RYYw3hHliNP8gk4GSaJO4WcSHactM6I+/KgIvbqRm+Tcqy1rV/FsxcXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331446;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wvwUW2878aaIqrYabrQK72lAudJT64Ff6ocyB2eQeNs=;
	b=voSEOopkE+cSOQuFd/MPr6K7hhMZnYLwd1b+BR6I9XlqtaQtYdGjfQMSyiS1LQcKPnJr
	 SMGEhV3pdYXdnmv8KWRL+5J35t2wtH+o+0+s9u42IXWOK2TUceXaWUvVE8wVVqHJuEoTS
	 VQ8c+rpuzDEjFhrIuWyno3M3ylhIPLxGRydfKMljb8L/PFcD1FpiaLsYjpXehiX9k3QKN
	 VCC9Pqpyi00GUDkTAsb97t1J7y9xKaw1967ZD2gjvj5QANnOfe61qHgFX2m0pGWuR33fo
	 HzHhrkLixUnO5stXUXci/Ad5d5Rd4oQyu3QnPjv2XDmA8Qo3QiHVoOeA4W7/ZMFbVEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bYRLH+Wb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B28C5606A330;
	Thu,  3 Dec 2026 20:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bYRLH+Wb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 566491F00934;
	Thu,  3 Dec 2026 20:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331446;
	bh=wvwUW2878aaIqrYabrQK72lAudJT64Ff6ocyB2eQeNs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bYRLH+WbudbKkXhgOji/ywGu8UeNbG0bFu6caIadjuuPWf1hTb5qGtT9Jjd8uT3sG
	 eo1Z0RNpwxiSBKOlhCs9QfZiaWe64ld/4zNB87GJdtiN81ArDs36gdDaTAOnp0kluf
	 piJ6tK8NM9j/A9zbRwgibdQS+nnK46j4lphJGXzU2ucLWY6WjtGAtFmVYVRCpFH67i
	 HJx4KLWI70I0LtB3RnrBo7cZNs/7xIH08Jl00LRRgV7r/UIWh3filJP618xzh0fNte
	 DXd3JYblFxPikaDFlaWR0KbwXnHij0N4D3KnI8weeqqm/8ABWlMdxhIOD91jYVAj8D
	 9v5oHG4+c4YWw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mary Strodl <mstrodl@csh.rit.edu>,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 09/10] gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
Date: Thu,  3 Dec 2026 20:55:07 +0000
Message-ID: <20261203205606.3905705-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203205606.3905705-1-lee@kernel.org>
References: <20261203205606.3905705-1-lee@kernel.org>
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

gpio_mpsse_set_bank() and gpio_mpsse_get_bank() pass stack-allocated
buffers to mpsse_write(), which hands them directly to usb_bulk_msg().
Performing USB DMA from the kernel stack triggers warnings and transfer
failures under CONFIG_VMAP_STACK.

Duplicate the caller buffer with kmemdup() in mpsse_write() so
usb_bulk_msg() always receives a DMA-safe heap buffer.

Fixes: c46a74ff05c0 ("gpio: add support for FTDI's MPSSE as GPIO")
Closes: https://sashiko.dev/#/bug/linux-0aa65a1f-4c07-4943-92c9-c25c317b1625
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/gpio/gpio-mpsse.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/gpio/gpio-mpsse.c b/drivers/gpio/gpio-mpsse.c
index 393c537c1d27..be2a8a189010 100644
--- a/drivers/gpio/gpio-mpsse.c
+++ b/drivers/gpio/gpio-mpsse.c
@@ -11,6 +11,7 @@
 #include <linux/gpio/driver.h>
 #include <linux/mutex.h>
 #include <linux/rcupdate.h>
+#include <linux/slab.h>
 #include <linux/spinlock.h>
 #include <linux/usb.h>
 
@@ -126,18 +127,19 @@ static int mpsse_bulk_xfer(struct usb_interface *intf, struct bulk_desc *desc)
 static int mpsse_write(struct usb_interface *intf,
 		       u8 *buf, size_t len)
 {
-	int ret;
+	u8 *tx_buf __free(kfree) = kmemdup(buf, len, GFP_KERNEL);
 	struct bulk_desc desc;
 
+	if (!tx_buf)
+		return -ENOMEM;
+
 	desc.len_actual = 0;
 	desc.tx = true;
-	desc.data = buf;
+	desc.data = tx_buf;
 	desc.len = len;
 	desc.timeout = MPSSE_WRITE_TIMEOUT;
 
-	ret = mpsse_bulk_xfer(intf, &desc);
-
-	return ret;
+	return mpsse_bulk_xfer(intf, &desc);
 }
 
 static int mpsse_read(struct usb_interface *intf, u8 *buf, size_t len)
-- 
2.56.1.911.g883d8bcb20-goog

