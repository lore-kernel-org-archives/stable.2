Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284976;
	b=p3L0wxy0q52n+w09SJeyj9C09m+qq7k+zDIvQVLEMqvwbHT615UioI42+ryJGfG8vl9X
	 j5w/KiYWuDD/P93fb8Sc3z+xYFOTdB8fTJSB7s3NBrixit7Jgdcky8nFu/pXtix5E6qfm
	 JZLhp9FbLZ/eB4NPO7CDJzENcCjPde9CQQflxHYhYrEnmmkOWiHaxyUPk+pFY3pQy5Avq
	 syP5vIuj2EPa8SAytXb/w95klARJXHsHLDkUyqAsKgXF7zRq+WagqvgO1Hw46AuHNF8MD
	 v5Ub7VqtExJk4TuF9MVHlB40jc1rOjXMZf+J5WnYSQbax7FSiIxT4jtTUeu1v2zKEPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284976;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=rfemuDmRGfWPF5VgVBzXnLd/inKd7ft4Gln9sK0sffQ=;
	b=JoxA66vZsuzEzAcYVL1qn88c3kVTaKrNm6JH+b3we3FtFI0lhDjiheO8TfIkjrftzo1I
	 kbgpKHf7vn5VrblrM+aR4+lwL/X7SN6OOzxuxaUOinEnhJ80xH4J78aDih5CihWCYtlqL
	 AdpLZb2L3oo6HyJzVs1jZEbH8hFH34azoAu4OIIdiZ3V7XK2HQDtIbLWs/B7jNgWnuCcu
	 cuvZlQMfaCXcfwx9gCUd1PYVZ11lrAYmKPZiq4rj2F/Q2BzCN3OSdePG5K/iklT8d+P5T
	 NhdwiNAcHpA9mh/nqmSCWsbCNPGz+PC/m6vCQQHACK/C2LlEEsU9edfIy5xbsMafm6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=EICiAwiO;
	arc=none smtp.remote-ip=185.136.65.226
Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1DA606A33C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 08:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A1DA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=EICiAwiO
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 20261203080251b71730442f000207eb
        for <stable@vger.kernel.org>;
        Thu, 03 Dec 2026 09:02:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=rfemuDmRGfWPF5VgVBzXnLd/inKd7ft4Gln9sK0sffQ=;
 b=EICiAwiOHOOERhsB1XPeYjY44Q05D1OEVIP3ukw3Eo5hUEGRBJAqLuoERSZ4yDzzBrZL5o
 G7pCn0VWoOnwbdEOlHo7fAzirDqMAzTf+AFbyqUoC9Wl9HzAosKtV2v25iTD5TMufnC/68uC
 LHWy40JtQ9GLJMsPWohk2PwRRcL1vlnupZaVgAdoNhaiNTqRTvG+oEIBZhVxzAgnnQfFB3//
 2xcX6xparht/VTCJclk/iiAPOmR5Ek0xDnqA3LhE3bmLszUI4579BhKdmp1IMOygog3qO2ty
 Avj44ZgQKFFbm+Ih62398u8IhYXN5EJVYFicfRg08mkhn6VukyHGWBqA==;
From: "A. Sverdlin" <alexander.sverdlin@siemens.com>
To: linux-i2c@vger.kernel.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Vignesh R <vigneshr@ti.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	Tony Lindgren <tony@atomide.com>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Shubhrajyoti D <shubhrajyoti@ti.com>,
	Felipe Balbi <balbi@ti.com>,
	Wolfram Sang <wsa@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	linux-omap@vger.kernel.org,
	Lukas Stockmann <lukas.stockmann@siemens.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/4] i2c: omap: Fail the message on too much work in one IRQ
Date: Thu,  3 Dec 2026 09:02:39 +0100
Message-ID: <20261203080245.572992-4-alexander.sverdlin@siemens.com>
In-Reply-To: <20261203080245.572992-1-alexander.sverdlin@siemens.com>
References: <20261203080245.572992-1-alexander.sverdlin@siemens.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-456497:519-21489:flowmailer

From: Alexander Sverdlin <alexander.sverdlin@siemens.com>

When omap_i2c_xfer_data() gives up after 100 iterations, it returns 0
(or whatever error bits were collected so far). The IRQ thread then
completes the message, usually without an error, so a partially
transferred message is reported as successful, and the status bits
that kept the loop busy are still pending and fire again.

This has been the case since commit 66b929887874 ("i2c: omap: switch
over to do {} while loop"). Despite "No functional changes otherwise"
in its message, it replaced the plain break out of the loop with
omap_i2c_complete_cmd(). Before, the ISR returned without completing
the message, which then timed out and the controller was reset, as
i2c-davinci with the same loop limit still does.

Disable the controller interrupts and fail the message, which resets
the controller and returns -EIO without waiting for the timeout.

Fixes: 66b929887874 ("i2c: omap: switch over to do {} while loop")
Cc: stable@vger.kernel.org
Reported-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Tested-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
 drivers/i2c/busses/i2c-omap.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/i2c/busses/i2c-omap.c b/drivers/i2c/busses/i2c-omap.c
index 1c7ddc447ecdb..af8364df32582 100644
--- a/drivers/i2c/busses/i2c-omap.c
+++ b/drivers/i2c/busses/i2c-omap.c
@@ -1143,6 +1143,8 @@ static int omap_i2c_xfer_data(struct omap_i2c_dev *omap)
 		dev_dbg(omap->dev, "IRQ (ISR = 0x%04x)\n", stat);
 		if (count++ == 100) {
 			dev_warn(omap->dev, "Too much work in one IRQ\n");
+			omap_i2c_disable_irqs(omap);
+			err |= OMAP_I2C_CMD_ERR_RESET;
 			break;
 		}
 
-- 
2.56.1

