Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695136;
	b=zmNWPKDqLXM+wqkFzkW30mki1gJPhBh/DUqvSTAr7FVQ9FeIFJ5AngIug5iJ8v0gDosu
	 6g6Ia05dVmeB9v9jsw+ExQJg3s5q07yPsp0H1Hc2xbIEOHWKpyFhxgp9uwKoVBd1O0TxX
	 ssvb1I9Oto4i89lhGvJEYeX1pWUEKBVIHcVQRPxwy10uclt92o+KKiQVZP4VwLxRblpwJ
	 6/UuPuHajjEDl8uo4MryAbuC9f8Jr1qsCSnYWiHz0TxTFQhuxZyK7ReOaMAFoXKDW6Tq1
	 zeTL4lITXGwL8Xeyg7m86v4lP3tLkgFB/eXOdFoFBFp/W0iX1oAiHC7B/2pveNTl3KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mtZ0xWDFbJHT7vNnFqSOOfRI+4kR/TEorqlG/x52R4k=;
	b=JqJS6JkCSs/nreJmXqMgDHyVZelYPCcgffktrxjYRYp/sstliDY5OroEyvoMyycbWMEx
	 OH+MQRI7yMFvUTn6wtmGwCnFBiIdijATaj1Hazce3XMJL0JgjBZmo2iUpDeZ7c3evqNE6
	 MejLh2g89U6NotLgvyOyPVXS0E+LYCja50xQkRQebqyAfDBrRzFtWHAxbORScCeO3Zfug
	 MGe9uXxg/pKtTNDIAMYiyhlz/DN68gx6Unr3bjZg3gYGep1uVGYOAEKBS0oquKNetG26m
	 MAnCZpCgPoDIjLUAA/3KuRApBSFt0nvyFbsSHkzRTQFupSdP3F/Zc3SnPBc79f48BEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pflIP1lc;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E76606A336
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 15:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56E76606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pflIP1lc
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5603d476bc8so33384981cf.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 07:45:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695135; x=1798299935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mtZ0xWDFbJHT7vNnFqSOOfRI+4kR/TEorqlG/x52R4k=;
        b=pflIP1lcN6rg2HomglwQZn5Kn3biwh5fjqWf+AzZpqxYsdqDeM1243MQuByLhDKg3P
         O8kC4U/t79o67kN9uKX1uZxIJRRRIbSbeyc+o8RcsQsC0KsqEYulSr1QFgvI5lJbsYkG
         BYEoJexm61dQxl1vqTDCcCNnrTKma4toqZyZU2+Sg3enqn7q9epWxEHlpLsv5W3MrSPu
         1ts6vVu4H04K0AoFPRx2I8KnbutiHGYvSWVV7F6dlXlGaernqIuZdT4U92ksL4fcEIe2
         LDndvqwH1IfoRYEnzbJdZolCOtVU3I3vqBBmyRLEFiGJIJQrPY1zjPx3MDzI8pIUBQCn
         g9sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695135; x=1798299935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mtZ0xWDFbJHT7vNnFqSOOfRI+4kR/TEorqlG/x52R4k=;
        b=gdyXJCMGqE3HQ19AcI/AxE+Fcn6PAARaRDePF3xZB8/Hp9514POrUqWXl0/LC6FsMT
         9XTne4FuPNMJQ6e11Y0T345N6ALoYcAvF4qGep4YIh14fRhe7WMSOtLDcrdAnb67sgBE
         +4qqEFi9XLiCEdZX4Z3vh95U3dNXso8Qcqug9yIe+alFuNWO6T0No2GvDJa5n0K2VSww
         K4jyxK8qjKOOymMvFB7wbkC8m0c9AhIjryznNxvDm6/aNB4f/TRPfkd1ugC+BoOj/2/6
         0TIcTDFMjzth4mhRATjg9BuGVUV00k4tqlZt/PDu7BuWCT7Vmg8FRC4CpMsYF4gB3UR/
         ERSw==
X-Gm-Message-State: AB4q+uFMgvGtlfrvRJGBNOxdy/08snsbSuUfCOBglEOrCA7Eb4hU3xel
	eAEP3MeX2rAlHvmM6LaoEyHoXpPVkXgJG3wnw11GeVTS6e0ON2htKjO2yXtc0uR1Nsz1gA==
X-Gm-Gg: AZFdTZdBWAG8OxLV3oLyM6A0vZTnPvmoSKTvkS3YpULGlGXVvsRHxaHFL5/MsmeA5cz
	D3UejvfDWfqJ9KhABGNk1lF1Mbw3Fx0YKSBo3qOgA59lOLak2C45Yx1RYGLpDJFJB81sx7lbRo1
	hIOL/mCegWYYUcshJd/h/erJNtaJDd4afpEb+NF4VE8mraWhomapPJ4NQ727b/f1o3TYgv+lp2L
	jJEiIHQeXCqS3Nxo9NXZ8VrNqxQZwUIWwrdePqNA3hpq0KU68uGX1N487zdvIRSu79kBmhLfGTG
	WCQBAFqnguK0wW9lUmv2WTOehF9cL5k3sG3zIrgKAP3KFzjBE/u9uwFOKEb61yxQNMMxTw96Xum
	mm35UUmHt2o/GYtrh1jGD043CHXGdnZeYVsu5hNKq5TyMftt4NgM+0BGQQ8GISyh4/D7a51+C0/
	bAEtcynqwzXFbJd4Y1z/j6uLPJ7lxZ8ho3n0VIMUCNQU2yjysqlQs5z1mqVz5NXQo+zM5s6aAog
	6mkzlttdB6eZ/wR1pAHhY1H0hnr7dcLgkTNsRSqkVBgm07q0IaDuJpklVJf8y5cY5cICeUx3sZh
	BfxcofLU0dIMm23Hd89KxlpqA6n/ZnPpHDvmwX3dqheIYq8u/auOHbRM7JxuttCw7oVLTv6AjBG
	RjyJpA3S65knD7f4dPXo7HV//m28=
X-Received: by 2002:a05:622a:1f91:b0:535:24f8:fe3c with SMTP id d75a77b69052e-5606a4881a6mr32121661cf.5.1797695135136;
        Sat, 19 Dec 2026 07:45:35 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a653c03sm17935311cf.12.2026.12.19.07.45.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:45:34 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: stable@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Subject: [PATCH 6.18.y] uprobes: Fix 32-bit offset truncation in find_active_uprobe_speculative()
Date: Sat, 19 Dec 2026 18:45:32 +0300
Message-ID: <20261219154532.25-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121934-overlap-carton-9c98@gregkh>
References: <2026121934-overlap-carton-9c98@gregkh>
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

[ Upstream commit 82bfb65d8a7ce5b6c12a85a2fee694b73a9a55dc ]

find_active_uprobe_speculative() computes the probed file offset as:

    offset = (loff_t)(vma->vm_pgoff << PAGE_SHIFT) +
             (bp_vaddr - vma->vm_start);

The shift is performed in unsigned long before the cast to loff_t.  On
32-bit kernels pgoff_t is 32 bits, so mapping offsets at or above 4 GiB
lose their upper bits.  The speculative lookup then searches for a uprobe
at the truncated offset: if a uprobe exists there in the same inode,
handle_swbp() treats the trap as a hit for that uprobe, runs the wrong
consumer, and emulates or single-steps the wrong saved instruction from
uprobe->arch instead of delivering SIGTRAP (or handling a real high-offset
uprobe).  If no uprobe exists at the truncated offset, a real high-offset
uprobe misses the speculative path and falls back to mmap_read_lock().

Use vaddr_to_offset(), which casts the page offset to loff_t before
shifting and matches find_active_uprobe_rcu().

Reproduced on a 32-bit i386 kernel with CONFIG_UPROBE_EVENTS=y: a uprobe
is registered at file offset 0 (on a nop instruction), the file is mapped
at offset 0 and at 4 GiB, and an int3 is executed in the 4 GiB mapping.
Before the fix the offset-0 trace event fires and the int3 is skipped
(child exits 42); after the fix no event fires and the child is killed by
SIGTRAP.

Link: https://lore.kernel.org/all/20261215221644.79-1-ndokutovich@gmail.com/
Fixes: e0925f2dc4de ("uprobes: add speculative lockless VMA-to-inode-to-uprobe resolution")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
[ 6.18.y computes the offset from vma->vm_pgoff directly instead of
  vma_start_pgoff(vma); adapted the original patch accordingly. ]
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---

Greg,

This is the 6.18.y backport. The conflict was due to the use of
vma->vm_pgoff instead of vma_start_pgoff(). The resulting fix
is identical to upstream.

Tested on 6.18.69: the stock i386 build is clean (the speculative path is
inactive there because X86_32 does not select ARCH_SUPPORTS_PER_VMA_LOCK).
With a test-only local build that selected ARCH_SUPPORTS_PER_VMA_LOCK for
X86_32 and enabled PER_VMA_LOCK, the i386 uprobe reproducer hit the bug
before the patch (exit 42, low-offset event) and was fixed after it
(SIGTRAP, no event).

 kernel/events/uprobes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 64d01b307ef9..7d60f9e6886a 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -2487,7 +2487,7 @@ static struct uprobe *find_active_uprobe_speculative(unsigned long bp_vaddr)
 	if (!vm_file)
 		return NULL;
 
-	offset = (loff_t)(vma->vm_pgoff << PAGE_SHIFT) + (bp_vaddr - vma->vm_start);
+	offset = vaddr_to_offset(vma, bp_vaddr);
 	uprobe = find_uprobe_rcu(vm_file->f_inode, offset);
 	if (!uprobe)
 		return NULL;
-- 
2.43.0

