Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798308217;
	b=UalW0/r2soFPDIVVFrMZ3q5Qh3iUiFtO2nPNFnpzgeS4TEeIXwzK453s20Wx1J0HwcWo
	 voOTekc/6a8QrMclJ66mlLIy4jpvEwRtNmiB6pWCS8sZ8EVs43eWiAbkM9YMnxcnEvt4Y
	 ssh+usVkeA8gUwxMlesnRoGD7wb7A+ZpHM2k8Oq0SRxLFhBFzwEydKZ+Eu0+KICbHIGx+
	 /yTZe8CrUdwju0JKwmoWebY8QZl5JU33Mpz4ZMrfrT0H1ZthopjrjxMYSBnKcj4orxwLe
	 8IQZ6wiF2Tgq0J3hpiqjEBUh5/HRk5E0x90It4wZ7Jx+6YJG8BqSyUsZot1stmfxA7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308217;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=z3yXT8bc+0/ysaOhdBJsShINdO9WWoo10qhqfF05UFE=;
	b=ESDqyiiLnqq1aJXGfmO8SaaZlrkB5EE+koPRdCCjlhjxfZSvxBl8UuXBNn/KnpyuiGin
	 Wj9kd7xuRRX9raBvWpQhCnAR8fF+Fxg6SvsVzb4UOZGSpEAsOsj5cpsNtNti5eWQ6xBtU
	 1hixf24lcpjGdIrVvdoid9F3VYo2qhpDVZDfzLHNAdNGdkCPpzslWSlJpC9o2gpWlNhps
	 TrY22oFNbVB1IrPcRrK/MO5CSBUkLWqhokGTPCTOq4jQ5a8Fk8z2xPyMqJCYsi6kgE96K
	 KRc7URn3ynSe4OXc2mjZ4CXOBmjXwYOfY2KpC9UIGOjyVkPQ3wj1KUs2xdl0qLXfi+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CULs6DeB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51BEA606A31F;
	Sat, 26 Dec 2026 18:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CULs6DeB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798308216;
	b=TIDI0Wvbl6hXW0MxI1oszQ0QD/taWgJyCyXsjLz3U5CSvt/hTq873+UyV/2+SoUKOv3j
	 Ko0wLbDFBF/s0SJqULdl5SLVGhlFqN9BbA7kUlVzu7PSFajkHTdQeD2O36CMacBnKCPtR
	 SOIH6B7Bl0A+2gbF6U0fSGNVR1Ca/np2wZmtHbOijIWsmd+Gk0/qHdzDvpO1yN+Bmixhp
	 xTBe9m3Qf0umPAvWJz5LnXP3wd272RWAkl3EKISLYAVo0L049BUysXDd5TKp5AJO2pYiJ
	 aLEtnKpTQ+f70X98It+vUDIkGBjpLl920PYxZGsNTaW9TaldIT3L0kYtBvKiZczKOvw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798308216;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=z3yXT8bc+0/ysaOhdBJsShINdO9WWoo10qhqfF05UFE=;
	b=yX+45YdTmAeHQ2wyxMnMXyRAY3x5bMiJOazx8t2mL3+obNrJxU9iFTkZbD3v+cA+0jp5
	 3c2u/pxhkrdRnHb5WoKOb9Pef29XQ/Mrhwld+plamvQdfkqh/JK6cVzxapx24JtLkED4m
	 p/SbslLPIHWWniTZedtOAhxlh5a7lkIibnh5Pc/KtbbsPdUs1CdNnv9jyo+xVA08lo7Jg
	 nqsPri5NraxKETTcctAtZahEXgdJIV9W6hbLZXdKfg9OxY2Bq768HNsesyb9gIi0ABDmh
	 s56JRZFOqAJKYwb8pvjOvYYRGYqZBU9IqgTBjUABr55WNBCEZCoNgs6s7Wh39ttElmA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5B0781F000DA;
	Sat, 26 Dec 2026 18:03:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798308216;
	bh=z3yXT8bc+0/ysaOhdBJsShINdO9WWoo10qhqfF05UFE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=CULs6DeBp4ge2d3k4eMQ27rt0e5XAhuY5g0lTIIMj0JTtFZ5eAeJtBzLVmaOOIwyL
	 TcbbMGESAMBgLY7u4JAdFeOdQc2y98xN+LxjUC2wLVr/bLe1bcsqO6Kv/hcZIbDian
	 o/EcPbh8NGkdjhigOg8KYXQilAY4wILo/R09z0Ia9idRShoWU6IssSP2cw9z36fkEB
	 qf8/vlaU+KlpAg/HRS1arnRfs4lJI/1NFOMkvLhLIMLoR+18sEls3Ova8cLjG6crrW
	 spGOi9afq2lifPemQ8CSJ5RhANLBrGAto28pjG0v65nUUAgsu7ijc6Z7mT0stUWTRo
	 7E2rTNvmXtgIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DFD6457D9F;
	Sat, 26 Dec 2026 18:03:35 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Subject: [PATCH 0/2] clk: qcom: clk-rcg: Fix DSI bypass2 and esc divider
 calculation
Date: Sun, 27 Dec 2026 02:03:33 +0800
Message-Id: <20261227-lumia-03-clk-rcg-dsi-v1-0-92ddf380ee8b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAHUBMGsC/yXMTQ6CMBBA4auQWTtJW4NEr2Jc9GcKgwikQw0J4
 e5UXH6L9zYQSkwCj2qDRF8WnsYCfanAd3ZsCTkUg1Hmpo1qcMgftqiu6Ic3Jt9iEMYYyKnG6Xs
 dLZR0ThR5PbfP19+SXU9++b1g3w+VKmjleAAAAA==
X-Change-ID: 20261207-lumia-03-clk-rcg-dsi-fdeb07b195fa
To: Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>
Cc: linux-kernel@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
 linux-clk@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 stable@vger.kernel.org, Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798308215; l=1268;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=LJKEf7QaGB/MF62PS9RyA7ZR5/3VTkHQDtnprVEnUbw=;
 b=UpPN5rkadXMUI5jXn/kO+Y/HkI9duU2Umh0mcJVxt4Vitr/m6eeL7UeM79z++kqEJYrpAsxw3
 maP8ohD+XY2DxkGlvC+MM7g+G969Qk22NZcZzb3QUMU6FciaPIcLSEW
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Reply-To: 0x200kb@gmail.com

This small series fixes two divider bugs in the MSM8960/APQ8064 DSI RCG
clock ops in drivers/clk/qcom/clk-rcg.c, encountered while bringing up a
MIPI DSI0 command-mode panel on Nokia Lumia 1020 (MSM8960):

1. clk_rcg_bypass2_set_rate() preserves whatever pre-divider boot firmware
   left in NS instead of setting pre_div = 1 to match
   clk_rcg_bypass2_determine_rate().
2. clk_rcg_esc_determine_rate() and clk_rcg_esc_set_rate() use truncating
   integer division, which can drive the MIPI DSI escape clock above the
   requested rate (and above the 20 MHz LP specification).

Tool disclosure: an AI coding assistant assisted with investigating these
bugs and drafting the patches. Both fixes were verified on real MSM8960
hardware (Nokia Lumia 1020 RM-875) running Linux 6.12 and rebased cleanly
onto linux-next (next-20261221).

---
Bin Kong (2):
      clk: qcom: clk-rcg: Bypass pre-divider in clk_rcg_bypass2_set_rate()
      clk: qcom: clk-rcg: Round up divider in clk_rcg_esc ops

 drivers/clk/qcom/clk-rcg.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261207-lumia-03-clk-rcg-dsi-fdeb07b195fa

Best regards,
--  
Bin Kong <0x200kb@gmail.com>


