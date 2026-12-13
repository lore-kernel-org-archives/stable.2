Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157164;
	b=pCpmneNMJts0OzevH5pekRHiiHswCcycnwR4DN3wJYdK1XxoUQNRwGI8f42p7r4QskvC
	 yBkzFokNCsqVEaG2Gc0ee/NnT02NKp79Fq3+hD2m75VtZlM/KMhtIn9ncaQ0E7Nd0jtmZ
	 +gprofwGKY2ft5Vs/KClhS61+s23fv/fPTNfdok7vsj8IG7pUnrdd9hx1CJibbsNDfied
	 9qotcnz8BrINrzuoAWwo0LRVG7hg97d4HPnYsRk3WptqtPMpXIhPQ526k23GtXHDzg8yx
	 0KD3QwYqiPCtRK7bGSJcSq29Fv9feZQmDGA8Jdi+C1c7eRV1u5Kf3BzXWSA1ExnzQQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ETmYbnss3EwNlKKo0K6JWXSsnFJdP3lMY5wOKdllCGU=;
	b=npMXkZpDQIIuigjO8e61tlSecpzZoOWGSsrqkfLCsXKpFFagU6gO+KDjBL2R0nRLFp1C
	 BzUiHF0lo+WtIuKwheszov463aU2hrrpkDrI2nNinrwx61xRNkPB2qRSmwMLKuZHVnu5G
	 H4JhUok5tV4WOvWVdSgNfeoz7+8ceNbs2jOnZhNoaz5yP91ER4A9klQk6UsOxlGM/ORQt
	 4LveYVtex2ZBXiagh1EqxviAxQxwcaMgDzZEb2s/Fy2aJLxGYUe/+rhI3vY0g+qFK+TMJ
	 og5ONjm6A+IyBcgQ2+zTe5JdQ3Rj4aWH/alMJgrmvuxxQFf1FIcO1niwLRt5lsH7MQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zKukApnH;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75140606A682
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 10:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75140606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zKukApnH
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1784163f8f.2
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 02:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797157163; x=1797761963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ETmYbnss3EwNlKKo0K6JWXSsnFJdP3lMY5wOKdllCGU=;
        b=zKukApnHASLd2/VA/8rYpv0jh8hOzkOEfY7Rt74yDHvKuZNwk3W8AIwvH+/LP98kVH
         bGDtvOLIslpBY2dg48peNq0j0HYteq0ovJuVRPvCB0kw/xhu81J6uvXlRNaprtNRTixQ
         r1pmzOxA496ECy7A15xXt8BiNvj5hKJ/BXIDxlHmf795tdko+1EmPKY9SAtud4WhTwTd
         naPyOfMkqBEv0LEHTh/34HeYZaLcGaLi7AB0yYhJODDKdlR0Ls2V4jFdR24G8ab9O3GA
         Xm7xYxoRSnB/at8wq0GxzjkRUDO15iog+//Bh0HxuIKFg9KkWlaHKJcQ/xv4P++TRgMn
         y5FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157163; x=1797761963;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ETmYbnss3EwNlKKo0K6JWXSsnFJdP3lMY5wOKdllCGU=;
        b=mvSG3SgV0Ci2XkNDwTOKFKV/zP++NNMsLDUW8oyS0i0xdERb+NYX7cbQY8tHPm5MIE
         tRoZ+tv2nOlWSRWHLm7946VYAspu08WtgyZr+lQ0ZpZQrNU1eLTFJ6VEveL9D0TaH4/7
         IwY7VP/hbsaU2mACepWPSKqIwjq82jKnmp6Fy706YsRzcB/8lDgo7x03/vpXPZvcOE/Y
         Fex8J3FiF7wp5ysboKA0ZUbd9f3wbRoUk72WoSOaq5ur1U0d4qeFCmcwvPZbOtIEqoQF
         l6hNiKNl3Nf0NlqcxC+kJH9llixNqvmGoGB0heA4H+NIWKf9G1f4G8O7BcMze4EFLV5O
         MMSQ==
X-Forwarded-Encrypted: i=1; AL+hErFEb1RxfSTPIxqfJLVHcUtZBDDGhTpzuVymM0DLL9jpH0xDkSJ5ZRLyxm2pVCfo/7pRzhJ8vAc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xd/cMnPEpfgxsZqWcRU08U4Ep5zZpNMIJCuEkU7uFQS5+i9O3
	9PTrXgZ0QR+p1C39/kyiU9ANPmAe3X3WcnlrBPSr7OFSfcM6SKal8r2u
X-Gm-Gg: AZFdTZeLLXfEIKSfdnSdYZmVmx31CcR/li8YaDI4B9WIhHA4Y4xw7VK8h7wdqPgAWRr
	99JeismqsEb8R7XOHrmmTB+/ZZoGg3OklW49HFc9oUpdV7ltg36kT5DpaMYcLE2vkvPXDIPzirZ
	Q75Q4fmUT8eWQSjx0VHusftw10KJx1OIXGxBKlSCITiDGCHjTNoy2uEFYlUt23Ac1aqhwYfjjSE
	JcJDnxurKroB7wxYnkwHfB56sTcZ9f0XmbXlDkWOhgvQFWiwITB7sOAtQ96u4slUD6fOI7cXX+j
	m7Y8Z+qGYipgHvs1O6U6lB0+3D1Mkmc7iL3STUaPND02PCzX2dYNtgUBi3TchIgsJJPQLljbRhj
	2F1J0nix6Pw0K1+qqcSBTAxO3kQBXSPdGoWw+4ra08HkOLEOJ+kbUbEI5WKh3r0qeBoGxfofiZZ
	RP/3BjbXO5v++lvboTXu6KWyWWCOooPC5UCOjadtzw8aGgmjyio7m99kFadUw4Z9KAcl7j4DwkQ
	w9m+jJUABrITZD8raELxs7oK81ky2h9np3/jjLT4C0t2d2GhieqO42S7G+hgbJvqF/4n+dGTpWl
	D3vNehllSeswJ2tq/tF5NrksKZ7bZVv0oKtImnWvFQDzC0bMnTlw+lAfCyiMD3d0gdr+6QP7OQ=
	=
X-Received: by 2002:a05:600c:5247:b0:4bc:e426:9550 with SMTP id 5b1f17b1804b1-4bce426981fmr25372275e9.26.1797157162668;
        Sun, 13 Dec 2026 02:19:22 -0800 (PST)
Received: from zzz-VirtualBox.. ([94.243.13.237])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093e1sm2698983f8f.20.2026.12.13.02.19.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:19:22 -0800 (PST)
From: zzz4android@gmail.com
To: Zack Rusin <zack.rusin@broadcom.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Ian Forbes <ian.forbes@broadcom.com>,
	Thomas Hellstrom <thellstrom@vmware.com>,
	Sinclair Yeh <syeh@vmware.com>,
	Peter Zmanovsky <zzz4android@gmail.com>,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org,
	lvc-project@linuxtesting.org
Subject: [PATCH] drm/vmwgfx: Propagate vmw_cmdbuf_cur_flush() error in vmw_cmdbuf_idle()
Date: Sun, 13 Dec 2026 15:19:19 +0500
Message-ID: <20261213101919.4488-1-zzz4android@gmail.com>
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

From: Peter Zmanovsky <zzz4android@gmail.com>

vmw_cmdbuf_idle() flushes the current command buffer before waiting for
the command buffer manager to become idle, but the return value of
vmw_cmdbuf_cur_flush() is stored in ret and then unconditionally
overwritten by the result of wait_event_*_timeout().

With interruptible == true, vmw_cmdbuf_cur_flush() returns -ERESTARTSYS
if mutex_lock_interruptible() on man->cur_mutex is interrupted by a
signal. In that case the current command buffer is not moved to the
submitted queue, yet vmw_cmdbuf_idle() still waits on
vmw_cmdbuf_man_idle(), which does not take man->cur into account. If
the context queues happen to be empty, the manager is reported idle and
0 is returned while unsubmitted commands are still pending in man->cur,
and the interruption is never reported to the caller.

The only interruptible caller chain is the overlay ioctl:
vmw_overlay_ioctl() -> vmw_overlay_stop() -> vmw_overlay_send_stop()
-> vmw_fallback_wait() -> vmw_cmdbuf_idle(). There a spurious 0 makes
vmw_overlay_send_stop() retry the command reservation instead of
returning -ERESTARTSYS to userspace.

Return the error from vmw_cmdbuf_cur_flush() before registering the
waiter, so the waiter add/remove calls stay balanced and callers see
the interruption. Non-interruptible callers are unaffected, since
mutex_lock() cannot fail. Document the additional return value in the
kernel-doc comment.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: 3eab3d9eef65 ("drm/vmwgfx: Add command buffer support v3")
Signed-off-by: Peter Zmanovsky <zzz4android@gmail.com>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_cmdbuf.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_cmdbuf.c b/drivers/gpu/drm/vmwgfx/vmwgfx_cmdbuf.c
index f45d93e8c1c8..fbc2aa4efc89 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_cmdbuf.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_cmdbuf.c
@@ -717,7 +717,8 @@ int vmw_cmdbuf_cur_flush(struct vmw_cmdbuf_man *man,
  *
  * Wait until the command buffer manager has processed all command buffers,
  * or until a timeout occurs. If a timeout occurs, the function will return
- * -EBUSY.
+ * -EBUSY. If @interruptible is true, the function may also return
+ * -ERESTARTSYS if interrupted while flushing the current command buffer.
  */
 int vmw_cmdbuf_idle(struct vmw_cmdbuf_man *man, bool interruptible,
 		    unsigned long timeout)
@@ -725,6 +726,9 @@ int vmw_cmdbuf_idle(struct vmw_cmdbuf_man *man, bool interruptible,
 	int ret;
 
 	ret = vmw_cmdbuf_cur_flush(man, interruptible);
+	if (ret)
+		return ret;
+
 	vmw_generic_waiter_add(man->dev_priv,
 			       SVGA_IRQFLAG_COMMAND_BUFFER,
 			       &man->dev_priv->cmdbuf_waiters);
-- 
2.43.0

