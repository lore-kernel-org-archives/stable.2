Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350481;
	b=UIxMU2Lt/q0IS+J5oMFEmPdW8pZqnRFl8K2BIzPJeaZfahkB9zkCjNj5+kr/abgmh+uV
	 Gqn0Arlw0xfR06InWmz6fgQYa4WMNdI7d5BEzK8pVDazYcBVj5U6l7kjGUHjHJvLl1em8
	 JYy4wxRLRaZwdjWIUYoLMQ8+bzfcvXBhnqoA6qxj9HXcAobYdH1hPDhkkCrzgRmEiUj3k
	 iboqxnsFathZANmP1gGydYT0168u+p9iXZL5bJGg6ZZCaqeOncvcfe4yZtUCe2LeNO85M
	 Wni4h+GtP/7szKy/qxMewe0GSs9NyXwKy4H7wmXJKxRxM7883cFgOOvPibW9PW/4SrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350481;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UVB4PXjdDtyxw3dfddNC/kQ6HsJkBthG4sxFQlLMuEA=;
	b=qAPgcC5fEwvhHxnEhF4/Qte1ieKpRFtvF9O5gtELc9xNrjKtOYVi8XeCVmc3nceJFZYh
	 fuqVPwdN/8HRdpLLr16X5x/mW2dGNrS6t+BA1gE1nOA/e6cKx3SD5pIKZltxkHdla9UfO
	 QeHEgtA1iso8yvCNgJl9+YuZAAp0fsF0lvBKisnc4TX30QqWWxJ9iEjyjr8PVEU+N9NeX
	 F4jWkhGUQHbtKTvTtDD7rleX5q3Ys9S77GB4RGD9BG1X7HF19mSrwVYZkIOGbzqWBsi1+
	 w1LbvodnIwiITCEaslO5sYZ2p4AqZiOF+AYcM+2LcNBPPsL4nHyglVIyy+9BAh/COHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FMDDH16V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D99606A326
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FMDDH16V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE7DC1F0156F;
	Tue, 15 Dec 2026 16:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350481;
	bh=UVB4PXjdDtyxw3dfddNC/kQ6HsJkBthG4sxFQlLMuEA=;
	h=Subject:To:Cc:From:Date;
	b=FMDDH16VUYlLXIUwzuOco3Xl7zaTykhWiT62lPv9ceM4g5YwtAZQOWZ837F5crNHO
	 UDfm1XToO4CuLQAXrxibdY4YkaV+17XzXjbgxUeTvAk5AckRD/xB5U9mvKDNN745Mb
	 H5NIRjJ0u7UXlsuxGLbXgGHhoaCTTeIyjk73Vg/A=
Subject: FAILED: patch "[PATCH] thunderbolt: Keep the USB4 port when component_add() fails" failed to apply to 6.12-stable tree
To: stevewong@hust.edu.cn,alok.a.tiwari@oracle.com,kaixuan.li@ntu.edu.sg,mika.westerberg@linux.intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:44:43 +0100
Message-ID: <2026121543-unblessed-ramp-6828@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 65f634533c8eacd6e6e8acb38cd905ce11e765ef
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121543-unblessed-ramp-6828@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 65f634533c8eacd6e6e8acb38cd905ce11e765ef Mon Sep 17 00:00:00 2001
From: Suyuan Wang <stevewong@hust.edu.cn>
Date: Thu, 12 Nov 2026 09:57:03 +0000
Subject: [PATCH] thunderbolt: Keep the USB4 port when component_add() fails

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

diff --git a/drivers/thunderbolt/tb.h b/drivers/thunderbolt/tb.h
index e86845762e22..8ed373e94b65 100644
--- a/drivers/thunderbolt/tb.h
+++ b/drivers/thunderbolt/tb.h
@@ -314,6 +314,7 @@ struct tb_port {
  * @can_offline: Does the port have necessary platform support to move
  *		 it into offline mode and back
  * @offline: The port is currently in offline mode
+ * @component_added: The port was added to the component framework
  * @margining: Pointer to margining structure if enabled
  */
 struct usb4_port {
@@ -321,6 +322,7 @@ struct usb4_port {
 	struct tb_port *port;
 	bool can_offline;
 	bool offline;
+	bool component_added;
 #ifdef CONFIG_USB4_DEBUGFS_MARGINING
 	struct tb_margining *margining;
 #endif
diff --git a/drivers/thunderbolt/usb4_port.c b/drivers/thunderbolt/usb4_port.c
index 890de530debc..7582acadf37c 100644
--- a/drivers/thunderbolt/usb4_port.c
+++ b/drivers/thunderbolt/usb4_port.c
@@ -320,11 +320,12 @@ struct usb4_port *usb4_port_device_add(struct tb_port *port)
 		return ERR_PTR(ret);
 	}
 
+	/* The port works fine without the component, so don't fail here */
 	ret = component_add(&usb4->dev, &connector_ops);
-	if (ret) {
-		dev_err(&usb4->dev, "failed to add component\n");
-		device_unregister(&usb4->dev);
-	}
+	if (ret)
+		dev_err(&usb4->dev, "failed to add component: %d\n", ret);
+	else
+		usb4->component_added = true;
 
 	if (!tb_is_upstream_port(port))
 		device_set_wakeup_capable(&usb4->dev, true);
@@ -348,7 +349,8 @@ struct usb4_port *usb4_port_device_add(struct tb_port *port)
  */
 void usb4_port_device_remove(struct usb4_port *usb4)
 {
-	component_del(&usb4->dev, &connector_ops);
+	if (usb4->component_added)
+		component_del(&usb4->dev, &connector_ops);
 	device_unregister(&usb4->dev);
 }
 

