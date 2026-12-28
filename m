Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798467771;
	b=koGCPpdGCmcAEogMqKuLMgdinJ0V4Sq33U/RbeQfipkazn0jsq3qCsI3nmHLY7c+ogdw
	 DmlfX/7I6pZe8ilQCm296jkJV5sCrhFdIt56451pvFinYIPn/eoNQbhPW4tzQnVulSq+b
	 GQzCNZV683firLTrfOpPT5ZHBqXchhNcjMZSf+VqMca2mO32t1SB3rOrO9Goc5otwZQ3y
	 v8W2j3Vlt6/ll7LR2i+bekYN1LVD0tM8C/rASju+5YqauE46Luh757O15gpl6kEj2kcRo
	 /JBNJRjU0fxqD5wvink0MIZBUesGAezmTlZNErMDS0TRtUITdfooPm3gaapMwnDLRmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467771;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fFLQQnojl+x5Kv9cBFIyvYzH8oBe9NzJZEPa7SFr6HA=;
	b=yR/UxA3bAc4nlbYOipJglpQCAuVjgZh3UoM3Rtuud9X0r5ECeclZM3zfIcYutljbTTyy
	 NZmWNPVf8Ruxoz0ixxoLG7XHPTQr4vWBJv/sGnjgIaa/4snihKuf/3yBT6EVXEKPfxrIr
	 wdZIPAYlD+oXpwFdWAF05ApztfhKgfr02JTYde69nfyQagrJikbgBp6Zt9J7mB9yZuXth
	 r/PLyLINB70k0g1+WIWZ9Vo3QrwH7Ba7hvDJIhbYZjnLBZ7GDGsty9K9GGwto+juKLh/f
	 fFDknQ3uE94mIrW7Q0mZEFPWmjDhujdYZvAKajN2Sb3F0pqLoAv9OTccRTEqjlYSScA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgk9zg1t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B48606A68C;
	Mon, 28 Dec 2026 14:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgk9zg1t
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798467771;
	b=dhuWNOE1DUoVm7CJDh05VjHWjOXa/i8xDIhdPGVDu97YT37yLKsjEsagnEZgXLnMha+m
	 d1n9KQ29P3WE1uPPxPJED73r0kh/pXMDAH0LZFDmdUzxvULxPW0daQhF7l03RbMm1ivvF
	 7V890/jTx/qmRMoPK1xzcgz9+EE+zkR7/ZmuyhkNRwGQewsX2QAyh2omClHL6s1+apwI0
	 ZAcN0PdzgZa/kxQ5jGrcHpIwBSF0gKQysRtM8Em1SERBaQzPUfWcdiQ+JOwV9vxnql5LD
	 xavoTRG9e55KbRpndAlDsUyCziSgBSlFvcO0Sma3lmDbHY3plqoZwmxSEsFLR6dRBSA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798467771;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fFLQQnojl+x5Kv9cBFIyvYzH8oBe9NzJZEPa7SFr6HA=;
	b=SixMoersEONmoUdZ1SP6OwB/0Pyba6zRteU277nnQSoYE24HVuHk27HCboIIpsUqpmFr
	 7lQE8kEKIoEur6KpxKJs0y8IsI9V4R4HIk8fcVMS5XrhNDbouatyhmZ43X+ZTZLE/lHIZ
	 Zu27uakjGKuadsqQWAiEgLTEXQEap/iyXJ1uBENs36DjxZX2pJMw0RkvJ8H1Ao/NFa6WB
	 6IEM9mavz01//zZzmPibfsOCfxb7zhTvzqsQdOPWd6ickEcoCcDaCeL78wPcdsxe3GHgR
	 IFXjKQF/AgXJBDBbUzdYQzt9Wf7iv2GzY3qlbHeXcrvz+tGdac5v0BzWRUx/a1ooLCQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 951D41F000DB;
	Mon, 28 Dec 2026 14:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798467771;
	bh=fFLQQnojl+x5Kv9cBFIyvYzH8oBe9NzJZEPa7SFr6HA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dgk9zg1tX3a04REznFkbi3/2/iZjDyOwQBDmeugeJKsOteFmm5PEKKYLKFyH81WMI
	 g7iKoywivk3iP8UcXuiMoTfSAiwNNNvzKTcz+yWNzZfhO6UMYzrJev5ftRRFmVGqlU
	 3wef0kFUWxFSVJ6wBq55bfuYiDve7De+ZijimqQn3h/UQxeyJqQTIpQd/P8gta2Ucx
	 diHEBvsl1almGPx6bbQqxYfNuAJi16C1ywn2bAgFMDNRR+fmR0ZO03sARNdIJOzeLa
	 Cz/zxY5Wzi9u7Qmt3hc2fN+BkbpvnZvpQ4br/BG+Ggye6eSReAgzdAxLsMduzQ3QEP
	 eJ1bFs8+2iNEw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2460758383;
	Mon, 28 Dec 2026 14:22:50 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Date: Mon, 28 Dec 2026 15:22:50 +0100
Subject: [PATCH 2/4] rpmsg: qcom_smd: Set fTAIL in our half of the channel
 info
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
Message-Id: <20261228-smd-rx-fixes-send-v1-2-fe09cb9bc14d@atlr-engineering.com>
References: <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
In-Reply-To: <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Stephan Gerhold <stephan@gerhold.net>, 
 Olivier Pinard <olivierpinard92@gmail.com>, 
 linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Alexandre Rapaille <arapaille@atlr-engineering.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798467768; l=2349;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=eFtxGWJKHh0AKDvuLgaCC6VoajOMPiXEk8IoB+BnNjQ=;
 b=Ln3+sbxcOLylhl42uggrcwx5qYs/IbbD4W2wUfBY9N6ZtApBYPaI1ZfHRSgBLg6tihE4Fk9yY
 X0PR3vyxPCbB1NdvIa5anpfBp4gBthzzGEEMYTUDZdsxBIV3TaZyFlO
X-Developer-Key: i=arapaille@atlr-engineering.com; a=ed25519;
 pk=xskH/sIiNU/aZCeGeBB1TK/AuiG3MXlX0m2wMlbMl08=
X-Endpoint-Received: by B4 Relay for
 arapaille@atlr-engineering.com/20261118 with auth_id=1560
X-Original-From: Alexandre Rapaille <arapaille@atlr-engineering.com>
Reply-To: arapaille@atlr-engineering.com
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <arapaille@atlr-engineering.com>

The modem waits for fTAIL when the fifo is full. We set it in the modem's
half of the channel info instead of ours, so the modem never sees it.

On a Fairphone 2, a few 1003 byte packets in a row on DATA5_CNTL (1024
byte fifo) are enough to block /dev/wwan0qmi0 until it is reopened.

Set fTAIL in our half after reading, and clear the modem's when its
interrupt arrives. Clearing ours is up to the modem, so stop doing that
in __qcom_smd_send().

Fixes: 53e2822e56c7 ("rpmsg: Introduce Qualcomm SMD backend")
Cc: stable@vger.kernel.org
Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
---
 drivers/rpmsg/qcom_smd.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/rpmsg/qcom_smd.c b/drivers/rpmsg/qcom_smd.c
index 1ff6be2b34e3..e86a15e7a51c 100644
--- a/drivers/rpmsg/qcom_smd.c
+++ b/drivers/rpmsg/qcom_smd.c
@@ -534,6 +534,10 @@ static void qcom_smd_channel_advance(struct qcom_smd_channel *channel,
 	tail += count;
 	tail &= (channel->fifo_size - 1);
 	SET_RX_CHANNEL_INFO(channel, tail, tail);
+
+	/* The remote must see the new tail once it sees fTAIL */
+	wmb();
+	SET_TX_CHANNEL_FLAG(channel, fTAIL, 1);
 }
 
 /*
@@ -592,6 +596,9 @@ static bool qcom_smd_channel_intr(struct qcom_smd_channel *channel)
 	/* Indicate that we have seen any state change */
 	SET_RX_CHANNEL_FLAG(channel, fSTATE, 0);
 
+	/* Indicate that we have seen the remote consuming data */
+	SET_RX_CHANNEL_FLAG(channel, fTAIL, 0);
+
 	/* Signal waiting qcom_smd_send() about the interrupt */
 	if (!GET_TX_CHANNEL_FLAG(channel, fBLOCKREADINTR))
 		wake_up_interruptible_all(&channel->fblockread_event);
@@ -620,9 +627,6 @@ static bool qcom_smd_channel_intr(struct qcom_smd_channel *channel)
 		}
 	}
 
-	/* Indicate that we have seen and updated tail */
-	SET_RX_CHANNEL_FLAG(channel, fTAIL, 1);
-
 	/* Signal the remote that we've consumed the data (if requested) */
 	if (!GET_RX_CHANNEL_FLAG(channel, fBLOCKREADINTR)) {
 		/* Ensure ordering of channel info updates */
@@ -791,8 +795,6 @@ static int __qcom_smd_send(struct qcom_smd_channel *channel, const void *data,
 		goto out_unlock;
 	}
 
-	SET_TX_CHANNEL_FLAG(channel, fTAIL, 0);
-
 	qcom_smd_write_fifo(channel, hdr, sizeof(hdr));
 	qcom_smd_write_fifo(channel, data, len);
 

-- 
2.43.0


