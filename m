Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798467771;
	b=Gzeef4ehZbQxjhCsZEhhGBiCdAj1dmGmzMyLksblzZXoCeUC1TSOcR9igIxXhWaWht46
	 TEko4yYdqrMhxCLWWq2Pe6B7eHPodYAZQVck2KUBCdP5SaQfWlh+cd3O1jPZ9jLolnRCU
	 NcH1TKT5yW4C3cLQHHTEN7VF2GIkTAjpD1or9q/Kg9NL0mM44DHQPgimAmlfYDFy0v1PL
	 ZO11Kj9QxTWbYuOFfJpDCecvv10KvOLnPNOX7RbNXPKzi9cWpT/gCWFCq9H/3bs4fF/Y3
	 dP6buplSYz+Oo7/+epMXZktWmhW1Un4s+U0SxV/uyt+MJMswhpVvZL9DTkAAuwaHLow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467771;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=++bsiQp4YVRx6rqbWpKVRwR3DhNfglbj2scotQPMD/M=;
	b=nG9lCsuBuu4Vv5C6UUPp5NoWPJ7zfT2HlPtF3mXJ5RBgDSFUyexp2rugR7vmR28Ke7OP
	 aS4N66Pfjnuz1OHEP2lVAWsplaLXc6oeEEVlDlbb6n2sX0q2fQyprB/NJMTWp70yhXRnG
	 GDBKLENyyMICcEiAfaMetnAm+udG/hVedNq6tlAUZMJ8UZ4svOqK5LN9TzTUuhT8ZmSvm
	 DFd/WS8vMhHoNlj1/BNIV2a+djtbNhjXpsWm8vqxCehbySnSj2o6a5L+c9ESicykYHYsr
	 OT/W1vTnlOwnr8sObL0xcUyXRa8srAHH5m95mBlyoZFSKEoGiu41rnv1hML5ZbhZK+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkSXfiXV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259FC606A682;
	Mon, 28 Dec 2026 14:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkSXfiXV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798467770;
	b=RFMoGrxHjIRDqoMXSIWozH7E0ZyS7YDu3ZOCsud3b0T9bLGw0HtBR2dNiirQaBErF2so
	 +ZdjKYlXPpR9INyrhYG3LKzX5D9wNlc5jmDVN0q5xWh5ETW7s6fWNd3I+RegK2Si4nNLy
	 2rCSc3j4w8vLVJdPTQo5TPp51Kodh1NH9KAH09b8kDgiZAY0SDRtF3wvRdK1zkBXI8x5o
	 xenpqx2fHQAFHqLciaql1zFQgGPvg7+i0sv5GIITTSWRAG2ZAJddGy6G74xyZe36OkUz2
	 LNfDyr8x6ypjq09PF1ZZtx3DEMC59/p0NvTbzJFA5j7CNRWcu1PePnIRGDuZ9Wq9fPA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798467770;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=++bsiQp4YVRx6rqbWpKVRwR3DhNfglbj2scotQPMD/M=;
	b=BAs9ntr5AoTJWB3otmnqRDJauOcI4EAGm+dUVX5EjqYCmcafB4VefQLna/D8qjLvq49x
	 kOWfpq9g91q2xLwyd+BzU4PXYX1eMUjEbSo6uN9tA8BWRsqblLW09CF5Fhq0eJk0fF1q5
	 lhcQ5Bb/WwwFZ15P/ar7fVicZoQmp20h8AvBRVKEmj07YGdI6cHBIFdCyKgOXwDUvhCko
	 Bnn8jCFgOAWBLLNGq7Xkzmzdl8nlfvUk7hrs9LXmme+DgTYTiGDQH+ObV+3STHIoVN4AN
	 fXxxYuI7JBS5RGIug/kkTok5O+BYR6NiiiAf17hvlfxMSOUXO6pca6Bw7ACE50ipaig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 576F21F000DA;
	Mon, 28 Dec 2026 14:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798467770;
	bh=++bsiQp4YVRx6rqbWpKVRwR3DhNfglbj2scotQPMD/M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MkSXfiXVD2Jy6BdrlkauMwxgcKrnyR62uvB0Qe8HE4tff9fx2nBuIG2vKgKUQLd5X
	 8/rPlIR7Cv9UTXpcqrDB8y0r8WeEJhtZQhUvZjnO/ZdhrraecrlXz2n7El/qYZzVJk
	 aFtfNq7JnUJVuW3JeStGQuF6rZ76Q6/ptaPFWCyD2kSSnJmRNTcviLVGf+5YIja5NL
	 eQMT4ebJBuJtBqEl4FnZzuSv9xzrAovmrqAOuHE9NrKq0qo3Nxs2k+6vIfCIotUhUy
	 auB4mfdnabR4WchREB/Bv6/MGntasEisIo3Wi1z9M6tOh3T+n1SJ9+qGWYLIRjboNQ
	 UKowcbCzQ2hAw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D9F2458380;
	Mon, 28 Dec 2026 14:22:49 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Date: Mon, 28 Dec 2026 15:22:49 +0100
Subject: [PATCH 1/4] rpmsg: qcom_smd: Close the channel under recv_lock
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
Message-Id: <20261228-smd-rx-fixes-send-v1-1-fe09cb9bc14d@atlr-engineering.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798467768; l=2466;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=X+WGn562LKw7qGX1TwnF6IApZaZDOOgSh5sDOdyA0pU=;
 b=hJm5t6g7xBRpypPsL/U90bWdyX8LQBW5jdZJoWMPWTlFRDRdXnGploxod848iV/B8snaAhpSl
 vGcVaWyLze9CO+PQUzOmWPBUUBoojb2buIfUEh76w10dmny3t1+EavK
X-Developer-Key: i=arapaille@atlr-engineering.com; a=ed25519;
 pk=xskH/sIiNU/aZCeGeBB1TK/AuiG3MXlX0m2wMlbMl08=
X-Endpoint-Received: by B4 Relay for
 arapaille@atlr-engineering.com/20261118 with auth_id=1560
X-Original-From: Alexandre Rapaille <arapaille@atlr-engineering.com>
Reply-To: arapaille@atlr-engineering.com
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <arapaille@atlr-engineering.com>

If data arrives while qcom_smd_channel_close() runs, the interrupt handler
can call a NULL callback or write to the freed bounce buffer. With a
200 ms delay added there, closing /dev/wwan0qmi0 on a Fairphone 2 gives:

  Unable to handle kernel NULL pointer dereference at virtual address 00000000 when write
  PC is at mmiocpy+0x54/0x334
  Kernel panic - not syncing: Fatal exception in interrupt

Hold recv_lock during the close, as the interrupt handler does.

Use the same function when an open times out, which leaked the bounce
buffer.

Fixes: 53e2822e56c7 ("rpmsg: Introduce Qualcomm SMD backend")
Cc: stable@vger.kernel.org
Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
---
 drivers/rpmsg/qcom_smd.c | 34 +++++++++++++++++++---------------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/drivers/rpmsg/qcom_smd.c b/drivers/rpmsg/qcom_smd.c
index 78673fa26719..1ff6be2b34e3 100644
--- a/drivers/rpmsg/qcom_smd.c
+++ b/drivers/rpmsg/qcom_smd.c
@@ -809,6 +809,24 @@ static int __qcom_smd_send(struct qcom_smd_channel *channel, const void *data,
 	return ret;
 }
 
+/*
+ * Helper for closing and resetting a channel
+ */
+static void qcom_smd_channel_close(struct qcom_smd_channel *channel)
+{
+	unsigned long flags;
+
+	/* The interrupt handler must not see an open channel without callback */
+	spin_lock_irqsave(&channel->recv_lock, flags);
+	channel->qsept->ept.cb = NULL;
+	qcom_smd_channel_set_state(channel, SMD_CHANNEL_CLOSED);
+	qcom_smd_channel_reset(channel);
+
+	kfree(channel->bounce_buffer);
+	channel->bounce_buffer = NULL;
+	spin_unlock_irqrestore(&channel->recv_lock, flags);
+}
+
 /*
  * Helper for opening a channel
  */
@@ -850,24 +868,10 @@ static int qcom_smd_channel_open(struct qcom_smd_channel *channel,
 	return 0;
 
 out_close_timeout:
-	qcom_smd_channel_set_state(channel, SMD_CHANNEL_CLOSED);
+	qcom_smd_channel_close(channel);
 	return -ETIMEDOUT;
 }
 
-/*
- * Helper for closing and resetting a channel
- */
-static void qcom_smd_channel_close(struct qcom_smd_channel *channel)
-{
-	qcom_smd_channel_set_callback(channel, NULL);
-
-	kfree(channel->bounce_buffer);
-	channel->bounce_buffer = NULL;
-
-	qcom_smd_channel_set_state(channel, SMD_CHANNEL_CLOSED);
-	qcom_smd_channel_reset(channel);
-}
-
 static struct qcom_smd_channel *
 qcom_smd_find_channel(struct qcom_smd_edge *edge, const char *name)
 {

-- 
2.43.0


