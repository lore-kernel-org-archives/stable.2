Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343467;
	b=kcLzpoC5Uy/3Uq/zxRgvNcDYIFL2Vp5tmAHVoHtxzEAj+tztD8l8t5HJEfsmXz5ULuFC
	 RoALDWdCksNXH2i3z+d32Bmb2bw10oSfqjJXBuiwIIKEEfzgpTJDJ4sZuVQYgjTupqY15
	 XS9UHQS1N0MGVycd8OhEUCUFGyh5Naeh9yJwGo1/ufSXbTFJaipXlqWPBUrRv0DSb66Qk
	 31LOzMtC/z3a3fjC4yHIriroyT5fCGP5sbdAyoFUceo27y2lDRddJ6BvwEoNfyD7R8FZs
	 v4ObA5z0ObgRw9tdWkTIG6r39C5w2BfXKRcoUf2Rh89EXwvS3qQsb/3oPTvk3IFoVwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343467;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id:
	 In-Reply-To:References;
	bh=9UFWeAKRx4/gnJQmPei9RWS7t6vaDuHcaYJmIs+UTEE=;
	b=qjgMy2vmC0zJd+77D9U5chkVgNQgWVMnHaPvmqqk7Dv6SuCVIR3KeqSW93sh0hxUO82J
	 GKJ05SDW93t+/+2rfThEaGIB5fkmF3oqavFw/W1p0AyUHIEEK+8GHayplgNPoYPyON9C3
	 N/dAU6CpMnh6ZlS0zE17IfoxD/parBXza06GvMEZCF2kd6gWJXP3c73hHvHpKO2VILrSv
	 hwSYob4iKYEluybTfqAUvnoA5HZ/36TQYImIiSZ4uuG8Ls81admCfpTu0ISwOAenK/b5B
	 MVwusM43f1LLKK4xuxXO1Bw2nDduGbI+npNBVSqPLnyEipVD3pADsV/eKaJy+E+2DHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=bJcu4OIw;
	arc=none smtp.remote-ip=91.218.175.251
Received: from mta0.migadu.com (out-251.mta0.migadu.com [91.218.175.251])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29ECD606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29ECD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=bJcu4OIw
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LfSV0qQNija+3fqtwhEPvv8ZI6hksmeMy+jN+qOHhPc=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343465; v=1; x=1796948265;
 b=bJcu4OIwSqD1DvXwu3/+dVpvvaSEF8/609/3IvYKGd9GMW5nvWAgNl7rEXY9a50P1Z1k5HW8
 5FLPBWYt50wzocyKQ2hsU00pvSSQA+Tm/VU3VLovNN8INNlLyldeOyxUTl+sBBt6lQCp0I1cHdD
 1i9rWFMoggveglamn63fc6C6Z37vFu1K65htynZCkquow2sA2fv6+dxjWJNcp/XKHVJ3/B/3Hnx
 sRFDCGLmIx0m6aan+MdUaChUfBQbgiLbW2sXr8lvhsuw1zTah+aqrVS04acrmUwc8wkiQzr1U7t
 MbCXuWmGGwPcYvG1owJ1b21MUZhJO3R1jjRLqPofuAX+g==
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 63d03206d27dac6b;
	Fri, 04 Dec 2026 00:17:45 +0000
X-Mizu-Trace-ID: 63d03206d27dac6b
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 08/11] clk: starfive: jh7100: Assign .num_reg before
 accessing .reg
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
Date: Thu, 03 Dec 2026 16:15:46 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-8-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

reg[] is annotated with __counted_by(num_reg), but
clk_starfive_jh7100_probe() does not set num_reg. The count stays zero
with Clang 20 and 21, where devm_kzalloc_flex() does not set it, and on
v6.14 to v7.3, which use devm_kzalloc(). With __counted_by enabled,
CONFIG_UBSAN_BOUNDS reports the accesses and CONFIG_UBSAN_TRAP makes the
probe trap.

Set num_reg as the other jh71x0 drivers do.

Found by an LLM-assisted check of __counted_by users.

Fixes: 838c0a41d7ed ("clk: starfive: Make _clk_get become a common helper function")
Cc: <stable@vger.kernel.org> # 6.14.x
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/starfive/clk-starfive-jh7100.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/starfive/clk-starfive-jh7100.c b/drivers/clk/starfive/clk-starfive-jh7100.c
index 079da88ec66cf..c16343a41b21c 100644
--- a/drivers/clk/starfive/clk-starfive-jh7100.c
+++ b/drivers/clk/starfive/clk-starfive-jh7100.c
@@ -291,6 +291,7 @@ static int __init clk_starfive_jh7100_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	spin_lock_init(&priv->rmw_lock);
+	priv->num_reg = JH7100_CLK_PLL0_OUT;
 	priv->dev = &pdev->dev;
 	priv->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(priv->base))

-- 
2.56.0

