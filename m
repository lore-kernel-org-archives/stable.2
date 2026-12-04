Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389932;
	b=ajSn9tyA1FMMGzGEntL9+6XGuveBq4h0ZQza2chuE+KUIR4FYXdJ5anPk21S9eL12Wkw
	 FG/1UTOqGrnVY/t9vSjpbNdj3vuLL2jFUkqjB+vdYGaUCsf0p2lK/TwBBJFgxw1p3IUPI
	 Z3a6ais2gjuFfp2YYpJFONYgLI6o7Xm0YU5KiauFkNsW3XYgc9YwmB1T1VpnX2v7nNXf2
	 MBbvixta0aRF53Xk8g+hB+VWRFyN6RPIu5xibVdE2BIpPNUOM4Cc2lU5rQb7OqM6yrIDP
	 z6dUMHMhlQjU5B1WZS1OFXu7iGvJa5A732oJok5VpcVNghjTBkDutIYqGX4syi/tO1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389932;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8Rx9hQCuv1UH9QneDKPlL5Mw/0NzeaoMI/JWT7UrQS8=;
	b=JVDoEUmoniEXUQ1Htw3JNVPTwlud0lOe3lB2dUIPgl8raw0OrWy9gjbdct/I+h5znRvb
	 At45C9Qqidv3Dcdve3cm4OVKLVfa+FLmDEpQwc6bk+R/Ds4n6BH5UOPPzWJozcZrde9Dx
	 tHBmrIJidXF5aGJbhC8vmeaDUaNknzezsG5k883OzZghNHBypnb3f7x07IfbA5z0Dol3Z
	 OYZBmEZDjz3CSNFUmXBAGlFld02h1PUiTC57GorZl00vZfeK4p7HIM3ArCUaWqbOMhIRQ
	 P72+ARvytvkyi81G3Fyh0wWsRyQ2qsEIKYvUDYqAOJEScCzDvbHGTlpTzlIoiQl9Afg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOjPoCKq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94707606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 13:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOjPoCKq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 907081F000C2;
	Fri,  4 Dec 2026 13:12:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389932;
	bh=8Rx9hQCuv1UH9QneDKPlL5Mw/0NzeaoMI/JWT7UrQS8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cOjPoCKqfChmM5KzOq1/jaTi20o32fAT/ElfnNUA2/6kI7Uv7b8VdB/BJQYxB7oxV
	 8qsZPtVoFfw6RWKMagXZmqdhvrSJZKERUwzkMN22//0TPPphMLWSH+Ih3ETiVES5Ju
	 bFT5k5KqkcqSZj0tvT8UgdJHUtZoqb/ld3bEuIic/6C0LmVz11JLUlzXCcsEbrRfTi
	 sGU73O74R1k0wfKYXesf6bYvpe+VSslI8sZ/HQhPhfVEG/3QWze8EarjfzHqc//7Lo
	 BRtmJjMFADRFP4nJxmy4pW2I/FkoZiCCPkBTEw8hoNBpfrCvBs4ouwSt8HwytgnwMN
	 wjObC889CKWQQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Rongen Wang <security@nitrohex.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] ALSA: timer: Protect the slave instance flags with the timer lock
Date: Fri,  4 Dec 2026 08:12:09 -0500
Message-ID: <20261204131151.3129473-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120317-penholder-coveted-8172@gregkh>
References: <2026120317-penholder-coveted-8172@gregkh>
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

From: Rongen Wang <security@nitrohex.com>

[ Upstream commit 8e324d767bdc5ab38b0e1e921e786ff9ea514188 ]

snd_timer_start_slave() and snd_timer_stop_slave() set and clear
SNDRV_TIMER_IFLG_RUNNING in timeri->flags while holding only
timeri_lock.  For a slave that is linked to a master, the interrupt
path updates the same word under timer->lock:
snd_timer_process_callbacks() sets SNDRV_TIMER_IFLG_CALLBACK before it
calls the instance callback and clears it afterwards.  Both sides do a
plain read-modify-write, so when they overlap one of the two updates is
lost.

If the set of SNDRV_TIMER_IFLG_CALLBACK is lost,
snd_timer_close_locked() does not wait for the callback that is still
running, the owner frees the instance, and the interrupt path clears
the flag in the freed object:

  BUG: KASAN: slab-use-after-free in snd_timer_process_callbacks+0x269/0x2b0
  Read of size 4 at addr ffff888007e5cc10 by task poc/90
   snd_timer_process_callbacks+0x269/0x2b0
   snd_timer_interrupt+0x7b8/0x1100
   snd_utimer_ioctl+0x7c/0xb0
  Freed by task 91:
   kfree+0x127/0x3b0
   __snd_timer_user_ioctl.isra.0+0xe93/0x28f0

If the clear is lost instead, the flag stays set: the instance gets no
further callbacks, and closing it spins in the drain loop of
snd_timer_close_locked() with register_mutex held, which blocks every
other open and close of an ALSA timer.

Take timer->lock around the whole flag update of a linked slave, as
snd_timer_start1() and snd_timer_stop1() do for master instances.  The
callers hold timeri_lock, so timeri->timer is stable, and the lock
order is the one these functions already use.  A slave that is not
linked to a master cannot be reached from any timer and needs no
additional protection.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Rongen Wang <security@nitrohex.com>
Link: https://patch.msgid.link/20261126-alsa-timer-slave-flags-v2-1-8e07a536fea3@nitrohex.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/core/timer.c | 50 +++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 43 insertions(+), 7 deletions(-)

diff --git a/sound/core/timer.c b/sound/core/timer.c
index 7d7e3c58fdb17..963325e2abe69 100644
--- a/sound/core/timer.c
+++ b/sound/core/timer.c
@@ -605,9 +605,12 @@ static int snd_timer_start1(struct snd_timer_instance *timeri,
 	return result;
 }
 
-/* start/continue a slave timer */
-static int snd_timer_start_slave(struct snd_timer_instance *timeri,
-				 bool start)
+/*
+ * start/continue a slave timer;
+ * called with timer->lock held when the slave is linked to a master
+ */
+static int __snd_timer_start_slave(struct snd_timer_instance *timeri,
+				   bool start)
 {
 	guard(spinlock_irqsave)(&slave_active_lock);
 	if (timeri->flags & SNDRV_TIMER_IFLG_DEAD)
@@ -616,7 +619,6 @@ static int snd_timer_start_slave(struct snd_timer_instance *timeri,
 		return -EBUSY;
 	timeri->flags |= SNDRV_TIMER_IFLG_RUNNING;
 	if (timeri->master && timeri->timer) {
-		guard(spinlock)(&timeri->timer->lock);
 		list_add_tail(&timeri->active_list,
 			      &timeri->master->slave_active_head);
 		snd_timer_notify1(timeri, start ? SNDRV_TIMER_EVENT_START :
@@ -625,6 +627,27 @@ static int snd_timer_start_slave(struct snd_timer_instance *timeri,
 	return 1; /* delayed start */
 }
 
+/*
+ * start/continue a slave timer
+ *
+ * The flags of a slave linked to a master are updated also from the timer
+ * interrupt (SNDRV_TIMER_IFLG_CALLBACK in snd_timer_process_callbacks())
+ * under timer->lock.  Change them only under the same lock, otherwise one
+ * of the two read-modify-write updates may get lost.  The caller holds
+ * timeri_lock, hence timeri->timer can't change here; an unlinked slave is
+ * not reachable from any timer and needs no further protection.
+ */
+static int snd_timer_start_slave(struct snd_timer_instance *timeri,
+				 bool start)
+{
+	struct snd_timer *timer = timeri->timer;
+
+	if (!timer)
+		return __snd_timer_start_slave(timeri, start);
+	guard(spinlock)(&timer->lock);
+	return __snd_timer_start_slave(timeri, start);
+}
+
 /* stop/pause a master timer */
 static int snd_timer_stop1(struct snd_timer_instance *timeri, bool stop)
 {
@@ -667,8 +690,11 @@ static int snd_timer_stop1(struct snd_timer_instance *timeri, bool stop)
 	return 0;
 }
 
-/* stop/pause a slave timer */
-static int snd_timer_stop_slave(struct snd_timer_instance *timeri, bool stop)
+/*
+ * stop/pause a slave timer;
+ * called with timer->lock held when the slave is linked to a master
+ */
+static int __snd_timer_stop_slave(struct snd_timer_instance *timeri, bool stop)
 {
 	bool running;
 
@@ -676,7 +702,6 @@ static int snd_timer_stop_slave(struct snd_timer_instance *timeri, bool stop)
 	running = timeri->flags & SNDRV_TIMER_IFLG_RUNNING;
 	timeri->flags &= ~SNDRV_TIMER_IFLG_RUNNING;
 	if (timeri->timer) {
-		guard(spinlock)(&timeri->timer->lock);
 		list_del_init(&timeri->ack_list);
 		list_del_init(&timeri->active_list);
 		if (running)
@@ -686,6 +711,17 @@ static int snd_timer_stop_slave(struct snd_timer_instance *timeri, bool stop)
 	return running ? 0 : -EBUSY;
 }
 
+/* stop/pause a slave timer; see snd_timer_start_slave() for the locking */
+static int snd_timer_stop_slave(struct snd_timer_instance *timeri, bool stop)
+{
+	struct snd_timer *timer = timeri->timer;
+
+	if (!timer)
+		return __snd_timer_stop_slave(timeri, stop);
+	guard(spinlock)(&timer->lock);
+	return __snd_timer_stop_slave(timeri, stop);
+}
+
 /*
  *  start the timer instance
  */
-- 
2.53.0

