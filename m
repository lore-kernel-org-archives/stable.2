Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926645;
	b=V5MKmahgYS7wsQWWteSW31VIbAg9FhKCLeND/yeUJg60vHMeKRoSOBFO2G8/3LnUPO1m
	 JGm4nSGexXUPfN2RBDjSGpKyRKFIR3LNZD4YG5UkPDcV8V+UuN31FxH7By6jdaDmpgYRl
	 Rbj74IBNKLh+Weg/kBeBQs+KC/7YuGUdtOf/fU8q5cQNvO+kEIGbxFfS181liB75mNysL
	 yfAtnkmvYYvzNGER3cVvmVH9lprCATz7SXnArn/cMC9IX4AXHdb1gxMM/nP51WowFn2IL
	 PZ5FkHSaId7zh9eF9Rt4+NCmNLjGb7jHxKKkg3jnDtV2AynNM6+YF3wmLyki9nDFRQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926645;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HIQuqNEI5i9ougA5L24VzgfkeCmGzyRuHQTKqVFT/gU=;
	b=ofBIa3ZDPPIblGAsqT2ro+YO7LdvYGySFFUtCpp/BjW6WOjbM/LVX0PejbDMpSaUuEDG
	 iDROdck1tTyCBXieha7VJZgPMaY19cNOtpz/farZ8X0tTRwzYt9q1CnWS10kiKY6Fv0zi
	 k39VoSk49dfMF8aozY67sXOZvcMBc9ZBQDy2l9VRZEiEpe6thUkdzFwaOo9fLwJ2b0zmQ
	 iOV9wBQ5aBKSonteAjASHu/d82e4HCUudFG9XmEp5LHs8iVrANdI7L7faa3s/s0xFrekq
	 VnuAG5KZJ9Tl1gwxcoNyw2sOufMdRXGC8RwQr+mYiTB91MtmH+RXPgvnHCcWiy+6G/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2IZnYW0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B08606A33B
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2IZnYW0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEFB21F00936;
	Thu, 10 Dec 2026 18:17:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926645;
	bh=HIQuqNEI5i9ougA5L24VzgfkeCmGzyRuHQTKqVFT/gU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I2IZnYW0SPzlLCmg2d81Igvx7/V0plAFFYiG0rirBirc+bhGGp548QeSyBG5Rfr0G
	 c8ZgNdZc5eZbgAtLWhynYWCnXbBC0PZxaUB5nR/Q4L032kDakaRP/klt7boiM9/Mhu
	 ATZwkJvCuL1WUdfZVEzkoLkrpy0PagKJGXt2Dxf6GZtXwzl/PWKYpr20EX38S7AtSw
	 xjhqCSRDO+VrDVWp54j2bxlrktRvSfaX//LxxwLgIerTTGqqbIHFifFEnfL0eIhFmr
	 229PvZARs3CYtH0mhDszuyYlUky9gAoffB4bAp+5JQROBEcNQn60/RMiX3zN6diI9Y
	 snPWxXpSSF4vA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yehyeong Lee <yhlee@isslab.korea.ac.kr>,
	stable <stable@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] usb: gadget: f_tcm: queue the BOT status requests with GFP_ATOMIC
Date: Thu, 10 Dec 2026 13:17:23 -0500
Message-ID: <20261210181703.4020480-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121021-luridness-sustained-656d@gregkh>
References: <2026121021-luridness-sustained-656d@gregkh>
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

From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

[ Upstream commit 69b3b657087f9e85ac6c50c36561bf6165f15f1c ]

bot_send_bad_status() and bot_send_status() run from endpoint completion
callbacks - bot_send_bad_status() via usbg_data_write_cmpl()'s cleanup
path, and both of them via bot_read_compl() after a BOT read.  Those
callbacks are called with interrupts disabled and must not sleep, but both
functions queue the status or drain request with GFP_KERNEL, which can.

Queue with GFP_ATOMIC, like the other usb_ep_queue() calls reached from the
same callbacks (bot_enqueue_sense_code() and bot_err_compl()).

Fixes: c52661d60f63 ("usb-gadget: Initial merge of target module for UASP + BOT")
Cc: stable <stable@kernel.org>
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Link: https://patch.msgid.link/20261118124005.2428068-2-yhlee@isslab.korea.ac.kr
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/gadget/function/f_tcm.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index c4520064877be..1e70582bed5a7 100644
--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -137,7 +137,7 @@ static void bot_send_bad_status(struct usbg_cmd *cmd)
 		req->complete = bot_err_compl;
 		req->context = cmd;
 		req->buf = fu->cmd.buf;
-		usb_ep_queue(ep, req, GFP_KERNEL);
+		usb_ep_queue(ep, req, GFP_ATOMIC);
 	} else {
 		bot_enqueue_sense_code(fu, cmd);
 	}
@@ -165,7 +165,7 @@ static int bot_send_status(struct usbg_cmd *cmd, bool moved_data)
 		csw->Status = US_BULK_STAT_OK;
 		fu->bot_status.req->context = cmd;
 
-		ret = usb_ep_queue(fu->ep_in, fu->bot_status.req, GFP_KERNEL);
+		ret = usb_ep_queue(fu->ep_in, fu->bot_status.req, GFP_ATOMIC);
 		if (ret)
 			pr_err("%s(%d) ERR: %d\n", __func__, __LINE__, ret);
 	} else {
-- 
2.53.0

