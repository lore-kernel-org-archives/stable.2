Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759275;
	b=fFNXp5Uuwx2j/aHGuQp4KgdcBBOPMoocd8XcO3NKVrJmOGSEAna8FrO+gRjXbSnFTYMh
	 UH48G5d22OVinG5ZtvLUDa/mJ0dPjM7dLyi6ZNPIfDqIXP770WIyE3VD203b1EkvMHZjZ
	 CGVJpzMUIF5E+H+MmzIgrZyUiZv/NS8lTW3FNwIyLpGLrYKKIw5poXeDjlP1F/vJToum7
	 agjO3CarGWuftGSDJ4YsmqnWsKkgou0kgWkL1U0CveuIMJ3kDodYPddtEvMgdhxR4kNxa
	 vcfYjYREcKxEaVZGF64P1rza057UoMeWgAuAPACbrRZK6Y2jmd46Vrx5T6ml6Td7kAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759275;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=q2CqYOagPgzTolBRzFduDMmUURKvpg27Vaq8qUlp4wQ=;
	b=0sSlXJOzAd38u6crqajUIMYjX+uVopzm+Yd60nhv/IZRDHkwWjUmiLelAS36AFfXGtB0
	 OT7k5YHheCgXZl2Q6+Gkt/qp4sq1IkiSZ1akeK52FM3F5Lr3Z+bZtAGtzFaJ0XjQLErET
	 COyzAAdBDq6lOZTgWrz50IpLfIgv8/CBvRKnvSpdrK8I5vbmmfTG/yc5LkUkfpba7ADPL
	 fB1W8TgS4dWPLzzSrDaQ48/lVugcZcEwOzAPQM8lrnQDlkWzF8pdo8Lq/l08aarLzE+yl
	 Rdem2c8WOE+oKrJyavZtUixbp2HmgI9dOK0ovd5GUPofYLhkn+2kaFQvhWr3g/8tMPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=P6KqpAHY;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62AAB606A31A;
	Sun, 20 Dec 2026 09:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62AAB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=P6KqpAHY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=q2
	CqYOagPgzTolBRzFduDMmUURKvpg27Vaq8qUlp4wQ=; b=P6KqpAHY30KmEdG0dg
	w/xlko97AG79/xSbJNXPyn88Q5VzPww/8qbwectKR1HgrWWuxlPspm/kipEA3upm
	fpPEhmbeDLx2atEhK7Rd0+vk3udU41rO1jxm3lewZj16oQMy3TANZY36fn4XRPJS
	vg0L1eg5aSpVG7oyaluIYGg+8=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wCXhjgOoSdrPqIUQQ--.35205S2;
	Sun, 20 Dec 2026 17:34:07 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-renesas-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] clk: renesas: r9a06g032: store NULL on fixed-factor registration error
Date: Sun, 20 Dec 2026 17:34:06 +0800
Message-ID: <20261220093406.183318-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wCXhjgOoSdrPqIUQQ--.35205S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zw1DWF17Zr1UKw4fCry8Krg_yoW8AFy5pF
	4DGr4Yyr1jq3yUua10qa18ZF9Yk3Z7KFWUury8tw1xur1DuF97XF4SqFyFyF98ArZ5A3yj
	va1qgw48uF4DZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UAl1PUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Q8QYGsnoQ+MNAAA3I

r9a06g032_clocks_probe() stores each registered clock in
clocks->data.clks[] and later looks up parent names via
__clk_get_name(), which returns NULL only for a NULL pointer and
dereferences ERR_PTR values. The four driver helpers
r9a06g032_register_{gate,div,bitsel,dualgate}() all convert
registration failures to NULL, whereas clk_register_fixed_factor()
(K_FFC) returns an ERR_PTR.

The first entries in r9a06g032_clocks[] (CLKOUT_D10, CLKOUT_D16, etc.)
are K_FFC clocks referenced as parents by later descriptors. If
clk_register_fixed_factor() fails, the stored ERR_PTR is dereferenced
by __clk_get_name() on a subsequent iteration.

Convert IS_ERR(clk) to NULL in the K_FFC branch to match the four
sibling helpers without returning early and leaking previously
registered non-devm clocks.

Fixes: 4c3d88526eba ("clk: renesas: Renesas R9A06G032 clock driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1);
not tested on real hardware.

 drivers/clk/renesas/r9a06g032-clocks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/renesas/r9a06g032-clocks.c b/drivers/clk/renesas/r9a06g032-clocks.c
index 871a915c2..51abb609f 100644
--- a/drivers/clk/renesas/r9a06g032-clocks.c
+++ b/drivers/clk/renesas/r9a06g032-clocks.c
@@ -1364,6 +1364,8 @@ static int __init r9a06g032_clocks_probe(struct platform_device *pdev)
 							parent_name, 0,
 							d->ffc.mul,
 							d->ffc.div);
+			if (IS_ERR(clk))
+				clk = NULL;
 			break;
 		case K_GATE:
 			clk = r9a06g032_register_gate(clocks, parent_name, d);
-- 
2.43.0

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa

