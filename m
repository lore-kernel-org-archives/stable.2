Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385479;
	b=gWvvSMd/otKOCRgjkebgDPIM5brzpKDARkp4dBprk8sbUqQegAezeCruQ5AGAuImOlwW
	 apFjYo0C61HiiF2eUmZwu73I5XBWXq47v6AKu97D8DLtFDwjB7xUmy/6EhtbHQ4DX8nNv
	 zXFWxoiAa3F32BO1vL1iUDfvkppDzOeXhuhrfNDByrcbNN2+Bj3ppjqV4e5X1/ZPaSagE
	 PSznMKXfbHqx5Ik8YJG5f81cFrozclWWuzE/EepQ50dEXl8PeaJyCBs4RLk03metIHrVV
	 Y0NGE51M30VUiuHUefIbYZHTXOobHlqtDc5SjHqr1qXldDp+3Xald0Or86WuarT3Gzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385479;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mU9qCXx7rW2D6bDf1yEJU9R0FUIzIfxG88KTQE4FkKw=;
	b=QaiP+UuxIzBQ/LK/JwmJ9N8S1X7tYolTn/zorRbUr888z0OlPH9CdjonsQoQKE+yTPAK
	 VhjnyxBZxtXFWI6I46lqu4M4Fn0fC6A56/DPFkJfuaWggOxunXCxPqlKtC/+BQXXkoZJw
	 DEMLjn2UA4cRUc07BvERe6Bcj19xEWqaNmHQnLl02zWc8D/r7IzKGcOnsBUgEspShbTU1
	 AGUtcJGcPF/xzsHz5XMIW15VauWC7Ba/J/4wRyknTE23ec2KG8OTOn0oyGCToScoxItbw
	 vl0RkAp730D8N3Zkmfbo4z3BN+iIKs9l4ciuEsTxfo7vDK4EjXYrYWRBfTmAETMl6iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7jXdY1b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C084606A33B
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7jXdY1b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99F841F01562;
	Wed, 16 Dec 2026 01:44:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385479;
	bh=mU9qCXx7rW2D6bDf1yEJU9R0FUIzIfxG88KTQE4FkKw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I7jXdY1b9urTUeTgSpiKiszsnHPkDAB2KqjopHHQCwTDiXWaKlMV/5zW6dFO7T/c7
	 CC1tOSAwa4RVZTfhDqSsjQk+IZIJ9xE/Y7oTCvhmAhEkwDC3XNjY4MuXghOzlDMchA
	 MM+jk4w2RWWo5lcfmW/wq9XaWmDOTxWIpJu1O+m/yoeEi9dEmPqw15qdi4fsjMEmQu
	 82ozJTNv4Ld0fzNfi8tUpLBH0z92cKKY73CMZmNONYZE7SPF4n0y5iR4jSF+H5/Yqs
	 ti2NtIkacU5WRgcaH1ZanByzgzg5DsLc4wp+tG6BRmZxg4+Cq6pmG7gUultSV+AYI6
	 GeVZuxry49qUQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Biju Das <biju.das.jz@bp.renesas.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 3/5] serial: sh-sci: Add sci_is_rsci_type()
Date: Tue, 15 Dec 2026 20:44:33 -0500
Message-ID: <20261216014428.1438628-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216014428.1438628-1-sashal@kernel.org>
References: <2026121516-construct-subfloor-250b@gregkh>
 <20261216014428.1438628-1-sashal@kernel.org>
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

From: Biju Das <biju.das.jz@bp.renesas.com>

[ Upstream commit 7d8b226bf95cd2b49f15da4f4d40e05932c0d4cc ]

Add sci_is_rsci_type() for RSCI port type. This will simplify the code
when the support added for RSCI_PORT_SCIF32 private PORT type.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
Tested-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Link: https://patch.msgid.link/20251129164325.209213-11-biju.das.jz@bp.renesas.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: 36a24da14378 ("tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on T2H")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/tty/serial/sh-sci.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
index ed6b7cbb9fdb8..a0bd6fca410e9 100644
--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -1008,6 +1008,11 @@ static int sci_handle_errors(struct uart_port *port)
 	return copied;
 }
 
+static bool sci_is_rsci_type(u8 type)
+{
+	return (type == SCI_PORT_RSCI);
+}
+
 static int sci_handle_fifo_overrun(struct uart_port *port)
 {
 	struct tty_port *tport = &port->state->port;
@@ -1016,7 +1021,7 @@ static int sci_handle_fifo_overrun(struct uart_port *port)
 	int copied = 0;
 	u32 status;
 
-	if (s->type != SCI_PORT_RSCI) {
+	if (!sci_is_rsci_type(s->type)) {
 		reg = sci_getreg(port, s->params->overrun_reg);
 		if (!reg->size)
 			return 0;
@@ -1024,7 +1029,7 @@ static int sci_handle_fifo_overrun(struct uart_port *port)
 
 	status = s->ops->read_reg(port, s->params->overrun_reg);
 	if (status & s->params->overrun_mask) {
-		if (s->type == SCI_PORT_RSCI) {
+		if (sci_is_rsci_type(s->type)) {
 			/*
 			 * All of the CFCLR_*C clearing bits match the corresponding
 			 * CSR_*status bits. So, reuse the overrun mask for clearing.
@@ -1841,7 +1846,7 @@ static irqreturn_t sci_tx_end_interrupt(int irq, void *ptr)
 	unsigned long flags;
 	u32 ctrl;
 
-	if (s->type != PORT_SCI && s->type != SCI_PORT_RSCI)
+	if (s->type != PORT_SCI && !sci_is_rsci_type(s->type))
 		return sci_tx_interrupt(irq, ptr);
 
 	uart_port_lock_irqsave(port, &flags);
@@ -3115,7 +3120,7 @@ static int sci_init_single(struct platform_device *dev,
 	 * The fourth interrupt on SCI and RSCI port is transmit end interrupt, so
 	 * shuffle the interrupts.
 	 */
-	if (p->type == PORT_SCI || p->type == SCI_PORT_RSCI)
+	if (p->type == PORT_SCI || sci_is_rsci_type(p->type))
 		swap(sci_port->irqs[SCIx_BRI_IRQ], sci_port->irqs[SCIx_TEI_IRQ]);
 
 	/* The SCI generates several interrupts. They can be muxed together or
-- 
2.53.0

