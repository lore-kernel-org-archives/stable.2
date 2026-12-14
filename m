Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236599;
	b=IPAAN/YuV6IHsJxCM15WpHYQluDPFiYycRxHAFcu2LVcxXmKKq9CxBTu2dvwRq62qYf0
	 TfDeSKJI6fTqKl3LBC0NqoNDqCZ8o6YB0ki9uHTc1IuEqZ/5Gqz44zShtArkozBDFjyyd
	 oRv/vzij6/HMMl9+JGkAgn3G80rj84FNaA29zNeegf3JSLYeSRRk/L/Y/DncDXwQsMkgw
	 cew8oYdyhsy9kNnpSNU33r6KjR9UEsVMZcSccEQEuFl7G9KnTrphmce8LOXRki3oa2jaL
	 xwdQpezfsxjstvbltdQ4DX3n2FV6h72cABMJI2jYj1U37npJiQbdQGX/VShPIHigwjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236599;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=snPGZkv6eqhJjeY9r5u6bnxOPZEIrQp0e8u/UYijl10=;
	b=sl4CXzHPDepE8RsAz/BTZ8+JdnudinFYiqFtNV96gy3Qo6W7YIQtNQN2dwWHSOJ8wE9n
	 OeWidxEgvOkr6a5Q3FJIrEs7qmckjOd3pMzBNDO0OgTOuVY1KThep8m25hjVKlPqCt3io
	 rfYPYCKrHeolwhP5zlEpLKHuDhDtJDIuh/6H9z2HwdlKa/jXRtqJYMViO9tUbKktJdpqH
	 tQtUv42fuvxf9a9LI/hosxDMuD7DI0ufcD3u0BN2akzcAX84oRW38dUMvllTMX4F8Wd0l
	 YkxZ31TNESEcLik7igjRFY1wetKu0D7O9JfBUSvVOvHiyjv6SVG5lmlm+HYIYbJPXYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=dg6MhgYX;
	arc=none smtp.remote-ip=115.124.28.77
Received: from out28-77.mail.aliyun.com (out28-77.mail.aliyun.com [115.124.28.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 829CB606A32E;
	Mon, 14 Dec 2026 08:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 829CB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=dg6MhgYX
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236593; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=snPGZkv6eqhJjeY9r5u6bnxOPZEIrQp0e8u/UYijl10=;
	b=dg6MhgYXf9oB/+g8WWW9oK1JVgCB+5O98Q9RND+Kbtu3pknGhuS39YnliioPmFGgv5lMxpc6UlWV40Gt84DUsiMkcDIuHCr3o+ext6yBEnKqNFRoUnDMgR32ga+YgBjy2LQDbA/guGNjLV1kRSuOzw7gcvu4viPodEnmo6z0V+A=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07834268|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00367224-0.00318045-0.993147;FP=13794200097784546738|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kNLEjjg_1797236592;
Received: from localhost(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kNLEjjg_1797236592 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:23:13 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Andreas Larsson <andreas@gaisler.com>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] gpio: grgpio: compare the irqmap size with the number of entries used
Date: Mon, 14 Dec 2026 16:23:11 +0800
Message-ID: <20261214082312.3537528-1-guozh23@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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
 drivers/gpio/gpio-grgpio.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-grgpio.c b/drivers/gpio/gpio-grgpio.c
index e4fa84e22726..82d9c70fd563 100644
--- a/drivers/gpio/gpio-grgpio.c
+++ b/drivers/gpio/gpio-grgpio.c
@@ -387,10 +387,10 @@ static int grgpio_probe(struct platform_device *ofdev)
 	 */
 	irqmap = (s32 *)of_get_property(np, "irqmap", &size);
 	if (irqmap) {
-		if (size < gc->ngpio) {
+		if (size < gc->ngpio * (int)sizeof(*irqmap)) {
 			dev_err(dev,
 				"irqmap shorter than ngpio (%d < %d)\n",
-				size, gc->ngpio);
+				size, gc->ngpio * (int)sizeof(*irqmap));
 			return -EINVAL;
 		}
 
-- 
2.50.1

