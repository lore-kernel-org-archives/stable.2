Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164064;
	b=IX2kjuFhLKYfW0zj27+DnK8HMHVkPcU/mO+ClZCilu9wGJoyTWQaNGj0E028GJNySAy8
	 V9b/w0CS5fME7NNzxu7cHGG4dklQfQ9QcjUDKWYMfg8MpiZRbVaGqPYdWk1sUnB4X/+2t
	 RnKQFgZnlBvYUDv4d8KR3bF35hVUdOpkgojjNmrd4nZMNhYyJpPiuiWUfD6925T5h0BDl
	 g9FurkvlyCwqj/ijB+oN53/WMilUyW+JlcnpUMcEdzk47BRKS+FzXExV25Abk629eD3jf
	 T/nWqtDgavVb5s0+p2/tGdYzdFJ2bV8xhtIw2RIBQ1C4w/e6qcdGAZo0UKZUmUbGEEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LMRbnkt2QP/RLO6qLqXC3dhMRrLWz46g1ZQljkv8i4k=;
	b=sDa7JgLK4ZuC4BXr0xDKURE7jNqYoteXo8RKbZ8G48wn/F1hh+30Xm1ZI+cnoX+DRkuY
	 yHtVTA6mgjIU/ri69UdSBNDc7GUxvLuIMTIfniF1D32xsTY0SVC5ZEL3WuNFMb/C2iLHb
	 WhbH3w/toKkzpA4FES8NCjMm0eSiQRlHAS+k9MVPvMa3w8esK+2HFT5oXUzuASIuVdn5j
	 Ln+phuhp0Sao4eWsYDyUBl/C2MepI/ulJilesUTU0wZ7bTeRYGejNxFOY1vHOIB/Ia5Sm
	 34cdyIFb2o+ywFWg0p1eLVgZ3a+MgQDdh2Xeey5ujwiONnTs3fY41nZNj1ytxGebWuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tEz44zkX;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65205606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 02:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65205606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tEz44zkX
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so2861008b3a.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 18:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798164064; x=1798768864; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LMRbnkt2QP/RLO6qLqXC3dhMRrLWz46g1ZQljkv8i4k=;
        b=tEz44zkXPksOIZ/EFCdFPYQrbILJscPv1z3/eTnK91VOlrEnnyln3i3N9vB0hu4v90
         xh2POwZJmhXHQvkC1Mm7xYjagxGkzrEYctdd2WVwyVsRJwVADRO9m8M8hhY2fWKHqzID
         ZES9lbvfcC7HqilO977PlmBwzV0rYUDupYNihlE7W6bJdYWpYndlGCGvw7q684HoX8ix
         KJC+qZCuBGeut1PVMs7MpboJrsYPCDdQ3wpHoAefbSjAd/XPtDEMs8LG4ls76mVQ1nL6
         E5KXhTPZtuM636BhSdgm9KbesbzM0fZscfWl/Vr2baWjgdAerBPQlxkWC57LXr3edPSc
         wA9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798164064; x=1798768864;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LMRbnkt2QP/RLO6qLqXC3dhMRrLWz46g1ZQljkv8i4k=;
        b=LkviHjrsJSqETdPRNFVE/GuS+oas7bWxaCPkkJcT93t+KJptLmjAZKI1qAn1AK7jAm
         LBOR+8/rWE4kpd1fd5w/pwOsDfCygIQE8iAEUgAvCocmOSDI4gKQJgOX2MzDbeyaMHMd
         QWy5wz2Xe3Fge31Xtn/yXWod8yRHitjiDXHiZQJda9eBPIDwQkHPTh+Td6uEDyuUp2qq
         kvAGQqIMpG297nXgvZr5dNRBrJ6EqJoEY4xMFHzvxnbM8DkkieFkBGUXFeu0Q67gT+IQ
         ksQb0vmlQO5Gkt+Gr3qu45I093YI7qz3geJFTPmMeMte+b0WvDtzsU5+y71rkXHflGRA
         SKnA==
X-Forwarded-Encrypted: i=1; AL+hErFkMOjAEfS1BB5eDBn+xjQ5Ut46o46YiSb94LvAL15UTvDXue1dFM6ZQAIVqv+ehxTjzD0mQO0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHB+kc/uVQzlTIPhQCfB6w96su8KQxN2muZFASGuAB/xFyMMZw
	dNvKz3pyJAclBNllXMnkfomkfgMjrmTub0ncMXwZf6LJTYFiGS/EjDb+
X-Gm-Gg: AZFdTZezU5LZdo/pU0pcZJONH1/+a2dkFoyYxX7sFbd0tMyuCMXMUt1P8uLbUrJZUAr
	iSZVsIKnd0gazeySdqBCsVms9MnSFuTZIzQx9C3u+Engbyw9jC8r9Uc2sBamI4zwKSo4XJlbW3C
	vZJFKxUErOTIsDzTTls9lwRgwkRCn64iwfNl7j/6Mc67TOXtgqpWKpkPGvVv1jQW5qKVlZdr6lC
	o6lZAxJKjhVr9S+jZMPQAhL0/EA/HH+XeGkMbp+RNWq0EpSlsvmc0Lf0TIEptYt0Efwd9A61NOW
	55b5PT6+yX5eKFD2x2i3mMD2VdHxiHlNISL7NieOeEfj6jScbGncipo43UzlcmE4N6YZQWR6q7a
	A0kEu/VpyoAbLPC6cQNhhr1c95EMwD6ZN4wd+BTio8fVlKCLWqPHkaPpy2jV7vM5ttR6OkH3Ds8
	Ro+8+SzkM1UULpJscgHQ5ZAHv1zv5e68nSMz39rfeNIdT7AkbzpiqMVvF9bPInPWGQZFQj5eISU
	HQpoFszhv9YPcuaMgfU4650OISPup1ffse1ERQPD1zknb+qSg60Oax1tnc9oa8qeEhFHRZgqFA+
	avwGl+3f31UOALRpo2CFfQlqgg9hkrH7tL/5ZB+GDtkjMU+4zr6tzbSRSuOPE9hZ592BOjoZCN+
	r+80V9iKIdb/Y
X-Received: by 2002:a17:90b:17d0:b0:3b3:b61f:52a0 with SMTP id 98e67ed59e1d1-3bbbb45135bmr9201367a91.22.1798164063609;
        Thu, 24 Dec 2026 18:01:03 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b229c3sm30690230a91.7.2026.12.24.18.00.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:01:02 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Owen <bobodcf@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: rawmidi: Don't send data before it is copied from user space
Date: Fri, 25 Dec 2026 07:30:56 +0530
Message-ID: <20261225020056.40918-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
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

snd_rawmidi_kernel_write1() marks space in the output buffer as filled
and drops the lock before it copies the data from user space. If the
device is already sending, it can send the old contents of the buffer
instead. This was reported as corrupted SysEx messages with USB MIDI
when they are written in small pieces, but large writes are affected
too.

Copy the data to a temporary buffer first, and then to the output buffer
with the lock held. A write() that fails with -EFAULT now sends nothing.
Before, it also sent old data.

Fixes: 81f577542af1 ("ALSA: rawmidi: Fix race at copying & updating the position")
Reported-by: Owen <bobodcf@gmail.com>
Closes: https://lore.kernel.org/linux-sound/CAOvpnj8nB7sYR_EFw2Oc_h3RVY6s2trNY5_UePqmM3yw2eCT7Q@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    Tested in a VM with KASAN and lockdep, with f_midi and snd-usb-audio
    connected through dummy_hcd. Batches of 712 bytes of SysEx, as in the
    report:
    
                                  before          after
      usb-audio, 6 byte writes    32/2000 bad     0/2000 bad
      f_midi, 6 byte writes       26/2000 bad     0/2000 bad
    
    If the copy from user space is made slow with userfaultfd, the data is
    always wrong without the patch and always correct with it.
    
    Blocking, non-blocking, O_DSYNC and O_APPEND writes, the sequencer and
    amidi work as before.
    
    snd_rawmidi_kernel_read1() has a similar window, but only when the input
    buffer is full and data gets lost anyway, so I left it alone.
    
    Owen, could you check that this fixes it for you?
    
    An LLM was used to help with this patch.

 sound/core/rawmidi.c | 45 +++++++++++++-------------------------------
 1 file changed, 13 insertions(+), 32 deletions(-)

diff --git a/sound/core/rawmidi.c b/sound/core/rawmidi.c
index 630d9fc8e9da..88a4b80cc679 100644
--- a/sound/core/rawmidi.c
+++ b/sound/core/rawmidi.c
@@ -1571,17 +1571,14 @@ int snd_rawmidi_proceed(struct snd_rawmidi_substream *substream)
 }
 EXPORT_SYMBOL(snd_rawmidi_proceed);
 
-static long snd_rawmidi_kernel_write1(struct snd_rawmidi_substream *substream,
-				      const unsigned char __user *userbuf,
-				      const unsigned char *kernelbuf,
-				      long count)
+long snd_rawmidi_kernel_write(struct snd_rawmidi_substream *substream,
+			      const unsigned char *buf, long count)
 {
 	unsigned long flags;
 	long count1, result;
 	struct snd_rawmidi_runtime *runtime = substream->runtime;
-	unsigned long appl_ptr;
 
-	if (!kernelbuf && !userbuf)
+	if (!buf)
 		return -EINVAL;
 	if (snd_BUG_ON(!runtime->buffer))
 		return -EINVAL;
@@ -1594,7 +1591,6 @@ static long snd_rawmidi_kernel_write1(struct snd_rawmidi_substream *substream,
 			return -EAGAIN;
 		}
 	}
-	snd_rawmidi_buffer_ref(runtime);
 	while (count > 0 && runtime->avail > 0) {
 		count1 = runtime->buffer_size - runtime->appl_ptr;
 		if (count1 > count)
@@ -1602,42 +1598,19 @@ static long snd_rawmidi_kernel_write1(struct snd_rawmidi_substream *substream,
 		if (count1 > (long)runtime->avail)
 			count1 = runtime->avail;
 
-		/* update runtime->appl_ptr before unlocking for userbuf */
-		appl_ptr = runtime->appl_ptr;
+		memcpy(runtime->buffer + runtime->appl_ptr, buf + result, count1);
 		runtime->appl_ptr += count1;
 		runtime->appl_ptr %= runtime->buffer_size;
 		runtime->avail -= count1;
-
-		if (kernelbuf)
-			memcpy(runtime->buffer + appl_ptr,
-			       kernelbuf + result, count1);
-		else if (userbuf) {
-			spin_unlock_irqrestore(&substream->lock, flags);
-			if (copy_from_user(runtime->buffer + appl_ptr,
-					   userbuf + result, count1)) {
-				spin_lock_irqsave(&substream->lock, flags);
-				result = result > 0 ? result : -EFAULT;
-				goto __end;
-			}
-			spin_lock_irqsave(&substream->lock, flags);
-		}
 		result += count1;
 		count -= count1;
 	}
-      __end:
 	count1 = runtime->avail < runtime->buffer_size;
-	snd_rawmidi_buffer_unref(runtime);
 	spin_unlock_irqrestore(&substream->lock, flags);
 	if (count1)
 		snd_rawmidi_output_trigger(substream, 1);
 	return result;
 }
-
-long snd_rawmidi_kernel_write(struct snd_rawmidi_substream *substream,
-			      const unsigned char *buf, long count)
-{
-	return snd_rawmidi_kernel_write1(substream, NULL, buf, count);
-}
 EXPORT_SYMBOL(snd_rawmidi_kernel_write);
 
 static ssize_t snd_rawmidi_write(struct file *file, const char __user *buf,
@@ -1648,6 +1621,7 @@ static ssize_t snd_rawmidi_write(struct file *file, const char __user *buf,
 	struct snd_rawmidi_file *rfile;
 	struct snd_rawmidi_runtime *runtime;
 	struct snd_rawmidi_substream *substream;
+	unsigned char *kbuf;
 
 	rfile = file->private_data;
 	substream = rfile->output;
@@ -1681,8 +1655,15 @@ static ssize_t snd_rawmidi_write(struct file *file, const char __user *buf,
 				return result > 0 ? result : -EIO;
 			}
 		}
+		count1 = min(count, runtime->avail);
 		spin_unlock_irq(&substream->lock);
-		count1 = snd_rawmidi_kernel_write1(substream, buf, NULL, count);
+
+		/* data in runtime->buffer can be sent at any time */
+		kbuf = vmemdup_user(buf, count1);
+		if (IS_ERR(kbuf))
+			return result > 0 ? result : PTR_ERR(kbuf);
+		count1 = snd_rawmidi_kernel_write(substream, kbuf, count1);
+		kvfree(kbuf);
 		if (count1 < 0)
 			return result > 0 ? result : count1;
 		result += count1;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.98.0

