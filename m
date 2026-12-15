Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350515;
	b=28y0Tm+viwYNotHBCKqpU0wWMytC4xbZHOI8vgBRqI9rPF392lN7F+WHkfyEPhwDb9RC
	 rltAaV3hVq0lyBMR2R89XmrZ5u8RigFQSrhgaznJKswynp9TvNZNU3QEPJZXoh2LCPtRa
	 oyLx/95Z0RSisKS3omt75CBOeSYHNUsSjWtZ4c66fwgwf0cDo49jvbZDWu93sr35u5RL9
	 oQDc6WNITivZs9S7t6Y4Mi1oYEHmAHiNYbIt+3mcuKXg6xtIQN9KopOHaiDoNlTXzQYTE
	 1YvgSYzZ07Est3DuooUcSx0R4SsMToK9p5AbSiKVWzIY2CuzB0Qli9MfE62MKZN+cNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350515;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xMFOScl30194Wfc2uAlsjFYVdGN5SgxETcEDITe6Ks4=;
	b=R3R5G6P6GxOuwo9HRGxaY9rPx+ClKPQmcp4fHaJbVyh6yemqj6lYjCxnMQyOFtyk4ZsS
	 3ZOKSlvWdKBwjOoj1+XCbwk0iOdB6LNuy7etFOaaR+l9atmL/Nj7uKqWUhv0oELeXABR6
	 Xvt80fMX3luPgyF5PH/7y+AKE+j3RtzmYZ0g0Qu3FA7G1c7206NOYpvZBRDWGpIdTQxkz
	 BiSgiq3audGFxqpT9UYHtZrUOeRioOGx8A4G99ANvPPsQcSp005mIq/JqZc4+4lDwqtkn
	 SL0+8PXoDtWwfbEytvauomQ/QKyogGV+CGfH2L2s+FVJoqomNqN2aFBpP1NDEX60XnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IRHDX0go;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06478606A324
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IRHDX0go
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B9231F01565;
	Tue, 15 Dec 2026 16:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350514;
	bh=xMFOScl30194Wfc2uAlsjFYVdGN5SgxETcEDITe6Ks4=;
	h=Subject:To:Cc:From:Date;
	b=IRHDX0goOhBQtL65/9JlxlQyo4CLa7k5+Q38RzG5BoAeGG4HbXI3cIta4Ed0w9M0g
	 bs3ykQHmkx04ZnwEV8sngDwr77sdjzSkjRot/2PH7AOBlr4NpVMPIt3MN4lmjflxo/
	 68AUMqqte7FkHNvkzGmrZhQToQx+FDJVy7hHqipg=
Subject: FAILED: patch "[PATCH] tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the" failed to apply to 6.18-stable tree
To: cosmin-gabriel.tanislav.xa@renesas.com,diogo.ivo.sx@renesas.com,gregkh@linuxfoundation.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:47:22 +0100
Message-ID: <2026121522-awkward-cheesy-de88@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x e838ead8982961643fd913add77826d87014d3ee
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121522-awkward-cheesy-de88@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From e838ead8982961643fd913add77826d87014d3ee Mon Sep 17 00:00:00 2001
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Date: Fri, 27 Nov 2026 16:03:08 +0000
Subject: [PATCH] tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the
 FIFO on G3E

The RSCI port types ask for a RX FIFO trigger equal to their FIFO size,
which rsci_scif_set_rtrg() clamps to fifosize - 1. RDRF is raised once
the FIFO holds at least RTRG bytes, so the receive interrupt arrives
with a single byte of space left.

Every other port with a FIFO triggers at half of it, SCIF at 8 of 16 and
HSCIF at 64 of 128. The only exceptions are SCIFA and SCIFB which set it
to 1 because they have no hardware FIFO timeout and a higher trigger
would leave bytes in the FIFO.

Trigger at half the FIFO (16 of 32) for RSCI_PORT_SCIF32.

Cc: stable@vger.kernel.org
Fixes: 42eeed6d9f31 ("serial: sh-sci: Add support for RZ/G3E RSCI")
Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Co-developed-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
Link: https://patch.msgid.link/20261127-divo-ssgrlpcsrc-2996-rsci-rx-fixes-v1-2-cad6ce9f83bc@renesas.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
index cac64642f425..1ca9cd48627d 100644
--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -3332,10 +3332,12 @@ static int sci_init_single(struct platform_device *dev,
 		sci_port->rx_trigger = 64;
 		break;
 	case PORT_SCIFA:
-	case RSCI_PORT_SCIF32:
 	case RSCI_PORT_SCIF32_SINGLE_TCLK:
 		sci_port->rx_trigger = 32;
 		break;
+	case RSCI_PORT_SCIF32:
+		sci_port->rx_trigger = 16;
+		break;
 	case PORT_SCIF:
 		if (p->regtype == SCIx_SH7705_SCIF_REGTYPE)
 			/* RX triggering not implemented for this IP */

