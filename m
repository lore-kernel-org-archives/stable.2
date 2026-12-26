Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798307957;
	b=Oyq/w59NdVp7DgneWW5uRlzSaq/gV7Ihp8WRM/OaN9lYu9RellMKT+Ni1epAA667kIQU
	 puNd0DZv1CVGpmwdAcNH5WiN/jcKp30LtgUzhDyipNOpihBJAnVRc5eRJpcgqaBvtBOHx
	 OzCLmwo2pkG0Xqp5B6di5mOM8KkfnEo3pVD0QS3oLvXBbz/HujqaWZJCFj8f/r1W6XpNo
	 iArTF1JbB5L/ZPh2ObOX4cw3WNwxmCxMszIzq5yIRJO0JqJGwyRUeZX5dFVwHE/MlhInt
	 HaBSElyj7ywnDscpjchMJvh2eIe9DhUeu36L/vZADp2dC40E3OeQRHY8MfqrUnZT7ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307957;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tIHv5Nkyb6G0/Sl+VuPDuC0+yA/DvP6WbTWWRvS0FjE=;
	b=rHJUeKaH6mqzAZj8yOkZFsiFgqLGiK6xU7b7vpAXAkcD3y0lFfB/zXfAW+UYIwqrWLnv
	 tTR3h4qb9BkP2dcA5bOy/RnFIGPMw2nYBvDCh0/zvBocIoZKdnnZUa80SEIcJRnCO7Pzm
	 vcYF4CZLJn/PRULttlSpS1N899GghxnSUjJZr61muslFXV48QJeIdYS+QfYqBXmWHGmG5
	 qq4thjwrgCt2FsJJCix/HuLjH6vMbXKDOFm7rfl48G1VER1TJrtmTaJriJ/OULshxgRHD
	 t7U1h7Y3ESri1zrG/FglPvLNByoQ/JBL0ZI3U+RaTRozjnrm+IkYBvHXKFAS8dHvnFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSH9n7ws;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A330606A31A;
	Sat, 26 Dec 2026 17:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSH9n7ws
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798307957;
	b=xok55yWO0SMZgX6VDxCsWujZq3yCSfToq1cBUVjTQUHoIM2oFuCMdVSaw2hLGVhDwgmK
	 G3dK3qI1epaxjxKqUFagvPl1EOtQRSlpCL/yzRp1wT3ocaMRt62KR03Yakdfsdj3YOOZi
	 AxvHsSGavahQ7nnySynsA4JyETUFtwks7J33TIvz83t3v4EPcXPomWqTihSWY8YJIGboQ
	 Ri72ex06kGAooAcvVNpYIe5+bHvWXWs3Y7okbWNde+x4oe6pp6YH9HALKFvGCwqp+Ijwe
	 U04nWb3HvOM6Igxo5IDk7qYGyClkbiJkGdXYpkTlENVdpe6TWymFfxOtqEigMZjCTNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798307957;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tIHv5Nkyb6G0/Sl+VuPDuC0+yA/DvP6WbTWWRvS0FjE=;
	b=JOsxictLZI9vCgr724TqxDqYhyJ9yBydj3GS5yC+o5z8Tq5bA1sfvSaKEb3bGOyiIyd9
	 BktJ1CC4sCO8mBvCRsPJOumVcE/E1FGUIPx6X04tss9SgWYXnStkRbfIoF8R9vPE0fH1U
	 3zOoWge/R+hDFwXzFv8gyxfgjcJfdk8GUqYmUDxxIdih3joyJDWCht5Rw8iwJVQMB+xN+
	 b5AiajXs9PZ5Sy8iegaIQvqkgsnf7y7j+fCKc75cgUHSYDDjo4Qrv0i2yIWjqZ5IK6rMI
	 zQyO9jJwn/dYxo1yx4Jo2FCtNWW37bBRZ5HOh8ULC9nbYVwMa3lbHMwBib5tibZJlSg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EAB931F000DA;
	Sat, 26 Dec 2026 17:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798307957;
	bh=tIHv5Nkyb6G0/Sl+VuPDuC0+yA/DvP6WbTWWRvS0FjE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=VSH9n7wsL6ruOioUagRIp2tLroE8/36W5YRPOv851fe0K7fvUPiC5JuNw76EDsxtS
	 Xe8FKat/dmGe62rml8YQkBpYQBvy3/QZ56lmHn2MhPZRaWvbdBUCzcL7oTXr1elO2P
	 WDno7J7JQVv5zBw+MtKbWxAYZMjPj0A90OhqEjjVfEdub5M+R2cg2AgNq+yLxlzOM8
	 AEiJpPzpg8PTipQOJOmthkYDITYEL1Zds1PSBFD7kUpOsXUrVa9f+pbNASrvw+OmIU
	 jLRFgcPTv1aaoxlodHoSqr5slbhTlTgBiUHOtpEG16e+0giYepUa3bQoG/kuqA9gmi
	 PzvUA0Oz2WefQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4B5A857DAF;
	Sat, 26 Dec 2026 17:59:16 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 01:58:17 +0800
Subject: [PATCH] clk: qcom: clk-hfpll: Fix inverted lock-bit poll in
 __clk_hfpll_enable()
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
Message-Id: <20261227-lumia-06-clk-hfpll-lock-v1-1-9672f899cea8@gmail.com>
X-B4-Tracking: v=1; b=H4sIADgAMGsC/yXMQQ6CMBBA0auQWTNJaaQGrmJYlGGQkRFIS40J4
 e5WXb7F/wdEDsIR2uKAwC+Jsi4ZVVkATX65M8qQDdZYV1l7RU1P8Wgcks44jZsq6koz1n4wTDU
 701wg11vgUd6/8637O6b+wbR/d3CeH+93zlZ7AAAA
X-Change-ID: 20261227-lumia-06-clk-hfpll-lock-5ad0ec5e6094
To: Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>
Cc: linux-kernel@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
 linux-clk@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 stable@vger.kernel.org, Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798307949; l=2659;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=UQF8oIySRNQtgXlxv6qaU30eIFRdGfWaRcSbKhcRb4c=;
 b=hzxymurqCGRKKitXer4RJpXZQhWuT5R1AtXQEGENSesdQsDQV0A03r4JrCss8sHEAhTJdtQ5u
 UCvft4zX6KLBJqQfen2lq21VnBYdghdo/AFpWEQ5bGNHyGDZmhOHTuF
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Reply-To: 0x200kb@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Kong <0x200kb@gmail.com>

Commit fcfbfe373d41 ("clk: qcom: clk-hfpll: use poll_timeout macro")
converted the do-while lock wait loop in __clk_hfpll_enable() to
regmap_read_poll_timeout(), but kept the loop continuation condition
!(val & BIT(hd->lock_bit)) as the exit condition.

On HFPLL hardware the lock status bit reads 1 once locked (as checked by
clk_hfpll_init()), so the inverted condition exits immediately while the
PLL is still unlocked and enables PLL_OUTCTRL prematurely. Conversely,
if the status bit already reads 1, it busy-waits for the full 100 ms
timeout with interrupts disabled under spin_lock_irqsave(&h->lock).

Furthermore, __clk_hfpll_enable() is called under spin_lock_irqsave()
from both clk_hfpll_enable() and clk_hfpll_set_rate(), so it must use
the atomic polling helper.

Switch to regmap_read_poll_timeout_atomic() with the non-inverted
condition (val & BIT(hd->lock_bit)) and a 1 us poll interval.

Tested on Nokia Lumia 1020 (MSM8960 Krait CPUFreq with schedutil):
eliminated 100 ms IRQ-off stalls during HFPLL frequency transitions and
prevented enabling PLL_OUTCTRL before lock.

Fixes: fcfbfe373d41 ("clk: qcom: clk-hfpll: use poll_timeout macro")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Kong <0x200kb@gmail.com>
---
Base: linux-next (next-20261221)

Tool disclosure: an AI coding assistant assisted with analyzing live
ftrace/register captures on MSM8960 and drafting this patch; the fix was
verified on real MSM8960 silicon (Nokia Lumia 1020 RM-875) running Linux
6.12 and rebased onto linux-next (next-20261221).
---
 drivers/clk/qcom/clk-hfpll.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/qcom/clk-hfpll.c b/drivers/clk/qcom/clk-hfpll.c
index 9e9118d24..359fdf7ba 100644
--- a/drivers/clk/qcom/clk-hfpll.c
+++ b/drivers/clk/qcom/clk-hfpll.c
@@ -78,12 +78,12 @@ static void __clk_hfpll_enable(struct clk_hw *hw)
 	/* Wait for PLL to lock. */
 	if (hd->status_reg)
 		/*
-		 * Busy wait. Should never timeout, we add a timeout to
-		 * prevent any sort of stall.
+		 * Busy wait inside spin_lock_irqsave(). Lock status bit reads
+		 * 1 once locked (matching clk_hfpll_init()).
 		 */
-		regmap_read_poll_timeout(regmap, hd->status_reg, val,
-					 !(val & BIT(hd->lock_bit)), 0,
-					 100 * USEC_PER_MSEC);
+		regmap_read_poll_timeout_atomic(regmap, hd->status_reg, val,
+						val & BIT(hd->lock_bit), 1,
+						100 * USEC_PER_MSEC);
 	else
 		udelay(60);
 

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261227-lumia-06-clk-hfpll-lock-5ad0ec5e6094

Best regards,
--  
Bin Kong <0x200kb@gmail.com>


