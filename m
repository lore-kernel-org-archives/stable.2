Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383894;
	b=vMITbqf/Z2OxtgU/Ul5iXlG7YCASHf0GQ3PquEGtv2mtuH4Lp40SHCFUkjQBvFk8ZG21
	 pGzgiSsteAfuJniU8Dj13PQXSbQ6coBtWXBUPIIs1F0n5UU66HhCCSlMLoiVpLh7vw+PU
	 3nyXNUkC2fEc24M3lSFQ9D/GEUUQg3e7sc+Lls5zd8vX/FDjkEFvNhiw+scP4Zy71Aj+Y
	 AeDGI/2u6fPDcFDmHPqVECYnFk/c+LflwKamA4y70/3RO/PTpL3A2XjLrOexq01Htpgs7
	 pT0OSXwtaclRdZ20J7CbGDOOgCNEC8K1hHmSiwHYLwwksx0uSuJjAaTTIiIM//OuIMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383894;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KLw1ulxOxSRN2XPW+3UUKNVdBoLYQiC2NEyrXuXTPWc=;
	b=oBwH9LGvLnAcdfTSCKs0WGFSfFgjhIMa2zJ0yui1wDNDYqDLOPZjblAYEmuUK6SSXmIl
	 O02hIhBpnLijqAy8sGZ5PTNGitDOFvrQG3p/KExUmxmdOy8TaVKdcKTCVkcsQhgV17d4p
	 QvjH58mCtxF06iORpDcrpSjzlynp2J3EqHrZIZpzmjQSS2iVpmnnHyf2eWsh/oWsWbqfO
	 4W5a6rzU98CE3ZLclhFwj1k7srHhM9e9mIxwJEnpfDIW+WCk3VF3cFI2Gak7u/leRZsKi
	 qHTG7oUMYO0KcIMqTcgq0IqT6nNTWmX45Ww5soykWiMdo2IQp9+2JQdDYuVwCGekTog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KfZKSS13;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C0E606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KfZKSS13
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0A411F01565;
	Wed, 16 Dec 2026 01:18:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797383894;
	bh=KLw1ulxOxSRN2XPW+3UUKNVdBoLYQiC2NEyrXuXTPWc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KfZKSS13ei7mUYRq7uRW5bAsMzaUm7R1CWSgUfs0Ibl/L6CW+QYwJLVgykFxlHc9a
	 E14NGHTQTezPiDQV14vjnqmFvZgiRA03L+TRVEy8UfqAj+cPHC62bFQHZJiKk5RnI9
	 Yhvxo02qHKPRRJRoMkXjk1Nwj88WrJmcAUruvWyqYpg7S+kTfKLKVeV0tcBQgeeHjl
	 G0NCJv2aGcDsxG9aoJ/myEuREmK2t7/MMZH4I39bNj9QlLQFeM3FHrZY5LlC46PZeB
	 dfxAHWmgFEqqwXedgL37hh322AGNzx3C44JkH2maVGvm8XOtWbvJ3adJAgoPsLUbQN
	 8DrHk9ibVKTtg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Suyuan Wang <stevewong@hust.edu.cn>,
	Alok Tiwari <alok.a.tiwari@oracle.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] thunderbolt: Keep the USB4 port when component_add() fails
Date: Tue, 15 Dec 2026 20:18:11 -0500
Message-ID: <20261216011753.1311918-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216011753.1311918-1-sashal@kernel.org>
References: <2026121543-unblessed-ramp-6828@gregkh>
 <20261216011753.1311918-1-sashal@kernel.org>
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
[ sashal: Retained the existing dev_fwnode() check around component_add() in usb4_port_device_add(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/thunderbolt/tb.h        |  2 ++
 drivers/thunderbolt/usb4_port.c | 11 ++++++-----
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/thunderbolt/tb.h b/drivers/thunderbolt/tb.h
index f2d82d4eb4815..9908a23cc9e09 100644
--- a/drivers/thunderbolt/tb.h
+++ b/drivers/thunderbolt/tb.h
@@ -306,6 +306,7 @@ struct tb_port {
  * @can_offline: Does the port have necessary platform support to moved
  *		 it into offline mode and back
  * @offline: The port is currently in offline mode
+ * @component_added: The port was added to the component framework
  * @margining: Pointer to margining structure if enabled
  */
 struct usb4_port {
@@ -313,6 +314,7 @@ struct usb4_port {
 	struct tb_port *port;
 	bool can_offline;
 	bool offline;
+	bool component_added;
 #ifdef CONFIG_USB4_DEBUGFS_MARGINING
 	struct tb_margining *margining;
 #endif
diff --git a/drivers/thunderbolt/usb4_port.c b/drivers/thunderbolt/usb4_port.c
index 5150879888cac..1fa41fd353540 100644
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

