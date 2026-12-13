Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138541;
	b=kdql4NCmuAjVi85RKthazmx5sr4UDGzHneCBjtsOA/kgOoJeD+gBNaRt7gJmCWKs3x8V
	 c4e7joB95GpoyNed+NTnfx61367yLE4CqIqdd8qvg4L2VQEAJJ5OToEd2Q0VR3VTXfCor
	 AuWX1H6GOFz8b20nPjS3nQcCFTCYoZbPI4tN4+b0h1e++LXoD34Yeot4/kS6THyte5iOe
	 kKNCk7prUlw6xly/Wp/m94HDXHdadQrGmM5GM4h22UVJIo+Tey8Yc6QVZrCIgPqstRmRb
	 6BYxo5RHFcT5kdpaZE7gqbuQby0Ax9b9U+NjMWzgBIMVROUJ/XW6iMtKkQuF/odVXwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/tazlx8tQ2gWY+8E+RMNcswrCzDfjGYFcPSwTxHDkTM=;
	b=NCQZsAIrLoqlwWV0Z1ejrObIUkGaOT5VnPLo2IMKUpzaumi06pLy+ftWCTy4gDRz1LzI
	 KxWvYdAp3JUxnMkv+arJHnoiZvSRaIwQWUfnvsFO3iftJ8b1N1jsdB2DZnIJFEpTfbs8X
	 aoyzqDaM/LbjtEKgQLz9iypJDCTW+AaJHbNKASX8Z3ABhKE1YmkUNkJwhJ2IxkQM0RERn
	 2vbvaoDjhb9u38KdWtcwEOU1Wa3W9xxZLY3ojAWjhB5emBj4TSDRCA09TsbGWqCf4dzs0
	 pIQ9tuj63LyJRcNzs5Ukj3tkJBZHSXshylrbgixuESzz1SI3KYTSAW6r1RYBZGeo54Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pfJqm54f;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A181C606A329
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 05:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A181C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pfJqm54f
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f402a5e13bso17165355ad.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 21:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138540; x=1797743340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/tazlx8tQ2gWY+8E+RMNcswrCzDfjGYFcPSwTxHDkTM=;
        b=pfJqm54fAYT6zWPQkL3+pIS4L74ulfbRh7FbZYBKTwSxu/VNSf27VuDylmNevv55/K
         GpzZ4KYrx6z6WorCRu0A6d2BPuAJeb1hInOz7WeKSo8paDtrBRFbQbRzo3TAZakj9LXi
         pKcqtfmP5agnVlgped3IhzAKpJ8aFIitljM/frhNXSAE0tPaC77O1T68yXA5JXHHFKij
         WBnfSzIModhomOkewHTtAstYThu0znVftaJiZSXPXJQ0MohYrM7JeuUmQ51CUXSBSRQd
         bkpwsL3DyXcXZkkGwdNU0CvGJTZI+U18G0iTPrgDpjZkBMtxguHAMHKASq5F/P5WPL//
         5irQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138540; x=1797743340;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/tazlx8tQ2gWY+8E+RMNcswrCzDfjGYFcPSwTxHDkTM=;
        b=CKotzpCJXL0HJhGuWobnxSf6CA+X3fa+kRdRYvaoEcyZ/s5aRmXLa8bUlVwsCceWWt
         Wwy7lRcQ8CpTQ+9mVVBP5CF1/G1mO1wGwVOJsr7LmnDQ+LQ/4YiWTWXu/z+B+Jg3qxD6
         skNHWQOwL+MgxbbL55JkfO1CyhlhKMgSHKOuqtxIydKyeuhM4tjrtOaGV/VLWFgm0lyq
         5dW+1f9EkxNnqTCB1uVd2y5ZIgfhC0zFUaR365fRzI4y1+3SHHxya0fvNMJyB926iNXx
         K3oshTGaVibaP04gdQDlGikmaUgm4mu58sPgt+NGA121vePPMOBS62JUhGvxcSpXu/3l
         58Kg==
X-Forwarded-Encrypted: i=1; AL+hErG3VpTeVu2yXt5Zq6d2Fgpfjy4y8pkcC03C4rCytvVDV56gjjs3yljzw/eJP6VsKlNPRh+XtqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4JsYwdnhKiDfbTE7+4njvQhVC4fNMZZfyoJ03vXacdMlJPp6t
	4WKQgOaC7ISrg1s4Kcu8IWri/RVuGwtKS2QGn1BBvRYtWNRS9xkIvQy7
X-Gm-Gg: AZFdTZdcINFgpHUZWJ9E1lDK8lZEzDKPykN8Ji2I8dM+aDQmSeC+8fedLHiE7fxVL1g
	Lqy5KnT2D9LkyZu6Om88rL582Fy0MUVeINALEz4g8OEUH5G4MQY6eSJdBJisekXDj8UJCJcmtpF
	4kqzfrkPTCKKfpfzsvQF1ay/Fr5NlmMHjfukyywHa7eLXcKjM+f3Qi/s8YLA1p92ONN8H5huoC7
	VRc7Hkxq03CJTHl7nEHc6PWgjqO0q6JFzQM8aebWg1IG0gNZ1o4B4Hvr9w/6L18O0caiMkkyLnh
	ygrAbDZV26IxaUsm8aGtSG3BDDLPJha0Xf56ssiBjaz0WOPM+AthHuLNPgWUZTFiP0Bm3TAoM4h
	YxLnvjkdK1TnBOItx5MK4508V1Sk8rQMCvq77M8wLAV0AtCe82nn78qph0eO80LCu+Rvl6LgiIT
	/3LnIj5wj/ZqlcCw/CJd2WFcYKJlOwQv0fHzo399kMQmSVnogXsi2zbNVkcr90SsqGJ18PmFys8
	qO/13os7uuG3NaLYSP7qUGXHWefABoVMgW2Lq9jEJ6jOe7lDjb49oWgFWGIF5HIz1t4Pud1xTPy
	S4q6HuXWXOxyPYPSReHaeJX1LvnLUvs450iLeKA=
X-Received: by 2002:a17:902:e88a:b0:2f0:7ba2:e9ed with SMTP id d9443c01a7336-2f4a92d843bmr22698745ad.44.1797138539749;
        Sat, 12 Dec 2026 21:08:59 -0800 (PST)
Received: from localhost ([143.92.127.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71a0esm12383715ad.51.2026.12.12.21.08.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 21:08:59 -0800 (PST)
From: "YuKun.Song" <rkun422@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Paul Durrant <paul@xen.org>
Cc: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H . Peter Anvin" <hpa@zytor.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	kvm@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+e42793f1299e53beb2ee@syzkaller.appspotmail.com,
	"YuKun.Song" <rkun422@gmail.com>
Subject: [PATCH] KVM: x86/xen: Don't use the fast path for timer delivery on PREEMPT_RT
Date: Sun, 13 Dec 2026 13:08:34 +0800
Message-ID: <20261213050834.89030-1-rkun422@gmail.com>
X-Mailer: git-send-email 2.50.1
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

The Xen timer is a hard hrtimer (HRTIMER_MODE_ABS_HARD), so
xen_timer_callback() runs in hardirq context even on PREEMPT_RT. Since
commit 77c9b9dea4fb ("KVM: x86/xen: Use fast path for Xen timer
delivery") the callback calls kvm_xen_set_evtchn_fast(), which takes
gpc->lock with read_lock_irqsave(). gpc->lock is an rwlock_t, which is a
sleeping lock on PREEMPT_RT, so arming a Xen vCPU timer is enough to
trigger:

  BUG: sleeping function called from invalid context at kernel/locking/spinlock_rt.c:248
  ...
  [ BUG: Invalid wait context ]
  swapper/0/0 is trying to lock:
   (&gpc->lock){....}-{3:3}, at: kvm_xen_set_evtchn_fast
  context-{2:2}
  Call Trace:
   <IRQ>
   rt_read_lock
   kvm_xen_set_evtchn_fast
   xen_timer_callback
   __hrtimer_run_queues
   hrtimer_interrupt

On PREEMPT_RT, treat the fast path as having returned -EWOULDBLOCK, so
the callback takes the existing deferred path: it bumps timer_pending
and kicks the vCPU, which delivers the event from
kvm_xen_inject_timer_irqs() in process context. This is what the
callback did before the commit above. The timer still expires at the
same time; only the delivery moves to the vCPU. Non-RT kernels are not
affected.

Fixes: 77c9b9dea4fb ("KVM: x86/xen: Use fast path for Xen timer delivery")
Cc: stable@vger.kernel.org
Reported-by: syzbot+e42793f1299e53beb2ee@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e42793f1299e53beb2ee
Signed-off-by: YuKun.Song <rkun422@gmail.com>
---
Tested on mainline 007722b8211f with the syzbot PREEMPT_RT config and
the syzbot C reproducer, in QEMU/KVM with nested VMX and
"-cpu host,+invtsc" (KVM refuses to load on PREEMPT_RT without a
constant TSC). Without the patch, 3 of 4 VMs hit the splat about one
second after the reproducer starts. With the patch, 4 VMs ran the
reproducer for 15 minutes each (about 22,700 runs per VM) with no splat.

 arch/x86/kvm/xen.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/xen.c b/arch/x86/kvm/xen.c
index 6aa00f746c..a623f961af 100644
--- a/arch/x86/kvm/xen.c
+++ b/arch/x86/kvm/xen.c
@@ -136,7 +136,9 @@ static enum hrtimer_restart xen_timer_callback(struct hrtimer *timer)
 	e.port = vcpu->arch.xen.timer_virq;
 	e.priority = KVM_IRQ_ROUTING_XEN_EVTCHN_PRIO_2LEVEL;
 
-	rc = kvm_xen_set_evtchn_fast(&e, vcpu->kvm);
+	/* gpc->lock is a sleeping lock on PREEMPT_RT; defer to the vCPU. */
+	rc = IS_ENABLED(CONFIG_PREEMPT_RT) ? -EWOULDBLOCK :
+	     kvm_xen_set_evtchn_fast(&e, vcpu->kvm);
 	if (rc != -EWOULDBLOCK) {
 		vcpu->arch.xen.timer_expires = 0;
 		return HRTIMER_NORESTART;
-- 
2.31.1

