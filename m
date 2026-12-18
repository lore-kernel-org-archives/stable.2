Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601809;
	b=viLOSKpolnVYZSQ5roLOeGQ8o41KHcn4L2pD62odBr1t6RrpmpXPy6nDPpnMHWoR9q/Y
	 rdwGzQFW0d5skPMHFVPUkNnJOJbRY/z0uubkdSTKBcqjYE41sWGBNXYblK5xGq9UuMsGw
	 PIFhR1eWh8sDq6so7WfXjmjG9qVUcZ6doEaHaQ9mpPwor2fFBi7FbkT0fl4ZHSX98aAC6
	 mffpqXNeUWjbdu0LgCqbzr5cLk3rjWzbwBpQa/SXcEMRfJ7pU4bdyRDMc+iMjRfYUhpLn
	 2QUwhN8GiNhk86cgemlDqx089tKB04FOOfU9x0cd/L5WsNyJa7HS8T3wMPlQhV3k5Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601809;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=KpWHcIYY84aIgEqZpdlVTpBpsFUmOOFVec+qDoS3GgI=;
	b=X4qxdSZF9qWehTgpHDLL/itsDAXYFojI48rkWwHw6QUJ0QLHdA6o1asmOUOpaZOp416D
	 qHvzprndZmLYvLpVFGv+SoBsWNM1aMWZQkHQfveGgxih9YQRB5yUOEg8a99AXmXTcuUBg
	 iWh5t/VDgBVKarSHL6GZlF3MJ0dY8pYbK+rjlJOmDKJjv6y1v7RPYBpkIdu5hDxqi231l
	 OUj3+ioQcnIvrxJrJCgBMBAQCUOJC0YiOcl1BRAnymxuRdvncM8BGCtD7DkV1QjVXRoTo
	 UbvBWqEp9+/iSReBAp/t3W0PT9kOWap0a7lgab13Vot3FxJUR2d3+qRlmg0ogpxxrTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=GUAm19f9;
	arc=none smtp.remote-ip=185.136.64.228
Received: from mta-64-228.siemens.flowmailer.net (mta-64-228.siemens.flowmailer.net [185.136.64.228])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C958A606A337
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 13:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C958A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=GUAm19f9
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id 202612181350001bbe06a9bf000207db
        for <stable@vger.kernel.org>;
        Fri, 18 Dec 2026 14:50:00 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=KpWHcIYY84aIgEqZpdlVTpBpsFUmOOFVec+qDoS3GgI=;
 b=GUAm19f9QXMNoXkhe6RKUCgwXYojM9LzvzD0ypSbuSHGlHduEF86P0yXF7NxciocQL8Yxn
 R8UsIYt9umBGmjtaCJeB9lgOyD9l0T+YLD/5eE5Y5w1/kgh+CqX/d5rJDz5mataz4W9d29tQ
 wmz8xf7Z9DClSJB9ssWub48uDEYYm31W1s0Sa1NW62Fq6JwXiWrWcp+rbiUieHk+pa3plJsg
 AcSTGmtU8BcQzfmS0Q229uK2VguWJ3sBq+yE3J0AbH/kd4m7Sfo3etcPbH/cK3hULwOWmwsb
 F+CQxqgGmWsvVj/e+AUM+nPS4hoWoiQlgyB9MZTljTIrLZYNo+lhqb7g==;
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
	Antoni Pokusinski <apokusinski01@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 4/5] i2c: omap: Fail the message on too much work in one IRQ
Date: Fri, 18 Dec 2026 14:49:52 +0100
Message-ID: <20261218134956.2170858-5-alexander.sverdlin@siemens.com>
In-Reply-To: <20261218134956.2170858-1-alexander.sverdlin@siemens.com>
References: <20261218134956.2170858-1-alexander.sverdlin@siemens.com>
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

When omap_i2c_xfer_data() gives up after 100 iterations, it returns 0 (or
whatever error bits were collected so far). The IRQ thread then completes
the message, usually without an error, so a partially transferred message
is reported as successful, and the status bits that kept the loop busy are
still pending and fire again.

This has been the case since commit 66b929887874
("i2c: omap: switch over to do {} while loop"). Despite "No functional
changes otherwise" in its message, it replaced the plain break out of the
loop with omap_i2c_complete_cmd(). Before, the ISR returned without
completing the message, which then timed out and the controller was reset,
as i2c-davinci with the same loop limit still does.

Disable the controller interrupts and fail the message, which resets the
controller and returns -EIO without waiting for the timeout.

The limit also counts the iterations which move data. With erratum i462,
i.e. on IPs up to OMAP3430/3530, each byte is only written once the TX FIFO
has run empty, so XRDY is set again whenever the loop checks, and a long
message is transmitted in one run of the IRQ thread. Such a message would
now fail, so only count the iterations which don't move any data.

Fixes: 66b929887874 ("i2c: omap: switch over to do {} while loop")
Cc: stable@vger.kernel.org
Reported-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Tested-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
Changelog:
v3:
- no changes
v2:
- only count no-transfer iterations towards the limit (i462)

 drivers/i2c/busses/i2c-omap.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/i2c/busses/i2c-omap.c b/drivers/i2c/busses/i2c-omap.c
index af186d2b674af..a0f8c572bf3b5 100644
--- a/drivers/i2c/busses/i2c-omap.c
+++ b/drivers/i2c/busses/i2c-omap.c
@@ -1383,6 +1383,7 @@ static int omap_i2c_xfer_data(struct omap_i2c_dev *omap)
 	u16 bits;
 	u16 stat;
 	u16 unexpected;
+	size_t buf_len = omap->buf_len;
 	int err = 0, count = 0;
 
 	do {
@@ -1426,8 +1427,14 @@ static int omap_i2c_xfer_data(struct omap_i2c_dev *omap)
 		}
 
 		dev_dbg(omap->dev, "IRQ (ISR = 0x%04x)\n", stat);
+		/* Only count the iterations which don't move any data */
+		if (omap->buf_len != buf_len) {
+			buf_len = omap->buf_len;
+			count = 0;
+		}
 		if (count++ == 100) {
 			dev_warn(omap->dev, "Too much work in one IRQ\n");
+			omap_i2c_abort(omap);
 			break;
 		}
 
-- 
2.56.1

