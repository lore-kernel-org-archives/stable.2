Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798023228;
	b=UdBZHG0eMmVRBMq9Gqzt1POUcqkhHsS5EexrR8fDXwyZe9XjihlG6Nkom2bfjcOwDPcM
	 qybm0L7RTaNd8tD7O5xE7c5NshYKSuO94idf8pMnWS4Fsk35M/9J+UUGwQrlFpO0QOIgo
	 urBoS+N3Tp2zupeONTLMl55Pk8MZxMPIY/KdezL3UltGM+Adhb1zaCYRgOfxsxHko2lD+
	 LifN35qdo8mTLFubCb+ojhOo/v4gND25x03qqI53Qq9I48Xqb29/dKuMLcf0rOngQuiwq
	 8LC2E2N6/6fbozPuQe5nnNzaD6crUur+GKGKBJU6c/wRNBcSrbGiV3cHNA/2B5gHrRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023228;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=C2x9rwAERy1zs2BYBmKCaFAIMfcDtkoFuwjDMP7u36Q=;
	b=F0uuJXB9MnB5u7VvguNZdsamk/GoLG5If2oRU2NgExoArXeBHohnQ8TGyqllFPsCsFFF
	 ZYeYdpemxH8tK9fjX5Uie8Tavpt9VeeFnAaKcjK2DsR7cx7QMtq5IHRNbE7ErYg4VFkUV
	 Hp6L1dTrQySdUsk9MlyOgGVFgGxN6if8kfdW8SLuZFP1hZbAmuWw6qaIyTsFzFW6L7Xtc
	 CsECXPS1QG6QNq3TGOWWH83RZ30m7Tq+K3V96QfhnSOuwLKOaYxIJYbhv/dMXdEL8z4TL
	 CwL1cQGEk5X2lhfrWOaT6j5/Q4vYVk7PzJ7MXThjwJHFlQub+I+SthNsloxRLEoAbEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h93/51qk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDCB1606A31A;
	Wed, 23 Dec 2026 10:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h93/51qk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798023228;
	b=3PRxQtU88IYWVSf3gJ6SU2kReBaPMlyuSos5cTNIWfbcgmKn2Qsp2vDHa358zMf5qQSW
	 6yd+xq8lvL5eVbPL+nye7/9LOX+bfrcM95I2MQyQkPAMAEQ5KcPzKMCoRLDrkpTyo3RfI
	 kUYHLz43q3tK2UbCQ/SQXSIYErGsBS8O83+QwfoeSjhB6B2ZSKr4CaG8xgIYDMmf5MPIq
	 lSs4+dWFWxnWrRK1Oj0xck1DVMmLj4QVouGN+VppnH3UcaX8602K9iWa9ozf4aHhpiyI1
	 MzOuW3I9F6uF9oHqarkChvmS1kny7yNwNfR+0ewWHUeCxtb76LkE1KGup43qRsrKCSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798023228;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=C2x9rwAERy1zs2BYBmKCaFAIMfcDtkoFuwjDMP7u36Q=;
	b=r+TtGdlMXnDnVHB22Vo1h/AeO/6l7kAwAcmExH1VW+G6scvAefv88Prya538LzeU49J+
	 OW6knrVK3dm+pgiORUIs8TM3xxcj/wXCpzMc2oE6b+0X0fPWJAclv1evIB7QeM2OhamC6
	 tAzKX/nmheb2xoXz/dFjquZ8O0u65SJnO8Yb4QeUbHOyUs6Vh5DNMrKX9vhrukH0deSzI
	 tSawwqQdN+OvXuDAY5krzRo+VJAyrUdMnFAGtlWsrizKELAbH/L1XBYRcDQjvNv2i1cgU
	 kMqMuF6H2jq0l8ywckYD33Hcm5N4mzu7p+a8KK+31JTNqUSx2NNzzxdkQhsrNyXlCAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EFF811F000DA;
	Wed, 23 Dec 2026 10:53:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798023228;
	bh=C2x9rwAERy1zs2BYBmKCaFAIMfcDtkoFuwjDMP7u36Q=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=h93/51qkfslGhVezymDXoJAayyPynzvOIURhbUt6AyKECc0Eajx17OifMr9qCwi5L
	 X+LPUSlp50C24E06xO6ROMWjV2GPco0NkK3dZ/YZ1LfzATnw7T5rWFz8/Y5T42n3Ib
	 oA/Swi9hsuc+NtGgi+LEF5nMhXbJvQa6v5pTQsQwcz6loFSknNJ00Gc2f1f1+ZmMzn
	 WKs9r6j4V3CrVB0TGDlOktBc2v0QW4Mcjo/K3em36FcZWxA+i5b9QcAA/bXeCtyIS5
	 FOcRYE41dehFiuLs5KrSwpa9Yj2pDFKlJ1veWFTtZfjKK8sxRx968rnb11071wa/rb
	 W57RQZYenyQXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7DE5E56F18;
	Wed, 23 Dec 2026 10:53:47 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Date: Wed, 23 Dec 2026 11:53:48 +0100
Subject: [PATCH] rpmsg: qcom_smd: Don't add pollers to the channel wait
 queue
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
Message-Id: <20261223-smd-poll-uaf-v1-1-9355a2489940@atlr-engineering.com>
X-B4-Tracking: v=1; b=H4sIADuoK2sC/y2NwQqDMBBEf0X23AUTqYX+Sulhk6x1i42SVRHEf
 29ie3zDzJsdlJOwwr3aIfEqKmPMYC4V+J7ii1FCZrC1bY21Deon4DQOAy7Uoavp5pvWB3M1kCd
 T4k62U/d4/lgX92Y/F0dpOFJGlyj6vkQnRt5m/B8YOI4vLVZcFJUAAAA=
X-Change-ID: 20261223-smd-poll-uaf-b0a7c36cd151
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Stephan Gerhold <stephan@gerhold.net>, linux-remoteproc@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Alexandre Rapaille <arapaille@atlr-engineering.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798023227; l=2206;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=viclZKw6ED13SqVbH5gXxL10A8fOxNO3hrVm6OAkKVM=;
 b=cFmJTptqsYzN0G/QTWh/Cs3F3oj2kNtj8AfknXxs/NhhrPLkuWpRIMvgkNLSIEpBjgw0HSeVH
 7DFMS5Q4gU6Chq2nhh80gUTmLET2Q63jArt1HK3jO/FOG3eyT295Wj3
X-Developer-Key: i=arapaille@atlr-engineering.com; a=ed25519;
 pk=xskH/sIiNU/aZCeGeBB1TK/AuiG3MXlX0m2wMlbMl08=
X-Endpoint-Received: by B4 Relay for
 arapaille@atlr-engineering.com/20261118 with auth_id=1560
X-Original-From: Alexandre Rapaille <arapaille@atlr-engineering.com>
Reply-To: arapaille@atlr-engineering.com
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <arapaille@atlr-engineering.com>

A file polling an SMD channel can stay open after the modem stops and
the channel is freed. It is still on the channel's wait queue then, so
removing it writes to freed memory.

On a Fairphone 2, keeping /dev/wwan0at0 in an epoll set during a modem
crash triggers it every time:

  list_del corruption. prev->next should be c5122a9c, but was 6b6b6b6b.
   remove_wait_queue+0x24/0x50
   eventpoll_release_file+0x80/0xe4
   __fput+0x2a0/0x2f0
   sys_close+0x30/0x70

That queue is only woken after a blocking sender asks for it, and
poll() never does. Drop the poll_wait().

Fixes: adaa11b02c34 ("rpmsg: qcom_smd: Implement endpoint "poll"")
Cc: stable@vger.kernel.org
Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
---
Tested with epoll and poll() on next-20261221, plus my smem fix [1] and
Loic's patch [2]. His patch uses the same queue but doesn't fix this.

Another thread's blocking write could also wake a poller by accident.
That no longer happens.

virtio_rpmsg_poll() seems to have the same problem, but it needs its
wakeup, so this fix won't work there. I have no hardware to test it.

I used Claude to help find the bug and write this patch.

[1] https://lore.kernel.org/r/20261218-smem-msgram-device-v1-1-7866eb6a692d@atlr-engineering.com
[2] https://lore.kernel.org/r/20261222-wwan-fix-remove-abba-v1-1-b46ee0968956@oss.qualcomm.com
---
 drivers/rpmsg/qcom_smd.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/rpmsg/qcom_smd.c b/drivers/rpmsg/qcom_smd.c
index 7dbe1c6efe41..a76102b7a6ed 100644
--- a/drivers/rpmsg/qcom_smd.c
+++ b/drivers/rpmsg/qcom_smd.c
@@ -997,8 +997,7 @@ static __poll_t qcom_smd_poll(struct rpmsg_endpoint *ept,
 	struct qcom_smd_channel *channel = qsept->qsch;
 	__poll_t mask = 0;
 
-	poll_wait(filp, &channel->fblockread_event, wait);
-
+	/* No poll_wait(): the polling file can outlive the channel */
 	if (qcom_smd_get_tx_avail(channel) > 20)
 		mask |= EPOLLOUT | EPOLLWRNORM;
 

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261223-smd-poll-uaf-b0a7c36cd151

Best regards,
--  
Alexandre Rapaille <arapaille@atlr-engineering.com>


