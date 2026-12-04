Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343481;
	b=r7kMKbJGrwwHibEBYSZhBlDizH46GzEpIZo2g2uKTI9oPZ2VQbaX3ocAf7e8wC5/9FKm
	 icUUa/FBxN7b3qHOSdKCwGa5vLd+YOp73FoPl8HJEkmyABhyQbOrIATToKez8TC4kLYQX
	 84wy/ppxY9oEN+JIfXUDRnNHs6DSeSYOmvj7y/32eZpjRpUWA6jns2KLEWaeqtSvaF3oF
	 nL4IN7/KJ96ZDjqSMWTbcVq3eeKl5jwGbfc8L5HaKWianEQF2NnNbDCL2V8ioQMl/ii0H
	 Xk5lHq2Mdr/e4NyZppnIFVT9S0OCFugQQPUsX2GZC8EVJzj3GPu/Zv3kGpNAzVNRU6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343481;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id:
	 In-Reply-To:References;
	bh=O2K/A8mvQTc62hkuCTON0P5FcW0uRfySVvnM6wyXdqM=;
	b=lwL2N7IdEXRR1MM1jZwoButxh+n3+mi14eWmgCy1NU2A6zeLzu6bow/k0u3eEKiUjgpQ
	 cR100Sr8u1kxY+u7FlslBfn7tnyhwudN+wnk0WaVBvDGLYUpgqZUL5sATtdbUJYocE8Th
	 DCuv4/2BoA6s3MLgMXmMncSbJxhSNcOcQ/s7e4dOK3uyEc4qQn5jjvHOPN6DUraGLjWJL
	 kSscpcQVH82AUt0JSTLhB5IEX2nERFTrDB7zCNafo5m4qFcc5EOYA0S4citlurnYCZVOp
	 b2lIOsFmRuPc8v2tDRQP7TOJmhJRoUuAuNlADz8dJsdmPoYYmzIFOGDjCUDXaY4eOew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=IR+OcPVz;
	arc=none smtp.remote-ip=95.215.58.51
Received: from mta1.migadu.com (out-51.mta1.migadu.com [95.215.58.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D63D606A32F
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D63D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=IR+OcPVz
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yWPjGqK6by/9xduL1Bx+Br/dtCg1VI+8REo/r3pYBOE=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343479; v=1; x=1796948279;
 b=IR+OcPVz+YN10ht5hS7cHutFULu+BW8E4IxPZfvQamJZjF7YuA/AVuaZ3+oB35faXwjQFnaQ
 D1LN3IppRBKmUD6C/wtXnbr/5KRgX3H20G1u49NchSLnQpvwpvdtEVhrpruhKq/embJLzOPhRVa
 t7UkgD9oJXtuq2tnVSiJKDxfGxDglbEA/hBF68sIPA/hcFFbCiI+NUs2TQ2YjjJRfIb4mIXj5zh
 z7/YJnk1VfoSm8lE6PVGaFwDBHUjC8juLXr5CpDxEf9o7i1nv46qGSrmb2CnC3AYCa1XQfigjL/
 uxaul0htDXWjhvcJOu2BrMnreDlfu1PQQbRGuyfKPNjXg==
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c609a6034af4ef88;
	Fri, 04 Dec 2026 00:17:59 +0000
X-Mizu-Trace-ID: c609a6034af4ef88
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 10/11] clk: bm1880: Assign .num before accessing .hws
To: Junhui Liu <junhui.liu@pigmoral.tech>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
 Michal Simek <michal.simek@amd.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Emil Renner Berthing <kernel@esmil.dk>, 
 Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, 
 Kees Cook <kees@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
 linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, 
 Changhuang Liang <changhuang.liang@starfivetech.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Date: Thu, 03 Dec 2026 16:15:48 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-10-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

hws[] is annotated with __counted_by(num), but bm1880_clk_probe() fills
it before it sets num. The count is still zero with Clang 20 and 21,
where devm_kzalloc_flex() does not set it, and on v6.6 to v7.3, which
use devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS
reports the accesses and CONFIG_UBSAN_TRAP makes the first one trap
during probe.

Set num before the loop that fills hws[].

Found by an LLM-assisted check of __counted_by users.

Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/clk-bm1880.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/clk/clk-bm1880.c b/drivers/clk/clk-bm1880.c
index dc13d90bdd919..e2511991eeea2 100644
--- a/drivers/clk/clk-bm1880.c
+++ b/drivers/clk/clk-bm1880.c
@@ -893,12 +893,11 @@ static int bm1880_clk_probe(struct platform_device *pdev)
 
 	clk_data->pll_base = pll_base;
 	clk_data->sys_base = sys_base;
+	clk_data->hw_data.num = num_clks;
 
 	for (i = 0; i < num_clks; i++)
 		clk_data->hw_data.hws[i] = ERR_PTR(-ENOENT);
 
-	clk_data->hw_data.num = num_clks;
-
 	bm1880_clk_register_plls(bm1880_pll_clks,
 				 ARRAY_SIZE(bm1880_pll_clks),
 				 clk_data);

-- 
2.56.0

