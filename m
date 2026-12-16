Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797426740;
	b=iZSY1Qfc2aZBUdzSpi3jZx/6uWIALr3Uh8b1zfbvU5rIxLqC1PVISG97cZ97ZSUMmXbG
	 5QKM/IO9fj/7/hr4/eAnrpbrW4AMzE4v+UBguX38p5wPj/6iV95XOTE11yTbMBwX0uZZ+
	 Wfg0BFiFsWRXor62R/VCsKb50Q5+UfGkTBYw/74ru/gWE3oXScxRZE83wSroJXkB0unWh
	 e58fqKSgF/h6G7bPJa1en1wIav9XzuxvD78pc1BsLUHhKRrR9UM3sQdbpB1bYM83cksh5
	 MybaSzLl1YgGVIeH841lsZ4Agg7UbHlN3UccQhSt2xgVCMbJiZG/qqaWdEFloztpgHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426740;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VSSLT8lJjwf6n9x7xLh4vh3fZ/nYggsxoojzFOHM6RY=;
	b=TVrsXdfXLEhWoKJoxopq3hJJvS0GQBwcuCbAnSbSXNPAEwVKkJb0BbjfPr/3YJc7KG5N
	 0tD78Pjh5f4A2m9KtbmjTR4MQqbA+1A9zf324jC1YTfpYCf+TUGKH5bAz6E0Oc3+ySYkC
	 HkYz2PXsZqjW7KkNIcvHDDH15TQBTsFatPAHdofE4+XPaARlGfBBr+4GuF//FxT7Bh9XE
	 WcBFUC0tmKyUm0UVAkvfpqvTvLTsPnFeJet+zB4D+Wm65tYYRk9lIa3j/glW5EePPdojA
	 BA8HN8rhrGQzkZQJ4U8na8Ve8Eedq1+lg1Plnx4yCzBoRafcU7cvXGW7CA6GdZ1UE/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVOO6w1c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E928606A336;
	Wed, 16 Dec 2026 13:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVOO6w1c
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797426740;
	b=Mixf7kXRMUV+fpLxbN9lpu6KqvVBCLtoU/c9KAu4EaGb0PzArzO1OMzCQZGIN7l365bv
	 1ebnW1Yqp3SESzPzTrZ08hI7YuIWM17pCi68SFrL9CZew4GVchbYSIZiF+qUhlSafTZlM
	 pi7VKg7P07VGLNhE3f+wmaIEx/USw3Sh5mMArrF3Iw+q5HIj8TwL/+ZBHcP3QVRPv68BL
	 tSCXE3W5rDh48suZuVGYPF4/rRWB+leXT9V1b4lltWDMBFTp9qYbwlv707K0X9bpYRlM2
	 e1GahcG9eoGQ9OPZk1CmwCLJzw5X3j+xfAznlKs3Eklh2ccIwLryypZ7yRrnA1zF7zg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797426740;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VSSLT8lJjwf6n9x7xLh4vh3fZ/nYggsxoojzFOHM6RY=;
	b=YcPOY839i9n4g6zr3DuZmAaPcXq/wHPay6+G7sLU7nWa6sLYiqMCrAUUIfM5n8K/2kM+
	 Z0/58a3OIQ8+MesfNS6SJI90fbzUC6qDP+DYLVHaILBaGEcklXUuSGRQKBTn2pnSev2l4
	 vnlq6eNl8UszYlRY/pxMmLDLkzgSUv43g013jKTYo/7+/CdJHiw/+Sl7fsjENYwO3u/0z
	 oQB2f/70Iplz698v4mQqdOBf2blIAgLyKj4Fks/pvZmfIsn0oh7Nm8aBBRqRLZVTm3M8J
	 f6p6i0ORPyYSqyX7C5+BtQrkff8+J5RdUiuw+xl7caMUOFq5kHjXPwgQn7esj02bU5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B89621F00936;
	Wed, 16 Dec 2026 13:12:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426740;
	bh=VSSLT8lJjwf6n9x7xLh4vh3fZ/nYggsxoojzFOHM6RY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kVOO6w1cpWfhfxfDCLkU0KP9n0FdGJdBoITkU86qLbhxP8mN27uSGF01QNqcPykRx
	 E7x+3Ncpb4UESqqYS9EgVtFX8//8wf2O4/la8BncyHTb9hxmjWX2BtnLCasyo5fWOE
	 giOaektQLDqojwcEsVb4cC9gT3enfE+VV0zATSevClfJ4Lwjp2eEYqKGgmf74bXnmi
	 pZCTUX/pP5t/aMlJCVcVnzaFIsEo7LrCVAyn4PQcGaOZHeByqEa+r8roPEghiPIgTF
	 TPDmZlRBVFFfHVwnASFnUQ8drawFHKw6RPUV56VIpPj3tB9Hqi0px656sr8ZTaTFt5
	 2HY2i5X8Bmihw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 422A1546E3;
	Wed, 16 Dec 2026 13:12:19 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Wed, 16 Dec 2026 21:12:16 +0800
Subject: [PATCH 2/2] clk: sophgo: sg2044: Keep the SPI flash AHB gate
 enabled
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
Message-Id: <20261216-sg2042-sf-gate-v1-2-da9acd6ad1ad@iscas.ac.cn>
References: <20261216-sg2042-sf-gate-v1-0-da9acd6ad1ad@iscas.ac.cn>
In-Reply-To: <20261216-sg2042-sf-gate-v1-0-da9acd6ad1ad@iscas.ac.cn>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>
Cc: Chen Wang <unicorn_wang@outlook.com>, linux-clk@vger.kernel.org, 
 sophgo@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Icenowy Zheng <uwu@icenowy.me>, Yao Zi <me@ziyao.cc>, 
 Han Gao <rabenda.cn@gmail.com>, stable@vger.kernel.org, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797426737; l=1123;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=Z0wBYxwnvg6E3AfmzCB4USiek6X8ud6mJ8V0OJ1RbXg=;
 b=9crxEou0Fece2MAHubz99rtmO1GULpczAb52EIv5qXi2ANpz/d3PFQo+7edDXIw+TvSj0sMTj
 43ckZLqGeleCwN4hKdcWe4REJQ6Yn0mkKwtBD/STTBw/I7eY14IE8AK
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

CLK_GATE_AHB_SPIFMC clocks both SPI flash controllers. Firmware can
still use the boot flash after Linux starts, for example for UEFI
runtime variables. If Linux disables the gate, the firmware loses flash
access.

Mark the gate as critical.

Fixes: 41b08610dd26 ("clk: sophgo: Add clock controller support for SG2044 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/clk/sophgo/clk-sg2044.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/sophgo/clk-sg2044.c b/drivers/clk/sophgo/clk-sg2044.c
index e98b08db85564f88012f3f12d61be407d5e8cc45..62cb9236d9f577d4a47faeff2e96bfdbc229aa7c 100644
--- a/drivers/clk/sophgo/clk-sg2044.c
+++ b/drivers/clk/sophgo/clk-sg2044.c
@@ -1339,7 +1339,7 @@ static DEFINE_SG2044_GATE(CLK_GATE_APB_SPI, clk_gate_apb_spi,
 
 static DEFINE_SG2044_GATE(CLK_GATE_AHB_SPIFMC, clk_gate_ahb_spifmc,
 			  clk_div_top_axi0_parent,
-			  CLK_SET_RATE_PARENT,
+			  CLK_SET_RATE_PARENT | CLK_IS_CRITICAL,
 			  0x004, 5, 0);
 
 static DEFINE_SG2044_GATE(CLK_GATE_APB_I2C, clk_gate_apb_i2c,

-- 
2.47.3


