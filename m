Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985078;
	b=ipDhSxgGeUBC2vCGlS9gMWdy55G5W+KnXUxsni5c4mvASrUSCHo+euqMYL6qG9fdVOGv
	 K6CC53EFeapvbk6IDwFePq9wMNJifxmrrqrwrnoLJrS1H3ozuCfrbjRNI2NU/9X2xewsB
	 G57rMQ+F2e4EIc+uH+seCdoBloxgy3mVobUOg/4TJd4+h1Ed32u/4twbnE/h5aeVNT2q6
	 cjaYFCBYqjfGupWp0bict/8j8l4VQWR0+Dcm38TQlWavRIKx9WRDXjBxB68BeLLFZZ157
	 FCqRd4OrS7LkDPHUOjsV0c+1AaDmbG7YVQecUfwjrBWIsjsNY7CRuclGR4m+IB6ZDkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985078;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=EZoOLWhX31WtudAhCrRnLKQilb8eCB3eElRufyVtJYY=;
	b=4LITEnETjOhyWjp76fRwTaRFGfnda5MqWF0EhuekVhQ2Ozl7DNnSYu0+eUIidHk+0mDe
	 +JTutru8c3+4SjtMMUAlgKDrT31umRZMbBSSqGlFvfoUzZdpA69CcQAp/9wpeUFsSo1x5
	 eZyUkAhuw0OiGBsBYPK39CPhtKDt7wEMrrG6Sk2tn98py+Y9ecVkIpLru/+G2oBjo6ASv
	 UKuWQTp7GUBIAF8NEURSxoOH/RVi/sCp4VPRsEEMaP5V9c3ZMNKbhionxDePYHt3hGN9S
	 NCMwRQ1mxqTeoVMWeuaXKmGX3SDPv/wpqro978SNjCI2AEb5T5o0HoFIKcpH6zNcW/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VP4Vv/9/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9584606A330;
	Fri, 11 Dec 2026 10:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VP4Vv/9/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796985078;
	b=eXXofVLjewHO1otAyd79koYN+4NQYI5Lvp8v5NC5Nq9s+ASmc9gEAHU55m11P6Co4kR+
	 6NcN4+RqmiuprO9ho+B5nTFCid76Kz+1RZ2CYccCg7n1SyQVSGvFMqKACdZoBNKS9OxnQ
	 RbfVmBoOHAptrQ8oQTRgDGmlPLI+2IR7s2uInEaKaMoGywI5ryjo4XWjrcFqsva2Yw5SY
	 wc1wGHxRcIJlQ+TbkyrMyM/y9qcYgujQ55BXUCIx77p79uWpBHmAHp48a6uxLhBPlvr7D
	 9p+jq4Q8q80x9uKFegRpee14B5e6r5b1njX8EtfdMK9PhvFf/bqD0N92SOOJ6WAQZzg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796985078;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=EZoOLWhX31WtudAhCrRnLKQilb8eCB3eElRufyVtJYY=;
	b=HT8RRBEAwq1dtkrjeUvC5c+54qw6n/5dUWUaxyRDx5+W7icFHQ+rtB5NG8mlcjDMTCsS
	 v4JKYQJy36OtUYPdHNvyMFzJPhJnxS6YbyDgnM/KH5d229kgAnZZRO+tEGZo+Gz20dTOP
	 WehOcvi0/HRhu3jt3CW0fVevQaX92632l3P0KENqzGwz4PM+Q0mp1syOXVt2QXl9Z5OyS
	 7OxusyJ2MXYMRCRxozjHQl2kMNo74yXuuW1hJcYsQ/9sFgGTZ+UPp4dhvI8ya7VPucS/V
	 kwpgBuCqMy7TVEoPYLa/sEN4LQ6zsC8L+cc91WYoTERlZ0jHpkxIT9fdkIrMgSAag+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3CF691F0092B;
	Fri, 11 Dec 2026 10:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985078;
	bh=EZoOLWhX31WtudAhCrRnLKQilb8eCB3eElRufyVtJYY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=VP4Vv/9/+SGLKqw7cYo/KehK1kVTkpFJ5A0NhyXiXxMNULcxQ3YwuSjrrOkBda8fj
	 Sdlow0heLfYoDVLM9Pl7lRGdRkz66fpmp5IbHFWByv8Lmds7DNkYLoQtFaHdJbeMRo
	 QlkwgTi6rf+Ohc9PoJjMqIxS2KIucA/yRxp9vMaHbZaepEdoRY8AfOrIQr1caMHyiY
	 q7DHNoV3zUr1JkmxjFsBsQKMAD7mSVd0UtKSbJF9qNke5X1iYlRCx+pBGJ7TUxsNyN
	 JUvVhdRpBok9Oi450k89kt/rz1+Ul4Z67MUcYe6RvCyBqUnmja1PNo8qp3i2nOJxcK
	 bgIBVTbwlX61g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BF1735278C;
	Fri, 11 Dec 2026 10:31:17 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 10:28:24 +0000
Subject: [PATCH 6.1.y v2] ALSA: pcm: oss: Fix setup list UAF on proc write
 error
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-alsa-oss-61-v2-v2-1-3e39e622aa95@certik.com>
X-B4-Tracking: v=1; b=H4sIAEfQG2sC/1WNwQrCMBBEf6Xs2a1NhCj+injYpBsbKYlka1FK/
 71JPXmcx8ybBYRzYIFrs0DmOUhIsQR9aMANFB+MoS8ZdKeN0kohjUKYRNAonDXSmU4Xxx1776C
 MXpl9+OzCG5hWtV+4/7C87ZPdVGW1aEkYbabohoqEYz+lNGLlx/8TWNcNrYsvi6gAAAA=
X-Change-ID: 20261211-alsa-oss-61-v2-a7a38ce0effc
To: stable@vger.kernel.org
Cc: cassiogabrielcontato@gmail.com, Takashi Iwai <tiwai@suse.de>, 
 linux-sound@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796984903; l=3900;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=cO6GFazqwUwzSBJFgjKcFxWKOWXpzwy98ootc3EAkpU=;
 b=/W213b4Ddotqa4jGR4PuvEwu7uLtJqOl5WJs+dpI572t+UrMoIf6M/x7Qw68D89nQvhwQ37qy
 XW/25vnc/xcAM8ZTRsonPmGk2QDYhWyTy5vmfbCBF3UN7toFOzXxNWg
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Cássio Gabriel <cassiogabrielcontato@gmail.com>

commit 4cc54bdd54b337e77115be5b55577d1c58608eae upstream.

snd_pcm_oss_proc_write() links a newly allocated setup entry into the
OSS setup list before duplicating the task name. If the task-name
allocation fails, the error path frees the already linked entry and
leaves setup_list pointing at freed memory.

A later OSS device open can then walk the stale list entry in
snd_pcm_oss_look_for_setup() and dereference freed memory.

Allocate the task name and initialize the setup entry before publishing
the entry on setup_list. Also fetch the initial proc read iterator only
after taking setup_mutex, so all setup_list traversal follows the same
list lifetime rules.

Reported-by: syzbot+8e498074a794999eb41c@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6a1062b7.170a0220.35b2b7.0003.GAE@google.com
Closes: https://syzkaller.appspot.com/bug?extid=8e498074a794999eb41c
Fixes: 060d77b9c04a ("[ALSA] Fix / clean up PCM-OSS setup hooks")
Signed-off-by: Cássio Gabriel <cassiogabrielcontato@gmail.com>
Link: https://patch.msgid.link/20260522-alsa-pcm-oss-setup-uaf-v1-1-40bdcc4d17e8@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
[ adapted to 6.1.y: retain explicit setup_mutex lock and unlock ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Changes in v2:
- Sent on its own; v1 was wrongly bundled with an unrelated btrfs fix.

6.1.y takes setup_mutex with explicit mutex_lock()/mutex_unlock()
instead of guard(), so the new error path and the new continue unlock
it before leaving the iteration.

Tested on v6.1.194: x86_64 W=1 build of pcm_oss.o, base vs patched,
no new warnings; under QEMU/KVM with snd-dummy, the patched kernel
reads the OSS setup list, adds and updates entries, opens the OSS DSP
and clears the list. The kstrdup() failure path was checked in the
source, not exercised.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 sound/core/oss/pcm_oss.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 0d948e99b335..159b111a11f1 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -2983,8 +2983,10 @@ static void snd_pcm_oss_proc_read(struct snd_info_entry *entry,
 				  struct snd_info_buffer *buffer)
 {
 	struct snd_pcm_str *pstr = entry->private_data;
-	struct snd_pcm_oss_setup *setup = pstr->oss.setup_list;
+	struct snd_pcm_oss_setup *setup;
+
 	mutex_lock(&pstr->oss.setup_mutex);
+	setup = pstr->oss.setup_list;
 	while (setup) {
 		snd_iprintf(buffer, "%s %u %u%s%s%s%s%s%s\n",
 			    setup->task_name,
@@ -3072,6 +3074,14 @@ static void snd_pcm_oss_proc_write(struct snd_info_entry *entry,
 				mutex_unlock(&pstr->oss.setup_mutex);
 				return;
 			}
+			template.task_name = kstrdup(task_name, GFP_KERNEL);
+			if (!template.task_name) {
+				kfree(setup);
+				buffer->error = -ENOMEM;
+				mutex_unlock(&pstr->oss.setup_mutex);
+				return;
+			}
+			*setup = template;
 			if (pstr->oss.setup_list == NULL)
 				pstr->oss.setup_list = setup;
 			else {
@@ -3079,13 +3089,8 @@ static void snd_pcm_oss_proc_write(struct snd_info_entry *entry,
 				     setup1->next; setup1 = setup1->next);
 				setup1->next = setup;
 			}
-			template.task_name = kstrdup(task_name, GFP_KERNEL);
-			if (! template.task_name) {
-				kfree(setup);
-				buffer->error = -ENOMEM;
-				mutex_unlock(&pstr->oss.setup_mutex);
-				return;
-			}
+			mutex_unlock(&pstr->oss.setup_mutex);
+			continue;
 		}
 		*setup = template;
 		mutex_unlock(&pstr->oss.setup_mutex);

---
base-commit: 4560fa720c48d7341a248bbd0d722db71ba6b421
change-id: 20261211-alsa-oss-61-v2-a7a38ce0effc

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


