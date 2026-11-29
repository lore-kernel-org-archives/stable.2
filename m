Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795966457;
	b=u64mLIjXs+n7kDKj9LRbtI7HVAZzKjsYLcJ9Awmvz1juSHUV8sxwQNmcDC91IL9EpkOM
	 zlVXwvf60/mffFng9ombl9MmP03Lqc7KsTaAT+oWb+6ynEbE2GgKH8UBDutykeEWtSh8l
	 SXVrqtbYqzCumhDLGKlOAeyOiZBhB9KTzTH7TzuN7cg5i/pNu9+cHLF9T6bhobE+3HiLU
	 oj+gyhIf9vaLoB59H0PDCm8d58eDB+qd9LoPmTAEdSl5NM7GSyiaPopc20yscFn7unSg1
	 Nii0S2SKjSvUZcqNxMzhAXBkZYhcEsmtGCP9ec/e/howdK6Dcxi3tRS7m8aZ9idIQsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966457;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:In-Reply-To:References:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=kb4edsRx23d52VCjiA2Eflc3qwk3gfB8Kjp8vm8Sv3Q=;
	b=dW0NKIbZ5Mw8bJlLQ9jKOaJJd51kr5OjTP9MkNl2i0I/DN0Y113Uin8TSY/R4zVZkvyY
	 wCbPG9zhqq0XLD0oJzOhJWVl633qt+GqIcZzhijRkCeodrU/2hC3Lh57oEAItGqKq4d4D
	 fMQG5yfOiJ0dopzjeZq90wnKM4JF3L/PedkSVtl5wzJln/uHtXuYa5evxoZNW2OHjzK6P
	 6uO6No9dIFkw79l+qE1xmzcUwoTcsFhUJfHUaP6LZEqV398h6weCK21pEJUoOy06bLr29
	 Pfxae4YgrUE8ovtVbeASpPAxTCA9QKoewc3UCcjdqU4zeS9wN1ckdIDIT8sebP3cwhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IX6Z6hQE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A554606A323;
	Sun, 29 Nov 2026 15:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IX6Z6hQE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795966457;
	b=U1MCmy3BOuWQHwLjQXgsfiiQu2KR6pge77136NOL6Mt5E7Lce6i86jBGg0DW3kzqetjo
	 zc5lPtLpsxOQJdFyJttr5RUAybEHOuXC77eTOhybb66qCByMh9jWIUZHl8jgK1UWWsbTv
	 h6vDckPW+acqbSL5vKnI3P0Y7h2Sx1RVo7m/mcKFlq1wCKCWIvkKb0UBShsSW4oCujoCk
	 de+TCU4AxXIG5dapmXQFYP0Y3l4psySXMlyQ+iKLyzn6oJ/wVYMmK5SUIKFqak5YCgp+d
	 rdb5K4Fxb1FaZ9xD4G/9e7t2A0k+L2Pf3Zf3T2H38npQWndbyV2Kd9Bv6yn6z2kfT1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795966457;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=kb4edsRx23d52VCjiA2Eflc3qwk3gfB8Kjp8vm8Sv3Q=;
	b=mjv8fbayUOMan61t5N58+d6YoZMRmU1jNV+SeuiimyTqZaaO7yII6HzlULaS4S4qjPs3
	 t4TpoOvs7v6+2yCKsdkf/rlX9ozqOL3AaMRosQ5emiAmJUPUgtjDNZDHG4mniPkEv8NfM
	 WDgn9Q4CFJP8Vsei+6ab3U/Wn9FVzWRxRnhQ0XFWTeHfxb3wrk7/vx48BY4Qt256uCE9z
	 UZWP53P23RqqjVxBLR3aeH5ua+uHRHM0KMK+he+KGhperFVvFUout08uRQM77cmoWCfPR
	 R44El0ZmUtt1qzDrS5QMjd2BnQhoSSLvwdO489B9vwTf152LHwIU2wPaVKEMTSdZj5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 549121F0089A;
	Sun, 29 Nov 2026 15:34:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795966457;
	bh=kb4edsRx23d52VCjiA2Eflc3qwk3gfB8Kjp8vm8Sv3Q=;
	h=From:Date:Subject:In-Reply-To:References:To:Cc:Reply-To;
	b=IX6Z6hQEIqsH70rP7/mWsKVfEcfOBqwTsFUbavbpYvOT+3MMTMBMq0F9R2Cqt27AG
	 jHlgNPgrbVlRuQ0Eyr+ynoqpGjfFcaRsSVbpHOsCD1gXLYwOl28DPb4jBWyvX8Gx7l
	 maOVpqZDwq6bomxhwWh6YqxPG6SDH+sf0jarCYIcBiL+P8mVIyKWq/B+bh/S6LpUmQ
	 1nrJkZ7lhJoKqiToZ6Oq7SUbDWo4bSbaawngJeiO5jpAGxY6aozZQQLX3VQiIdasGK
	 XR7JM8KzFMwtvcVxMoV6CdXSth28u46TiUohP7LWvWMPq/6DYLRYX3RSeltOB6B/SM
	 7AJpxcjNyaz0Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C23404E4FE;
	Sun, 29 Nov 2026 15:34:14 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sun, 29 Nov 2026 15:27:53 +0000
Subject: [PATCH 6.6.y] media: cec: disable delayed work before freeing an
 interrupted transmit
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
Message-Id: <20261129-cec-xmit-66-v1-1-16e56acc44be@certik.com>
X-B4-Tracking: v=1; b=H4sIAHhEDGsC/02NwQ7CIBBEf6XZs1sFDSn+ivEAdLEYBcOiqWn67
 4JePM7LzJsFmHIghmO3QKZX4JBiDWLTgZtMvBCGsWaQO6mEkBodOZzvoaBSaDxZvdd+EIcB6uK
 RyYf5azuB6lX/hvMP89NeyZVmakVrmNBmE93UEFMcS0o3bHz79wDr+gGkQS2+ogAAAA==
X-Change-ID: 20261129-cec-xmit-66-afeb939f8148
In-Reply-To: <2026090930-spry-diving-8f70@gregkh>
References: <2026090930-spry-diving-8f70@gregkh>
To: stable@vger.kernel.org
Cc: hdanton@sina.com, birenpandya@gmail.com, hverkuil+cisco@kernel.org, 
 linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795966072; l=3748;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=yP374bViYNBiKC5HwOJFEqRNKIgVmGWp7G1C7PKeSEI=;
 b=lL+keawocsbQjs4U66NZEto59IeNbw8GcfG1IU2Jt4qkTx9fvFu9u1jSPNqM6/LcNQXmuQ3Zn
 1FpGPZ8fHYnDtMEysKceTwAN+FLGg7jEMKtuOoT4WSuy68s7/20yYJb
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Biren Pandya <birenpandya@gmail.com>

commit 0fbd5c2327020858c45b2d1c65775d64cdeca523 upstream.

cec_transmit_msg_fh() drops adap->lock to wait for a blocking transmit in
wait_for_completion_killable(). If that wait is interrupted by a signal,
cancel_delayed_work_sync() can run before the CEC kthread arms the reply
timeout via schedule_delayed_work(&data->work) in cec_transmit_done_ts().
The work is then armed after the cancel, and the data is freed with its
delayed_work still pending:

  ODEBUG: free active (active state 0) object: ... hint: cec_wait_timeout

Use disable_delayed_work_sync(): it cancels the work and disables it, so
the later schedule_delayed_work() becomes a no-op and the work cannot be
re-armed. The data is freed right after, so it need not be re-enabled.

Fixes: 490d84f6d73c ("media: cec: forgot to cancel delayed work")
Reported-by: syzbot+051024d603432b4ab395@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=051024d603432b4ab395
Suggested-by: Hillf Danton <hdanton@sina.com>
Cc: stable@vger.kernel.org
Signed-off-by: Biren Pandya <birenpandya@gmail.com>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
[ adapted to 6.6.y: detach blocked transmit before draining timeout ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.6 has no disable_delayed_work_sync(), so the waiter can't stop the
timeout work from being re-armed. Instead it drains the work only after
cec_data_cancel() has taken the transmit off the adapter, when nothing
can schedule it again, and cec_received_msg_ts() leaves that drain to
the blocking waiter. list_del() becomes list_del_init() so a late
cec_wait_timeout() sees an empty list and returns.

Tested on v6.6.163: W=1 build of drivers/media/cec/core/cec-adap.o,
base vs patched with the same config, no new warnings. Both kernels
booted in a KVM guest with vivid and registered two CEC devices. I
didn't reproduce the interrupted-transmit race itself.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 drivers/media/cec/core/cec-adap.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/media/cec/core/cec-adap.c b/drivers/media/cec/core/cec-adap.c
index 6bd1dbf0e24a..863fd200e4cd 100644
--- a/drivers/media/cec/core/cec-adap.c
+++ b/drivers/media/cec/core/cec-adap.c
@@ -919,7 +919,6 @@ int cec_transmit_msg_fh(struct cec_adapter *adap, struct cec_msg *msg,
 	 */
 	mutex_unlock(&adap->lock);
 	err = wait_for_completion_killable(&data->c);
-	cancel_delayed_work_sync(&data->work);
 	mutex_lock(&adap->lock);
 
 	if (err)
@@ -936,9 +935,12 @@ int cec_transmit_msg_fh(struct cec_adapter *adap, struct cec_msg *msg,
 	/* The transmit completed (possibly with an error) */
 	*msg = data->msg;
 	if (WARN_ON(!list_empty(&data->list)))
-		list_del(&data->list);
+		list_del_init(&data->list);
 	if (WARN_ON(!list_empty(&data->xfer_list)))
-		list_del(&data->xfer_list);
+		list_del_init(&data->xfer_list);
+	mutex_unlock(&adap->lock);
+	cancel_delayed_work_sync(&data->work);
+	mutex_lock(&adap->lock);
 	kfree(data);
 	return 0;
 }
@@ -1211,7 +1213,7 @@ void cec_received_msg_ts(struct cec_adapter *adap,
 			list_del_init(&data->list);
 
 			/* Cancel the pending timeout work */
-			if (!cancel_delayed_work(&data->work)) {
+			if (!cancel_delayed_work(&data->work) && !data->blocking) {
 				mutex_unlock(&adap->lock);
 				cancel_delayed_work_sync(&data->work);
 				mutex_lock(&adap->lock);

---
base-commit: e2bb30811e063ce0db964484357973b855b06572
change-id: 20261129-cec-xmit-66-afeb939f8148

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


