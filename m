Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781747;
	b=0hSZdTQSY1sxZcMZnzFCUO+Dnap2y5xpzknwSe9+iFFpcec+xnuRfF2W+w/3ya1dBj4b
	 f+2CUSr8NsNGtIRYiTl8Ihl7eiP0iskoOkc7dV9HQJjYp9VBes+QrX9nSYQZSOOl0DDB7
	 m/UdisNBIrhDkCoT7A7y8868ALQFn1RYxEf79MJhrqRnBzFBP/8SR6bR1ce0qTRC6U3RO
	 jdOFS7GR5qIGNv9e4orY1vN+lDzL1Ef+WjNocFHs+HarT0I+d3Mxk/ePTIdFrosDvSd/9
	 i4XStn3crq9aE3fcMZLCE4+EqNVABjbpLhcTSd2TFBWqtDxCMEA+JtLZRtIXQ7Dkt6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=mX6gmMQ9lq3xnflWOzsyepkysNwX4VXKJuyShjJ5E1s=;
	b=OGO77Jikttda1HBdMWHkC8WU7E1tIsHqUoOBpzrkifyUUknAkvJhKH8VptLTdiJCVqom
	 BjjPjr+5SEt5z1AiIpdIUMWqirbCPuXR726+BkT6DsxAJ4xAUVghmY81TNU+XYRifVZRx
	 bncpzQaHJqB9dhZluNsuTHOyXKgDLZ2gXcdtcCHgTOiSWdf3cuWa92kApbvpGwO1qwdKm
	 nGzRgpYAtkvY5/azsqVqTP9HH3Lbxac5FexXx+RM56VksTKy+xuWwvkesyxp15GKBWmrE
	 oTPuBu/CKN/4FV/bDVZBm/OeDxTyWhl1bQ3+QeSPrf/ZvDIc3NYMM9Yog10sbt7/KUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KyBUB5yH;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 424C5606A320
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 02:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 424C5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KyBUB5yH
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a65fca25so882015eec.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 18:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796781745; x=1797386545; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mX6gmMQ9lq3xnflWOzsyepkysNwX4VXKJuyShjJ5E1s=;
        b=KyBUB5yH7x2to+e9nXgNrl4bNydaoL6Mk7FTD03t7W0W6u5Qbew3ljGugPnMgs6OYq
         0ORsq7DQ1a2ll7W1y7yfqnl5jE5tOTfPkpZsD3rJCdC0OUToLNtYil27s4w7GykJ/PwX
         hsoNsw4gp3OC0XmKF5JpWXckak5aOKbzsLfxUG96Z7MErwBNSDSSXz9zfQVeJYLPxU/S
         bZgXYue2afvcnTFKjum3eC1dXK+tGpmVU6dBNb0hNyFhMexMpNa/7S8XVumuhsppup5e
         JFmTqK1MJj8EOoQuJakpLW8pyaImNg1k/EIA2YSlfHDFGepDkFVZSw7I2IWEMwqXQas8
         2Jtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781745; x=1797386545;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mX6gmMQ9lq3xnflWOzsyepkysNwX4VXKJuyShjJ5E1s=;
        b=fNYYjpj3tlcKQgsEp8lKw3wlkbtnr/xHFwfd1n1g0HjMTGyD4cBODNm+CqXKTTtX43
         RumHo2nh0cn3uPR985u255tSD9zq7HnWUKoKkgVy+m0/linsqBn/zvBdEqYXAVy2lnYP
         tFCLGjdOvp1A5N9/ODmiS76ULG8a3WS4bWZTzJUSFZbFVE0/k6G2aq4aZJTo8vhyZXLD
         D7ksIfFTZ1ogivtEdzUywb3tooYt2yctnJgKT/RM1beobtRry25kImmsP5ILm/ctoH97
         I/gZXHWgT7lDLkPTXwn1k9ZW52sfn3PWi3FeTZUVQJBIL7b4QAukG+3s0PA249zSwNdi
         zPJA==
X-Forwarded-Encrypted: i=1; AL+hErGYsvfSPpwlZXCi1xQ4yHgu76HbOPdPJ8D91C2NhU1a2+QVqHjBqs4L76tNB8uu4jWHimP3s+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgWBsc7Ue1p/LeEQgbLWWEaaE6PLSp+u6VLKPFURsD4TAIdB4H
	NKcBuXDOQunOOFvuPs19v+rSHw7milqYe3zAYnxD4CHE9XFA/Vdta6ApiPswSDteq4Bx/FuJcPm
	fVJp6pg==
X-Received: from dybqf8.prod.google.com ([2002:a05:7301:6488:b0:384:71f1:1227])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:b905:b0:384:3123:a0cb
 with SMTP id 5a478bee46e88-389bc3af106mr1747898eec.27.1796781744807; Tue, 08
 Dec 2026 18:02:24 -0800 (PST)
Date: Tue,  8 Dec 2026 18:02:16 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209020219.509452-1-surenb@google.com>
Subject: [PATCH v2 0/3] alloc_tag: fixes for module tag area handling and the
 show_mem() report
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, liam@infradead.org, vbabka@kernel.org, 
	hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, 
	surenb@google.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This series fixes three issues in memory allocation profiling which were
reported by Sashiko.

Patches 1 and 2 fix the error handling while operating on the maple tree
which tracks the areas reserved for module allocation tags. Patch 3 fixes
the locking used by the "Memory allocations" report in __show_mem(), which
can be called from any context, including hardirq or NMI as well as on
PREEMPT_RT.

The series is based on mm-unstable.

Changes since v1 [1]:
- Added Reviewed-by, per Liam R. Howlett and Hao Ge
- Replaced atomic_set() with atomic_set_release(), per Liam R. Howlett
- CC'ed stable@vger.kernel.org

[1] https://lore.kernel.org/all/20261204015630.4095988-1-surenb@google.com/

Suren Baghdasaryan (3):
  alloc_tag: preserve the error when reserving a module tag area fails
  alloc_tag: do not leak module tag areas when removing them fails
  mm/show_mem: avoid unsafe locking when reporting allocation profiling

 mm/alloc_tag.c | 47 +++++++++++++++++++++++++++++++++++++++++++----
 mm/show_mem.c  | 11 ++++++++---
 2 files changed, 51 insertions(+), 7 deletions(-)


base-commit: 6e088131615932d9434d443b97ec29084b5e96c5
-- 
2.56.1.987.g2ec0ab4260-goog

