Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798473444;
	b=FPCKh6bAQgF/dEWZILFVcyejBWYzgZDPeroHidJLWY5CUv+zyFFOWnzwwteoU2iaZAF2
	 WFnWA/rOodXOZ2n7BvV8yTHkjzLU6a1cZuf0B5zpvnW9IwYNnaC0T728BvyLmT6nQ0eSy
	 aw4Ha9eX+moegHS6zMjjemMthxbH7S50055DSarkNTp2iATj/W3EFEi7t2PV12MwZEFeP
	 5cwTw1t1BeOszBW/Y6sHE3EAq9JPmBTKpeq+PKDU6U4RtGdEu+Na1QAxEj5cnBdTM41Pl
	 zXhsHD6MDITMp2GYz/0kbG6/1l35edK47chQE9mEfYdLgjUiRZYWjRI25fQ5P7I9DQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473444;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DN4MetjqjhLS8KyQ32V30b7pdfokgYC9vrKki4rJ64g=;
	b=bR+0kY0xPXMmrLQBob+mZwM4VABV0Qd6cuUpLP/RcZxmnmrB+T12f4QL2Rc2Qwu2KwWm
	 o3rToloRhefKObtzShbdnnDwlceM4DomWnG3raTeNpElWIVrwUfs4f/tVq53lMC+gcvkC
	 owi/1Z0V5tmCbWbxzloGzWaQmODM29Tp16ueF1Vth/alJjxdeatoa68+ZK/tkMaDf6SSi
	 ttDLNHt1umbYcmnfyclfjBzjd7mDFTyrYXMlXFhwIXy3l9sg++YPl9MnKOz0oBShokN4p
	 W6acMi9ziKvm8uEcxjxAxmeHSQQ5uuNehJwAzQlaXDmE5veysTVx4MIFe0pnWUMtVyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aAdydanW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E246606A687;
	Mon, 28 Dec 2026 15:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aAdydanW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798473444;
	b=bx/kWeGDMpEvNux2DJrRTwi41dQ0irM/O/b5mHW7VWQ94liyYE/oJo9c4ox2gTzhOZq5
	 dSb4PA1POTR+C6N1ELgUb0v/fHPQRJfpNx7IzGZs7XV24gdjFkkKu4io2OwAWlSmRFVRw
	 5xdPoObnaKmOjVF5pS1j/IT/GzVJaOK2lDQSHhO2QczZhMG5MbfOwMOjxrvQthWqd0zoy
	 CnLfAFQA8MEFGvPKuKeQ0fn6agDKSaGyuMOB+uyRoE/5yevdisg+HzVfEDMNomw9rukH7
	 3Aym5In+0vM5xO0xpwax6kjapc3yDLpvYzVR2Bwzj9CEgRAYu+DkYpZ6iQJvo7K58cw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798473444;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DN4MetjqjhLS8KyQ32V30b7pdfokgYC9vrKki4rJ64g=;
	b=hWGr6mdQitG3GZBn5yTSoIQfsaY3wAup1raGinzx6jTow88BqEQ4+avwMVpIMcEh2u42
	 V+IG0m6bj8wVctTVFkfzACvLoeWYtUWmi7URQ7Rtu0c/fCOddER0mCL/Ew54DoIfykfwO
	 pwFr75oW1s35cnJCHshGK8/L9BH0HxLiMwYfczZdF1C6UkN/yDl3r7Rcw+Fc5kAWQzSCl
	 sYbTAKFJ0nMmQjxE6dS9F/efoSldjA08zKP7wPikQQS8DUOifoskH/brbu8wOtXFLNznS
	 YTh+awtGEf6tWghfe0HpUV09bZVJyYixAddCKsF3HbraztQScJzy51Lem+YhwaV8lWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 76F641F000DA;
	Mon, 28 Dec 2026 15:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798473443;
	bh=DN4MetjqjhLS8KyQ32V30b7pdfokgYC9vrKki4rJ64g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aAdydanWGS5ggOBGBTyPlWPpRna1JhhWID8UES3UvYnLmX1jPkKj7ZAqFHVd6+6Ru
	 nnCcJaCBkkpl8cNQPWR7beBECOjHkOCb2ZnPpq3GIcdfMY0AgvePU0+hJTqUQYjZsT
	 h9WoJI0DaT5bVJ/seaBOleWzRMY+y0O0onzvO20wR4rlP5EMZ8H1dZkYLYk0q8bpvK
	 YLOkY+pLmUzb4/7DYDfw2zAFZyYiuABJ2jk+Idk2do2bbvPlmYKj/kSOP8nXZUMMov
	 8Qm+V/d90IU0hPmcmJCdzrFNeOFDpRm7dseOiKjcOau0Uy9qWk9RV6zYCWNXoIkM1R
	 5KX4RHY/9sABw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 01588583CE;
	Mon, 28 Dec 2026 15:57:23 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 23:57:11 +0800
Subject: [PATCH v4 1/2] soc: qcom: spm: Remove bogus DIV_ROUND_UP() with
 zero uV_step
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
Message-Id: <20261228-lumia-07-qcom-spm-fixes-v4-1-e0e93a8aafae@gmail.com>
References: <20261228-lumia-07-qcom-spm-fixes-v4-0-e0e93a8aafae@gmail.com>
In-Reply-To: <20261228-lumia-07-qcom-spm-fixes-v4-0-e0e93a8aafae@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Abel Vesa <abelvesa@kernel.org>, stable@vger.kernel.org, 
 Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798473441; l=1332;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=21jm3NZAno1rTUZtA1kSj8tT6uLYCAuh6yMnog9YqOc=;
 b=Z20J8Afw+j+YOML703rfTe5na4qc960yAoUnuoupyDhjKpCkkE6iHUHaL2mEMLwjFkn/McooX
 SrgiSiWxXo6D2i8pwNyrwYvDp5xtjdf+KGghzL4iwJvYICbhP0HBqwZ
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Reply-To: 0x200kb@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Kong <0x200kb@gmail.com>

spm_register_regulator() describes its voltage table via
rdesc->linear_ranges and leaves rdesc->min_uV and rdesc->uV_step at 0.
Executing DIV_ROUND_UP(drv->reg_data->init_uV - rdesc->min_uV,
rdesc->uV_step) immediately triggers a division-by-zero before the next
statement overwrites drv->volt_sel using
linear_range_get_selector_high().

Drop the stale DIV_ROUND_UP() calculation.

Tested on Nokia Lumia 1020 (MSM8960 SAW2 v1.1 CPU regulator bring-up).

Fixes: 6496dba142f4 ("soc: qcom: spm: add support for voltage regulator")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Kong <0x200kb@gmail.com>
---
 drivers/soc/qcom/spm.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/soc/qcom/spm.c b/drivers/soc/qcom/spm.c
index 9da52c255..8247ccc33 100644
--- a/drivers/soc/qcom/spm.c
+++ b/drivers/soc/qcom/spm.c
@@ -451,8 +451,6 @@ static int spm_register_regulator(struct device *dev, struct spm_driver_data *dr
 	 * Program initial voltage, otherwise registration will also try
 	 * setting the voltage, which might result in undervolting the CPU.
 	 */
-	drv->volt_sel = DIV_ROUND_UP(drv->reg_data->init_uV - rdesc->min_uV,
-				     rdesc->uV_step);
 	ret = linear_range_get_selector_high(drv->reg_data->range,
 					     drv->reg_data->init_uV,
 					     &drv->volt_sel,

-- 
2.52.1


