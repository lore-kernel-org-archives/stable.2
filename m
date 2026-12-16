Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383893;
	b=PHl/322yJYtO43J2jait6wHIYEb7A9HWxpZIASfdDhg2nwyPDzHdSM3SvTJWkPCu51sa
	 2uhFhJ86zasR3bRfCC1awHPKzjGSTZ+kg3iwpyTox/WpVavHuP0qdbm/6KWQKmCSi+SJb
	 xd/zM2T/1cCwihQsIJ6yoKDwAmfuAXRK5YCmvrL5VM3tYmnxkuSyOMhFJHDRwWvc5drXX
	 4QVK7d8euOOnWphbrcww+oMldVS6UXnNs1wYKc67tGzESGf/4dwpuOtHjzsGIs8Mv7bNr
	 B8zQ1/4SVFgXMsjd5l5SepjGXBR8GVo43qFU5/2EjrRPJ1mBsKysAO14fisSlgJYNRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383893;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+D2XSNIxOxDQAX1obCE+Gdtx7fm0QH8c4WT6B9Zapxw=;
	b=EVezY6jWiH3Aiz4cXA86niqQYlV3ziXNMN3b68LFXmc9Ajg5ch16Wo5ygQx94aGgePx6
	 dTb1yBOinPe7qxJm/9tIkTObzYwlI0uCzw+nmyWVJVbkMv64PhIsiNcXaezw6WeCZQy3o
	 nyfZnlIGb/guKniAEzoyQ3M5qzhM1Fkn1g65EYS4EDpfb9kCW9LfdfaYCVtf6WBYG99ua
	 dx0zWVN+mw+GZ/Vfi7YlNXzfSSlLMTGYkmBtAsAfJAJPzXU1pQJ7op63kifW5HJ5+T14Z
	 AEE9ParNTjII+HAt9SeGNxua9htEWDrglYmJxGXp8iOXV6mPVlIvxRat/qO3II/6lVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DMZnqoKF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE70606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DMZnqoKF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D75AA1F00936;
	Wed, 16 Dec 2026 01:18:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797383893;
	bh=+D2XSNIxOxDQAX1obCE+Gdtx7fm0QH8c4WT6B9Zapxw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DMZnqoKFpU+ToDrkIKfO/3JZBw9G4E7aD2fVcfJR2nKBXVzbR6Dlu5XoWpgBKOXkI
	 Z2a7NWsMRCZFgDW5M88qdfyngXh2kW73FbIqu55uX0wmi3fXy8QBawN7y92bD6omwF
	 Bo/e0W4RQaNwtQwvBAqn+A7i8ZXPpPFMmfpVZfbtJJuk6FvJvacd/1Os29W0XS58We
	 uCRV61JpuvdZQSILOgS3rbKaTXiB/qi3WK0+OnlWYitWeO8SwlRbE+wtfAvg//2u3a
	 Kkzy3Pv/xd+fWQzmI5Btc1dyrsIBALbcA30/ZNaxwhBvhMrO6aKGHN4HcXsLMFJqpR
	 RRPdZ23CSs/4w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] thunderbolt: Expose usb4_port_index() to other modules
Date: Tue, 15 Dec 2026 20:18:10 -0500
Message-ID: <20261216011753.1311918-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121543-unblessed-ramp-6828@gregkh>
References: <2026121543-unblessed-ramp-6828@gregkh>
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
index 2a701f94af129..f2d82d4eb4815 100644
--- a/drivers/thunderbolt/tb.h
+++ b/drivers/thunderbolt/tb.h
@@ -1455,6 +1455,7 @@ static inline struct usb4_port *tb_to_usb4_port_device(struct device *dev)
 struct usb4_port *usb4_port_device_add(struct tb_port *port);
 void usb4_port_device_remove(struct usb4_port *usb4);
 int usb4_port_device_resume(struct usb4_port *usb4);
+int usb4_port_index(const struct tb_switch *sw, const struct tb_port *port);
 
 static inline bool usb4_port_device_is_offline(const struct usb4_port *usb4)
 {
diff --git a/drivers/thunderbolt/usb4.c b/drivers/thunderbolt/usb4.c
index 4fc0731078487..94e5190fc3654 100644
--- a/drivers/thunderbolt/usb4.c
+++ b/drivers/thunderbolt/usb4.c
@@ -938,7 +938,15 @@ int usb4_switch_dealloc_dp_resource(struct tb_switch *sw, struct tb_port *in)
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
@@ -972,7 +980,7 @@ static int usb4_port_idx(const struct tb_switch *sw, const struct tb_port *port)
 struct tb_port *usb4_switch_map_pcie_down(struct tb_switch *sw,
 					  const struct tb_port *port)
 {
-	int usb4_idx = usb4_port_idx(sw, port);
+	int usb4_idx = usb4_port_index(sw, port);
 	struct tb_port *p;
 	int pcie_idx = 0;
 
@@ -1003,7 +1011,7 @@ struct tb_port *usb4_switch_map_pcie_down(struct tb_switch *sw,
 struct tb_port *usb4_switch_map_usb3_down(struct tb_switch *sw,
 					  const struct tb_port *port)
 {
-	int usb4_idx = usb4_port_idx(sw, port);
+	int usb4_idx = usb4_port_index(sw, port);
 	struct tb_port *p;
 	int usb_idx = 0;
 
-- 
2.53.0

