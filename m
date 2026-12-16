Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385481;
	b=NXCjtDAACNvT/BJF0b8b6plCemQfbaLh6qefqLOlB15JTNvs7uJNlMbOMxIgz5UWboKO
	 yy6uM5NUsjmFkhn0A3tN2Yuzg1bMoYqBqSSAia203RI1atqmaqLSlnvNenFhSq9oV5HXM
	 qxqlhrTs+derwm9Ur1xs/niJFvHh11Ahv9it/XQsqr8jzLvpnSEsH9rYyjIpNqqJknJf+
	 tnHCbE5IuVkAlxr7Hb8xBvVAFOuijiEO/EACM+P3/vnqyXDi4KmYC7XWdflPgdnwrZYUk
	 7X3beJjVyRghhHlscdgqm5B0Jej9/byN58kQtqZdxldZmG/8YK7gxGMEu7ISw1QXhvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385481;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xqF+Mzwep23ZFBLBw83P5Uzr0MgdPGvyaU0AytDpsOw=;
	b=NApuHsULxjFdWDsZLVHZrFKDEMSS5IammVJvqXF58o6Hv6TAXIDUwIMM1iVnuWHfAnTH
	 5DcZYhV7LjmBLCezQBgd6BjOYJXs4df+cFITp/dOsGJ/bgSephL4hVBvLIupkSeY8ndCW
	 NO6Z6yfpGH1jnaoZIgPT09zD9Hg87q1OMVj7V0LhLyNR+htQKVGLDOOPnoalZI2kLQWsH
	 UwBm1vfeZHKz0FNxs9WiZDnS9gCaOX5oBwQV30ISFDfeIE8/SaGBPyw+i7M+tR1e2uzx+
	 Ro/acKV0/kKYwzKNHAQACd6nhv439l/aMDmF+zxqn9x5iuoIn9Ss6jtKJ6pns1rDRXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXlSr+gW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68308606A33C
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXlSr+gW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CC051F01562;
	Wed, 16 Dec 2026 01:44:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385480;
	bh=xqF+Mzwep23ZFBLBw83P5Uzr0MgdPGvyaU0AytDpsOw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cXlSr+gWBu1oosoUnPjTBipKHwwlU1RAHUWUE9mH1zhQJ/IVxUvZBZIJh0ZSWLAKK
	 Aw4qVhduDOY5BeL7j5n7JLeeZbir46Uo3S7hfE/RlnXBsQFoPyzQ0KwEaDgyyrxbzz
	 FnGbjHF2fqN8uvAlQri1iIi9j4SIIxbhcVTSkJkLnWgLrUOJ5gH7Gquh+f2Xy1Xh91
	 rmfw4hcq+Juzc2Qk53RJ0xfN2IdgRcoiOuBS0VdnbfHq3bGEHoZkzT05lhMcCi3By4
	 hdP3pH1o/du1tgrs2pa+38c8T1ucHGeuLdXaJX/a/eDeR96v/cLStpqpwYyiiTmKbP
	 xWuEvOL9VLiKg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>,
	Diogo Ivo <diogo.ivo.sx@renesas.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 5/5] tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on T2H
Date: Tue, 15 Dec 2026 20:44:35 -0500
Message-ID: <20261216014428.1438628-5-sashal@kernel.org>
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

From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>

[ Upstream commit 36a24da143782e640e9ab17f2919a9ba29df809d ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/tty/serial/sh-sci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
index 1dbc984b96485..43716b16502ac 100644
--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -3155,7 +3155,7 @@ static int sci_init_single(struct platform_device *dev,
 			sci_port->rx_trigger = 8;
 		break;
 	case RSCI_PORT_SCIF16:
-		sci_port->rx_trigger = 16;
+		sci_port->rx_trigger = 8;
 		break;
 	default:
 		sci_port->rx_trigger = 1;
-- 
2.53.0

