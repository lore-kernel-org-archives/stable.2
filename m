Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728289;
	b=rM7TaoSe8vVB4tw1MU6cecrPb14/PRLG4gyNThosH2jEp1Mw2cZ+rm6uvgIj1xisad5F
	 AXzSjpoC1P8eC7OAq13bP4K7VYwQSBdIrSXq14KVSkoBHdcGDIdC1bEsLYLatIX4Vfx14
	 QdigwLHKNgY4HGI8dtWD5dhiWCMjKWIWBP2i4pul3VQJCaGB7or2y1oMjGavw2FxZ1mrh
	 K35OpZaIMBvL26BUAmOeak+T045vtY5I9gsZRZe2IQdKraT4xbvNhQ4HBMCzyBwwKYb/O
	 i5bLruTvJkIC2mwqfVSubHVLroahqVIGYE3n6ftdaJTjM/KTh3Jl5EEaepvk1K36Z7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728289;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dvCTnFRxYeQ4M7aqFl7c4joUfJ5XUyuIhyb9TdnEOQ4=;
	b=LACU7bgYXs0jmnViGvodFCd00pE2r9hsdQ4nht5okrdrVi/HxgwXz8QZryb0klH1iOAs
	 /MrGXIOaNB5FcPl4WIBY5FeA+zl+oDPvXlx8pd3C3yWwUqtKOOu4t4v+WHCgy4D3K1e3T
	 9tPj/POALJV6RaQ4k95P5l/e1gWOXlj0c17bBq8dvcvf8IKzuPIG/UKR89jchFfJRx1EX
	 YrSN5Zy/DONgCx9yatNoHnYS7I8NZNGPVt6G/hqeLWfYGqMPx0YnbHCsfWqx3+PT70rhq
	 27MDR4VKQ9webviI8qXoec0HGEB8zgcfNOTFmS8ZdpdzeKjd+a7tuU8R0azDteEQ63w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQyy1sII;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB88D606A333;
	Tue,  8 Dec 2026 11:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQyy1sII
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2F721F0092B;
	Tue,  8 Dec 2026 11:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796728289;
	bh=dvCTnFRxYeQ4M7aqFl7c4joUfJ5XUyuIhyb9TdnEOQ4=;
	h=From:To:Cc:Subject:Date;
	b=nQyy1sIIOfrgZ0hnbpqtPMo3uOHC4z3nKqCh7XMPmHCfyP4ami8bPF89sdDl62jfV
	 IlanOxI4k4+960UPMEH0bf7n42VN0h1oTi6DJmMwPc9QlG5k6mAkD3sF5881DgYIrk
	 mwkgBj0Ng+ZSN8Y1G7cQsARgESJJv679MOgTfU7x2vAr4A2p1mIU8UJOjPf5STbJYC
	 tRjVc7zR7YKuYru5Liws9f7VpZWfou2escsdVLVu/4aFhqQuvMRKwAn8C1gfHobNr6
	 JLGjMQDyK39iytHqVdXOwqy6jOTePDOxkpth3pzaAZoYJomZqBlQZeAEyzlDaRPuXD
	 5KnaZoAbco2Kw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Cen Zhang <zzzccc427@gmail.com>,
	Uros Bizjak <uros@kss-loka.si>,
	Rob Hooft <hooft@chem.ruu.nl>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] ALSA: opl3: Synchronise patch table updates with voice_lock
Date: Tue,  8 Dec 2026 11:10:34 +0000
Message-ID: <20261208111125.2771875-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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
opl3->voice_lock in snd_opl3_load_patch(), simplify
snd_opl3_find_patch() to a lookup-only helper that requires
opl3->voice_lock, and detach opl3->patch_table under opl3->voice_lock
in snd_opl3_clear_patches() before freeing the entries outside the
lock.

Fixes: 224a033252bb ("[ALSA] opl3 - Use hwdep for patch loading")
Closes: https://sashiko.dev/#/bug/linux-1685fe73-aa88-46fa-82a5-597daef0fdf2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Resubmit as a standalone patch per Takashi Iwai (other 8 patches applied to sound/for-next)
 - Drop the create_patch parameter and simplify snd_opl3_find_patch() to a lookup-only helper requiring opl3->voice_lock
 - Pre-allocate new_patch outside opl3->voice_lock in snd_opl3_load_patch()
 - Initialise opl3->voice_lock in snd_opl3_new() before snd_device_new()

 include/sound/opl3.h            |  4 +--
 sound/drivers/opl3/opl3_lib.c   |  3 ++
 sound/drivers/opl3/opl3_midi.c  |  2 +-
 sound/drivers/opl3/opl3_seq.c   |  2 --
 sound/drivers/opl3/opl3_synth.c | 58 ++++++++++++++++++++-------------
 5 files changed, 42 insertions(+), 27 deletions(-)

diff --git a/include/sound/opl3.h b/include/sound/opl3.h
index 052395a2f876..637b869108dd 100644
--- a/include/sound/opl3.h
+++ b/include/sound/opl3.h
@@ -364,8 +364,8 @@ int snd_opl3_load_patch(struct snd_opl3 *opl3,
 			const char *name,
 			const unsigned char *ext,
 			const unsigned char *data);
-struct fm_patch *snd_opl3_find_patch(struct snd_opl3 *opl3, int prog, int bank,
-				     int create_patch);
+struct fm_patch *snd_opl3_find_patch(struct snd_opl3 *opl3, int prog, int bank)
+	__must_hold(&opl3->voice_lock);
 void snd_opl3_clear_patches(struct snd_opl3 *opl3);
 #else
 #define snd_opl3_write	NULL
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
diff --git a/sound/drivers/opl3/opl3_midi.c b/sound/drivers/opl3/opl3_midi.c
index de611214cdac..c51d9b9991bd 100644
--- a/sound/drivers/opl3/opl3_midi.c
+++ b/sound/drivers/opl3/opl3_midi.c
@@ -340,7 +340,7 @@ void snd_opl3_note_on(void *p, int note, int vel, struct snd_midi_channel *chan)
 	}
 
  __extra_prg:
-	patch = snd_opl3_find_patch(opl3, prg, bank, 0);
+	patch = snd_opl3_find_patch(opl3, prg, bank);
 	if (!patch)
 		return;
 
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
index 47a2486be46d..67beb4e1a807 100644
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
+	patch = snd_opl3_find_patch(opl3, prog, bank);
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
@@ -295,32 +311,24 @@ int snd_opl3_load_patch(struct snd_opl3 *opl3,
 EXPORT_SYMBOL(snd_opl3_load_patch);
 
 /*
- * find a patch with the given program and bank numbers, returns its pointer
- * if no matching patch is found and create_patch is set, it creates a
- * new patch object.
+ * Find a patch with the given program and bank numbers, returning its
+ * pointer or NULL if no matching patch is found.
  */
-struct fm_patch *snd_opl3_find_patch(struct snd_opl3 *opl3, int prog, int bank,
-				     int create_patch)
+struct fm_patch *snd_opl3_find_patch(struct snd_opl3 *opl3, int prog, int bank)
+	__must_hold(&opl3->voice_lock)
 {
 	/* pretty dumb hash key */
 	unsigned int key = (prog + bank) % OPL3_PATCH_HASH_SIZE;
 	struct fm_patch *patch;
 
+	lockdep_assert_held(&opl3->voice_lock);
+
 	for (patch = opl3->patch_table[key]; patch; patch = patch->next) {
 		if (patch->prog == prog && patch->bank == bank)
 			return patch;
 	}
-	if (!create_patch)
-		return NULL;
 
-	patch = kzalloc_obj(*patch);
-	if (!patch)
-		return NULL;
-	patch->prog = prog;
-	patch->bank = bank;
-	patch->next = opl3->patch_table[key];
-	opl3->patch_table[key] = patch;
-	return patch;
+	return NULL;
 }
 EXPORT_SYMBOL(snd_opl3_find_patch);
 
@@ -329,15 +337,21 @@ EXPORT_SYMBOL(snd_opl3_find_patch);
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
2.56.1.987.g2ec0ab4260-goog

