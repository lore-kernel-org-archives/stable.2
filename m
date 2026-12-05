Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442151;
	b=rUNyObKH/Ucncju5evNRRcxSRydc9QbBSQCFJvmJIYaleClIRq8FR/XLl1J7++7bDa90
	 De/NgC1H7Fatx7wghiWO9gk3kKglVb+5Gm57RVB3pJ2w3ZLcauBiPYPqQJ6wOyeC0fg/A
	 QEmYaElN9IsYs7PvgbJA45QTUlOqNjNzKdGY+g02Zh5T3UuPfg+eC26t5C1jgsQivP0bG
	 hw0J8ziMLDIlln76M4TUc+HWbHyX+L2OAG6Xwubb5rjqRa7eh0BpIAQyhjQW6rHeWF5dR
	 Nw/0mUHSjNr21WYNQcAVWeVtqJ7BdLK1yWA2YxxAaaD6Xd/s9OUw/B37DPnUEEtsYUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Majshw+4FBK2K91NabZlXWYMV+elZ+Mj1G248awohxQ=;
	b=QzT7tmbF/xXkSYrqYr+3yGfLND8C0/avQTBgby6H8wK0kHE10XPxOKr936PCjOHxbh9z
	 0x2xnGGSoZyaOBRvvoBgouzmH2NTo2keGcI/U6G/HXLOJFiz1O8exZofSrIbMULQXaXdE
	 Abcf0ykmhBLKuSMzV1Qv7h8knvaB8nR/Kyp90utqjP7t+bF4OeB11C9KVreaRD+JpSKP4
	 N/GeYcZgUkh4s+7wtgGwOy5PH9sflv4oqJLb0HgJhkddcSaWL2iBgvtd7Gve+hfKpDtgb
	 hv2Mui0EpeAydpIEinFyvjoYS9m4MIuZ3jamt+qYMKQjlTYdiRMsdz31AHtSngtV8Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VX450/g0";
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9234606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 03:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9234606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VX450/g0
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4f4095a7aso13631537b3.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 19:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442150; x=1797046950; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Majshw+4FBK2K91NabZlXWYMV+elZ+Mj1G248awohxQ=;
        b=VX450/g0s8n6rogY0Of8NFbdi1zV093leIzuNB2qwF3x8YZbj7dxT+URSXRD1S2P2i
         DbLcNpIFWnHHSTIC9Ina0C/UHNzv8fs7EnFB7in7PZdNogMbxmFwpiqBW6hUel0F6nJd
         DX8sRVho2iVpo3ZxvX8YlqG4kL4q1Fn+O6i6hmZY21Soz2PslVpxvH/cyHN6MS21mIft
         db4jZn+/z3L8Uf24J1rw+ZkDP8VY0Vl8Pa4PKUTlZSYGgQnEnnKwYqWo6sJgX8/kqTY6
         cMYNROFz/Wb6CSTgn6aqw2jXCeI2m7Oqu8LjEnAxYiXteXDUrHdeY0t4Zy/6pwPgrKgR
         50dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442150; x=1797046950;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Majshw+4FBK2K91NabZlXWYMV+elZ+Mj1G248awohxQ=;
        b=tMHZ/aJ8pUFIWWclTUgi/yb6DQX6INEo7nIF8WS145nDSBUmUG9hlR0nJCkPcsSf9X
         mxoT5TnabTUvfWSskhFLRyBjrhdXfcVOHm3dOQVHL43yUt6Zo1jtVWmBVyo4dVq2/Fh9
         Eu4zV8uDZQnhIkI8j0QIct4UyE+sB/lC52cqaEZUV2qIVljXFIAc1MVI8RQF36SmEq9C
         I122yXrZf4P5RMdupuSzCADI3/f8xKXKF0j65pigE2rMlN+yNOZCFgDq2ClKEVvMF/6G
         nk+q7OHoOkxDPDcZpByLOSEDRPb1ihH386HMgaLiAwh8RcWojD0QvMo0QRZqvBMYnpM3
         o9Hw==
X-Forwarded-Encrypted: i=1; AL+hErHPfy5gTiqLqPWLIWYxB7FbbF94PYuzJV1NBL6F6oQz9lZiPUxcfUqLKZGy6zzzP13wtzgUYkI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1pwvvkDnFRm/d0YzqgKZxIGxVll82MFHaJI93XOv9n0BWsrJ4
	KdzgDB+ciexnW/gZzDAGo8LVe/Q6aZ9WlmBeojL7egckZQN51AZV1uBD
X-Gm-Gg: AZFdTZdtu+/jYQZ+S8WgoWsDid+M0cNBq/pUIrx8NmZz9BOfbCWiPBH3RDSZr4twdsi
	0Fx0v8CiBP5/VcKJ4on66Lvto+qr7rv2UGB2V80syFyl0XJa63eqTcWAeHgxKUarQYHTI68/wyK
	IcMq4LdAmDt7oOHxu3mJsNcVS8RtVgC8Qv09Odp2A+OOS2/CwB8BAyZLD/SbWnfyBLhZrJ55KP3
	w1OZklIZTB1BGzI+52esRWA9yKq5qE2njuoMIQQLCsgWKKDLJdZ141UorUZ/KH33e4nEJHPuxCK
	gAP7ncmyx7Dg8m3fjmIAHq857iTwAmwL4W61cG7+S5DICJPZBAIFDcv6DYjsAiVgmfgt3bsYADA
	+qixr1HommBv8aHxTe2UNZF6SiE/c6gbXATkLpDWRaipaghIkku8lZoNaMfKCiICztSFxajJQrK
	dx9sVkNvQQQv5wT5r/tA1iX3fVOW2BaXEhEmfXs5NeEfLhvpXMeMjgII7wecC3atnc5EGIRgnTJ
	+ol0JLgyRf8jgR5XCorovgaOb2h5Hi7w+UpiPGDVEkx9J2dStaWOLFUxS1njFLHufovj09eVgqL
	rfFiBfdX5r2pBKFn3FR0SKh+qKG4dQg5a2J3LQgrZLlMTaDH0WBl+T1QkzX480d+fWQGw8UZcw7
	Z3/Cm4y8yzMcMugRRg/bIu2V+Oke5BE5wu4bwWssepAuKCswWPBvE5WFLay2QpjCvjtK9Zh9XIy
	6qNlNRO0PUGuCueozYMjNkcnTPI/Y9NUQ6BsQZqBM=
X-Received: by 2002:a05:690c:3512:b0:8b3:549:b07f with SMTP id 00721157ae682-8b660661318mr25153147b3.18.1796442150020;
        Fri, 04 Dec 2026 19:42:30 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660866904sm18668787b3.15.2026.12.04.19.42.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:42:28 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Fri, 04 Dec 2026 22:42:16 -0500
Subject: [PATCH 5/5] parisc: Don't sleep with pdc_lock held when taking
 down a CPU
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-parisc-lockdep-fixes-v1-5-6b0cdd3ead82@gmail.com>
References: <20261204-parisc-lockdep-fixes-v1-0-6b0cdd3ead82@gmail.com>
In-Reply-To: <20261204-parisc-lockdep-fixes-v1-0-6b0cdd3ead82@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, John David Anglin <dave.anglin@bell.net>, 
 stable@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2495; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=e4uxixiKWZi9El0YdTkDUVjHCqjDTeNjgav3XlK27wM=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKFO0Qas+dtPRs352btnFt6nzTXKZlnHv8UvXfz1Gf/1
 m+Ie3y8uuMjC4MYF8NMMUWWuPWKLLPadiz1OS39C2YOKxPIEGmRBgYgYGHgy03MKzXSMdIz1TbU
 MwQydIziIXJ6DBqZxcWlqUW6aQVFDnn5JYklmfl5xXr5Bal5BekFemmZaSUZGflFxalAI/TyUkt
 MXR3djAwNTCwdLcycLBxNTZydnQyd3BwdnV2djCzNTQycLR1NXC3NGbg4BWCucdZjZJj/3Ujs5f
 YZfJcSqmx85kr1eP1ffY4tPfNNL4/3PlGlN5MZ/vC0Zcw03bbQ884rjexj1zzicnSusdw/L/yuS
 eevxq+tbfwA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

The firmware may need up to 8 seconds to move a CPU into the
rendezvous state, and no other PDC calls may be made meanwhile. So
__cpu_die() takes pdc_lock and arch_cpuhp_cleanup_dead_cpu() releases
it after waiting with schedule_timeout(). pdc_lock is a spinlock, so
this sleeps in atomic context, and when the task migrates while asleep
the lock is released on a different CPU than the one whose preempt
count it raised:

  BUG: scheduling while atomic: cr16-hp.sh/1660/0x00000002
  ...
  Preemption disabled at:
  pdc_cpu_rendezvous_lock+0x38/0x4c
  ...
  Backtrace:
   ...
   schedule_timeout+0xd8/0x240
   arch_cpuhp_cleanup_dead_cpu+0xc0/0xf4
   takedown_cpu+0x2a4/0x3f0
   cpuhp_invoke_callback+0x208/0x3d8
   __cpuhp_invoke_callback_range+0xbc/0x19c
   _cpu_down.constprop.0+0x368/0x5dc
   cpu_device_down+0x90/0xe8
   cpu_subsys_offline+0x30/0x44
   device_offline+0x1a8/0x334
   online_store+0xb4/0x274
   ...

  DEBUG_LOCKS_WARN_ON(pc - uval > pc)
  WARNING: kernel/sched/core.c:6092 at preempt_count_sub+0xd0/0x15c, CPU#0: cr16-hp.sh/1660
  ...
  Backtrace:
   _raw_spin_unlock+0x94/0xec
   pdc_cpu_rendezvous_unlock+0x38/0x4c
   arch_cpuhp_cleanup_dead_cpu+0xe0/0xf4
   takedown_cpu+0x2a4/0x3f0
   ...

The second warning turns lockdep off. On a C8000 that ran CPU hotplug
in a loop, the machine later hung in smp_call_function_many_cond().

Busy-wait with mdelay() instead. It keeps one CPU busy for the 8
seconds (2 on 32-bit) given to the firmware, but any other CPU
wanting PDC already has to spin on pdc_lock for that long.

Fixes: 88b3aac6228b ("parisc: Implement __cpu_die() and __cpu_disable() for CPU hotplugging")
Cc: stable@vger.kernel.org # v5.18+
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 arch/parisc/kernel/smp.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/arch/parisc/kernel/smp.c b/arch/parisc/kernel/smp.c
index a7c67032389b..2fbe4b96e96a 100644
--- a/arch/parisc/kernel/smp.c
+++ b/arch/parisc/kernel/smp.c
@@ -493,9 +493,8 @@ void arch_cpuhp_cleanup_dead_cpu(unsigned int cpu)
 {
 	pr_info("CPU%u: is shutting down\n", cpu);
 
-	/* set task's state to interruptible sleep */
-	set_current_state(TASK_INTERRUPTIBLE);
-	schedule_timeout((IS_ENABLED(CONFIG_64BIT) ? 8:2) * HZ);
+	/* pdc_lock is held, so wait for the rendezvous without sleeping */
+	mdelay((IS_ENABLED(CONFIG_64BIT) ? 8 : 2) * MSEC_PER_SEC);
 
 	pdc_cpu_rendezvous_unlock();
 }

-- 
2.56.1

