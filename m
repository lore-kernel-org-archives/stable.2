Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381219;
	b=AvyhOTd3puvkEeXJ5DcUuiLCi6GkOg/2Yt0JXOOwVhdP8G9E/lrQqiZzlg4obR2DJJ32
	 C49rqPqDQAoXxQMph6LOht1VxMShWG1K7OClxUKszU3g7CIgSfGhDInvDSQxk9PSi++fE
	 nsPInwz7qEYZtzNMFprN1TiDspvRF2vzKG7XifLRt4ufBJaEKA8VVmOGsDFaPBMyV+78l
	 o570sg8/IurnN9p//8PfDfZvXJEQbslFJp6vd2plGR50Ud4ELLUiPIJhJjcuMm6tCmVtM
	 55tNKP3MkSpXdRHEVzOuJcOIQRuo5qCcneCZue7x5EKDXiHpnuxD44pLe18EQTXbhSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381219;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/hakWAjSeIuFG5RlLdaCLzYCER8OM7lGyqiPits1M+4=;
	b=OG0kRQ7inZ5YN7HAD9/bbtWiBspRgH9xP9o2V/AtoyaHACFkjKMGclWQSJ7OWujCx86V
	 6eaHjG5xrWc/YwBQsWV8zpggnxw4Cjwc69DMgEWA9oihXo/V8sUn3jj1r9KFfRatJ+B2v
	 xh0IKk8ciKbGSQy1fnogJRw+Wun3A9G/Ze+Ua2GgEWgstYTsydiOk3i/vAOw581cMRJzU
	 xIru4At1MQoHaiEDdSZYm/oRZTivr+h2dLGWcQ4qtfyRSxgDknXn9E+uPMIZx96iUqvER
	 dBegdfnBOxOf5au71/t414tZQdnvC0ENiDi7WWxe4Gl7lo2rKiEYwABiXvelMAGdWLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gya+3wvQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56CE606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gya+3wvQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0321D1F00936;
	Wed, 16 Dec 2026 00:33:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381218;
	bh=/hakWAjSeIuFG5RlLdaCLzYCER8OM7lGyqiPits1M+4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gya+3wvQfkQF7U7+YldAe+1XJKbwouP+1GD8ZOUeAg4Wq81tfYFktz6eb8re/FQBF
	 ry16+NafLdLb6EnO+9sdQT1neK81LUJ7UAm4QsAIh1r29/TJP275V599s9p4rQ7vfF
	 yQ7XdwxFfMZ9kCKxNUp4ykbDv6MHWBxHIR/MrBIdYwTOhGl2B+H2xjUtrZh2Hr2rwM
	 JPVSAIqjrhk5itv1ukSS5ESy2IjNXdNeb0OEDOeJygD9ztCTlYO38CgVuzPvsMmUps
	 z+sC46t/zi4zhMfVCrWSd8qxTqU0rpodGGybMUbO0QkhPIDapvwOPErtxboifxKfdE
	 xedS4a1I4OmVg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Myeonghun Pak <mhun512@gmail.com>,
	stable@kernel.org,
	Ijae Kim <ae878000@gmail.com>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] usb: gadget: m66592-udc: Free the IRQ before unmapping registers
Date: Tue, 15 Dec 2026 19:33:36 -0500
Message-ID: <20261216003247.1056157-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121517-reliance-synapse-401c@gregkh>
References: <2026121517-reliance-synapse-401c@gregkh>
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

From: Myeonghun Pak <mhun512@gmail.com>

[ Upstream commit 81fbc49e54cd8a8d10677878cc98a76d44797ea8 ]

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
[ sashal: Kept m66592_remove() returning int instead of void. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/gadget/udc/m66592-udc.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/gadget/udc/m66592-udc.c b/drivers/usb/gadget/udc/m66592-udc.c
index d88871e716623..c362598456661 100644
--- a/drivers/usb/gadget/udc/m66592-udc.c
+++ b/drivers/usb/gadget/udc/m66592-udc.c
@@ -1515,12 +1515,16 @@ static const struct usb_gadget_ops m66592_gadget_ops = {
 static int m66592_remove(struct platform_device *pdev)
 {
 	struct m66592		*m66592 = platform_get_drvdata(pdev);
+	unsigned long flags;
 
-	usb_del_gadget_udc(&m66592->gadget);
+	timer_shutdown_sync(&m66592->timer);
+	spin_lock_irqsave(&m66592->lock, flags);
+	m66592_write(m66592, 0, M66592_INTENB0);
+	spin_unlock_irqrestore(&m66592->lock, flags);
 
-	del_timer_sync(&m66592->timer);
-	iounmap(m66592->reg);
+	usb_del_gadget_udc(&m66592->gadget);
 	free_irq(platform_get_irq(pdev, 0), m66592);
+	iounmap(m66592->reg);
 	m66592_free_request(&m66592->ep[0].ep, m66592->ep0_req);
 	if (m66592->pdata->on_chip) {
 		clk_disable(m66592->clk);
-- 
2.53.0

