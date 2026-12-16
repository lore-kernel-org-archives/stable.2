Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797388395;
	b=HgalcU4GWUtPFcOCfUvUcASMvu/ltHSQfQwEdDwDAzCrqqXzg2L73KaQlY09IMPRHbu+
	 UOj+3ipkJS8LlYMPnXloRiJuHoNhkW/nJzZYuNXgWESwrUIGPDtFmeAh5KMAYGSpZeUKN
	 yynrZ1KmRieavJMLVGm+7pUg1YjT+CoraVllK4LJy0H2IO+7UY99ZHykC72KoznBgBBKT
	 RmIgQGGUp0mbqhv1NMXhfpy1zVCBihmiEyUsqmeOCBqYolxH6gSFP1qPhCdL3Eh5I0QoF
	 QfCxtMwZ8WF+6kxi+OAt9Gysf6N7yOtBc2Qs0++DxMGftSi7Bxs3CrVqK7A5GBcVtdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388395;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Z3itv3MK1v5X8pY6Bk8/FQ2QVKX+ZA50SVd3bOMRi3U=;
	b=5iO0Z6GhaCtE9WoPKz9OUpIq0TxndENwYVw2FTRtH50x6h7UEae27UkQ0DJEbPeqyD07
	 mGZAZEHBb07WYU2bxQJDmQpASN88ABQvV5+xZDKwkfqdfwGO4ZnZ5ak2TV4gc9ujU18tB
	 bP3oY1TOhM+lxGri9FElL6A08fXL1zxzqxPbYCctq8sfSWJiyx5Ly5/PYdw/C90LGvma6
	 BYrmSX8cmgJio9BABRUg7G3FP5lDfbeRUwnQMJ1+lNXIdnnmWp4ZSkz0AYmvHfGSgIwzh
	 LWK67nslOi/49XrLZT/7vxIsR6KCRSHnnnsSxbMg8mDGcWAGboO5V9KwosW0gHaZI7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5RzRSzU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F7B606A33B;
	Wed, 16 Dec 2026 02:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5RzRSzU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797388395;
	b=1wEahO3R8wDKcC8Mr85nPYnyBStzoN7fvWZ+EeOmlnD5f+cTMk/0351sjYvwlFlQMAcB
	 75x74LQo+1GY77Oj+5QStXmJPeceXGJvcxjsEPk9kkxemvEx42GzuMrNg6e6x5esYSuoj
	 QyiZAHrqaaZ9Mrw1zti2SLvD1Y2+egv9zTwJtoCcMFforIfDxoCyc5wB5ie/PS9QXiHvt
	 M1RRSmAIhsnNsWhG/aCs1lxwggwalGnCwbBcq8E5uPuMECb7YwPd6NeJl/ux3SMmN85v2
	 NWW63XtF5HP3kHoUD0VM+xbKMzORNZxF5st74mJn7W00bhr3oCGuY+zltpM6vJ84WPg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797388395;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Z3itv3MK1v5X8pY6Bk8/FQ2QVKX+ZA50SVd3bOMRi3U=;
	b=o7W1ZUUw3AyJ0cmvZGL3nZP0SD1RES6nx4O+KzG4EeS06bQA8TA1lLhL2ClHFNgIIrpi
	 gZXAhLVCa3JcYNCfMdn1Bx5yGn0jWHCgsaWsCr5xG6Vb8+/JI8fpeO0beLT3iVXjOLblq
	 tmeICch2n53db+WT5Jtu/6kLMVKHF9kEL0hgLC6neJYv6xk2lAo6X/vzT2nm1gLKCB+N9
	 NMp8BAdLOozGh7Rrir0K7vMZzYmz+M/KO8NawVugVwoRRJ764cgS80I7BPpDfspzsdZwN
	 i/x30YuJs1V/oDKkXCcV4uLSOZtyQe208nmi/DimJMbE9pOJr9iYCkiI1BUg/T0/W+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D87651F00936;
	Wed, 16 Dec 2026 02:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797388395;
	bh=Z3itv3MK1v5X8pY6Bk8/FQ2QVKX+ZA50SVd3bOMRi3U=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=Z5RzRSzUYMjZHPk0szXgGUeSkZFossTjHW1fN2pYNM8o5G/3XgrGVoxKo6fOAxciE
	 nvVjyXjgxRye0qveHErzZn7QER/n6pe8hjz0HPZAUL+0ffqX+h2MCeh+I01UtZkIOV
	 YtAq634qCnyijESNU5NNZHBCizmHWkChoeVNR1qqysqCAcE0HeOET6+TuPux2oJbOU
	 VKsls2iGujf2x/MqsVagrYgfjJGBo77cTz2VVOC9NkWGsKjRRLL3nhlnF+N+6/NHDc
	 0No1VPUjN1onbQP0ceZHOOGldSeOXjYescdrOVdUA1LSb2YiGwbBalM0BvKcW/Twkw
	 /5Aza4gPPhTVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A2045443F;
	Wed, 16 Dec 2026 02:33:14 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Hans Verkuil <hverkuil@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH] media: cec: core: avoid dropping adap->lock for blocking
 transmits in cec_received_msg_ts()
Date: Wed, 16 Dec 2026 10:33:13 +0800
Message-ID: <20261216023313.501-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797388393; l=3737;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=QnW62F4xUwzBb5jT02lzAsYSWlqeuaVZaha5pRJRpA0=;
 b=GXaTZIX14hDe9v3DS5wWI2rOwr+o4jKUvEukNnD34YqGnLr6SmxKe+Azn898KZIE53tx8Dfiq
 7wfgrHpsijhCXupX43xo8VtD2OfiH+lx8FHG2MYkkaCiigiX26/TCjL
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

In cec_received_msg_ts(), when a received message matches a pending entry
in adap->wait_queue, the entry is unlinked from adap->wait_queue and
cancel_delayed_work(&data->work) is called. If cancel_delayed_work()
returns false, cec_received_msg_ts() temporarily releases adap->lock to
call cancel_delayed_work_sync(&data->work) before reacquiring adap->lock
and dereferencing data->fh and calling cec_data_completed(data).

For blocking transmits, this unlock opens a use-after-free window against
an interrupted cec_transmit_msg_fh():

  CPU 0 (cec_transmit_msg_fh)        CPU 1 (cec_received_msg_ts)
  ---------------------------        ---------------------------
  wait_for_completion_killable()
    -> interrupted by signal
  disable_delayed_work_sync()
                                     mutex_lock(&adap->lock)
                                     list_del_init(&data->list)
                                     cancel_delayed_work() -> false
                                     mutex_unlock(&adap->lock)
  mutex_lock(&adap->lock)
  !data->completed -> cancel
  kfree(data)
  mutex_unlock(&adap->lock)
                                     cancel_delayed_work_sync()
                                     mutex_lock(&adap->lock)
                                     if (data->fh)            // UAF read
                                     cec_data_completed(data) // UAF r/w

This can happen both when cec_transmit_msg_fh() already disabled
data->work via disable_delayed_work_sync() before acquiring adap->lock
(causing cancel_delayed_work() to return false), and when
cec_wait_timeout() is concurrently running while cec_transmit_msg_fh() is
interrupted.

On v7.4-rc4 with KASAN and vivid CEC, this reproduces as:

  BUG: KASAN: slab-use-after-free in cec_received_msg_ts+0x24e1/0x2660
  Read of size 8 at addr ffff88800cada468 by task vivid_cec-vivid/77
  Freed by task 111:
   kfree+0x303/0x530
   cec_transmit_msg_fh+0x1459/0x26e0
  BUG: KASAN: slab-use-after-free in cec_data_completed+0x1ad/0x1e0

For blocking transmits, cec_transmit_msg_fh() always calls
disable_delayed_work_sync(&data->work) before freeing data, and
cec_wait_timeout() checks list_empty(&data->list) under adap->lock. Thus
cec_received_msg_ts() only needs to drop adap->lock and call
cancel_delayed_work_sync(&data->work) for non-blocking transmits
(!data->blocking), where cec_data_completed() itself frees data.

Fixes: 9fe2816816a3 ("media: cec: cec-adap: always cancel work in cec_transmit_msg_fh")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/media/cec/core/cec-adap.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/media/cec/core/cec-adap.c b/drivers/media/cec/core/cec-adap.c
index ee8a200..1f05a3e 100644
--- a/drivers/media/cec/core/cec-adap.c
+++ b/drivers/media/cec/core/cec-adap.c
@@ -1295,8 +1295,18 @@ void cec_received_msg_ts(struct cec_adapter *adap,
 			/* Remove it from the wait_queue */
 			list_del_init(&data->list);
 
-			/* Cancel the pending timeout work */
-			if (!cancel_delayed_work(&data->work)) {
+			/*
+			 * Cancel the pending timeout work.
+			 *
+			 * For blocking transmits, cec_transmit_msg_fh() always
+			 * calls disable_delayed_work_sync(&data->work) before
+			 * freeing data, so do not drop adap->lock here;
+			 * otherwise an interrupted cec_transmit_msg_fh() could
+			 * acquire adap->lock and free data before we reacquire
+			 * it.
+			 */
+			if (!cancel_delayed_work(&data->work) &&
+			    !data->blocking) {
 				mutex_unlock(&adap->lock);
 				cancel_delayed_work_sync(&data->work);
 				mutex_lock(&adap->lock);
-- 
2.43.0



