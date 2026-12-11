Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983085;
	b=YFm2sh9g8YLbyGtWtoVGzNYw9aBZjiT9Yo7XXdqga6WnBCRQL2LAWjComu1NtiKbgVuC
	 WXg7Ufr1LxkwzhY86UJJ/QByX3zHm96zQ3YxMyhSsT52dA9736thNYu8oIkGF3sONKmm0
	 E7AhJDdYWIkEVXzgkSF4EDa+V3MI1QElsOzBy57wa5nwFO/ct4qX0WZ9K6JGsUT5jf24H
	 4NGPeL9Iug7zGTMEDeFotut31cBcYFhYF5T94mgcB69YfKtC1j2Bz8col+krTGquJEaMe
	 +ZnNkDEqS9k5x0k7MRHgIz5VNIa3s2eU3Gjup25EesrY1EC+UsPt6yqa2Bf5K8tDw/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983085;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JTFZfR34z1O1BCxcoLbJ3c06mEaS9uaYnaiOEDUzswA=;
	b=pVPDfjdK/9bb4+A7725u4aB2b9fgQoYqVk8PEDIatsZOXGeE7bP1I859U7SvZFRDU6Pk
	 4W/QoAG8wcFl4g/K3AuevmJFaKBuJsQ+9PEIi1uH+ELCTAJxLStaCk0zrcOIHk16O0ABW
	 1Zz0nqmbKqD1B7zz3wPqTEGADsLuC/BFb5nrCQtwmC0x+zf7ql3VwwOpP4sPSjSjNJ2LP
	 E/2tqmlGhGKOKRuYTCKEhMV/942D3GLfo79IB5ZMQPhD4bZMckJBSDQRaXZBOWa75njXr
	 xCD/MKEBiqMyccPT5G8tbpyCW5WQ5Roq2I3eunM//Co0Oc8GYjbNeX4lktPY2NTuHIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jh62Hl4Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6022B606A327;
	Fri, 11 Dec 2026 09:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jh62Hl4Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F9871F0093B;
	Fri, 11 Dec 2026 09:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796983085;
	bh=JTFZfR34z1O1BCxcoLbJ3c06mEaS9uaYnaiOEDUzswA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jh62Hl4YsmujTovYWFsbQKuj6UmjKnj5CEqgVgO4qKfO67a4PAr+eZRZZl8/x1zE9
	 PHWhjl9ehim0te4WGVPNCf60f+8CSREs4dMVs/RYGZxWdUVquRIvtidn7hCnQe6CKf
	 DzJ931M8Zr5CFL9jxK0AMugEQ/jUL7XDO8DzIT56hytMzIaDC1nBxJK80y9PTbOEnX
	 mBA7tHzDyg2tHIF8IffPTHYtzSQWlPSxQ2CYxDQH3eflq5HKfgLB4ivCjOhOfBQMOr
	 7A0ONRyhRGUMDyX86LEJ0+objPCVxl3Dk40P+FvDQRWZUQN5tyUkTI1E0PzUSER2So
	 oreMA1mHvwpAQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kristian Hoegsberg <krh@bitplanet.net>,
	Stefan Richter <stefanr@s5r6.in-berlin.de>,
	=?UTF-8?q?Kristian=20H=C3=B8gsberg?= <krh@redhat.com>,
	linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 08/10] firewire: ohci: Serialise ohci_cancel_packet() and at_context_flush()
Date: Fri, 11 Dec 2026 09:55:41 +0000
Message-ID: <20261211095650.3293141-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211095650.3293141-1-lee@kernel.org>
References: <20261211095650.3293141-1-lee@kernel.org>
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

disable_work_sync() uses a reference-counted disable depth rather than
providing mutual exclusion.  Concurrent calls to ohci_cancel_packet(),
or ohci_cancel_packet() racing with at_context_flush(), can inspect and
mutate packet->driver_data and packet->payload_mapped at the same time,
causing double dma_unmap_single(), list corruption on local->list, and
duplicate packet callbacks.

Add a mutex to struct at_context to serialise at_context_flush() and
ohci_cancel_packet(), clear packet->payload_mapped and
packet->driver_data and set packet->ack before releasing the mutex, and
check current_work() == &ctx->work before disabling local->work.

Fixes: f319b6a02f12 ("firewire: Move async transmit to use the general context code.")
Fixes: 1d1dc5e83f32 ("firewire: fw-ohci: fix IOMMU resource exhaustion")
Closes: https://sashiko.dev/#/bug/linux-494a4f3e-a4b3-4ab2-b05c-931bd4628f0b
Closes: https://sashiko.dev/#/bug/linux-cbc7be77-e152-4ab6-952d-14d8f13b8bce
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/firewire/ohci.c | 79 +++++++++++++++++++++++------------------
 1 file changed, 45 insertions(+), 34 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 2b4452b3ac70..ddbdcfe20904 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -162,6 +162,7 @@ struct context {
 struct at_context {
 	struct context context;
 	struct work_struct work;
+	struct mutex mutex;	/* Serialises packet cancellation and flush. */
 };
 
 // The local-to-local transaction is handled by the work item in the following structure.
@@ -1353,6 +1354,8 @@ static void at_context_flush(struct at_context *ctx)
 	if (WARN_ON_ONCE(current_work() == &ctx->work))
 		return;
 
+	guard(mutex)(&ctx->mutex);
+
 	disable_work_sync(&ctx->work);
 
 	ohci_at_context_work(&ctx->work);
@@ -2668,49 +2671,55 @@ static int ohci_cancel_packet(struct fw_card *card, struct fw_packet *packet)
 	struct at_local *local = &ohci->at_request_local;
 	int ret = -ENOENT;
 
+	// Avoid dead lock due to programming mistake.
+	if (WARN_ON_ONCE(current_work() == &ctx->work))
+		return 0;
+
 	// handle_at_request_local_packet() can reach here by calling fw_core_handle_response().
 	if (current_work() != &local->work)
 		disable_work_sync(&local->work);
 
-	// Avoid dead lock due to programming mistake.
-	if (WARN_ON_ONCE(current_work() == &ctx->work))
-		return 0;
-	disable_work_sync(&ctx->work);
-
-	bool use_local_work = false;
-
-	if (!packet->ack) {
-		// NOTE: This function relies on this value, thus it is not thread-safe.
-		struct driver_data *driver_data = packet->driver_data;
-
-		if (driver_data) {
-			if (packet->payload_mapped) {
-				dma_unmap_single(ohci->card.device, packet->payload_bus,
-						 packet->payload_length, DMA_TO_DEVICE);
-			}
-
-			// Invalidate the packet queued in AT request context.
-			driver_data->packet = NULL;
-
-			scoped_guard(spinlock_irqsave, &local->lock)
-				list_add_tail(&packet->link_for_local, &local->list);
-			use_local_work = true;
-		} else {
-			scoped_guard(spinlock_irqsave, &local->lock) {
-				if (!list_empty(&packet->link_for_local))
-					use_local_work = true;
+	scoped_guard(mutex, &ctx->mutex) {
+		bool use_local_work = false;
+
+		disable_work_sync(&ctx->work);
+
+		if (!packet->ack) {
+			struct driver_data *driver_data = packet->driver_data;
+
+			if (driver_data) {
+				if (packet->payload_mapped) {
+					dma_unmap_single(ohci->card.device,
+							 packet->payload_bus,
+							 packet->payload_length,
+							 DMA_TO_DEVICE);
+					packet->payload_mapped = false;
+				}
+
+				// Invalidate the packet queued in AT request context.
+				driver_data->packet = NULL;
+				packet->driver_data = NULL;
+
+				scoped_guard(spinlock_irqsave, &local->lock)
+					list_add_tail(&packet->link_for_local, &local->list);
+				use_local_work = true;
+			} else {
+				scoped_guard(spinlock_irqsave, &local->lock) {
+					if (!list_empty(&packet->link_for_local))
+						use_local_work = true;
+				}
 			}
 		}
-	}
 
-	enable_and_queue_work(card->async_wq, &ctx->work);
+		if (use_local_work) {
+			// Timestamping on behalf of the hardware.
+			packet->timestamp = cycle_time_to_ohci_tstamp(get_cycle_time(ohci));
+			packet->ack = RCODE_CANCELLED;
 
-	if (use_local_work) {
-		// Timestamping on behalf of the hardware.
-		packet->timestamp = cycle_time_to_ohci_tstamp(get_cycle_time(ohci));
-		packet->ack = RCODE_CANCELLED;
+			ret = 0;
+		}
 
-		ret = 0;
+		enable_and_queue_work(card->async_wq, &ctx->work);
 	}
 
 	if (current_work() != &local->work)
@@ -3782,12 +3791,14 @@ static int pci_probe(struct pci_dev *dev,
 	if (err < 0)
 		return err;
 	INIT_WORK(&ohci->at_request_ctx.work, ohci_at_context_work);
+	mutex_init(&ohci->at_request_ctx.mutex);
 
 	err = context_init(&ohci->at_response_ctx.context, ohci,
 			   OHCI1394_AsRspTrContextControlSet, handle_at_packet);
 	if (err < 0)
 		return err;
 	INIT_WORK(&ohci->at_response_ctx.work, ohci_at_context_work);
+	mutex_init(&ohci->at_response_ctx.mutex);
 
 	at_local_init(&ohci->at_request_local, at_request_local_work);
 	at_local_init(&ohci->at_response_local, at_response_local_work);
-- 
2.56.1.987.g2ec0ab4260-goog

