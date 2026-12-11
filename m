Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991346;
	b=xCXjrZem+XyBfrj8B4Sh+o06TaQ6D0TL8cAf3HJK3ucYyxazlP6T6F+De0/uSc6ZeFQ7
	 see9mPNNfUlUse+UkQuti53js3eS5aHXzSpZc1r294qYO+VQaMERWtWbivURTrdMh7Cow
	 BvjYqsfQOsHvgZMK4Hwip97dpnU6t3IiYpvUrjcOMn6/8Dn5TuZYWagBFqk7fqFS86l3F
	 5etBnCdRB0ej8P8UTROxx7+hLSjEC+9uDk2br6O6vc1rEmyHmGpkBKoZ+nnYhb25n0vR0
	 UznFk3+Qa/xExDBhhtnoMhkD/uYp/8SbxBfsllu4HvGcciWz4HB86BTPNm3jVQ0nN+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991346;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6hXoQRQ4ZIOnHEz7RhpTNJMKP4oz1J/3ktSekaQGTSk=;
	b=ZPWIagj53wJBU5lDqnhyTiqFbnVs2kC8YK5P9ihqN7vQkyiryOD9CyePs1loAeDV6ch2
	 E9++vVzkO1v3uKWbGda0GDiTLN4xh83sPnOk/T75MeyvUJKk2OgRJmR2eSgeN6OVFUQzR
	 Sbf7KR0sUogBpTuyH8hgg1y/gOxH/1CnATBMNMIEye7cmyeTwDxyVnBLTQjfgQ6tQck4d
	 odhQg+ai1G5p908BzR4CtvP3fbGbE0POTikhZUmKxcqShOKPCMrTazsbAqmA8n6TvvEas
	 Nax7obzPpVYwLGFhTIW7Ya+2cTlIoa9yShaIWkgHzANq9AdFSStoNCEojqfqpKStPzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZ7EdCll;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8325606A31A;
	Fri, 11 Dec 2026 12:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZ7EdCll
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3571B1F0093B;
	Fri, 11 Dec 2026 12:15:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991346;
	bh=6hXoQRQ4ZIOnHEz7RhpTNJMKP4oz1J/3ktSekaQGTSk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iZ7EdClloFwb/I8qQbYbFPbtgL78rfXSSEtU9rwZsg0pobFR99b2wprkh9/m7X05J
	 SY84MC5Hcwr4gxI+vDbvTU67lMtyUV2VWLtPl1DUx6cY/3AIq/D/n96cgxmLKLM476
	 m/GC1f5gnMbXWbYzbppBYBVNufQF2W8m2VQbG0qshCrEEt+WPlY8qCNd2zpnvZUgun
	 9Kyrwa9jk93vuUmw9vNguvZjmo6bh+Afrg8LRq39j+hO3689CZnjtkra0ZeD8nx0DO
	 nh6Zu4j9Qyp0VMSSqLPjwirXdjCfShyJT+f51ldtHHlisWMQpEhPrhi4ejbmga8OKh
	 CWXwrsh20pr+A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	David Heidelberg <david@ixit.cz>,
	Samuel Ortiz <sameo@linux.intel.com>,
	Thierry Escande <thierry.escande@linux.intel.com>,
	oe-linux-nfc@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 08/10] nfc: port100: Allocate DMA-safe buffer for ACK frame
Date: Fri, 11 Dec 2026 12:13:31 +0000
Message-ID: <20261211121434.3632213-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211121434.3632213-1-lee@kernel.org>
References: <20261211121434.3632213-1-lee@kernel.org>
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

port100_send_ack() submits dev->out_urb using the static global
ack_frame array as its transfer buffer, violating USB DMA buffer
requirements.

Duplicate ack_frame into a devm-managed heap buffer during probe and
use that buffer for dev->out_urb.

Fixes: 0347a6ab300a ("NFC: port100: Commands mechanism implementation")
Closes: https://sashiko.dev/#/bug/linux-29af75b0-8d11-4e24-9fd9-f04c59a0fe11
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nfc/port100.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/nfc/port100.c b/drivers/nfc/port100.c
index f21ad11cf49d..993cd2db7472 100644
--- a/drivers/nfc/port100.c
+++ b/drivers/nfc/port100.c
@@ -41,7 +41,7 @@
 
 #define PORT100_FRAME_ACK_SIZE 6 /* Preamble (1), SoPC (2), ACK Code (2),
 				    Postamble (1) */
-static u8 ack_frame[PORT100_FRAME_ACK_SIZE] = {
+static const u8 ack_frame[PORT100_FRAME_ACK_SIZE] = {
 	0x00, 0x00, 0xff, 0x00, 0xff, 0x00
 };
 
@@ -447,6 +447,7 @@ struct port100 {
 
 	struct urb *out_urb;
 	struct urb *in_urb;
+	u8 *ack_frame;
 
 	/* This mutex protects the out_urb and avoids to submit a new command
 	 * through port100_send_frame_async() while the previous one is being
@@ -742,7 +743,7 @@ static int port100_send_ack(struct port100 *dev)
 
 		usb_kill_urb(dev->out_urb);
 
-		dev->out_urb->transfer_buffer = ack_frame;
+		dev->out_urb->transfer_buffer = dev->ack_frame;
 		dev->out_urb->transfer_buffer_length = sizeof(ack_frame);
 		rc = usb_submit_urb(dev->out_urb, GFP_KERNEL);
 
@@ -1511,6 +1512,11 @@ static int port100_probe(struct usb_interface *interface,
 	if (!dev)
 		return -ENOMEM;
 
+	dev->ack_frame = devm_kmemdup(&interface->dev, ack_frame,
+				      sizeof(ack_frame), GFP_KERNEL);
+	if (!dev->ack_frame)
+		return -ENOMEM;
+
 	mutex_init(&dev->out_urb_lock);
 	dev->udev = interface_to_usbdev(interface);
 	dev->interface = interface;
-- 
2.56.1.987.g2ec0ab4260-goog

