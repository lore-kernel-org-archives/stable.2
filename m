Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336705;
	b=oOy8V8pUd4p4V0uFKJSt4koUtT0/MIRvv7B4+WsHPIq9/5A+ZwfMn2HIRdbCADpSdMAr
	 /IJTIMhajaBtHSso4g0voM/oA7jQTwigMK38t0hhspujHRVLJfXvo2aSr84WFtO/WbSok
	 KnMn78VrRxei+/trAnWJU3jRT1OWy/FcVce2diqnnuqkyGbL9MaThUY2UTb4YbflaRh/x
	 b3WKYZ+X9+lqua6hROIcpDqD0/iz/jNB4Cjm7m3Ys0hiRBhvW8gRdrU2QFtnryJpyxZHh
	 Lo99EuXTgJd6tRA5NZRufrBal4mR0JtA1wYUUL8y0sHYjiJjZCrPfN7kGZQ15DHItXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336705;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CskeVLZf+NRc+snGaURhI9B7OPM8RA+H+peGbgA3LI4=;
	b=QgU0TC8ANeCSHSsYgoEIQXojM4y9rDX2KsRZ+yleFYsq9PuHBc7ov3Kj/JEdMT8XvH3H
	 UPOjvsvv0i3g2pYZAx+rTaxSG+WFxDGCHh7ZGbPyp3YCqXiNJtvzXU+wC1mPyy2Q74Vjv
	 F4b10yWBTE/JvGYLbWCxnrvRNxnKk4A96Hq3GlAXA+pPgB8+FwXvSsIAh1SBfo4S70ERp
	 QvvzYSOVy+zAwMiVFdOC/VWUwScrBNVp65oG8kHctjvpJuqmD8REOv6K/aw9nIt4wVpdy
	 Aufg+BHbO063TPBnEImQ631BwEcYwfMKfM5SqC4OyzEfUOIL8WqN7yLLs7hGdDLVhuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=qNGflBui;
	arc=none smtp.remote-ip=115.124.28.146
Received: from out28-146.mail.aliyun.com (out28-146.mail.aliyun.com [115.124.28.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B077C606A31D;
	Tue, 15 Dec 2026 12:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B077C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=qNGflBui
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797336697; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=CskeVLZf+NRc+snGaURhI9B7OPM8RA+H+peGbgA3LI4=;
	b=qNGflBuikqLapUtH87glN1uUl/diGUUqAI4lt/ouWVB7QmRyb49uC5VxXshSbjYVRotGO8WH5aE0PGpRt3mRggpxeXHw3eN52bdZ67VyhupmLe0S5mRce+hAj6VflqfXbX9lQsVSfhZMqJuy5LElhfsKddzjAqb/kwnmK++UFsc=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07481411|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_enroll_verification|0.00266341-0.0008891-0.996448;FP=18117653541617878194|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kOTaBkV_1797336696;
Received: from localhost(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kOTaBkV_1797336696 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 20:11:37 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Andreas Larsson <andreas@gaisler.com>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] gpio: grgpio: compare the irqmap size with the number of entries used
Date: Tue, 15 Dec 2026 20:11:35 +0800
Message-ID: <20261215121136.1731486-1-guozh23@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214082312.3537528-1-guozh23@xiaopeng.com>
References: <20261214082312.3537528-1-guozh23@xiaopeng.com>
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

grgpio_probe() reads the irqmap property and checks its length against the
lines of the chip:

	irqmap = (s32 *)of_get_property(np, "irqmap", &size);
	if (irqmap) {
		if (size < gc->ngpio) {

size is the length of the property in bytes, while ngpio counts entries,
and each entry is 32 bit wide.  A property that holds at least one byte
per line but fewer than four passes the check, and the loop that follows
reads irqmap[i] for every line, past the end of the property.  The values
read this way are used as interrupt indices.

Compare the property length against the size the entries occupy.

A userspace copy of the probe, given an eight-byte irqmap property for a
chip with eight lines, is reported by AddressSanitizer:

  ERROR: AddressSanitizer: heap-buffer-overflow
  READ of size 4
  0 bytes to the right of 8-byte region

Fixes: 08ffb2229faf ("gpio: grgpio: Add irq support")
Cc: stable@vger.kernel.org
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
---

v2: Use dev_err_probe() instead of dev_err() followed by a separate
return of -EINVAL, as suggested by Bartosz Golaszewski.

 drivers/gpio/gpio-grgpio.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/gpio/gpio-grgpio.c b/drivers/gpio/gpio-grgpio.c
index e4fa84e22726..c2e8abdcc36f 100644
--- a/drivers/gpio/gpio-grgpio.c
+++ b/drivers/gpio/gpio-grgpio.c
@@ -387,12 +387,11 @@ static int grgpio_probe(struct platform_device *ofdev)
 	 */
 	irqmap = (s32 *)of_get_property(np, "irqmap", &size);
 	if (irqmap) {
-		if (size < gc->ngpio) {
-			dev_err(dev,
-				"irqmap shorter than ngpio (%d < %d)\n",
-				size, gc->ngpio);
-			return -EINVAL;
-		}
+		if (size < gc->ngpio * (int)sizeof(*irqmap))
+			return dev_err_probe(dev, -EINVAL,
+					     "irqmap shorter than ngpio (%d < %d)\n",
+					     size,
+					     gc->ngpio * (int)sizeof(*irqmap));
 
 		priv->domain = irq_domain_create_linear(dev_fwnode(&ofdev->dev), gc->ngpio,
 							&grgpio_irq_domain_ops, priv);
-- 
2.50.1

