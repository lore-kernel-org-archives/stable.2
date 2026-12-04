Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390798;
	b=ZhYck27BdSb1g9NPG9R8lJbwD4Iqy7GXNMAKNQfaXinLYEO6TJRYv/3B+eBsqWrYjzBs
	 Mrjt8K0OxmakWtCcDNShLFKVSfCZeFCV9AMwuE52amzy0gdGsDmcDVYSls9+nIPOifc3e
	 jIOby0fwj07+jPP6i+69/OisEjuZziggQQzpN045wvUZfw2xUDSudMzNOLjUw/aJsJ89S
	 /2j7lHOFfB2Ne9u+vE4FGHhIfrmsI+hyNcZp6XER5iBPYp4flccoXgYpcPIwb6G/Nzo0E
	 ZolvkaDw+eHpMw3TpF3dXGh8xZ7IXSwLlpIpioZ26UpKvTF3qxjXO5h6WVXPlAjjrcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390798;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kbbZXyY0AOnORNx9+PEsRaUOZdE0XRQ0ylv1x2ObVf0=;
	b=zNzDY7G0HkJ7OFsJjwZA5hAFSChFy0+iWo5r9yQahk4R5FFVIfDiZBuBQAevFMLzzKjV
	 KujCwUVEuFLWT5ol+6WKH0OCcjMC+eaMVvrd1X1gBQY5slxk7uNBJvZWKUHyX/N6biibz
	 6uqSQBFZViDlv2B1Is0vMtD8vkmAhKpn9221Vqrf14ygT3VARIyJeoGyS5MkESJo/T7Ah
	 pBqZDIiEfV5/Mzq+U+BfPT58hK+wOQinePXKJvN1NbBdIPp1z9cobVXyl+NceoBXEFIq3
	 yT6AmdPY5MpGci5RfnKnaMJ5xI5kUggwG9LcgD+b9ogWAnluFf/+TbIgObgjlhHYd2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HILafBRN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C25606A337
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 13:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HILafBRN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51E231F000C2;
	Fri,  4 Dec 2026 13:26:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390797;
	bh=kbbZXyY0AOnORNx9+PEsRaUOZdE0XRQ0ylv1x2ObVf0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HILafBRNBuSizrjMn4Nn7oDTdVCgLySMOVAKROaIfN6q0w0jUUlZ/QOXb6wlHPpU5
	 n0B3D4daHBR0nJmrTpZg/lvc+PKM9D6nazpORp4itsW2ibcTYZBz5n+//9KeCjuaiq
	 P/qEZno/mn2H+ugD3GeMYwP18PmiuTbkjZlqjOQMAdZyjjz1aLdoGzS9+U7KueLUrF
	 Fyr/+1nPUN01rLdkC/wA7nJXCD4o/aHKKH/8LgxR3aqgBMFoGdJwbyxxy0pBBoW+xC
	 EmHuVJ4BWrX2kVTGHuWqPZN5dYpyRzSatNHzWfQ96I8YScFteOEw/qF1B1B3CZM5j0
	 Q4WzQkHUrsPrg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Rongen Wang <security@nitrohex.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] ALSA: timer: Protect the slave instance flags with the timer lock
Date: Fri,  4 Dec 2026 08:26:35 -0500
Message-ID: <20261204132622.3163385-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120318-henchman-wriggly-3b8a@gregkh>
References: <2026120318-henchman-wriggly-3b8a@gregkh>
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
[ sashal: Replaced the guard(spinlock) wrapper functions with explicit spin_lock/spin_unlock of timer->lock inside the existing slave_active_lock critical sections of snd_timer_start_slave() and snd_timer_stop_slave(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/core/timer.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/sound/core/timer.c b/sound/core/timer.c
index 4abcecdf771b6..e4362293c01a4 100644
--- a/sound/core/timer.c
+++ b/sound/core/timer.c
@@ -596,10 +596,14 @@ static int snd_timer_start1(struct snd_timer_instance *timeri,
 static int snd_timer_start_slave(struct snd_timer_instance *timeri,
 				 bool start)
 {
+	struct snd_timer *timer;
 	unsigned long flags;
 	int err;
 
 	spin_lock_irqsave(&slave_active_lock, flags);
+	timer = timeri->timer;
+	if (timer)
+		spin_lock(&timer->lock);
 	if (timeri->flags & SNDRV_TIMER_IFLG_DEAD) {
 		err = -EINVAL;
 		goto unlock;
@@ -609,16 +613,16 @@ static int snd_timer_start_slave(struct snd_timer_instance *timeri,
 		goto unlock;
 	}
 	timeri->flags |= SNDRV_TIMER_IFLG_RUNNING;
-	if (timeri->master && timeri->timer) {
-		spin_lock(&timeri->timer->lock);
+	if (timeri->master && timer) {
 		list_add_tail(&timeri->active_list,
 			      &timeri->master->slave_active_head);
 		snd_timer_notify1(timeri, start ? SNDRV_TIMER_EVENT_START :
 				  SNDRV_TIMER_EVENT_CONTINUE);
-		spin_unlock(&timeri->timer->lock);
 	}
 	err = 1; /* delayed start */
  unlock:
+	if (timer)
+		spin_unlock(&timer->lock);
 	spin_unlock_irqrestore(&slave_active_lock, flags);
 	return err;
 }
@@ -674,20 +678,23 @@ static int snd_timer_stop1(struct snd_timer_instance *timeri, bool stop)
 /* stop/pause a slave timer */
 static int snd_timer_stop_slave(struct snd_timer_instance *timeri, bool stop)
 {
+	struct snd_timer *timer;
 	unsigned long flags;
 	bool running;
 
 	spin_lock_irqsave(&slave_active_lock, flags);
+	timer = timeri->timer;
+	if (timer)
+		spin_lock(&timer->lock);
 	running = timeri->flags & SNDRV_TIMER_IFLG_RUNNING;
 	timeri->flags &= ~SNDRV_TIMER_IFLG_RUNNING;
-	if (timeri->timer) {
-		spin_lock(&timeri->timer->lock);
+	if (timer) {
 		list_del_init(&timeri->ack_list);
 		list_del_init(&timeri->active_list);
 		if (running)
 			snd_timer_notify1(timeri, stop ? SNDRV_TIMER_EVENT_STOP :
 					  SNDRV_TIMER_EVENT_PAUSE);
-		spin_unlock(&timeri->timer->lock);
+		spin_unlock(&timer->lock);
 	}
 	spin_unlock_irqrestore(&slave_active_lock, flags);
 	return running ? 0 : -EBUSY;
-- 
2.53.0

