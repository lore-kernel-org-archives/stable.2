Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798477253;
	b=RqdH9KUTjHp34+3Xo2tjmzHlyry/x97jgt1Pyd+dleYRDRqMZxN4AM98a7CO8JCWvt16
	 qLhPFIsKHOlz90juf122IHpoHT6oDU696JtnkA7hlxlPxXQ/d+jaeQn76x2+gQlKKhITY
	 6RfZc9dUKT4cvWSC99G8+1YNYQcd49XE0CQ3LzlUR4cMC8WTCP9btPt+ohWIgOznjv/Gm
	 0RT2lsQAm2JVbnTeNwbeUxFlOdrp3C19WLLx2tPekq70zUw0TmWGgJk7sPoK7/V+4Nbkq
	 YxKsRiSPN+qfNTIpAsd3B2uyJx/Q73NJXADpaeiRuGauTQDbSgmHRoGFjkD6VkxIrNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:Received:Received:From:X-Google-Nh-Sender:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Z/PfGo9Og6UCLWnjXUm+vxYMOEEJCUuNK21ud3j3VBU=;
	b=gVabv6vTdWoY2XDmOwSE/JGdR8iSm3PHVdTEN0W5J29R4aedWM2QRD8MwIaTZLS/c/Y4
	 CT3LC0F67XFoq+OUgS7FUK0dPn/HVs+FoHzHWbfP8HMMPDEW+YNtfjgQ0xgBrZwHVDXHP
	 07GxCVQp/VKFsgrMdyEEm++l6EFrtzjUmaKwKCLNnheu7/UMqi2tZL24CIoRDjLR9G7FV
	 fT0vsjEJLqZNV7RppOyHiqc+l93zPXAIzmXbBYwgRt18QPOlgW5dmQzaKWjVKLwt7tdD6
	 EiCVGJqqN+poMpGMjX5T47u3T6OGf7YJH7qcbjI+w8FLg3M74WSpQt7poNKXi5b8kVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WHGn4a0Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B5FA606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B5FA606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WHGn4a0Y
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-954564905e3so666938585a.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:00:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798477251; cv=none;
        d=google.com; s=arc-20260327;
        b=ajVMauI4BHu7/GPc3o3HIH9aXG21Cl/PyEBsScuhjk22tjpIYLZFKEJf4dspRVzktS
         Ht3/VLmHyGgRV/67h2+sf5JIWGeZJjMNN4RDv/b0XVtoiuHfy5Pc4pqcvqdTrOvxjYu4
         obVH3rgCmYzutizVYZJO7ntiKTatKo6sCAEHc6EzFJsDjqaFsxDw2WEXJiApz/6w+6rS
         pigRjXG1eNGpyZCI7889WRuXfdgB91BHQNIxvs1jk60jazGkW+WRw3ebghK41yNtiyqV
         NVBHENid5qgOMtXyqd1HEfgTDaF+lSQ+wNEoM0LYr+F9Pv8nyeHkMWCfEQR3MerlG+CW
         NQqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Z/PfGo9Og6UCLWnjXUm+vxYMOEEJCUuNK21ud3j3VBU=;
        fh=6KahVFbKFwy9sB6/edCggM0lo7wllasAfoT4cbHo9SY=;
        b=nH5g1aIePO6BUSzxS1mbYQhu4SY3yyJlZu2s/XLCSRs9zHfoXFq20dagT0eqY0bdN/
         BsahEFmfp3bEbe6ayva+IUfMS7Dvk3pcZ6UbdxHNI2UBcZ2m//ip4H+3gwz82ryBR06f
         Ex/OMsce/EmK0LAqYRlCs4CsVnBlfwgjrnV9fOEF0BhzFXCMS9OR8pmyPVFCp4XHiyXa
         d1Szjl1oy5fifzUEnMLlEEG2YV5ykr2PeHmBbu4vjqENl2o7xttBlhXZd2bSaJWpDoeU
         BcJYZiNADd4CSCCkSHKbiJYKlHDcmw40bv9QYe8QjT8w3z5OkRnUPGQNh7BS+RUgMeuJ
         C4Sg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477251; x=1799082051; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z/PfGo9Og6UCLWnjXUm+vxYMOEEJCUuNK21ud3j3VBU=;
        b=WHGn4a0YmEu3I/k9dW7RkY3GaT3mKZGUbjiJdY4vlQpq0VjovCUpb/hGAXkthFai8b
         UAqar9ocVwC2XfE0mh4XP69XyAx4WSWE/4bmKvy117FM/r9IuyJJiAKtvZ3fEDVyO1hy
         XwqfFkbNqp9UeUuDG2grNd6A4rtuZmMJ+YkRj0kWd8Hy6jTrtPYZe92LvdOAuSldyfVI
         cXou+w6ZH31Evp3bAgpTyvxJTbPy/VlrQAxjvHqkNTjUAaMc8tZMNM1Z6/gTeUByicU2
         NpInjPDcM2Jf5GocLVD1/nULAesN6IK6npBGAEsLv9u99jEDsGNxMaxMJqMoo1sFF1lg
         KHeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477251; x=1799082051;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z/PfGo9Og6UCLWnjXUm+vxYMOEEJCUuNK21ud3j3VBU=;
        b=03JeTcLK1ilEEoyK/Sv6e6QPG69m5CdCdKKKI/vVHl06L238KwVvUhV0EaBt9l9vgg
         XdR3dK+eGNELXgbt7spPSw9jNwry+WUP39MjoBGKslCMhRQjBxmmhkI+dGsaqtoPjose
         7RlTmqM09nRFtA09bjNNMaIIPu4ip7hhCimfUmo7hX2SgU6RwR1mgdFOMaqvj9DVgH3e
         wn8ozskiLVwvqnHeO9D/PdB26NsHfAuoTY6SBRtunVS0ZfhFHKcTTHq/Jx0kvwqbQ/Q1
         wwMw1T3eeLpJQHB+XUWThi4xKGfx5CExbzEc71JbnNg2n7lC+0dg7gpX7BpTXzod4U+/
         5a/w==
X-Gm-Message-State: AB4q+uF2/BlTs5JN4l4N/7+wFxwqnvw5ZHWl6q5tgyz5be3BXR37aKWC
	/d9stMIx8f9lwDYj2J7/jBBmkOPTU2YbwduFkSyDWO1EUsCW1BO79QArpQIca74NaPFjIqrrQn7
	kn+HPij1qdOKc5PjZedefdZdsCuuOxn02sQwhIARbwg==
X-Gm-Gg: AZFdTZf08Rubuq87QjzPNVBZZzvJc294cLu0n+9wvPNN+B1NnvlqOV94K6fAyduOD+R
	Y6YgG7FvJsDD+L9wX0YztjNNUZ3X1R+uhtU/V/RzDRna/AmYmMErHSZYZDEeW+2kkZdZJf9btY9
	9tqSagX9cHaFKIeuE2iAHnzpLqumJxgDrYQvnwaExE0+O09cNmmWe1AT0b8cHwXSbVgZSWmxwQ7
	YEI+X/OqS+H3mBHL/pdgyY/B1AA3niyDEUVQ3T1RMdPQ+/vxi46aJEPXkx0CN0EUBCnPqAgUuHg
	OvhxKb/W0xFxQAuBFB1kBbtDl2nkA99KC1oEpkDVSyHdGFiAMV+uK+ETQYMjqt0o6wqd8L+ha/b
	V2VlmI/ByPCi2fCdRjNinDVJ5vq2lKKjgfjcXAFzg2Qa1stMhDMoxf90tHw==
X-Received: by 2002:a05:620a:318a:b0:94b:c678:2882 with SMTP id
 af79cd13be357-9562c5d1e65mr3574861185a.73.1798477251134; Mon, 28 Dec 2026
 09:00:51 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 12:00:50 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 11:57:01 -0500
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:44:22 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:38:12 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:19:13 -0500
From: Jiawen Liu <liu1298662399@gmail.com>
X-Google-Nh-Sender: AW_J_Ur7__6u4oOmYHh3nzNMD4fnNzDZD0tY3CJv2XHIAgvPqSUl4i7E9wBHJJILeW3gGBhwSfErWinYFOnvZ5kuLtNdKMPhtC7noB441I5KhfVQ_7FgYV5yBmZwX7AlG9TTmZRfZlogvPTyD14BusHEc8CwC7S9gXMoUgac78dS33PzBklJPaWNBG91Vzm8FGfgoRTeMXFt6UNz8jKOAAngfJ-NRDsq70dj9IUnldclA4lqit1eA-4IAXvuZFHslwhw2w
Date: Mon, 28 Dec 2026 12:00:50 -0500
X-Gm-Features: Aa3M54qOobp2fPBc_phLfp2noaYau2XsG0L3DkGrlz6IrU3O0TmtUQCLEqcI5wI
Message-ID: <nh-6927f715-bf89-41db-b141-1bc0ae82a919@google.com>
Subject: [PATCH 6.1.y] media: cec: disable delayed work before freeing an
 interrupted transmit
To: stable@vger.kernel.org
Cc: hverkuil@kernel.org, biren pandya <birenpandya@gmail.com>, dickson.wu@certik.com, 
	linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Biren Pandya <birenpandya@gmail.com>

[ Upstream commit 0fbd5c2327020858c45b2d1c65775d64cdeca523 ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
[ jiawen: 6.1 lacks disable_delayed_work_sync(); use the 6.6.y
  detach-and-drain backport from commit 37c32a91cd09. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Backport validation: A 6.1 QEMU test exercised the interrupted CEC
transmit timeout lifecycle before and after this change.

 drivers/media/cec/core/cec-adap.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/media/cec/core/cec-adap.c
b/drivers/media/cec/core/cec-adap.c
index dbaa2b8e5f2c..75ddfe86e36c 100644
--- a/drivers/media/cec/core/cec-adap.c
+++ b/drivers/media/cec/core/cec-adap.c
@@ -919,7 +919,6 @@ int cec_transmit_msg_fh(struct cec_adapter *adap,
struct cec_msg *msg,
 	 */
 	mutex_unlock(&adap->lock);
 	err = wait_for_completion_killable(&data->c);
-	cancel_delayed_work_sync(&data->work);
 	mutex_lock(&adap->lock);

 	if (err)
@@ -936,9 +935,12 @@ int cec_transmit_msg_fh(struct cec_adapter *adap,
struct cec_msg *msg,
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
@@ -1208,7 +1210,7 @@ void cec_received_msg_ts(struct cec_adapter *adap,
 			list_del_init(&data->list);

 			/* Cancel the pending timeout work */
-			if (!cancel_delayed_work(&data->work)) {
+			if (!cancel_delayed_work(&data->work) && !data->blocking) {
 				mutex_unlock(&adap->lock);
 				cancel_delayed_work_sync(&data->work);
 				mutex_lock(&adap->lock);
