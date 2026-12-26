Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798309258;
	b=jSC2w6m5m5ascHahQv8dS1HY0HgB2rCHe1Y1vze+vKY+S5ZWQcBfkogEsa6Sze4Ah2uA
	 Gx7N11cniwO033GjNngEZ797zbJ6zpq4tHdWOCG5XPzXiu9ljOI53/oFK76++lTqjoD21
	 Xfx19RQCfdNdpDKJzTi0b9e0YIJOIVB6ZpAtBvD9AuywN7F/Zgxy8HxHssopDIevDY6Ar
	 xOhcKlaTi8bc7FZyNrc1f7d7s4ZZ8QZFm03yDYHnwQOoMsYgFg9H00XBDZH4C9WM51iMy
	 Cszd8N0l2BEQMCGNNnIWgjMe7KL+gsWTUCViAiD98ftzIqGNyyQjiIDoZhPvAsBsjAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309258;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SOht3FvnBSu2Wq1RCXbEOoqE5TvW90xaSAvRxdnAoxw=;
	b=nQdrVziV3Iif3RX3Igl+fM5Uk/o+E/7naOs9NT74SY0H+MsPLxZWwRPLPGYpuYnmwZGn
	 MJj92aAc9jV57zybtvjIzasXwAB4guZicy2Qod6gBn1a2YK5MxQp9+DxaeXQsIhQx7Q9X
	 vMq8s/LS1ar+280bGODIfho7K5jpWpZsWrrywsM1K9lkc3z50qJKys9b//kfN9yBT2SLi
	 z3UpTFr+6pxGvMzqP8+bys4hFaNXpUkiAvy+9SZMqbJt0u+4dzK3QeqKl0fCfLblfR01A
	 x20Ca2B2obgxXCBiQuFs7hCT8sa7+9K9kPs5vD1kqgbTvAf0O4rc3C6tja3wojtVwrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzDRG3Uj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3313606A31A;
	Sat, 26 Dec 2026 18:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzDRG3Uj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798309257;
	b=UUTztt9+AtZJ4i6v7RG6Aw6e/oLVJB5gFY5AAD3mWrppIb8QnRQLeSeXOdQdK7Jkc6M7
	 fY6DQvAuhCYaIKx50jlR9kvRNaoqQF/pnaLa/yIWB5Eneboah3NPalwCVK5te+TkAmyB5
	 VAVFMj51zFfYBohjE5uex9HGrYN4Vfdzt1HPymQYeXhUMnCucY/oEheEWjqe/qpY71260
	 hxLQiB0IhoU0fmhzenmNZV/ksLUOsBboXm3UAwRpM7v3Fk6xK7qkmzWXs/CDevwXng/yo
	 7F9NMHrfTl0nlVEjpTbiYTbdByX29i8MV6gV0pSyvHeGNLp1lAYSjYTMiatnHcfbZiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798309257;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SOht3FvnBSu2Wq1RCXbEOoqE5TvW90xaSAvRxdnAoxw=;
	b=NvYA76a9rxrJfnADYxn21IaTeNMNCkp7OF1t9ZQmOMyrH30zc3aighcljzJrTeR7fOX9
	 qadldPCeuzA7WQTuOBFeKNtSMpHRZ95fV+NC9LC3/nxR9zC6AIflQr35VoVdOtDqpQW0U
	 j6jXKXDXcOr448tx9pMFWWU3P599a9+bd/1x+mJpiSOIF0VXk8GXSNYTh0wWUBgCQHIBp
	 kohysNZxrnxuHkSSx+7VXs2tzClwsTHSvxznV3XChUBHd4Vztal+FCRh1TzdtiuuJK1Vb
	 IQxJLjdFsdpDyTwh63FXVl+DRcNL0F8fh4tYlqGOfUxj5QrMCfrn5tDdcph4zB/RfBw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 386201F000DA;
	Sat, 26 Dec 2026 18:20:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798309257;
	bh=SOht3FvnBSu2Wq1RCXbEOoqE5TvW90xaSAvRxdnAoxw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lzDRG3UjMHIFB7Gcfz0ERzJzturh0J2cyMYEPXCNvMlNp2QHmSwowL0UI4BtMYWif
	 TW+S5aXFp/Tf0EY22EwqvIzqa/qlbIoS0nVZvD2aUei9IJG5BKEjhcVW5jvOLOrrDD
	 7GSuIoR43Oy8qgQ/Nz8aGHcHizkrKst6m3VYkWi5UOlKpQ3xAshCyI1hw/BMlxIsf0
	 OL27fgVBQ1Jg5xaUtrk2ekBbQzNjPuWwBzLXhA+K5Dq1OkII9BtPs48Kwo1ztApHJn
	 Zo3rAMPpceLCU9vEfP22MFltjzdDAnHonuIUkT9RaaAdjv1EwCCimSLVMR+//EvORO
	 kJbop4NJ3R6tg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9028857DE8;
	Sat, 26 Dec 2026 18:20:56 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 02:20:53 +0800
Subject: [PATCH v2] clk: qcom: clk-rcg: Bypass pre-divider in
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
Message-Id: <20261227-lumia-03-clk-rcg-dsi-v2-1-d64c12aca35a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAIQFMGsC/3WNyw6CMBBFf4XM2jFtiQKu/A/Doo8pjPIwLRAN4
 d8FdOvyJPeeM0OkwBThkswQaOLIfbeCOiRga91VhOxWBiXUWSqRYTO2rFGkaJsHBluhi4zekRG
 ZkcXJa1ivz0CeX7v2Vn45juZOdthc26LmOPThvXcnue1+CfUnMUkUWCjnfJoLotxcq1Zzc7R9C
 +WyLB9nwNM1ygAAAA==
X-Change-ID: 20261207-lumia-03-clk-rcg-dsi-fdeb07b195fa
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Bjorn Andersson <andersson@kernel.org>
Cc: linux-clk@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 stable@vger.kernel.org, Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798309254; l=2390;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=kgoIm4Kg7MIYFEUU7TMtogmw52MExtXXl1geZCpvFE8=;
 b=8q9h8woLzXnRe+NGF/vJroCBOEM+jU6D8wrTJgxdeugMOUe93iIVMWR6uQOoDM0ZIHRNP258u
 0K9x8sdhcvRBX91wKXZnvai6Wm1nHy7/qW6rQJ1eBihXYjonIf91FQW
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
Base: linux-next (next-20261221)

Tool disclosure: an AI coding assistant assisted with investigating the
bootloader pre-divider bug and drafting this patch; the fix was verified
on real MSM8960 hardware (Nokia Lumia 1020 RM-875) running Linux 6.12
and rebased onto linux-next (next-20261221).
---
Changes in v2:
- Drop patch 2 ("clk: qcom: clk-rcg: Round up divider in clk_rcg_esc ops")
  after review pointed out that both clk_rcg_esc_determine_rate() /
  clk_rcg_recalc_rate() and the sole caller dsi_calc_clk_rate_v2() use
  truncating division, so switching clk_rcg_esc_* to DIV_ROUND_UP()
  inflates the divider on non-exact rates and fails at pre_div_max.
- Keep patch 1 unchanged.
- Link to v1: https://patch.msgid.link/20261227-lumia-03-clk-rcg-dsi-v1-0-92ddf380ee8b@gmail.com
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

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261207-lumia-03-clk-rcg-dsi-fdeb07b195fa

Best regards,
--  
Bin Kong <0x200kb@gmail.com>


