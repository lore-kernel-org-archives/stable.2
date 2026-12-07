Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648359;
	b=tZm7q87LsEdGHTZEJ8BCClYy/tHUaNhHHwtC8tgGfyPOU/NsDZnr5hJOtIYc47PvTuDj
	 Ghd/TlHIE35oilFyr1ijeUv3hrZ8ryeWlNqdtQ8WFB057HmWZ/DchCEryeX4EFkttkRQt
	 8Qym+VP+yDdPXnFLuxjXpg7QWMJZDRFvxXrf+dlSDFmP0ATrvOLgxUIw7alemvgOj0uK5
	 GlAV8mwwwKE1UOnidfP4qyRfH7MC/Qzfl9xofmWnZeN7QHIO/5I9Mqke5EIRQYmQEqt8k
	 +OIk6+xtRlxwcwEqODB5p7TkcEVHcWPPzSXBi0b25HY/w32EGyu14xHW8skYQWk7G3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648359;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BWSj2Cth4+gTvwAhI6Q8Q+3R1rlYqx4b48UH+BNJdvQ=;
	b=OOORXu7e/kN8onyU2jDxIa/yoJP9UYoJjxYKrO7EJScLTb4iFFYtJ+jJGegDO1NbU4bi
	 SGrfjjc1xvYG50PsZM0ainuujsJkM0L7Iw7Ad5EtQkAJuz2rU12fWZJ7Kp3qHjUnAIIn5
	 LgZYnBZxpfdZ01TK/rwDDY1ELvvjTqXmiA90h0LkiPljWPLlE84vobTD3X7rhlXbkEEhf
	 MmNiLAUKKnyz8iSyjDe7dg8ncReVePz9YyHzvzHlWCWJPERt/Cc2k03iTqsLy14LzTH6u
	 vM9XZyc4xzaEwlmrAn5PUECgYfdCbfjwG/roV4YXvpmMs6RGkDlawYb1lrpZ04Z3n8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SchOCBP/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2774E606A31D;
	Mon,  7 Dec 2026 12:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SchOCBP/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A0D81F00936;
	Mon,  7 Dec 2026 12:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648358;
	bh=BWSj2Cth4+gTvwAhI6Q8Q+3R1rlYqx4b48UH+BNJdvQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SchOCBP/YV/a4sfFRjbwKSx0YK7YFVRTt36Pq/MhnS/W6TVcD0mFffX4YKa8YAl3m
	 bA0EMUtyMJgxdSUACDAM9jo1lmn89R8MPKP38enWdGCact4mav8M0cj+n6SPllQcCf
	 SxYsYWrxjz06gLeLrtvkWlDqBctZsCqiYMiQoZJzdw6x7IQx0ONmfR92G7Gyb+iaeT
	 jz6cDWrKkIGJfNCbAissGaN5uwFBfImTQrxbwNzn6JJg7wvftEE//WlsKYyCq6Wja0
	 hVZKxM27EDFw/WHMpPQ4la/AGfidtvXrWLAok1Kd2cwazIQmvkwFC6ySAabT5JOneK
	 dUadpRbY7OMYA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Cen Zhang <zzzccc427@gmail.com>,
	Uros Bizjak <uros@kss-loka.si>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 6/9] ALSA: opl3: Synchronise patch table updates with voice_lock
Date: Mon,  7 Dec 2026 12:57:36 +0000
Message-ID: <20261207125829.3434236-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207125829.3434236-1-lee@kernel.org>
References: <20261207125829.3434236-1-lee@kernel.org>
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

snd_opl3_clear_patches() and snd_opl3_load_patch() mutate and free
entries in opl3->patch_table without locking, racing with each other
and with snd_opl3_note_on() (which holds opl3->voice_lock) to cause
use-after-free and double-free.

Initialise opl3->voice_lock in snd_opl3_new() so it is ready before any
hwdep ioctl or write arrives, pre-allocate new_patch before acquiring
opl3->voice_lock in snd_opl3_load_patch(), and detach opl3->patch_table
under opl3->voice_lock in snd_opl3_clear_patches() before freeing the
entries outside the lock.

Fixes: 224a033252bb ("[ALSA] opl3 - Use hwdep for patch loading")
Closes: https://sashiko.dev/#/bug/linux-1685fe73-aa88-46fa-82a5-597daef0fdf2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 sound/drivers/opl3/opl3_lib.c   |  3 +++
 sound/drivers/opl3/opl3_seq.c   |  2 --
 sound/drivers/opl3/opl3_synth.c | 36 ++++++++++++++++++++++++++-------
 3 files changed, 32 insertions(+), 9 deletions(-)

diff --git a/sound/drivers/opl3/opl3_lib.c b/sound/drivers/opl3/opl3_lib.c
index ea9b258b1e4b..977d3918307a 100644
--- a/sound/drivers/opl3/opl3_lib.c
+++ b/sound/drivers/opl3/opl3_lib.c
@@ -332,6 +332,9 @@ int snd_opl3_new(struct snd_card *card,
 	opl3->hardware = hardware;
 	spin_lock_init(&opl3->reg_lock);
 	spin_lock_init(&opl3->timer_lock);
+#if IS_ENABLED(CONFIG_SND_SEQUENCER)
+	spin_lock_init(&opl3->voice_lock);
+#endif
 
 	err = snd_device_new(card, SNDRV_DEV_CODEC, opl3, &ops);
 	if (err < 0) {
diff --git a/sound/drivers/opl3/opl3_seq.c b/sound/drivers/opl3/opl3_seq.c
index 1004a7df1b8c..85fdd8736c64 100644
--- a/sound/drivers/opl3/opl3_seq.c
+++ b/sound/drivers/opl3/opl3_seq.c
@@ -213,8 +213,6 @@ static int snd_opl3_seq_probe(struct snd_seq_device *dev)
 	if (opl3 == NULL)
 		return -EINVAL;
 
-	spin_lock_init(&opl3->voice_lock);
-
 	/* Initialize the timer before an attached port can receive events. */
 	timer_setup(&opl3->tlist, snd_opl3_timer_func, 0);
 	spin_lock_init(&opl3->sys_timer_lock);
diff --git a/sound/drivers/opl3/opl3_synth.c b/sound/drivers/opl3/opl3_synth.c
index 47a2486be46d..21e9aec66d05 100644
--- a/sound/drivers/opl3/opl3_synth.c
+++ b/sound/drivers/opl3/opl3_synth.c
@@ -5,6 +5,7 @@
  *  Routines for OPL2/OPL3/OPL4 control
  */
 
+#include <linux/cleanup.h>
 #include <linux/slab.h>
 #include <linux/export.h>
 #include <linux/nospec.h>
@@ -242,13 +243,28 @@ int snd_opl3_load_patch(struct snd_opl3 *opl3,
 			const unsigned char *ext,
 			const unsigned char *data)
 {
-	struct fm_patch *patch;
+	struct fm_patch *new_patch, *patch;
 	int i;
 
-	patch = snd_opl3_find_patch(opl3, prog, bank, 1);
-	if (!patch)
+	new_patch = kzalloc_obj(*new_patch);
+	if (!new_patch)
 		return -ENOMEM;
 
+	guard(spinlock_irqsave)(&opl3->voice_lock);
+
+	patch = snd_opl3_find_patch(opl3, prog, bank, 0);
+	if (patch) {
+		kfree(new_patch);
+	} else {
+		unsigned int key = (prog + bank) % OPL3_PATCH_HASH_SIZE;
+
+		new_patch->prog = prog;
+		new_patch->bank = bank;
+		new_patch->next = opl3->patch_table[key];
+		opl3->patch_table[key] = new_patch;
+		patch = new_patch;
+	}
+
 	patch->type = type;
 
 	for (i = 0; i < 2; i++) {
@@ -329,15 +345,21 @@ EXPORT_SYMBOL(snd_opl3_find_patch);
  */
 void snd_opl3_clear_patches(struct snd_opl3 *opl3)
 {
-	int i;
-	for (i = 0; i <  OPL3_PATCH_HASH_SIZE; i++) {
+	struct fm_patch *patches[OPL3_PATCH_HASH_SIZE];
+
+	scoped_guard(spinlock_irqsave, &opl3->voice_lock) {
+		memcpy(patches, opl3->patch_table, sizeof(patches));
+		memset(opl3->patch_table, 0, sizeof(opl3->patch_table));
+	}
+
+	for (int i = 0; i < OPL3_PATCH_HASH_SIZE; i++) {
 		struct fm_patch *patch, *next;
-		for (patch = opl3->patch_table[i]; patch; patch = next) {
+
+		for (patch = patches[i]; patch; patch = next) {
 			next = patch->next;
 			kfree(patch);
 		}
 	}
-	memset(opl3->patch_table, 0, sizeof(opl3->patch_table));
 }
 #endif /* OPL3_SUPPORT_SYNTH */
 
-- 
2.56.1.915.g69d5ec7298-goog

