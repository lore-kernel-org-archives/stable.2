Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350512;
	b=DcUhtPouXrlUNyZMkctrld3LXe1pI7E33qi4ahJeMSHUHZdlUeCfXUsQmNyAQI0Dkya9
	 ataY1r84enRmqrIIEXkoagGsWg40ggMakdQ6gNm8YHpN4m6EZOgqGf8DpmjC496gYAO+e
	 oP2tACaaRJtZO0s3NGGSFSmfEBzgoN2vxfS44p5Z8dNZNElOow8d8gIc6XikirSfd4CSm
	 Rs5neS1PTh1R0HPG/l5CkIBrTo1c9BiO74s5R0alaMthivO+mr6/7R2pHflEu5Ya8oJvb
	 1bZ7Hz2VtY5jKw0VG1noM1ovbuWNMHEvf6bxfeiM6PpDIRTbgcvb1ZNunAq0Nl1hfUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350512;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AFTAWtrlROklxMzb6WHljQHNPkjc5EiFWHtwZq/JTVI=;
	b=attzPSxeKXN38t3OQ3wwArD1YDkiTeZAjUUeVmGfyn19YUkdYyJB37c5jxSYhTnou6cn
	 bHD+JkofFjWxKe1wSU46iY95ZlZBXUVyCorGMuBWInnWaFTXqcNMx0DFzMlTU50Lh5KC8
	 ZP+U66pOjbqqIyQhx8f2NKO2tMMM5p7CqABFV/xnXgjWnGqY8OtLTsFYnuG2aP4GW0HmF
	 b4tEPIt2sTClYf2doXFsipf9i3pR4BKiYndiQqW07XAx1lJmNGo7ukNHG7wrLnXRZQL6q
	 ZcTaQt4dbfcF/b/Cyz2DYFv3p+sKw3dLKSRbAv/vMFnCCnY0FB6kG5HHXtWTc/ve/hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YR0a3nbm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7F1606A32D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YR0a3nbm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9670E1F00936;
	Tue, 15 Dec 2026 16:01:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350512;
	bh=AFTAWtrlROklxMzb6WHljQHNPkjc5EiFWHtwZq/JTVI=;
	h=Subject:To:Cc:From:Date;
	b=YR0a3nbmxyzT4E1dMIGJQWODAgPQeALiiYXrkHlYByCCCYXlOjXw5sssOOhgKoEVk
	 4Kntf3BWJI7xrD/PPBk6S+87Lw+S8y/p2UABrOKFwuxqkR+vMj53/RSDTfMDw5xcvS
	 eud4o8VkUgqTkX9Zy6Mi1ZP8QVAttwcqH8SkxW5A=
Subject: FAILED: patch "[PATCH] tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the" failed to apply to 6.18-stable tree
To: cosmin-gabriel.tanislav.xa@renesas.com,diogo.ivo.sx@renesas.com,gregkh@linuxfoundation.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:47:16 +0100
Message-ID: <2026121516-construct-subfloor-250b@gregkh>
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
git cherry-pick -x 36a24da143782e640e9ab17f2919a9ba29df809d
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121516-construct-subfloor-250b@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 36a24da143782e640e9ab17f2919a9ba29df809d Mon Sep 17 00:00:00 2001
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Date: Fri, 27 Nov 2026 16:03:07 +0000
Subject: [PATCH] tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the
 FIFO on T2H

The RSCI port types ask for a RX FIFO trigger equal to their FIFO size,
which rsci_scif_set_rtrg() clamps to fifosize - 1. RDRF is raised once
the FIFO holds at least RTRG bytes, so the receive interrupt arrives
with a single byte of space left, causing overruns at 1152000 baud on
RZ/T2H.

Every other port with a FIFO triggers at half of it, SCIF at 8 of 16 and
HSCIF at 64 of 128. The only exceptions are SCIFA and SCIFB which set it
to 1 because they have no hardware FIFO timeout and a higher trigger
would leave bytes in the FIFO.

Trigger at half the FIFO (8 of 16) for RSCI_PORT_SCIF16.

Cc: stable@vger.kernel.org # needs adjustments for 6.18 (rx_trigger = 15)
Fixes: 0666e3fe95ab ("serial: sh-sci: Add support for RZ/T2H SCI")
Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Co-developed-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
Link: https://patch.msgid.link/20261127-divo-ssgrlpcsrc-2996-rsci-rx-fixes-v1-1-cad6ce9f83bc@renesas.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
index abaab62971b0..cac64642f425 100644
--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -3344,7 +3344,7 @@ static int sci_init_single(struct platform_device *dev,
 			sci_port->rx_trigger = 8;
 		break;
 	case RSCI_PORT_SCIF16:
-		sci_port->rx_trigger = 16;
+		sci_port->rx_trigger = 8;
 		break;
 	default:
 		sci_port->rx_trigger = 1;

