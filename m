Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384138;
	b=4rdNAlFli5mLIoIwnJQpr+HmM4Z3Xtabn20VlJ1KH5YldlFZWzGmliGdga+nPVBdXamw
	 DbyUTiwdLsewhDvCRkochHKyGgFYKjXQZb9lU37jVm6S1p/4ueTPXfOVSh3pXryimwvb6
	 NmYyxFMsXeYcQv6vwI9vVgDdUOBqfbC4oqUANQTyoMhyG2/g/8iZguNIBlTlOyclwULz/
	 6OnEsN+22Xxq9wFeelOT1lCggE48sZXqDj0KEP5/z6JFp1ALTOFjZ9ZLyHQKUCFZg16Ts
	 GPBjCgTVWYDOjjCb2a534+pR4iB3ntb5BBXXFiz+yoEZ4y4bv1OLJtJCwHWfwBZzIig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384138;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=19HFikAkBMZX/uy386xsuGKSa6Y1fizBIoFAiTEy5vA=;
	b=0Iyg67tBcO69Quyqa7S7xy1PKU1uA+2GOVcDiaa1H97TFzS9MW4Gv7AOjWKWoBmEUMn+
	 h9gz6tFR/i1ES8rhbfnCgux8a5VcTTqMjJn/JGTG8LCCDyIPPNtGz/e8d+HklQ7Un0l3N
	 g+VqtLtfqzB2Rqjsb48WxM9TtU+Km8F10UMtleiYfnHF4i1QQ3vbAPgmyOL8RNXapOJye
	 OPbTuq4EAYhh09TXDdkPdpsJFXO0JhHTIKh+C4KczSeuRKIRfvZG+MRZp2ESlOsjRcOKd
	 NZWEYRp3R95nc+ATrjYGeLsBhmG/VsP8BMYBgaQg2h4/9C/ASXZChMYX0AWcVU/TbSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRElukmT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67CC6606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRElukmT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B7251F01567;
	Wed, 16 Dec 2026 01:22:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384138;
	bh=19HFikAkBMZX/uy386xsuGKSa6Y1fizBIoFAiTEy5vA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gRElukmToEDx/Vdcg7bc+DCPsvvem/5FKt6Mp9zMOouyOVOa0DNRatVx0G6p7aDZe
	 96ga5JtzODRoyDpcR6w3sbF1fSt2N1Yi/Bu0EsKJ540AwAO+98wUgrtQQQnZmQPDX9
	 IcQXdxouDqSKTyO/YAzaGO5WCHXyxZts7/snTj1gWxoLGaC3xTTvr072Gmph13yrJc
	 PK/rr0vvbfPKw0BAffODkAHHBsH8hvhSMD7oUU6bdpbCzBqBCDJZSnM6huYh4vQXul
	 zfV7E25BNdYzETC6fFlCcnpgnB5CHmu5YqRPg/kbqO4Ogg6z/Jovwi1yzwRuQUiMGw
	 cf/Xy/EJd2Ksg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Suyuan Wang <stevewong@hust.edu.cn>,
	Alok Tiwari <alok.a.tiwari@oracle.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/2] thunderbolt: Keep the USB4 port when component_add() fails
Date: Tue, 15 Dec 2026 20:22:15 -0500
Message-ID: <20261216012148.1343392-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216012148.1343392-1-sashal@kernel.org>
References: <2026121544-employed-cylinder-20c9@gregkh>
 <20261216012148.1343392-1-sashal@kernel.org>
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
[ sashal: Adapted component registration and removal to the existing dev_fwnode() checks. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/thunderbolt/tb.h        |  2 ++
 drivers/thunderbolt/usb4_port.c | 11 ++++++-----
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/thunderbolt/tb.h b/drivers/thunderbolt/tb.h
index 2aa6f96b5403d..0f474d4d32177 100644
--- a/drivers/thunderbolt/tb.h
+++ b/drivers/thunderbolt/tb.h
@@ -297,6 +297,7 @@ struct tb_port {
  * @can_offline: Does the port have necessary platform support to moved
  *		 it into offline mode and back
  * @offline: The port is currently in offline mode
+ * @component_added: The port was added to the component framework
  * @margining: Pointer to margining structure if enabled
  */
 struct usb4_port {
@@ -304,6 +305,7 @@ struct usb4_port {
 	struct tb_port *port;
 	bool can_offline;
 	bool offline;
+	bool component_added;
 #ifdef CONFIG_USB4_DEBUGFS_MARGINING
 	struct tb_margining *margining;
 #endif
diff --git a/drivers/thunderbolt/usb4_port.c b/drivers/thunderbolt/usb4_port.c
index e355bfd6343ff..1e05d6bee7bdb 100644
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
 
 	if (!tb_is_upstream_port(port))
@@ -306,7 +307,7 @@ struct usb4_port *usb4_port_device_add(struct tb_port *port)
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

