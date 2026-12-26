Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798308217;
	b=ymeIKOKUbXBwnVr3Y3vmqMP5XQP43USj75rdzon9g1NZi8XsG8n7XLg2HpgfGLJgwKAw
	 4mksaVKlFY3hDeIorQDi45u01urtizqGRNeUiVZFzfZVd2Y7ePc+yV1bDRrBxnRvEyWuH
	 WNmzLHtx5uFDsgooCZfUNibTMavYfPcnR6oilRGevu8P3Jjq5DEjx3bVaeQxcFmYW1TMy
	 rCeLyfiAL1PZwuG2GUdAQVTOzzaP3FsDEZuWZWHeTzhdQ1hHuWR4+f+7KJLtZyc+Cm6Vr
	 wbSZGR24Cxh2axerXvYUkhB9gk26R016QdiTtLdwXx1Xsem3R5f0xCUTnoxG5VVZ+bQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308217;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yNZbtTXM7aFBWLZL+aHwRiDIwSpEMTPpj+vwsvSjJTo=;
	b=qsM18Q7eaP3qGt9U0M/7cqBOpxWre+8Dtxx1EOnktAAJUeb5Fgr9u2z4qwu/NK4ns3Ur
	 8fjidp+2HP/A1UP1+XNYtwb67ZkFMOKNwEMRZzHl4rkWlbfCENyAtMnWfSyjtCMZsH9cJ
	 EAWgobpls8OaxJLz2i1J2wj6iseC11TrpUPKuTuIWZHD0esb1gxytvtjtzpiV7PueNz+j
	 XHZAPTFbt2S1wjf33I7hac9NgsN1UuhIYbhntvMGlcWY2zGE5F3/1TJF6eGEsUzgmjotk
	 /52mi7n7/BtqjfKqNwF8TV61U4quP9fhbt4xyupoa5F3OKWUewTz3S9X5FM6k91G/iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Hd5t/FiF";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B05606A31A;
	Sat, 26 Dec 2026 18:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hd5t/FiF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798308217;
	b=RGZ0qrjelKDyD3Op1dpj+vELoMPfd63Mp0xKAyFqmn2Um45s08tuvoB+1Dr6Mm3txR/i
	 yGRCD8XfJbaP9NnFyeNZQmj+Ll9ZDQx7d0t1sPDL1Pj6ueN7XzLR808/VUOIRaQS8iq0t
	 A0/47pOwfZjZtFiKxTyeUbk7USPBB1cbJkYzzZ+82WbiCuypos9ZBXPcBle6ZuEdgJnJd
	 eHmvrpfuT8viLWAcWDddiOTbeZ9wukYc8qABurUJANPRcNx5Mwkm4KfqRFAl4+QbZDEuO
	 cd+r27zQJTV5YQ92tO6jTqpiaYBiNzu0AZkAxL3EOyLNCZq0cFmO1P37aG4RXKHbE+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798308217;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yNZbtTXM7aFBWLZL+aHwRiDIwSpEMTPpj+vwsvSjJTo=;
	b=hHyFNxC8ZbWFL1uEyQV92fsawS6oG0mpJTwi0baQWuaLU8b6Kqc+ZmxctzwAxWC0tjiK
	 pN6vfETPBXWzbQhG64wMuHmh71yqifvthI7Ue8qGsOpxRGFo5wyAfJrtV6/QHTr4LwD1e
	 MEBIhysMtz6Q+C4RgjMtYt4yiW/L7cKd89ub+OPHOWwqG6U7pzSZkmXTec0QH476dL7C5
	 Vlr4wBUfdWAGgTQ17FxDOpbeJsoRIP3Z2XJUSn6fuYLrMiEOQYJYPlSbCuMqIHQHU6C/O
	 dI21pH/W5JycWBeQlsoTIWHkJ9cV9viYf1u03BHickgaH1sFBzcFVsHi7Ph1ytRRILw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A41FF1F000D9;
	Sat, 26 Dec 2026 18:03:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798308217;
	bh=yNZbtTXM7aFBWLZL+aHwRiDIwSpEMTPpj+vwsvSjJTo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Hd5t/FiFAgSKI+oK6UA+cBpOPAMDzPcjEeg4lt4QKMDGddI1Xwnru5Y0fJzOax+UJ
	 sXV6eAP4EH0MBukT6WYDtXhT4/mGrm6TtL/ZktaQzCzG5FUnqGhPtFwT/lzIY41hNx
	 3PTGWSpKEX65pymVCPBrWxQIkACXUjZnpqT1DACZF3DEZnLq9Owzy3uRYT3doYO96l
	 3ErhZBJ5XWwv4OWfLk0U9xkU/PIM5WVzHF26MzVB6iDbxmOnN8LWTuFn6qqcZHDT6X
	 QXmGOXx96jTiINFlZ5gtpvik+mt1ipGV/YuRuFWfJuEt7tmzHCYTnlX8WgfnuYXa25
	 Lvsj3JDVW1mSA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 30B7157DB6;
	Sat, 26 Dec 2026 18:03:36 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 02:03:34 +0800
Subject: [PATCH 1/2] clk: qcom: clk-rcg: Bypass pre-divider in
 clk_rcg_bypass2_set_rate()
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
Message-Id: <20261227-lumia-03-clk-rcg-dsi-v1-1-92ddf380ee8b@gmail.com>
References: <20261227-lumia-03-clk-rcg-dsi-v1-0-92ddf380ee8b@gmail.com>
In-Reply-To: <20261227-lumia-03-clk-rcg-dsi-v1-0-92ddf380ee8b@gmail.com>
To: Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>
Cc: linux-kernel@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
 linux-clk@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 stable@vger.kernel.org, Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798308215; l=1429;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=u98uxoarE2NG+UmDh6Tbmln22GntR1HJ0geTljME77s=;
 b=lseitv+yuPUGO3XBSD0hoN/8H2MYW8I9ecoUrRSDiju3b28g4dbPaeB0pJ+bN3Xcm32dnUVYX
 9Jw5Xo7L93RCpeyZugQH+Q8iCuvAJHzTCn+D3XkeysRZ9NetXAZAe8V
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Reply-To: 0x200kb@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Kong <0x200kb@gmail.com>

clk_rcg_bypass2_determine_rate() sets req->rate equal to the parent
rate, assuming the RCG pre-divider is bypassed (divide by 1). However,
clk_rcg_bypass2_set_rate() reads back the pre-divider currently latched
in NS and writes it back unchanged.

If boot firmware leaves a non-unit pre-divider configured (for example,
/8 left by Lumia UEFI on MSM8960 dsi1_byte_clk), the clock continues to
run at a fraction of the requested rate while the clock framework
believes it runs at the full parent rate.

Set f.pre_div = 1 in clk_rcg_bypass2_set_rate() so the programmed divider
matches clk_rcg_bypass2_determine_rate().

Tested on Nokia Lumia 1020 (MSM8960 DSI0 command-mode display).

Fixes: d8aa2beed870 ("clk: qcom: clk-rcg: Add customized clk_ops for DSI RCGs")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Kong <0x200kb@gmail.com>
---
 drivers/clk/qcom/clk-rcg.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/clk-rcg.c b/drivers/clk/qcom/clk-rcg.c
index 1664101e8..4c47e8b85 100644
--- a/drivers/clk/qcom/clk-rcg.c
+++ b/drivers/clk/qcom/clk-rcg.c
@@ -572,7 +572,7 @@ static int clk_rcg_bypass2_set_rate(struct clk_hw *hw, unsigned long rate,
 		return ret;
 
 	src = ns_to_src(&rcg->s, ns);
-	f.pre_div = ns_to_pre_div(&rcg->p, ns) + 1;
+	f.pre_div = 1;
 
 	for (i = 0; i < num_parents; i++) {
 		if (src == rcg->s.parent_map[i].cfg) {

-- 
2.52.1


