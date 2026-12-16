Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384137;
	b=To/AVfErXRke7wVLU0nwhyn8RoCFjVJahU9+BVr49NzBelVdSgSiS/ZNMNCsJzyxVmng
	 sBptLGOvUFuwE28PURXklsjXHLeryuEpojdQyU3rQ5gYUipM7Av6/6g7giNfbF2eqfKuc
	 q6V1OjJq9eEc6YXAM1F0h+POpZSiDkbFu8gsVw0ymjWEMBaTL8JRM20s/Q/qcVIkdKRyz
	 KrlGtTvPR8iyf/bN0+J4QdW8WRo7xWDa3x8GuJZZGMhs/SRnKfG+O3ZdZyHrPcVCym1WW
	 Zj6fORyZhpjE6HqDaYzU8V9ZyszonOWLed6Mfqoba5RHyEGw+0rvYyGw4TsCFVbnfJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384137;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LOu6PortqplIJqAQD0eABxfB9EWgLF8oa5wP75okdFc=;
	b=J/OeKehjHv18xw7Cij2Udvjf1E9hD7kf4f+8ovr2DUnqkJDcv2MNNQo/iBZbIwrXT1i/
	 9AiR1Szds79pHv/Qh3ChnvDqPGNve+od4ROaOEjOXywhcGCIpTwv0aU9+XDDazt6VC4fc
	 9JmPvj69cE1fQkCFt7LIXnTF6QDw20hqZ9Mc+yauq1spA1xXogFuwHcNZViYqmD/qjjTw
	 MOIfhEtzKZ7T8qbKq2CvFbyYYpmIOgRoLzlhjpRVPdz7vLxCFS7y6/Bbn1M08QE9cH5Cx
	 VAAa7Ze9T1Xh3SaSlfyj2ZVqMa+M8AEcdQZCKis7LDOovg5GnQQ/72nYSXnY7dn6hfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKlNXu5Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A77F1606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKlNXu5Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF47D1F01562;
	Wed, 16 Dec 2026 01:22:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384137;
	bh=LOu6PortqplIJqAQD0eABxfB9EWgLF8oa5wP75okdFc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kKlNXu5ZZpOek3pngPvn0TogULAaCSxP2uJJ36jV6rPH4bIOrrZ7vydYkJQQrio+w
	 YbFffxwCGsfP5bp4XAkJwLUYokMf38NqY9R5rZ4v5WgIVc8Jm0DximH+TxubKuhLV/
	 aMJzTOFpsIDj9oHXttbzxViPO330rh1LplY7Ppx8WblZjCFavXzWUPbOIUOhbEFWrB
	 XgUNn6JegBNpsF5kgzwne5MZV2gwq6jXhugfwY6TPKMRL0J6RlnDxXSAxotA1lFc0F
	 buEyXUPO4Z0c1i27vjfblp/ppwfXwzu+oI+V7wUMSD4n/SJjSP5L6fW3fWB125PK1+
	 fFBMXlvA8gC5g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] thunderbolt: Expose usb4_port_index() to other modules
Date: Tue, 15 Dec 2026 20:22:14 -0500
Message-ID: <20261216012148.1343392-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121544-employed-cylinder-20c9@gregkh>
References: <2026121544-employed-cylinder-20c9@gregkh>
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

From: Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>

[ Upstream commit f93b5e24640cdb375d9dc282a244b488ce0d5a07 ]

Make usb4_port_index() available to other files in the driver, rename
and add function documentation.

Signed-off-by: Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>
Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>
Stable-dep-of: 65f634533c8e ("thunderbolt: Keep the USB4 port when component_add() fails")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/thunderbolt/tb.h   |  1 +
 drivers/thunderbolt/usb4.c | 14 +++++++++++---
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/thunderbolt/tb.h b/drivers/thunderbolt/tb.h
index d67a25f33fd1c..2aa6f96b5403d 100644
--- a/drivers/thunderbolt/tb.h
+++ b/drivers/thunderbolt/tb.h
@@ -1372,6 +1372,7 @@ static inline struct usb4_port *tb_to_usb4_port_device(struct device *dev)
 struct usb4_port *usb4_port_device_add(struct tb_port *port);
 void usb4_port_device_remove(struct usb4_port *usb4);
 int usb4_port_device_resume(struct usb4_port *usb4);
+int usb4_port_index(const struct tb_switch *sw, const struct tb_port *port);
 
 static inline bool usb4_port_device_is_offline(const struct usb4_port *usb4)
 {
diff --git a/drivers/thunderbolt/usb4.c b/drivers/thunderbolt/usb4.c
index 9bddba6d01a2f..93171e1b1542e 100644
--- a/drivers/thunderbolt/usb4.c
+++ b/drivers/thunderbolt/usb4.c
@@ -940,7 +940,15 @@ int usb4_switch_dealloc_dp_resource(struct tb_switch *sw, struct tb_port *in)
 	return status ? -EIO : 0;
 }
 
-static int usb4_port_idx(const struct tb_switch *sw, const struct tb_port *port)
+/**
+ * usb4_port_index() - Finds matching USB4 port index
+ * @sw: USB4 router
+ * @port: USB4 protocol or lane adapter
+ *
+ * Finds matching USB4 port index (starting from %0) that given @port goes
+ * through.
+ */
+int usb4_port_index(const struct tb_switch *sw, const struct tb_port *port)
 {
 	struct tb_port *p;
 	int usb4_idx = 0;
@@ -974,7 +982,7 @@ static int usb4_port_idx(const struct tb_switch *sw, const struct tb_port *port)
 struct tb_port *usb4_switch_map_pcie_down(struct tb_switch *sw,
 					  const struct tb_port *port)
 {
-	int usb4_idx = usb4_port_idx(sw, port);
+	int usb4_idx = usb4_port_index(sw, port);
 	struct tb_port *p;
 	int pcie_idx = 0;
 
@@ -1005,7 +1013,7 @@ struct tb_port *usb4_switch_map_pcie_down(struct tb_switch *sw,
 struct tb_port *usb4_switch_map_usb3_down(struct tb_switch *sw,
 					  const struct tb_port *port)
 {
-	int usb4_idx = usb4_port_idx(sw, port);
+	int usb4_idx = usb4_port_index(sw, port);
 	struct tb_port *p;
 	int usb_idx = 0;
 
-- 
2.53.0

