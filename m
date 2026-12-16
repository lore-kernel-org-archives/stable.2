Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384359;
	b=rBG1L5N8yfbfP9gt8qR7sII4y16Ap7llILEwWQUOUUdoX9x5yq33s/ANn6weP9C5aJ+l
	 Pphd5jCM5qcXqv/2/L47XvJ6EeXAnmPYEIeD8FmrDBBGL5m+ZYjMmTZYhIH9OsFsAyyRP
	 oce6X7mjrQLjDaQLEUnd4fTZ2y5O2SYcDLAJ1nWr3kVmhfP7hu+sBwCqT/aRs1BzF9uoX
	 aIeKK8ue7r6bfwEFmMgos+OD1jzcNrXo1vLWdwOzAoKfAoUG7D3iCIFkk2+MB+kwnC8DF
	 cOnCSU+UToa5xZEqFSHevX6Ajd6k8Y8Dcn53nKM28bru8+eAk8C3YvQ8wwmZT1wlN4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384359;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iDIV4h+Z+9RvFgOMBvnHcKLGXQ0kQjEqe5BEUWaIEcI=;
	b=L5BhfcHFG6ngoFyCThPalCL8XhffnMdqnkombpbfyEjGX41wISSnJrvP1yE03JdMz46V
	 QeGE6RO5SIR38yNzQ0hDu+840AiEgTMQnUIgplP65nHf0t1U2IZDJAfUVtK9ZKyqF23gf
	 tj83I9iKkR6P+5v58kDWHzx32aRae+FNItwBeLiOqcsb6nDNDidgAwKUZMczklwVSjlov
	 826MqKsPHJoRVrAlwbe8WgfP/yy/bQd52GtBrHiWDXkr41muHIc7BM1cso7y7cPrlBkCN
	 3pdQtZhDpZ7aYtcVP/AT7B37H1HTealsvUTx2nmpqdTqcKriRZwvW/wz/W0eHC9HTdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdKI61Uj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D51606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdKI61Uj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 431BD1F00936;
	Wed, 16 Dec 2026 01:25:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384358;
	bh=iDIV4h+Z+9RvFgOMBvnHcKLGXQ0kQjEqe5BEUWaIEcI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZdKI61Uj6cX1sAo4gdnQjEtibLpVtyCSq6A+9JNBn76wpAGWp14YneVVUUGAz9am7
	 EtTT1LEKQI6iCPWnKOdTZ7x1HwfYf+ER5rJdjiH5YtADjen387QsIzwu2Tm/wIDllj
	 Zydn3m5SWcrKhD8MDbPhQRcr8U/MkDgHY7NPj3gWkEKz/JXrlCSgJspYOTLKbOiJ6S
	 fkOrPc6amn/w2vcR291qluq54PL+vXQ/D4rzuInPTV39G2X5xOn2IU/m6nsrQiKPuI
	 mi1deFbFcraACWnd5P18j+RrxfjahEpnx0KT7OCs/mco7vSQAob6dl6rwT6s5t3803
	 yTY5OD8LoUzuw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] thunderbolt: Expose usb4_port_index() to other modules
Date: Tue, 15 Dec 2026 20:25:56 -0500
Message-ID: <20261216012536.1367878-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121544-atypical-childhood-6cf2@gregkh>
References: <2026121544-atypical-childhood-6cf2@gregkh>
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
index acf5b86208455..6376ad2cf6782 100644
--- a/drivers/thunderbolt/tb.h
+++ b/drivers/thunderbolt/tb.h
@@ -1270,6 +1270,7 @@ static inline struct usb4_port *tb_to_usb4_port_device(struct device *dev)
 struct usb4_port *usb4_port_device_add(struct tb_port *port);
 void usb4_port_device_remove(struct usb4_port *usb4);
 int usb4_port_device_resume(struct usb4_port *usb4);
+int usb4_port_index(const struct tb_switch *sw, const struct tb_port *port);
 
 void tb_check_quirks(struct tb_switch *sw);
 
diff --git a/drivers/thunderbolt/usb4.c b/drivers/thunderbolt/usb4.c
index b0394ba6d111d..c401c3f8f65d3 100644
--- a/drivers/thunderbolt/usb4.c
+++ b/drivers/thunderbolt/usb4.c
@@ -890,7 +890,15 @@ int usb4_switch_dealloc_dp_resource(struct tb_switch *sw, struct tb_port *in)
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
@@ -924,7 +932,7 @@ static int usb4_port_idx(const struct tb_switch *sw, const struct tb_port *port)
 struct tb_port *usb4_switch_map_pcie_down(struct tb_switch *sw,
 					  const struct tb_port *port)
 {
-	int usb4_idx = usb4_port_idx(sw, port);
+	int usb4_idx = usb4_port_index(sw, port);
 	struct tb_port *p;
 	int pcie_idx = 0;
 
@@ -955,7 +963,7 @@ struct tb_port *usb4_switch_map_pcie_down(struct tb_switch *sw,
 struct tb_port *usb4_switch_map_usb3_down(struct tb_switch *sw,
 					  const struct tb_port *port)
 {
-	int usb4_idx = usb4_port_idx(sw, port);
+	int usb4_idx = usb4_port_index(sw, port);
 	struct tb_port *p;
 	int usb_idx = 0;
 
-- 
2.53.0

