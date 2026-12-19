Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704056;
	b=xCv9bgzhL+qX5cEqnrYCX89RMz+k+h6Apa3dQJLo2rqEzQVmtBsQ+2dI6wVGNc9D1Sxp
	 Db9J5SVkhTws/OIDY60FN/3EPdi9vU5jy9UMiwsguTJCa8FWzRLzPSFYA/0bq4Obc8Z7d
	 MvPG356ZWhG6t/c83dFO7lLfBEqcZWL67n2l3tX+2KAWm4k/87Pmgw2KjkIueVsl/+V4I
	 u4opIK9bCTstb6DauTgUECkIcjO6Kq+3pkjsVkoIrLsNXXEUQ1R5LA84IXdiorMk1EgeM
	 jZSGKNQ1U6u92u17JIz0miXg9TwlSYACOJqD7BoHXpE2mijCI6tCoLEjNy9+ByxSq0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tFGDzy6Z4gXkX2hd29sFF5H+u6038Kn0nInyIbElmBQ=;
	b=Avo7wOIt03pV3sqoqmsHN1AOh3kfnIqz6d0oQbfzt1awZKjlwhBnQyW8e6dciNu00ZbV
	 s+p8xq68IkbPB48fEMAmyIZniP3loegGXlare5fN0aC7f4ywYIkWCk0nDvWc1WgfpK7IG
	 wQ1SRNcO62B/jANwP8MQ6llsGM0TOYgTKSPy6a0bu9c4OQJaTOXXN2PcWosX95bBpZe0m
	 YW3asuXu/hjZrLTBLutqKp7wUZ13t+zSEhcYycawYMUWdOl5DpBCphwVoysNA2phoRk8a
	 7BUyL32K/WHdTY1C/ik6GFRQ9nADqPvUI8zohG7YZy5hYPd/0R5G/KeCQ7NXz6rEneg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZjGz068k;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33F3606A333
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 18:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E33F3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZjGz068k
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so5583037eec.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 10:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704055; x=1798308855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tFGDzy6Z4gXkX2hd29sFF5H+u6038Kn0nInyIbElmBQ=;
        b=ZjGz068kZiqZvL8vp66LretLJfehF9co2cIcXK+Zy6YlblGiS2uZkyuh6/W1P7s+H6
         SrK5ol7CaXT4f8q+ipOdEVWGmJkDmfNUBCdsjQ6hK4E7Qlh1R0HpWDDFWoNhz1XXH2ZK
         /55jBS+nnJK7CMjv2g9j4teuY49p0mnsQbcpTnbVKiCaTDQLoasFUmpu2MWwvB2TThpD
         WOvqZ3vGndex1+/17HDjiIvuzFgWmdbGklb4Ed+LSrysVeifMK9U+MGnRQ5+TIoHMW3u
         wtJTCf5+W0f9uwpudC5ZGU+xlDmnHVVcXOKUjgo45mXFKRfnFhBFg5oLNY899iUiwRJ6
         Oi8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704055; x=1798308855;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tFGDzy6Z4gXkX2hd29sFF5H+u6038Kn0nInyIbElmBQ=;
        b=ZBwI9iA8+8g6L33tbkwg9YgXdMPi2Cf+OB8CHpEhA/8jJ+FU1Qq7w37jqjCTeQP7pY
         WbqN6kwXU+2j4mkB9WuycFU4G4hjwTBFMZQbTrnSPTgNw6vHbL9zSaTXgNsD21SOH00D
         x7TghbEIiFF+S1U9Bf/a/Xl8NaLbENoRSITaG6eDNKk3fsjMHXQN1jG+fkDJQaUbEZ8f
         85RvqaxJ/e2Fh4OkNPP1v6ci93rDdbytpJuHyKOpbZMYmxHwJIlQlqO1+l2OzyqnVL01
         QoHrkETbPLhQTa+uP+uvL9rC71CG/vEhcbPpkIbrPRrtdhxC/Osvmk/YRk+u6nlokQFp
         Ljiw==
X-Forwarded-Encrypted: i=1; AL+hErGvYQVJUalL4lk0eO6tUjune4daLv47/9yJvuSjhjV5pBnGRPVC6wbyXNp1D5nkO3KOJ6oqknc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNu/GI6t6z94BWNU16w7Bi2KVLmq7Gdjk34slllbjUbV9ofyGc
	mjZ8Qbkn3byAZml8Zn5uGh2TL9m3Tm18R9tI9BtQZ9fR6mSA9wt+9fDKzw8bmg==
X-Gm-Gg: AZFdTZcvU/3nwbFbb0TEvBPRsC99cK+pLr/nntJl7yJKu9hV+6A3L5AgaA5LTa13vfF
	puiVUFsnH2hxNtlKyzGyT7DNmCAwXQ4FXfvnes+Uh2BaEbZyQ2Uuh2TLmNFy6kz6PkOPrgDPGpP
	PpJVMHGVBkELDlmFXd1Smj2jxvxSCY5OYqwfz1TRYtoRycrxEBHvxO+gakDstgojJS5DyqUQvCL
	beKdlim23GR0EJ5wtHc04GTTfOupbBWgchl/TOw0RV3fdEcxOMnRe4Cc69R2IIIDmLCG0K6ScKj
	wcnicq+goz+qZtYjQKuChIyhMYyVa3uhQ/nkMBzmBl3EsNGxS+VHiAsCLnWDwkCAX0WoTlthN5Z
	RxVQzs1sV14EW6Vq2+jIS2EFmisrT/zDotUpcHcRS+Y6kCrinX2qW8c9zcwBB1umsm+TGZV6vlB
	Zspqf/U+1puEPViU+qLBFRHXNI0hNasCsyaGI6m+j9i5AiQu+nRRPJ/tiyxF3qRn39M3Y0Z4/Jh
	nR4/4uB46ladRbHqK2OBEA64fuEPp+JzElGInnfvdGd3EodcsZl2cVIzF2rXySJAFlHOhamQ5TT
	2ZauIxdRJYQnV23fIpEmgKaZyOvkNBml6D5SZzIiOSfXX1RskveWPpzDeJoLYQ==
X-Received: by 2002:a05:7301:408c:b0:36a:12c1:3adb with SMTP id 5a478bee46e88-38a9a3a54b6mr3371454eec.20.1797704054774;
        Sat, 19 Dec 2026 10:14:14 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm9803139eec.24.2026.12.19.10.14.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:14:14 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neill Kapron <nkapron@google.com>,
	linux-usb@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH] usb: gadget: f_eem: don't sleep from the echo-command allocations
Date: Sat, 19 Dec 2026 18:14:08 +0000
Message-ID: <20261219181408.349083-1-vineet789thakran@gmail.com>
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

eem_unwrap() handles an EEM echo command by allocating a request
buffer and a completion context with GFP_KERNEL, then queuing the
echo response. It is called from rx_complete(), which the OUT
endpoint's completion handler calls under dev->lock taken with
spin_lock_irqsave(), so both allocations run with IRQs disabled, and
on dummy_hcd also from the hrtimer softirq.

A host that sends an EEM echo command therefore reaches a GFP_KERNEL
allocation with IRQs off. Every other allocation in this function is
already GFP_ATOMIC: usb_ep_alloc_request() for the same req, and
usb_ep_queue() for the same transfer. Use GFP_ATOMIC for the two that
were missed.

Fixes: 4249d6fbc10f ("usb: gadget: eem: fix echo command packet response issue")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Reproduced and tested in QEMU (arm64, KASAN, lockdep, CONFIG_DEBUG_ATOMIC_SLEEP),
    next-20261211 base, dummy_hcd + configfs eem.0 function. Host side: usbfs
    USBDEVFS_SUBMITURB on the data OUT endpoint with a crafted 2-byte EEM echo
    command header (bit15 set, bmEEMCmd=0, length=4) plus a 4-byte payload. The
    network interface (usb0) is brought up first so u_ether has OUT requests
    queued to receive it.
    
    1. The bug exists (unpatched kernel):
       - 3 runs out of 3: "BUG: sleeping function called from invalid context",
         in_atomic(): 1, irqs_disabled(): 1, in __kmalloc_noprof, called from:
           eem_unwrap <- rx_complete <- usb_gadget_giveback_request <-
           dummy_timer <- hrtimer_run_softirq <- handle_softirqs
       - lockdep also reports the same spot as "inconsistent lock state"
         (fs_reclaim taken with hardirqs disabled), same call chain.
       - the kernel does not crash; it continues and the host-side URB still
         completes (the echo response is still sent).
    
    2. Root cause (confirmed by the trace and the code):
       rx_complete() in u_ether.c calls port->unwrap() (eem_unwrap) inside
       spin_lock_irqsave(&dev->lock, flags), so eem_unwrap() always runs with
       IRQs disabled, and on dummy_hcd additionally from a softirq. Its echo
       branch calls kmalloc(skb2->len, GFP_KERNEL) for req->buf and
       kmalloc_obj(*ctx) (GFP_KERNEL by default) for the completion context,
       while the other three allocations in the same branch
       (usb_ep_alloc_request(), skb_clone(), usb_ep_queue()) already use
       GFP_ATOMIC. 4249d6fbc10f added the two GFP_KERNEL calls when it switched
       the echo response to its own request and buffer.
    
    3. The bug is fixed (patched kernel):
       - 3 runs out of 3: no BUG, no lockdep warning; the echo command is still
         queued and the host-side URB still completes with status 0 (confirmed
         with eem-test's own report: "status=0 actual=6").
    
    Not covered: real hardware (only dummy_hcd); whether an allocation failure
    under real memory pressure is handled correctly in this path (unchanged by
    this patch, each kmalloc/kmalloc_obj failure already unwinds and drops the
    echo response, same as before).

 drivers/usb/gadget/function/f_eem.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/f_eem.c b/drivers/usb/gadget/function/f_eem.c
index aec8c89fb122d..06cba6a1ea14f 100644
--- a/drivers/usb/gadget/function/f_eem.c
+++ b/drivers/usb/gadget/function/f_eem.c
@@ -450,14 +450,14 @@ static int eem_unwrap(struct gether *port,
 					goto next;
 				}
 
-				req->buf = kmalloc(skb2->len, GFP_KERNEL);
+				req->buf = kmalloc(skb2->len, GFP_ATOMIC);
 				if (!req->buf) {
 					usb_ep_free_request(ep, req);
 					dev_kfree_skb_any(skb2);
 					goto next;
 				}
 
-				ctx = kmalloc_obj(*ctx);
+				ctx = kmalloc_obj(*ctx, GFP_ATOMIC);
 				if (!ctx) {
 					kfree(req->buf);
 					usb_ep_free_request(ep, req);
-- 
2.43.0

