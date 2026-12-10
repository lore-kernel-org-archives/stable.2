Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924114;
	b=NFF8BKwdmFviCEU9a+XeODY+HBm6gJEq6RBCxRw2WIcISwimm6ZJimoCVL0fnYErZptk
	 P77lWFSaB83pLr/7dniGVICYpSrnuWWmdnvzTC7ESC0j57vRtIYV7PK7NMyI/vh/9NFms
	 mKKw4Vv/ChQxfQh7YHgUeaOmoaR5FUB+y4TgpyVXkohznjqWbGTaDTN0AzC1qnhnrADwd
	 ovuQ5JpNgfVMZJwIesCTheK0raIrqy1xcbxNES7s6MayBAJPP4DyYWhfJR3rGwNKC2R3r
	 LRlK8S/oBA5uXGkIsVBTVuGhBYsiH6yF0ZHotDmjZuYero1Fe/ZkcVtxOpmkpde+TVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924114;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AcOtOsNjcmIS22ZYIVAVopF32n+sRnRsIxUMeGPsiMU=;
	b=P/bgnMG3cdZV3Zf9cDsVZ9/WpMoSsTvQSd57ZLsQh3VqFV8jiJf8+To70jmB0oy5hTOY
	 D2UFA8yiJLA8HnM3epptEk+FkZwP5hUS/BKd7Vz8ZUaxQPtKMrz2limvdybZq5pQ827uq
	 VbaLBxVuTJY3G6iuXoXgC8HSrJvR25g/9j3Zvwp7z3/uuZXq1HHJvrX+BM/+2Qqsy9AHG
	 Mu8CyRkd4ZVRushKoNANokqPiuujwR34HdscU5eTwTAhOkgjY71xn3yKxt1PYZvpdXwYD
	 uYO7gFcbP0bzZTCsqf6CrmHXeRWAR8HUAiYWibX2WWIv49kTEZWCRx0G6U4g+PbNaiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtBoJ+E2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EEC5606A329
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtBoJ+E2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EDB61F0092B;
	Thu, 10 Dec 2026 17:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924113;
	bh=AcOtOsNjcmIS22ZYIVAVopF32n+sRnRsIxUMeGPsiMU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CtBoJ+E2Bfhh6vME6jE6XfG5vSX5+KpU+6QWRzmKEk3sqMXUruOM1C86voUgbMt1S
	 /HzyEEYL493ALWCEHXQ4h6TgFpTv1XmZo64lyDrXQAP3tyQeZw6QXlLqnm9kDE0N7y
	 ldJHgixlBu4PGF5ilE0Ec0qL4jF1yKz9dmq33H+PkZ2C5Qcrat/aJGnH891gOdvyiJ
	 Dq+cxgtGWvJd7CuNYsxmOjGIgpi4W4DIZTDHvefTHBM0uXR0BPvwyxykUTJPBjQk8R
	 bLGLmn15XZ1SYqQgYNDwBFXwWb4V8kKLsdxj8iw/1T+ZgrFjYcW8FSWMcfsI1gEuiY
	 MD/4fYuN3O/tQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yehyeong Lee <yhlee@isslab.korea.ac.kr>,
	stable <stable@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] usb: gadget: f_tcm: queue the BOT status requests with GFP_ATOMIC
Date: Thu, 10 Dec 2026 12:35:11 -0500
Message-ID: <20261210173505.3948464-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121020-smite-animator-caa3@gregkh>
References: <2026121020-smite-animator-caa3@gregkh>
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
index 3ab985a29f843..33e8b9f015e8e 100644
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

