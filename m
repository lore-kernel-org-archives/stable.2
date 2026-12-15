Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348228;
	b=eVnmmMAk4LbKp+rS3CMw5UcIYYajOR6ndY8+tZ1Xq/QnHa3k8bC18vJAiAQsJrORxaO8
	 V9qa15gv/WaeSfIIbTu1IRqcFCk0kyr6YXVjjPblT609eM8Vqqrn9uR50AOjkoZcKccNQ
	 ZHanq8+otPu0wl8Y4dTS90IlQFHC2DH99q0wPRC+HeCqoUc8uPOBFumnMQEmDbE69CDUm
	 BpFl3IgfnPti/0+CHFI4kzJlssZkpUX13RyFoz4hq12x+IZkroAua5trQVfPrEGLvCKXp
	 xY1QtKQYZ1kF+a3JiYkdEqL+SEr6f+F/jGpTUD0C5XfjpE9PaBYO6px5lDQ5ILeSzTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348228;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/qoeiCs7yt3ohFhzQvVKAD26gRWloxxPHgDds4G03uM=;
	b=u70bpMXkx9RtS7Al/4yQ2zmRWj6tnP++UbHV3gSBQIUICzfXIXbCgbwVEIcHC31Y5FqO
	 xqRGgsuCsUEMlh1ilPN+kf3TWrecyYK0LwD6JPL0AVlkDJPS2xvB2h5P3WFFRym2ycGNp
	 LktO3xJ2H/C1IEdOsYPIsK9YynQzpNhsOBzYGwdpYuzQMXpM8OJfyodE9qw25Y7T+Y9aY
	 TPtRY7WHSzqxL1ceUuQFUxTKHrU4LL+4avIHo1arQMVFHFXi8UclTBwLmiVFlDNJYtQHj
	 pZT4Yx1RuFc4zlBznbQcelwy65iegBIdVMkitS29PJxv5K+MPR8LeTOanFYZmjEyyXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KLYX19Po;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE992606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KLYX19Po
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 264081F00936;
	Tue, 15 Dec 2026 15:23:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797348228;
	bh=/qoeiCs7yt3ohFhzQvVKAD26gRWloxxPHgDds4G03uM=;
	h=Subject:To:Cc:From:Date;
	b=KLYX19PoyGkWjYWZyXpK3MSulda777jDKtv+4infYyq4FMetxIKgutfnYmJEgdoCZ
	 JrxwE/AC3OnSeu5djNIusFQWQ0jBxwJZ06NxhRBy//2M90U690vSg3xMvOgi3B72x7
	 ua5QVJEZDVEwPRit8JnSvrhOnCEwZzJtFRAdAcD0=
Subject: FAILED: patch "[PATCH] usb: gadget: m66592-udc: Free the IRQ before unmapping" failed to apply to 6.1-stable tree
To: mhun512@gmail.com,ae878000@gmail.com,gregkh@linuxfoundation.org,qwe.aldo@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:16:17 +0100
Message-ID: <2026121517-reliance-synapse-401c@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 81fbc49e54cd8a8d10677878cc98a76d44797ea8
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121517-reliance-synapse-401c@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 81fbc49e54cd8a8d10677878cc98a76d44797ea8 Mon Sep 17 00:00:00 2001
From: Myeonghun Pak <mhun512@gmail.com>
Date: Fri, 2 Oct 2026 23:49:08 -0400
Subject: [PATCH] usb: gadget: m66592-udc: Free the IRQ before unmapping
 registers

m66592_remove() unmaps the controller registers before removing its shared
IRQ handler. Another device on the same IRQ can invoke m66592_irq() in
that interval, and the handler reads and writes registers even when the
controller has no enabled interrupt pending. CONFIG_DEBUG_SHIRQ can also
invoke the handler from free_irq() after the mapping has gone away.

Shut down the sampling timer and mask the controller interrupt sources
before unregistering the gadget. The timer can enable interrupts and
invoke the gadget driver's disconnect callback, while gadget teardown
clears the driver pointer and disables the controller's internal clocks.
Then free the IRQ before unmapping the registers so the handler finishes
while its MMIO mapping and private data are still valid.

This issue was identified during our ongoing static-analysis research
while reviewing kernel code.

Fixes: 4cf2503c6801 ("USB: m66592-udc: peripheral controller driver for M66592")
Cc: stable@kernel.org
Assisted-by: LLM
Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Reviewed-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Link: https://patch.msgid.link/20261003034908.619696-1-mhun512@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

diff --git a/drivers/usb/gadget/udc/m66592-udc.c b/drivers/usb/gadget/udc/m66592-udc.c
index d77c11c4eb38..773cd00fbf1d 100644
--- a/drivers/usb/gadget/udc/m66592-udc.c
+++ b/drivers/usb/gadget/udc/m66592-udc.c
@@ -1515,12 +1515,16 @@ static const struct usb_gadget_ops m66592_gadget_ops = {
 static void m66592_remove(struct platform_device *pdev)
 {
 	struct m66592		*m66592 = platform_get_drvdata(pdev);
-
-	usb_del_gadget_udc(&m66592->gadget);
+	unsigned long flags;
 
 	timer_shutdown_sync(&m66592->timer);
-	iounmap(m66592->reg);
+	spin_lock_irqsave(&m66592->lock, flags);
+	m66592_write(m66592, 0, M66592_INTENB0);
+	spin_unlock_irqrestore(&m66592->lock, flags);
+
+	usb_del_gadget_udc(&m66592->gadget);
 	free_irq(platform_get_irq(pdev, 0), m66592);
+	iounmap(m66592->reg);
 	m66592_free_request(&m66592->ep[0].ep, m66592->ep0_req);
 	if (m66592->pdata->on_chip) {
 		clk_disable(m66592->clk);

