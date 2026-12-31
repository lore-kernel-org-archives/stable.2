Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703427;
	b=Khz8EdWb9egiJUlSRwOmZOMy0lU6vunJL5TNbuKNgbjGCGbJ6X5L1L8CH7q9/uplaUGH
	 MLqFnT/UDHJf9fvpqdsJV6NXO4NWSzQSU8/x8Fbne953ZdJ1f9VsoAHQZTpzO86PGs7yY
	 HWAXj71JY8GGDIH6ibJqpYMj3F8t4IFUBb1ujmidKZWLVPCEeNLOXvX0esXEY6H9QGQfb
	 KaDvnaFrXbJCkrzMdgL5CvBWe1x3KaqWyBGVjI6pPRpeM1NZowalGmiaYJsPSfWPFkgBE
	 OnNdsUYfUlqjd0okUg9rS+dCXkv9IDp4FNN8y8wuNAfa1l/A7gvGHEdILFqUs5o+ULw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zLAWML1zYIG7PNE4lM9LUYg83NAQIMLDn6Jo4B5cBd8=;
	b=FBIBD9+Nejj3UYrRxmtS0TgvUoilh4ZhiQJK9SIe5+xOaYgj+YHfzKw+0K2RvXz9LsXR
	 uy/NDwbJpW57ro4khtJVRwnD6c//cEkhBxCJGYNeyFxknfDIf+9/RvlIo/R4tcr4uK6Rh
	 MKN+UTlH1zZV8FdzjcbLgS3CSrS9FBfp45sCsNS2ooUWIZIjzD0O+46DRB4mRHPeTKVAF
	 x8g4OGL5CqOcPRtYIPztf2Idu+BaNnCT3snTDOBde0eKYkchrKcjTtCaEsUUcqYuEE2yF
	 58RB89H31zhJueOJrMn6NvgDm+S36+nhj3fS2/rYSLGAeyE/uU8cyvPoAC7ci7cvvyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvXVH5S1;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E85606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 07:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02E85606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvXVH5S1
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce3f051738eso4667931a12.2
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 23:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798703426; x=1799308226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zLAWML1zYIG7PNE4lM9LUYg83NAQIMLDn6Jo4B5cBd8=;
        b=GvXVH5S1FuT6JuXIcVZGKdjHFKXt8+1ZsQr0609n93PVJVMbpfd1aN869UVgwU5ZiR
         nqyrUYv2qJXUAHUde1hzsnAh1UJj8dSEY+zP0oU0QRZRKgVu/b5dVgvCg9IpqhtBYPQ7
         /hIS0nfze9rP8MVQDo8x+Asfkn8QarZYPrkQGXBXd870fzO7bSPM2vEhMESp0jBzbkQn
         752m8DrueF4qKPXW2j7W44ByESaYUk0PDiyPpnLUGZrpNT8xoCXdbZPzL9xu+ZFcX+/q
         WH6CiITjNc9bVZIwzBqzK3UWy3K0hEOkQNLBM30f7nuGyBR3RKDJ0Db8VKgMsc+BbDxB
         IRJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703426; x=1799308226;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zLAWML1zYIG7PNE4lM9LUYg83NAQIMLDn6Jo4B5cBd8=;
        b=zqzVJjdUN60V8O+LVWRMUy0Uz8WqlTxRA0QqeRvdx1fMOqAfUILuDfXyKTXfIdvrC1
         3DBEEaWHtg1pl0Wx03iEDqMheBH3V4AToTcbc9I5TkN1PsGWvF/9B9Zr28FjA9spg6Ld
         fD5ucgvanqE7hBg+JsnNU1L+hkxW81xeT+e6iaEuyE2XBCGmdOghOiQlaMTABZK+fIyY
         9tVtb80Lq6AoMgd4qlZNEJ4L/jp/z3nVTOrrN3Dqp9jWsy7xWOl2tQDa6D/28H1azMOi
         j8lnO+z7l5EgAILBXo40iXQo6AG7ER/XNyG/9P7MTQWh6jUWTA6hSb0iJb5eI6mYpGS2
         HZ3w==
X-Forwarded-Encrypted: i=1; AL+hErFA94SHg/1XVxc/h2lEFgPh++cAz/VT/wmeyaBIMN+uTcDxgYqOfmEqHD3DQDPGrb5dTIVT85U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjDcrxwejAD/Tl05/gVrDTBEHmsffsu8sAmba9otk8G7gHtI0X
	PGAcH7wXpc9u8mZAeQ9x8jx7jHtYPbFbCKaQ7cY9quDDjiydBaiaUlhH
X-Gm-Gg: AZFdTZdRV1ojhxgytcUVitr2Sz5PkTE5vbcEtIvrM9r+k3YylAHx+2jrDecU9JJuOvJ
	aAo6TteiDRI5DqVdigfFkAqdNMCEIWLNjdsi1rztfgScTsUnXon04PFcpkrN/EbG7xgiZ86s6Q2
	nsHxfEo1fU75CLLPl474FQ4tCcjiKfVYKP0T4HQTDjGS+++Zlb9d1+dcDgq5jJX7zKiJDbw/wPl
	1fpdQvOmVjpMzLBgyUmGUQJUj1nlsfqMGDZeKlGgjhmtn6oSKHr43F2zEpMHHxpAMA8bdbATd2M
	NOQgb3zxSqDRioZm2rK1JhgKwA707VI8RCYPHis0kDAFlU1gfkd7Xu2Abs0hCrZI1v4rwofxXJQ
	HAJTcJbiYf18Z9ctj//9IxbKPOp8L5L8giT7BHVvP9Viouy3ajI4gHg+qtFRNr+UOpHMTcJA755
	f2PIFNKQNnrE3Ldv0Eu86uS0u66ADWOFqg0wq8q9/4XBV0Zmb6gni2tB/ZLuF85UyRHP2JPKcfz
	rGvX1/wcT18/5M5CZ/r4Yiyby2kb70ajH1tYRThd8LJnHpzUCJVZkytiwZXu1aRE2fG3Dmz0m76
	n/WQjl8VuvzGJqvbTHWEpFSqTZliP2ZVnWvtVnwyE7udL+bgWd1Np39iT91i0Iue
X-Received: by 2002:a17:90b:3c41:b0:3bb:7a8b:5374 with SMTP id 98e67ed59e1d1-3bbbb8dd673mr22400190a91.54.1798703426222;
        Wed, 30 Dec 2026 23:50:26 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm58191804a91.17.2026.12.30.23.50.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:50:25 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Petr Mladek <pmladek@suse.com>,
	John Ogness <john.ogness@linutronix.de>,
	printk@lists.linux.dev
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] printk: ringbuffer: avoid reading committed descriptor in desc_read()
Date: Thu, 31 Dec 2026 15:50:18 +0800
Message-ID: <20261231075019.3311510-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Before copying descriptor fields, desc_read() only exits early when the
initial state is desc_miss or desc_reserved.  It does not reject
desc_committed and does not remember that it started in desc_committed.

A descriptor in the desc_committed state can still be reopened by
prb_reserve_in_last() back to desc_reserved while keeping the same
descriptor ID.  While reopened, data_alloc() or data_realloc() can
update desc->text_blk_lpos before prb_final_commit() transitions the
descriptor to desc_finalized.

If desc_read() starts in desc_committed and copies desc->text_blk_lpos
during that window, its second state_var check sees desc_finalized with
the matching ID and accepts the stale or corrupted text_blk_lpos.  In
prb_read(), get_data() can then trigger WARN_ON_ONCE() or reject the
record, making _prb_read_valid() skip it.

Additionally, if data_realloc() wraps the block to the start of the data
ring while the old block still has enough space for the updated
text_len, prb_read() can also access stale bytes from the old block.

Exit early in desc_read() when desc_out is not NULL and the initial
state is desc_committed, matching all callers that pass desc_out and
already reject desc_committed.

Fixes: 4cfc7258f876 ("printk: ringbuffer: add finalization/extension support")
Cc: stable@vger.kernel.org # 5.18+: 267f1127c0f4: printk_ringbuffer: Avoid needless read of prb_desc
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
Changes in v2:
- Add patch 1 to fix the potential reopened desc_committed ABA race.
- Rebase patch 2 onto patch 1 and update its commit log accordingly.
- v1: https://lore.kernel.org/printk/20261230132311.3226013-1-r772577952@gmail.com/

 kernel/printk/printk_ringbuffer.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/kernel/printk/printk_ringbuffer.c b/kernel/printk/printk_ringbuffer.c
index 46a79ec0940a..c0cb8aef5bfd 100644
--- a/kernel/printk/printk_ringbuffer.c
+++ b/kernel/printk/printk_ringbuffer.c
@@ -444,7 +444,9 @@ static enum desc_state get_desc_state(unsigned long id,
  * Optionally, a copy of the descriptor, sequence number and/or caller ID can
  * be retrieved. However, (with the exception of @desc_out->state_var) all
  * retrieved values are invalid if the descriptor is in an inconsistent state
- * (miss or reserved).
+ * (miss or reserved). If @desc_out is not NULL, values are also not
+ * retrieved for the committed state because a committed descriptor can still
+ * be reopened with the same ID and have its @text_blk_lpos modified.
  */
 static enum desc_state desc_read(struct prb_desc_ring *desc_ring,
 				 unsigned long id, struct prb_desc *desc_out,
@@ -459,11 +461,13 @@ static enum desc_state desc_read(struct prb_desc_ring *desc_ring,
 	/* Check the descriptor state. */
 	state_val = atomic_long_read(state_var); /* LMM(desc_read:A) */
 	d_state = get_desc_state(id, state_val);
-	if (d_state == desc_miss || d_state == desc_reserved) {
+	if (d_state == desc_miss || d_state == desc_reserved ||
+	    (desc_out && d_state == desc_committed)) {
 		/*
-		 * The descriptor is in an inconsistent state. Set at least
-		 * @state_var so that the caller can see the details of
-		 * the inconsistent state.
+		 * The descriptor is in an inconsistent state, or may still be
+		 * reopened with the same ID to modify @text_blk_lpos while
+		 * committed. Set at least @state_var so that the caller can
+		 * see the details of the state.
 		 */
 		goto out;
 	}

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.43.0

