Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796631831;
	b=y3igE4Madyz7OUUTu7QrDMWloVjWWwG/qqwnWAiEXA4Z25zoakDEw1VgYExW91b0BTXx
	 M9d4vTz6gX1/rOwNfaW2NSKIwfkliRTwUG7ct6Gbejjtri4+8XSLFCnOFUAZNjCxp2ye7
	 c+yyYrw5ZATzZIvvbCUI3vM+t2kKMy6vQ66g9s6znzygGO3KSaQhO6jbOzbR2B/a6rFZx
	 8vb81u05iiWaNxBAGf7pNZHnVmDTJLoE1ScPot2ShwFF7hN5DAjQCffA8GyrbahOrHPmU
	 i73s3MT51NcpxbibRPqpQ2sM7y/VmCk5Shv07xJ1Yq9oJHxa0u3we/NGDTqCfLKtaIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631831;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=avuI7ocB8izpliaYMP8+opRjpUW0MbMCczD2BR3q9NU=;
	b=ZkI7a2NJFCOaZ1elvURP+MaCyeSO0wE/5ZTZYooPJIckRXALLoHBtdZixiKc0HNyxu4q
	 eouMW5rWmoROtB+n9oj9OAQPTZ4Fwq0dkixKeggVJeulxcTOD9DNuUOZ+JQ9n3nRcjkam
	 Xzn4JpbA9/hO2WSSnIUocsTMmKVA8piQskURd41VZ3ODg6gwBnpU9q2gGevPyMibWFnsh
	 Dxvanr722tES3gWcx5Y7qAvFwCLezZMlmWVwqz3RmrThQH45ZInTSidBzBjyG9nm+Y7tE
	 pbotX+g4tVJ8as2YQqMShxcehCoRexEU/HFJH0mbXCmFKF6N18tQj+TYlt+PToNQcVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgRJqvc1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35359606A31D;
	Mon,  7 Dec 2026 08:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgRJqvc1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796631830;
	b=WNPZgW8HF3FEX6anfKVcym0HX8RQXVTUlK4Ch1hzMAa/UYMY4DCZJuBHWkF/BkMWVHro
	 i0CIG1XKinz7v9yP8KsOXPVjxNVntYUDXQtZtME6iAOO+XxEK4fT2zgIJeuunMj0GvwPv
	 Vr3UYI3wYxHKI68r/YdHTOfqTUQs17o3mmWCFZVJ3rqE2x4j/XA9bjVJEFQ0e+vla9yRJ
	 3WNoi19GeHN85lq+b0CU6fnnlNnINIEEPJ5kadC6YjQQd/lvmdd0nxeoMGULfS4mJoM6t
	 BN67jND6hqjldDCBtMh7XjhCZS0ovxbaSyHHwrDOjZPdxy5xdJZZEAHAA5GnHkliXkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796631830;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=avuI7ocB8izpliaYMP8+opRjpUW0MbMCczD2BR3q9NU=;
	b=vI3dii5OxBjXcHv3wUHIfY8Uh90V+gQPFTMLB8cJXTDUQwGXl9nU6x4XxAnzUtjlsAlX
	 UBZDhvcggravsJKm5mxIgAouTu2+4lPU8td4GEKQe7LOrhbXG7S8F4mY5qWJrgb4hVawy
	 Qwv3ChczhkrQVc8V4yNZs6OMYVROh8oDKIqw28zPUzfXzNIkF0PA/l7mTjLJZ5wcPmwnC
	 O/cnp1D+wX1SeIlgKFCTKgmkMONTYRdeMnYuWqwK3Lwoghz0reU8froIDYQ9O6bfqsIOm
	 ZQjZA1Yff3+p2014OjwUUfLdjg3A5dWpGQDn/kcX5fQeA6UmhTOdFoe8/L3b/3AXL4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D3281F00936;
	Mon,  7 Dec 2026 08:23:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796631830;
	bh=avuI7ocB8izpliaYMP8+opRjpUW0MbMCczD2BR3q9NU=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=XgRJqvc105DmD/V6I5+RksKpCqk5zJYK5BnSCuTbWbrpQEUP/NSxyZIAT2A9daLM3
	 NLvpo1clpQ9dC3BF+uALda9g1bdhUFX7JJajguuKci6c0aiVeloDJvxURJ/6Bi6IAq
	 RE+FNXMBOc601xg1ufYOcQBb68Yh602yYa+92YoyaQtXg6GBsuTwABqrtlEEgEtDBB
	 IyiDCFIm6w5H3rw+Z50CQ0DQl3NcBZvyXkFucWFthyHjTTfthrih7YGSXLxskLLFUB
	 k3vYWOmX31voEC0e2YwBo0j2uZzQ3m+VRvKmbPzC0aD6a9FM8swFDoL+32qQgqq5zp
	 /NcmuXpIF+4Wg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5FEEA50BA8;
	Mon,  7 Dec 2026 08:23:49 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: nkapron@google.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH] usb: gadget: f_uac1_legacy: fix playback_work and endpoint
 teardown races
Date: Mon, 07 Dec 2026 16:23:45 +0800
Message-ID: <20261207082345.513-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796631825; l=7911;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=fkFmfPjfz+wV9X8LP5Lr2a5SNgZW5CmWw2KRSiOle1U=;
 b=CJada/3J6ni8Latp5TGEwcPytMQRdrnEH4Ak8lxbirfhWaOiUkqQVQFlQyrbFE+BHJOK8ZJf9
 KPIvscNLT62ClqVAVoZXOChynVk+mLN7hElrm5iSr6/6MQAX4WRmvby
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

drivers/usb/gadget/function/f_uac1_legacy.c has several lifecycle and
locking bugs around playback_work, out_ep, and copy_buf:

1. f_audio_free() calls gaudio_cleanup(&audio->card) and kfree(audio)
   without ever cancelling audio->playback_work, and f_audio_unbind()
   never cancels playback_work or disables audio->out_ep either. If
   playback_work is pending or running on system_wq during unbind/free,
   f_audio_playback_work() accesses freed audio->lock / audio->play_queue
   and the already-closed ALSA card in u_audio_playback(). Any remaining
   f_audio_buf entries in play_queue or copy_buf are also leaked.

2. f_audio_disable() is an empty stub and never calls
   usb_ep_disable(audio->out_ep), leaving queued OUT requests active on
   disconnect or configuration reset. When requests do complete with a
   non-zero status (e.g. -ESHUTDOWN), f_audio_complete() never frees
   req->buf or the usb_request allocated in f_audio_set_alt().

3. In f_audio_set_alt() for alt == 0, copy_buf is added to
   audio->play_queue without holding audio->lock, without disabling
   out_ep, and without clearing audio->copy_buf = NULL. A second
   set_alt(alt=0) re-queues the same copy_buf onto play_queue (causing
   list corruption and double-free once f_audio_playback_work() frees
   it). Likewise, a repeated set_alt(alt=1) re-enables an already-active
   out_ep and overwrites audio->copy_buf.

4. f_audio_out_ep_complete() runs in USB completion context (with IRQs
   potentially disabled) but uses spin_lock_irq()/spin_unlock_irq()
   instead of spin_lock_irqsave()/spin_unlock_irqrestore(), and leaves
   audio->copy_buf pointing to the queued buffer if f_audio_buffer_alloc()
   subsequently fails.

Fix these issues by:
- Using spin_lock_irqsave()/spin_unlock_irqrestore() and clearing
  audio->copy_buf = NULL under audio->lock whenever copy_buf is moved
  onto play_queue.
- Disabling audio->out_ep in f_audio_disable(), f_audio_unbind(), and
  f_audio_set_alt(), and freeing OUT requests in f_audio_complete() on
  non-zero completion status.
- Cancelling audio->playback_work with cancel_work_sync() and draining
  any remaining play_queue/copy_buf buffers in f_audio_unbind() and
  f_audio_free() before gaudio_cleanup() and kfree(audio).

Tested in QEMU KVM with KASAN, LOCKDEP, and DEBUG_OBJECTS_WORK enabled
using usbip-vudc + vhci_hcd + snd-dummy + g_audio: 24 cycles across
three suites (repeated alt=1/alt=0/alt=0 transitions scheduling
playback_work, immediate disconnect and module unload with playback_work
pending, and disconnect/unload while out_ep is active with queued
requests), all passing with zero KASAN, ODEBUG, or Lockdep warnings.

Fixes: c6994e6f067c ("USB: gadget: add USB Audio Gadget driver")
Fixes: 8778eb0927dd ("usb: gadget: function: fix missing spinlock in f_uac1_legacy")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/usb/gadget/function/f_uac1_legacy.c | 78 ++++++++++++++++++---
 1 file changed, 69 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/gadget/function/f_uac1_legacy.c b/drivers/usb/gadget/function/f_uac1_legacy.c
index 111111111111..222222222222 100644
--- a/drivers/usb/gadget/function/f_uac1_legacy.c
+++ b/drivers/usb/gadget/function/f_uac1_legacy.c
@@ -318,12 +318,34 @@ static void f_audio_playback_work(struct work_struct *data)
 	f_audio_buffer_free(play_buf);
 }
 
+static void f_audio_free_playback_buffers(struct f_audio *audio)
+{
+	struct f_audio_buf *play_buf, *tmp;
+	struct f_audio_buf *copy_buf;
+	unsigned long flags;
+	LIST_HEAD(to_free);
+
+	spin_lock_irqsave(&audio->lock, flags);
+	list_splice_init(&audio->play_queue, &to_free);
+	copy_buf = audio->copy_buf;
+	audio->copy_buf = NULL;
+	spin_unlock_irqrestore(&audio->lock, flags);
+
+	list_for_each_entry_safe(play_buf, tmp, &to_free, list) {
+		list_del(&play_buf->list);
+		f_audio_buffer_free(play_buf);
+	}
+	if (copy_buf)
+		f_audio_buffer_free(copy_buf);
+}
+
 static int f_audio_out_ep_complete(struct usb_ep *ep, struct usb_request *req)
 {
 	struct f_audio *audio = req->context;
 	struct usb_composite_dev *cdev = audio->card.func.config->cdev;
 	struct f_audio_buf *copy_buf = audio->copy_buf;
 	struct f_uac1_legacy_opts *opts;
+	unsigned long flags;
 	int audio_buf_size;
 	int err;
 
@@ -336,9 +358,10 @@ static int f_audio_out_ep_complete(struct usb_ep *ep, struct usb_request *req)
 
 	/* Copy buffer is full, add it to the play_queue */
 	if (audio_buf_size - copy_buf->actual < req->actual) {
-		spin_lock_irq(&audio->lock);
+		spin_lock_irqsave(&audio->lock, flags);
 		list_add_tail(&copy_buf->list, &audio->play_queue);
-		spin_unlock_irq(&audio->lock);
+		audio->copy_buf = NULL;
+		spin_unlock_irqrestore(&audio->lock, flags);
 		schedule_work(&audio->playback_work);
 		copy_buf = f_audio_buffer_alloc(audio_buf_size);
 		if (IS_ERR(copy_buf))
@@ -404,6 +427,10 @@ static void f_audio_complete(struct usb_ep *ep, struct usb_request *req)
 		}
 		break;
 	default:
+		if (ep == out_ep) {
+			kfree(req->buf);
+			usb_ep_free_request(ep, req);
+		}
 		break;
 	}
 }
@@ -630,14 +657,24 @@ static int f_audio_set_alt(struct usb_function *f, unsigned intf, unsigned alt)
 		return 0;
 	} else if (intf == audio->as_intf) {
 		if (alt == 1) {
+			if (audio->as_alt) {
+				usb_ep_disable(out_ep);
+				audio->as_alt = 0;
+			}
 			err = config_ep_by_speed(cdev->gadget, f, out_ep);
 			if (err)
 				return err;
 
-			usb_ep_enable(out_ep);
-			audio->copy_buf = f_audio_buffer_alloc(audio_buf_size);
-			if (IS_ERR(audio->copy_buf))
-				return -ENOMEM;
+			if (!audio->copy_buf) {
+				audio->copy_buf = f_audio_buffer_alloc(audio_buf_size);
+				if (IS_ERR(audio->copy_buf)) {
+					audio->copy_buf = NULL;
+					return -ENOMEM;
+				}
+			}
+			err = usb_ep_enable(out_ep);
+			if (err)
+				return err;
 
 			/*
 			 * allocate a bunch of read buffers
@@ -666,12 +703,20 @@ static int f_audio_set_alt(struct usb_function *f, unsigned intf, unsigned alt)
 			}
 
 		} else {
-			struct f_audio_buf *copy_buf = audio->copy_buf;
-			if (copy_buf) {
+			struct f_audio_buf *copy_buf;
+			unsigned long flags;
+
+			if (audio->as_alt)
+				usb_ep_disable(out_ep);
+			spin_lock_irqsave(&audio->lock, flags);
+			copy_buf = audio->copy_buf;
+			audio->copy_buf = NULL;
+			if (copy_buf)
 				list_add_tail(&copy_buf->list,
-						&audio->play_queue);
+					      &audio->play_queue);
+			spin_unlock_irqrestore(&audio->lock, flags);
+			if (copy_buf)
 				schedule_work(&audio->playback_work);
-			}
 		}
 		audio->as_alt = alt;
 	}
@@ -697,7 +742,12 @@ static int f_audio_get_alt(struct usb_function *f, unsigned intf)
 
 static void f_audio_disable(struct usb_function *f)
 {
-	return;
+	struct f_audio *audio = func_to_audio(f);
+
+	if (audio->out_ep && audio->as_alt) {
+		usb_ep_disable(audio->out_ep);
+		audio->as_alt = 0;
+	}
 }
 
 /*-------------------------------------------------------------------------*/
@@ -943,6 +993,8 @@ static void f_audio_free(struct usb_function *f)
 	struct f_audio *audio = func_to_audio(f);
 	struct f_uac1_legacy_opts *opts;
 
+	cancel_work_sync(&audio->playback_work);
+	f_audio_free_playback_buffers(audio);
 	gaudio_cleanup(&audio->card);
 	opts = container_of(f->fi, struct f_uac1_legacy_opts, func_inst);
 	kfree(audio);
@@ -953,6 +1005,14 @@ static void f_audio_free(struct usb_function *f)
 
 static void f_audio_unbind(struct usb_configuration *c, struct usb_function *f)
 {
+	struct f_audio *audio = func_to_audio(f);
+
+	if (audio->out_ep && audio->as_alt) {
+		usb_ep_disable(audio->out_ep);
+		audio->as_alt = 0;
+	}
+	cancel_work_sync(&audio->playback_work);
+	f_audio_free_playback_buffers(audio);
 	usb_free_all_descriptors(f);
 }
 
-- 
2.43.0


