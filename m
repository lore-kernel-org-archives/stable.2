Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384360;
	b=Zvx3NkeCbnzF5wAnjhU9aZu8NQ4sqew79kBnVZPKTTODmWwzSRQKKwtpxrnpBAgkqyho
	 /SpWuBufX7UBn70JSqignqoy9Le3/Vfc/i4pzeiYhyqA313dg1M2AJdeN/Y4AGwG6YvL7
	 lEXsoHBwRuaDF7W3OkQJZFc5MA04KOzrnppvdsJ+Qn+QXCGhuhoN3zak/gOtbveU/QCCd
	 arHRaJrBttoMxTjbEMY9A9w1DXE0ocwFxU7XhN8T5b3wTeq3q/hhMXNEWiaVcxUZ0GA/t
	 2+j7zwU0eX+OTCjkgtNRfCyFkJSnO4d9w4lk1KtnW5plIY9W3VPGeGznPadchNP6xIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384360;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dOZa2iEmSYNoCWIIBQYKd8f7QRg5QMyofRhQcUdr4WE=;
	b=5jeFLuKOtqAQD9GWRpYu7VeKz99LdRwdJF0VQ23Yp6S6YXv4sYhGKyqKAgaWmRufUP+B
	 l6fTUw0ynTDN8i1aMjZKoxKlmqP+HBMef8iJHLBq4s1p2bD8Ux0cqYJ+GCc8JaqTyZO0E
	 +3AHc9uS166VKtI8wq1bHH3SY4tZoFaDJKuWfG9LQp7e9OTJLq4YEFl8bp4zo5fx6Kukh
	 cILf1458s/ExZavs5wDuZcdrJXt6JDWNu842PyvBYdMPCmo090W7u3Ec57MJWTcPQ2yg1
	 pmU4TdYCuRmWUMdVDER8AedRSNtwPdtufxsO/04AZybQ9KDNHGK6s6TEcQIc9FyMcRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqKKbXML;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB841606A322
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqKKbXML
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21B5A1F01562;
	Wed, 16 Dec 2026 01:25:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384359;
	bh=dOZa2iEmSYNoCWIIBQYKd8f7QRg5QMyofRhQcUdr4WE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cqKKbXML1QGK2wVsBGlpng/VQoh8h+akJkRgvZDmEKeXctag1SEbCyvyvvNl31QV2
	 7D4YL0XWGkX2jw+uevizV02Hm4fLJffW82FtssV0eKi3IT9cjz1XRvctAVHqAqrU8P
	 Y4TNnjSAGyX40GqIbO4zLtRNf4fpdytiWaOlaIohlJr4aI4YfWZy9HZ9DYPEXTQbTI
	 ee4M4jt7Uok1PTzq3HNSl5wHJamvXTiXwiLmxiVSWRxiQtRX10jtLQJnt5phjbx8Mw
	 V23cR18JQ1ttid7HH47yuhwGHU9Z9bkert9GN+Q/Qg+EamFLFb6jtUaIcaF2pIIYWi
	 ApUGe/eD7fc6w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Suyuan Wang <stevewong@hust.edu.cn>,
	Alok Tiwari <alok.a.tiwari@oracle.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] thunderbolt: Keep the USB4 port when component_add() fails
Date: Tue, 15 Dec 2026 20:25:57 -0500
Message-ID: <20261216012536.1367878-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216012536.1367878-1-sashal@kernel.org>
References: <2026121544-atypical-childhood-6cf2@gregkh>
 <20261216012536.1367878-1-sashal@kernel.org>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

[ Upstream commit 65f634533c8eacd6e6e8acb38cd905ce11e765ef ]

When component_add() fails, usb4_port_device_add() unregisters the
device but doesn't return:

    ret = component_add(&usb4->dev, &connector_ops);
    if (ret) {
            dev_err(&usb4->dev, "failed to add component\n");
            device_unregister(&usb4->dev);
    }

The port was registered just before, so device_unregister() normally
drops the last reference and usb4_port_device_release() frees usb4.
The function still goes on to set up runtime PM on usb4->dev and
returns usb4 to usb4_switch_add_ports(), which stores the stale pointer
in port->usb4. When the router is removed later,
usb4_switch_remove_ports() calls component_del() and
device_unregister() on that pointer again.

component_add() can fail on allocation, or when binding the aggregate
driver fails. It isn't common, but when it happens the result is a
use-after-free and a double unregister.

The USB4 port can keep working without the component link. Keep the
port registered when component_add() fails, and track whether the
component was added, so that usb4_port_device_remove() only calls
component_del() for a registered component. Otherwise component_del()
would hit its WARN_ON().

Found with a static analysis tool and checked by hand.

Fixes: 5dddb4169284 ("thunderbolt: Link USB4 ports to their USB Type-C connectors")
Reported-by: Alok Tiwari <alok.a.tiwari@oracle.com>
Closes: https://lore.kernel.org/all/20250622140455.2884518-1-alok.a.tiwari@oracle.com/
Suggested-by: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>
[ sashal: Kept component_add() and its result handling inside the existing dev_fwnode() check. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/thunderbolt/tb.h        |  2 ++
 drivers/thunderbolt/usb4_port.c | 11 ++++++-----
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/thunderbolt/tb.h b/drivers/thunderbolt/tb.h
index 6376ad2cf6782..2710945ba513f 100644
--- a/drivers/thunderbolt/tb.h
+++ b/drivers/thunderbolt/tb.h
@@ -293,6 +293,7 @@ struct tb_port {
  * @can_offline: Does the port have necessary platform support to moved
  *		 it into offline mode and back
  * @offline: The port is currently in offline mode
+ * @component_added: The port was added to the component framework
  * @margining: Pointer to margining structure if enabled
  */
 struct usb4_port {
@@ -300,6 +301,7 @@ struct usb4_port {
 	struct tb_port *port;
 	bool can_offline;
 	bool offline;
+	bool component_added;
 #ifdef CONFIG_USB4_DEBUGFS_MARGINING
 	struct tb_margining *margining;
 #endif
diff --git a/drivers/thunderbolt/usb4_port.c b/drivers/thunderbolt/usb4_port.c
index 1a30c0a232865..8c16c2f5dca85 100644
--- a/drivers/thunderbolt/usb4_port.c
+++ b/drivers/thunderbolt/usb4_port.c
@@ -277,11 +277,12 @@ struct usb4_port *usb4_port_device_add(struct tb_port *port)
 	}
 
 	if (dev_fwnode(&usb4->dev)) {
+		/* The port works fine without the component, so don't fail here */
 		ret = component_add(&usb4->dev, &connector_ops);
-		if (ret) {
-			dev_err(&usb4->dev, "failed to add component\n");
-			device_unregister(&usb4->dev);
-		}
+		if (ret)
+			dev_err(&usb4->dev, "failed to add component: %d\n", ret);
+		else
+			usb4->component_added = true;
 	}
 
 	pm_runtime_no_callbacks(&usb4->dev);
@@ -303,7 +304,7 @@ struct usb4_port *usb4_port_device_add(struct tb_port *port)
  */
 void usb4_port_device_remove(struct usb4_port *usb4)
 {
-	if (dev_fwnode(&usb4->dev))
+	if (usb4->component_added)
 		component_del(&usb4->dev, &connector_ops);
 	device_unregister(&usb4->dev);
 }
-- 
2.53.0

