Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771942;
	b=UHZC1xkt9xBfwrzObc73PuT+4wPtr/x6+FuRhOOMYEFBhoAqZQS1iI+E8QAS4T1gyFi7
	 51QLX6Lv1YCdQNdTbUOXTdI6blNqUlF2D+hLJaLF8LUfxY0DcqVWt7SgShEk9Bsgy3vyH
	 11HdaNX0cbMNc9gAHyht37Rm4OAwnsbo1Ry6eXIcw5U8jWk4oyeR7grG5eNempnkCw4WY
	 3GXGfmd0ylKzoE/5276aQwNOkpofLBK9wqwRXrzMift0OZQWjDMcPXUBX5ul/ru5GBvRO
	 TCaRGo3jqWHNyO62NPkjVtfjcgwBSxC2x48P22VbHLC+kzPU/PC3aovsi4rbqI3e6cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771942;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=XKIASvVQIBIBiOSYTLvCwJ1V7pVs1RWyRT75KprQCrk=;
	b=3MwFVyvRKlPLU+tgoiqIY8c4ww3Sc7BiT3yc990nNhadACuXpj5h1bL5+iqO4jlOpRAw
	 KkXWll3JCtHiQjyGP6AsqmdXpX3TkCnSWi923rP5ZqaZfH7PyBT/ULmlGf/fXsaxnSxwa
	 ZJkboHkYKh2vzIwaPNlq+RD21/D2ynAkzYAT128dLuA+2i88j5S8aJjEAqjt0QSWMSXGr
	 As+Jl9syNPxD2JWC9Kh6JSRLs7BIU2YkiN1Ialu9ZMAW1R0VXa52YBRy8rYx+KdvXvuwU
	 IHfh2onlalIMsdtzjaER1kEX6eeGQOnXaiEITXTKKggqfMNHUi784IS9t3RJXxihF2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=j4f59AQJ;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FDFD606A325;
	Sun, 20 Dec 2026 13:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FDFD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=j4f59AQJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=XK
	IASvVQIBIBiOSYTLvCwJ1V7pVs1RWyRT75KprQCrk=; b=j4f59AQJ3T6b2N0H5e
	cEkDgIx+yKyX1/o7/8rM4q67ejYiEv8DtvIRbMqWkrK5RioKjc9pGYm8VR+heQtO
	dTM7DPwt1WT/PxWrXaoQCEPFMTGRmyEpXCPwqysPJMbzfCOy6KVdmgPw0TFHEpVs
	kAkX1inT1Z4hDrdMh8cDU+WkI=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wAnBSJw0idrpgk_QA--.50816S2;
	Sun, 20 Dec 2026 21:04:48 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-renesas-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] clk: renesas: r9a06g032: check parent clock before registering children
Date: Sun, 20 Dec 2026 21:04:46 +0800
Message-ID: <20261220130446.209560-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220093406.183318-1-zihengw03@163.com>
References: <20261220093406.183318-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wAnBSJw0idrpgk_QA--.50816S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZFyDXw4UuF17GrW3AFWDurg_yoW5ZFWUpF
	s7Kr15Aw4jqw48uwsFv3WDAF95G3Z5KayUAr4rJ3WfZryUZry8AF4xWa4FyFZ8ArZ5Aw4j
	vFsYgw4v9r4DZFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jFjgxUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RB1xWsn0nA+UAAA3N

r9a06g032_clocks_probe() stores each registered clock in
clocks->data.clks[] and later passes clocks->data.clks[d->source - 1]
directly to __clk_get_name(). While the four driver helpers
r9a06g032_register_{gate,div,bitsel,dualgate}() return NULL on failure,
clk_register_fixed_factor() (K_FFC) returns an ERR_PTR. Because
__clk_get_name() only handles NULL and dereferences ERR_PTR values, a
K_FFC registration failure crashes when a later child clock looks up
its parent name.

Converting K_FFC errors to NULL would hide failures from DT consumers
(since of_clk_src_onecell_get() returns clocks->data.clks[idx] verbatim
and the clock core treats NULL as a valid 0-Hz dummy clock) and would
register detached child clocks with no parent or a NULL parent name.

When d->source is non-zero, check IS_ERR_OR_NULL(parent) before calling
__clk_get_name(parent). If the parent clock is missing or an ERR_PTR,
propagate parent into clocks->data.clks[d->index] and skip registering
the child, avoiding the __clk_get_name() dereference while preserving
error reporting through of_clk_src_onecell_get() and
create_add_module_clock().

Fixes: 4c3d88526eba ("clk: renesas: Renesas R9A06G032 clock driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Changes in v2:
- Keep ERR_PTR values in clocks->data.clks[] instead of converting
  K_FFC registration failures to NULL, so DT consumers and
  create_add_module_clock() still observe errors rather than a 0-Hz
  dummy clock.
- Check IS_ERR_OR_NULL(parent) before calling __clk_get_name(parent),
  propagate parent into clocks->data.clks[d->index], and skip
  registering the child clock so no detached child clocks are created.
- v1: https://lore.kernel.org/r/20261220093406.183318-1-zihengw03@163.com

Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1,
CONFIG_COMPILE_TEST=y, CONFIG_CLK_R9A06G032=y); not tested on real
hardware.

 drivers/clk/renesas/r9a06g032-clocks.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/renesas/r9a06g032-clocks.c b/drivers/clk/renesas/r9a06g032-clocks.c
index 871a915c24b8..f0f252430702 100644
--- a/drivers/clk/renesas/r9a06g032-clocks.c
+++ b/drivers/clk/renesas/r9a06g032-clocks.c
@@ -1353,11 +1353,21 @@ static int __init r9a06g032_clocks_probe(struct platform_device *pdev)
 
 	for (i = 0; i < ARRAY_SIZE(r9a06g032_clocks); ++i) {
 		const struct r9a06g032_clkdesc *d = &r9a06g032_clocks[i];
-		const char *parent_name = d->source ?
-			__clk_get_name(clocks->data.clks[d->source - 1]) :
-			__clk_get_name(mclk);
+		const char *parent_name;
 		struct clk *clk = NULL;
 
+		if (d->source) {
+			struct clk *parent = clocks->data.clks[d->source - 1];
+
+			if (IS_ERR_OR_NULL(parent)) {
+				clocks->data.clks[d->index] = parent;
+				continue;
+			}
+			parent_name = __clk_get_name(parent);
+		} else {
+			parent_name = __clk_get_name(mclk);
+		}
+
 		switch (d->type) {
 		case K_FFC:
 			clk = clk_register_fixed_factor(NULL, d->name,
-- 
2.43.0

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa

