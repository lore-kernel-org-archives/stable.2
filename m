Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740725;
	b=Sf8pHQ5MP4fHz0dpVwt2D5MwrY1xwAuc31wn+CQEq64DCs820jUm/l3so7qSCDkTQhY7
	 6aUymk4TgDTz2hItxAQbvLNRTHztrpqkU/IGepkjp0M6u72mnoZ4GFQe5uN2Qvdm3Wg8L
	 CW/5XezDCWG/WEaJvMweO5ZAVJZF5d5ZmB0nCviDJd7T05BIZoh9ZWC6Qbfbj9UIv1zm3
	 klofDAjL3D2p4bPM5JFQvVlxLKs9CjGXWdz0MPQ+NBfPwyRZ8XWAnA9fvXCzx8WaRZ4K/
	 4d7yIkYMKMZ7YPHNhscm2s9FBNA+CRH1SuLMOOGsyzMoWutOs3xo0FqEWoq2zHFCzbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740725;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SWeGRx0sNsckPIV0Aaa2dRKEUbj/VW9BjPByhEgNpq8=;
	b=G29veOmp/+GPEq1FjDT20F8DuU9RSwpoLdiLCEEOBKtkG4iU32EaVMfWkHKWQ9XaWsWs
	 XcuJoztqRE8151fyvbgdhBt+tXLaGefnmTZRG3z7fEx5i0bZ0LWnzKLlu6goqnwFRFJjb
	 fWXd5SkdOP7iyYmWe+cvAuSdRjtpy1OQt47WRhvMxLtKuLsgdssmdMvdc+1JEldvnPC0m
	 /TybOfIb+FT51jzf0B1sfv0J4T862j6qkoGaunWqgV+Jc8+2CAJVc26yB8GrVQcTfOMON
	 hynew1J16KLExTOUTdLSUpPL33/OyNB8zrAGLalL9pgLT3tIDYKgXxa02hssNbt3J0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gb5LIYas;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF38606A682;
	Tue,  8 Dec 2026 14:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gb5LIYas
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52A9C1F00936;
	Tue,  8 Dec 2026 14:38:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740725;
	bh=SWeGRx0sNsckPIV0Aaa2dRKEUbj/VW9BjPByhEgNpq8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gb5LIYasEaQv6O1UjUi//P2NPC3dMXYy353chSSKU+7TvDyZmFh9YQhkpWuJbyBaM
	 CENSla8FWVAIk02SjTXG7aU8uqrshZOaWDyFvsqmtpWdLYKsWVzG8ZRLDP4zNxW7Ol
	 qUfQWu/89VDxwk5Gx2u0NnlwZNAyOJBdBhQkkmu4NxDxLqPH/I3CxDmJnKmdHbY78m
	 RevrFC1P2bh+sE7CQENMjc9yu+TiljwiLK1w0eud+fG59zFs5yM8gkWT3G3LpGxyBM
	 HyIXMcfDNodv8U0XfoGxy4EPKemcwWmg+OUlmXRAr1IOXTKvNwGhWogpAt6IMntooE
	 iPNRTaNbV46ww==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mary Strodl <mstrodl@csh.rit.edu>,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 8/9] gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
Date: Tue,  8 Dec 2026 14:36:28 +0000
Message-ID: <20261208143729.732005-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208143729.732005-1-lee@kernel.org>
References: <20261208143729.732005-1-lee@kernel.org>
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

v1 => v2:
 - Rebase onto next-20261207 (no functional change)

 drivers/gpio/gpio-mpsse.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/gpio/gpio-mpsse.c b/drivers/gpio/gpio-mpsse.c
index 4fb55c7289f6..e015867d3d2c 100644
--- a/drivers/gpio/gpio-mpsse.c
+++ b/drivers/gpio/gpio-mpsse.c
@@ -11,6 +11,7 @@
 #include <linux/gpio/driver.h>
 #include <linux/mutex.h>
 #include <linux/rcupdate.h>
+#include <linux/slab.h>
 #include <linux/spinlock.h>
 #include <linux/usb.h>
 
@@ -125,18 +126,19 @@ static int mpsse_bulk_xfer(struct usb_interface *intf, struct bulk_desc *desc)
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

