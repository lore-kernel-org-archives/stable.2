Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385480;
	b=S1Oeyma3nPBo+A9FoOx3ajS+WTpIOxPZdksaSbYR/IL45alQpxDZldKAgMv2uE3vgk2+
	 VVHq1L43NCXD+wlMGBTEKoLAz/bMZ41LrVEfuy/O2H9X8kMxHaHzmujWB4iXmFCrgUTRn
	 AInQPfrU0/XhdzPO8JLJ0YRBPkoSQfwAjGuP0Kb/frnlBtkhsAldmaJ3zkCa9wR9eZL3z
	 511kCEGdWCwNWvUpM8jt5FrLjpgS0bi06qjKUPuEtcDN8nz/UxNpuiFDmNy5LPZhpkME2
	 MjZq74adrzcCyeAih0WszSEW36a6QqF8XiC5JEn4nuSbaS8Ki/oJmvYPTJjrjJ3ydJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385480;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IPIQRUFSmksQEqw7ksWKYOB7JueiFPZCi2hJBsueD7U=;
	b=2qZIoIE1Qp9+zJMOa7FtPPYz29ynvXXt62zTpftsUNUstr1OvATA+8zoHtmQy6FaBdQg
	 T3SDyr/dO5qND1uWtEJfnZhwEpp5K42Msbi95JPQDXlCojYbVYh9OK3F6N1coRX24cznv
	 dzvhdzqr5tLOqphfKY4qUnN+Se5iJsIqQwAJScIL1PmbPMG1sqxEkauqBNQ5a52S0X37R
	 7OP2TiG7rT/BPWZqkjWJlsvEMgzGoiGNoVQrTdPiCTC1XvjnX4Azic5+fSxXTLWGhz0Xh
	 oYfDLS7cmaYEdHfV8eUyBMRwh8GUoB0RBgEh2dpSTWMQ4BxoJF17zdpW0ZEnur3lcew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KaEJe+ba;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4040B606A33B
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KaEJe+ba
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85BAE1F00936;
	Wed, 16 Dec 2026 01:44:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385480;
	bh=IPIQRUFSmksQEqw7ksWKYOB7JueiFPZCi2hJBsueD7U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KaEJe+banXtu6+gqI6lX6Oc426g0zjZ13qhWf+PjWIDZNEzpYocWKgyv0HQ2k9xWl
	 alHcenHw7Lhz0+4iJ4VogNgIh+0t0dvtvz7P7P3d/T8F04cOh8+Ac9+1bkGGg5QUzn
	 +N7WY7t8GBKzNfntzBYBpY61eG2yzFN+Wg+nw9zbyViqdDf3MAEwGrjaUMdK4XASaF
	 Wd2S0vII9rFR7dMsvWmQI2/VUxrKm5RSnXoKW6JXa13PdQ4rSnZbg5HQJXvH1QxMe1
	 kEMLhD3GKJCGwYySKhrdy7afRWcDzqX4W7MT5qpD4ZM26Z+zOo2oQxvv/xhyqvfkhm
	 O8gcoAxfJBYYw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 4/5] serial: sh-sci: Rename port SCI_PORT_RSCI->RSCI_PORT_SCIF16
Date: Tue, 15 Dec 2026 20:44:34 -0500
Message-ID: <20261216014428.1438628-4-sashal@kernel.org>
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

[ Upstream commit d53f4aa9edaafda28e426d8e5eda7dc50f7ca94e ]

Rename port SCI_PORT_RSCI->RSCI_PORT_SCIF16 to differentiate it from
RZ/G3E port that has 32-stage FIFO.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
Tested-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Link: https://patch.msgid.link/20251129164325.209213-12-biju.das.jz@bp.renesas.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: 36a24da14378 ("tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on T2H")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/tty/serial/rsci.c          | 2 +-
 drivers/tty/serial/sh-sci-common.h | 2 +-
 drivers/tty/serial/sh-sci.c        | 8 ++++----
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/serial/rsci.c b/drivers/tty/serial/rsci.c
index b3c48dc1e07db..3aee141525806 100644
--- a/drivers/tty/serial/rsci.c
+++ b/drivers/tty/serial/rsci.c
@@ -458,7 +458,7 @@ static const struct sci_port_ops rsci_port_ops = {
 };
 
 struct sci_of_data of_sci_rsci_data = {
-	.type = SCI_PORT_RSCI,
+	.type = RSCI_PORT_SCIF16,
 	.ops = &rsci_port_ops,
 	.uart_ops = &rsci_uart_ops,
 	.params = &rsci_port_params,
diff --git a/drivers/tty/serial/sh-sci-common.h b/drivers/tty/serial/sh-sci-common.h
index e3c028df14f1a..1b9480c7f4cb1 100644
--- a/drivers/tty/serial/sh-sci-common.h
+++ b/drivers/tty/serial/sh-sci-common.h
@@ -7,7 +7,7 @@
 
 /* Private port IDs */
 enum SCI_PORT_TYPE {
-	SCI_PORT_RSCI = BIT(7) | 0,
+	RSCI_PORT_SCIF16 = BIT(7) | 0,
 };
 
 enum SCI_CLKS {
diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
index a0bd6fca410e9..1dbc984b96485 100644
--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -1010,7 +1010,7 @@ static int sci_handle_errors(struct uart_port *port)
 
 static bool sci_is_rsci_type(u8 type)
 {
-	return (type == SCI_PORT_RSCI);
+	return (type == RSCI_PORT_SCIF16);
 }
 
 static int sci_handle_fifo_overrun(struct uart_port *port)
@@ -3004,7 +3004,7 @@ static int sci_init_clocks(struct sci_port *sci_port, struct device *dev)
 
 	if (sci_port->type == PORT_HSCIF) {
 		clk_names[SCI_SCK] = "hsck";
-	} else if (sci_port->type == SCI_PORT_RSCI) {
+	} else if (sci_port->type == RSCI_PORT_SCIF16) {
 		clk_names[SCI_FCK] = "operation";
 		clk_names[SCI_BRG_INT] = "bus";
 	}
@@ -3016,7 +3016,7 @@ static int sci_init_clocks(struct sci_port *sci_port, struct device *dev)
 		if (IS_ERR(clk))
 			return PTR_ERR(clk);
 
-		if (!clk && sci_port->type == SCI_PORT_RSCI &&
+		if (!clk && sci_port->type == RSCI_PORT_SCIF16 &&
 		    (i == SCI_FCK || i == SCI_BRG_INT))
 			return dev_err_probe(dev, -ENODEV, "failed to get %s\n", name);
 
@@ -3154,7 +3154,7 @@ static int sci_init_single(struct platform_device *dev,
 		else
 			sci_port->rx_trigger = 8;
 		break;
-	case SCI_PORT_RSCI:
+	case RSCI_PORT_SCIF16:
 		sci_port->rx_trigger = 16;
 		break;
 	default:
-- 
2.53.0

