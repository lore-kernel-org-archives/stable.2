Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180169;
	b=i6jsC4wC9mAwyUQMIWFjJ5KBw+dFOsQ9SS3H1JbnhCdDRCy96dwBUIplb/Ubm3zWVzxh
	 We9etFbEHEWzeJ6435jPZ8NcQ0pYI/5XNnqwJ2r1LR2uVgIoMu/r4D/LkLgIl8R8AiEsr
	 H8M9IReTq+5Hd+AEiU+L5tNOaoZNnGvbPjU5rXaKeW/VgOc6VEtZBUfnvfGwXDevgkOhi
	 57fvveIFZlrIzbPkdLoEooSvGiCu+pnHToGTCz+qbbVYHcCwm/cqB8ctJkg0Co6w5GlR4
	 Aeyjz2XqredBZ7lr9EfbBuvhlfsvqfOTP2OxkFnSA1wile62i5oXtm4dnd9ZuF/Ziwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180169;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=h1U8jDiaPS5hghe1IQn+0mCxl5Cl9WlreGCuiPgiLxM=;
	b=TYhkSGv9n7w5jeytPHGefjT/bJo8B/tArJRHAHmB18xJ7+1OqWrjKWIIic50KrQ9GqhA
	 NdbJk7Xzgmjs9F7h++lGIMhiK7EiFRGRiBvlEn2s5xy2Z1wkSQctup6ol8ZuU0tpLhSfE
	 yInwihrusJk5Dfc9wsQWQ7FKJjUI9p5BUq964Xw8rRI0dk4zG/9u7O8unkQmv07domRtz
	 gz2cZZ96IQAmClSJWFTBb4rbnvy42zVmY4TrPK5pwjW9SjvILqTiWAXCaRxPsw/TQCRta
	 Szq+XD+aF3zIvBRah0gKprfUyiI08xYnfsRYxeo8tUbbw1nHSw9rmgZKUWbpti07YMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dy3P/9Pr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D11F7606A329;
	Sun, 13 Dec 2026 16:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dy3P/9Pr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EC831F01562;
	Sun, 13 Dec 2026 16:42:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180169;
	bh=h1U8jDiaPS5hghe1IQn+0mCxl5Cl9WlreGCuiPgiLxM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dy3P/9Pr51OZ0TO4NRD9K5JCNeqRGqGBX5VM2RTpkS1xrjeQKDo9UpXnB/oNK2BEt
	 rHeQDHzvmUxTRYRq359ijUuO3mmYRB0ByFToa0vveqEH997MwhHVgCWnsrD3LuhvVJ
	 jIvOjEYioWXH52dHmS4wJW/dxQERuAHOAJbv+imevQ2UDhCqEOZHVe9HLPrrf+enSV
	 ZRmvyR4ceNCt7nwBgsKKAG0z4iE3E53Fn4Rx4Fyiu1IEfzkmpta24ETBfY56KyIV7G
	 gM6fjzsZDfrv7WHZuay62KOC8g5HDVHSyY5FCAHn2H6yOzKMYgjWNnjbYd04dG8fEb
	 uL8A4nRLxHVLg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mary Strodl <mstrodl@csh.rit.edu>,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 8/9] gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
Date: Sun, 13 Dec 2026 16:40:35 +0000
Message-ID: <20261213164134.3360665-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213164134.3360665-1-lee@kernel.org>
References: <20261213164134.3360665-1-lee@kernel.org>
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
Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Fold Reviewed-by from Linus Walleij
 - Rebase onto latest linux-next

 drivers/gpio/gpio-mpsse.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/gpio/gpio-mpsse.c b/drivers/gpio/gpio-mpsse.c
index 4880fb9197e0..153c4af0a945 100644
--- a/drivers/gpio/gpio-mpsse.c
+++ b/drivers/gpio/gpio-mpsse.c
@@ -11,6 +11,7 @@
 #include <linux/gpio/driver.h>
 #include <linux/mutex.h>
 #include <linux/rcupdate.h>
+#include <linux/slab.h>
 #include <linux/spinlock.h>
 #include <linux/usb.h>
 
@@ -134,18 +135,19 @@ static int mpsse_bulk_xfer(struct usb_interface *intf, struct bulk_desc *desc)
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
2.56.1.987.g2ec0ab4260-goog

