Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983071;
	b=SJ1ZqieclKAcNaalQjn8+6egMu22lC0mH7/7LfJsE3XiBybmV3UF1MedPH5d5NlllN2e
	 L6VgvVL5Fh/Il/obNaaceeb3GaeDaSJ3wDnF+p8YuMIcTBuvCwGDjMDYmECud9WbIL7gn
	 nRpyC2BzDItS7CrIwbZhFfZcFAudRqFG4TwOBq0d8N9zT27xq0Q5DCciSefXtOFB6slA9
	 /etSyafuhXNQLcvKesMISJz2gKUHUTFV5YWWFu+5RJsD1xOU4681pk5q/tN9vlRFHAjGC
	 avculLAqcYm/RCt7zlvAg53CyFbcX5IeAt1z9M1CCCw5cKapI53jVSoY6iUnoMfZNhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983071;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZiZJCOTxvZ64B/mVQRWww8pBbNqnbCyC+u+fu4oDOoU=;
	b=D78j2OrNECPh9ws9awPckKJrW4z4abPDqr8OCeABPoV/lNTzrUzCfxnkvuftNYZXdXfg
	 nf8ZDtDe3/pyQw6YecB0en1bOOlWrsjk234jBwzX4RvZHaZa+/DwAJroQwohj/S9DQO4C
	 g4EJt9BcFj6UmzLnJS/K8lLyGFQ/1LCG7OlDHhrspu5oaqQrG/xe6X0a9wWmLZxQKvqZ8
	 K+3ZIfKpslDWrxR5TITuMhZjHXpnfhybRlBKDLWcRP+UQGTjs4CU4GJEvxD6rDNo3XBju
	 qrttFxLmjSx0IaKVTL47Kcb1YGDxmTCtLKzjn0TvZvqz//jq0KgeQYuubR1aooRqKtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tt9RmTeP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8C1606A680;
	Fri, 11 Dec 2026 09:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tt9RmTeP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8B2A1F0093B;
	Fri, 11 Dec 2026 09:57:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796983071;
	bh=ZiZJCOTxvZ64B/mVQRWww8pBbNqnbCyC+u+fu4oDOoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tt9RmTePJxv5hhNsK+T9GLcbsKq2RblSBcht9TRdE8HngTUXNeQvBOahVPvI0SYR2
	 333/8Vbcka//C+x5lza/QvlOzXFCXdlXEch7bvrFpHNZg+qD1ULutM8vAq8A7dpSeb
	 bMMyjMnW3zUQ+/n/Bzv+kqhqTY2vJV85uq8r8Vr41zewrkPecsUu+Sna/+u12gphyt
	 Sdq5/8HyTlo3k5FEk7QxanfRGTE+9Hz74MgG49VDSr/MWP/3FnzodTgQ7QSUJOG1Ho
	 Npxz1GPDNs65pi+Vnu8XPlfsZuiiOPWIRmjUUf+gpAlUSo/hb78n8mrE/Lxm3i6Yzl
	 QNc/NoqHZmkQg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kristian Hoegsberg <krh@bitplanet.net>,
	Jarod Wilson <jwilson@redhat.com>,
	Stefan Richter <stefanr@s5r6.in-berlin.de>,
	linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 06/10] firewire: core: Clear root_node and irm_node in fw_destroy_nodes()
Date: Fri, 11 Dec 2026 09:55:39 +0000
Message-ID: <20261211095650.3293141-7-lee@kernel.org>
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

fw_destroy_nodes() frees all topology nodes and sets card->local_node
to NULL, but leaves card->root_node and card->irm_node dangling.  If
build_tree() subsequently fails during a bus reset,
fw_core_handle_bus_reset() dereferences the dangling card->root_node
outside card->lock, and fill_bus_reset_event() dereferences NULL
card->local_node and dangling card->irm_node and card->root_node.

Clear card->root_node and card->irm_node in fw_destroy_nodes(),
snapshot root_node->node_id under card->lock in
fw_core_handle_bus_reset(), and guard against NULL topology node
pointers in fill_bus_reset_event().

Fixes: a5c7f4710fba ("firewire: insist on successive self ID complete events")
Closes: https://sashiko.dev/#/bug/linux-f2e0daac-93a5-4fb6-9b00-9c35f06241db
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/firewire/core-cdev.c     |  9 ++++++---
 drivers/firewire/core-device.c   |  5 ++++-
 drivers/firewire/core-iso.c      |  8 +++++++-
 drivers/firewire/core-topology.c | 17 ++++++++++++++---
 4 files changed, 31 insertions(+), 8 deletions(-)

diff --git a/drivers/firewire/core-cdev.c b/drivers/firewire/core-cdev.c
index 474afc6ecbea..98190f338c8f 100644
--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -424,10 +424,13 @@ __must_hold(&client->device->client_list_mutex)
 	struct fw_card *card = client->device->card;
 
 	scoped_guard(spinlock_irq, &card->lock) {
-		event->local_node_id = card->local_node->node_id;
+		event->local_node_id = card->local_node ?
+			card->local_node->node_id : card->node_id;
 		event->bm_node_id    = card->bm_node_id;
-		event->irm_node_id   = card->irm_node->node_id;
-		event->root_node_id  = card->root_node->node_id;
+		event->irm_node_id   = card->irm_node ?
+			card->irm_node->node_id : 0xffff;
+		event->root_node_id  = card->root_node ?
+			card->root_node->node_id : 0xffff;
 	}
 }
 
diff --git a/drivers/firewire/core-device.c b/drivers/firewire/core-device.c
index f9e61db497a8..e1f01cf4a0e0 100644
--- a/drivers/firewire/core-device.c
+++ b/drivers/firewire/core-device.c
@@ -1258,6 +1258,7 @@ static void fw_device_refresh(struct work_struct *work)
 	struct fw_device *device = from_work(device, work, work.work);
 	struct fw_card *card = device->card;
 	int ret, node_id = device->node_id;
+	bool is_root;
 	bool changed;
 
 	ret = reread_config_rom(device, device->generation, &changed);
@@ -1315,7 +1316,9 @@ static void fw_device_refresh(struct work_struct *work)
 	device->workfn = fw_device_shutdown;
 	fw_schedule_device_work(device, SHUTDOWN_DELAY);
  out:
-	if (node_id == card->root_node->node_id)
+	scoped_guard(spinlock_irq, &card->lock)
+		is_root = card->root_node && node_id == card->root_node->node_id;
+	if (is_root)
 		fw_schedule_bm_work(card, 0);
 }
 
diff --git a/drivers/firewire/core-iso.c b/drivers/firewire/core-iso.c
index 09fb213cfe4a..72796353deef 100644
--- a/drivers/firewire/core-iso.c
+++ b/drivers/firewire/core-iso.c
@@ -447,8 +447,14 @@ void fw_iso_resource_manage(struct fw_card *card, int generation,
 	u32 channels_lo = channels_mask >> 32;	/* channels 63...32 */
 	int irm_id, ret, c = -EINVAL;
 
-	scoped_guard(spinlock_irq, &card->lock)
+	scoped_guard(spinlock_irq, &card->lock) {
+		if (!card->irm_node) {
+			*channel = -EIO;
+			*bandwidth = 0;
+			return;
+		}
 		irm_id = card->irm_node->node_id;
+	}
 
 	if (channels_hi)
 		c = manage_channel(card, irm_id, generation, channels_hi,
diff --git a/drivers/firewire/core-topology.c b/drivers/firewire/core-topology.c
index f9e667a1284b..33915a8315b9 100644
--- a/drivers/firewire/core-topology.c
+++ b/drivers/firewire/core-topology.c
@@ -350,6 +350,8 @@ __must_hold(&card->lock)
 	if (card->local_node != NULL)
 		for_each_fw_node(card, card->local_node, report_lost_node);
 	card->local_node = NULL;
+	card->root_node = NULL;
+	card->irm_node = NULL;
 }
 
 static void move_tree(struct fw_node *node0, struct fw_node *node1, int port)
@@ -482,6 +484,8 @@ __must_not_hold(&card->topology_map.lock)
 
 	trace_bus_reset_handle(card->index, generation, node_id, bm_abdicate, self_ids, self_id_count);
 
+	int root_node_id = -1;
+
 	scoped_guard(spinlock, &card->lock) {
 		// If the selfID buffer is not the immediate successor of the
 		// previously processed one, we cannot reliably compare the
@@ -513,14 +517,21 @@ __must_not_hold(&card->topology_map.lock)
 		} else {
 			update_tree(card, local_node);
 		}
+
+		if (card->root_node)
+			root_node_id = card->root_node->node_id;
 	}
 
 	fw_schedule_bm_work(card, 0);
 
 	// Just used by transaction layer.
-	scoped_guard(spinlock, &card->topology_map.lock) {
-		update_topology_map(card->topology_map.buffer, sizeof(card->topology_map.buffer),
-				    card->root_node->node_id, self_ids, self_id_count);
+	if (root_node_id >= 0) {
+		scoped_guard(spinlock, &card->topology_map.lock) {
+			update_topology_map(card->topology_map.buffer,
+					    sizeof(card->topology_map.buffer),
+					    root_node_id, self_ids,
+					    self_id_count);
+		}
 	}
 }
 EXPORT_SYMBOL(fw_core_handle_bus_reset);
-- 
2.56.1.987.g2ec0ab4260-goog

