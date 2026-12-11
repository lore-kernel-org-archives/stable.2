Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958046;
	b=0JpoaTecORZ/RxL2/Mf2aeRsx3ZI82UbfvB8EscOnGJVmtVZI7gvVZvn9d+S6B/G0VzR
	 0zC5qAJamikpVML85n15dF1o7YFEt01JuRJj+1ncMoXPocwUQrATZVrpVnL4HH/pypWr4
	 XVY2UPm9+XxXr2mS6d9mSZQy3BITyqOUz7GDvYf/CJArokoFoCwnpkQNWhpyUAG2HJPPN
	 2NxNQpfj2f/RlQj/dUCBht1cLI559VYOQqIZJ76tBvJsfx9vU0Rki9HThFXgDCuPquDGX
	 kiqdMPu8FXOBcogsYnotcJN+hRg47h0La+UPO9tVjws8kApwlFq+eoxPTpbrzVqlLKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=MxjxW5GiaBchKxEwwtfqUrJFHJX+HwdTIZIROrIrEXw=;
	b=Z3mXlJoh1WYfmn9ufeq/cbR+Ikvz3IJen3TYNz+ZnxAsb4muJnch4MRPEoJ6gNICcajO
	 RFnbwe0iq956YuVvo0wPweYxr+KiprjrjmbKgct5+1ltj0TOyy/EaQhjHkmh7ueDBq5XU
	 WIpXx33CQlv3gj9gnzSQAgMPKlENMvb1e2OniX9V6s7xJMSfJxz6exCpiuNIrHPsSF+7G
	 0RQii/3w1aREFdQFLZ6APXbvTrveq/38coFyKKJjv6+laVPgXWNxpG8gFpn4MdFq6Ry/j
	 6qGp/JxyNu7MgUPtE2NSv7YUuyfoYfGO6QSMYaBaoL/OIbxjlJX9E0bi5oUhJ4w2pmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k0XlI3HZ;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E130B606A32E
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 03:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E130B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k0XlI3HZ
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386df943355so137025eec.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796958045; x=1797562845; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MxjxW5GiaBchKxEwwtfqUrJFHJX+HwdTIZIROrIrEXw=;
        b=k0XlI3HZayAZj2e5qIeKgOmrkU1UbAK7/e/lZIc0qBw3+9W9lC04VFYkrtXpvuXnZ6
         z3AqbRtBt7zZU2YmCq1ebriW+z8VX1+SrBywRJQZ2FrioZ6idz6m/lP03vMH7pQSF5ER
         AqBUYZybqpVU6E5WiKF6v0HMzy8wq3P1SO3flloxGcMbfonEJT3oJewA1ldMnq9rSlse
         TsfIGQGI97dVUjqc5oQ3DDioeTcOBobWf/yfCQhiv+CR1sooyUjPBsGblU3cDhxOvyJJ
         AkbqyPUOuXq09k6w8+GBRRhhCRO/edkPZin/VYwFHzMf6DbEVvACwcto03HLKjcrceKB
         TuUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958045; x=1797562845;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MxjxW5GiaBchKxEwwtfqUrJFHJX+HwdTIZIROrIrEXw=;
        b=1Ha0fM9NlsetXZkbav0cPd5g7jtY9CcAjAscHE5p9Y6bgU5B5ckdBvnHz75JdP8JVD
         yQ2LutkwZ8JVo1jert9krCboinlpqU0VsASXvdP12cSOTym2s4BjehfE6eThMAtODJu/
         Li64HP1tj0WBlVOWpIB7ou9tYia4YkgYYAgEqo2akl3dIkvKeqWy415zKdnwgAw7OHeP
         SdJGT4otzr8E/vBt4di4M6KIFQL0s5hK+YfB+t64NIsU46msIbJ4nj70TA5IyiQ9I4Bc
         VJ+iy9NcaDpTAWx6DSyorWkM1s4jCf6ri5dgbhfCaOm7GAhYw5jfXBm8r0AVHTkDfXIz
         b/gw==
X-Forwarded-Encrypted: i=1; AL+hErHaWxnUFCigQURCp4avyKM01JUmLfotCfvnOjIr9JaOGqZ0L8eAy7WJLNvHo2gelJ+suBpYqQU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vV9aiNvgYqG8ra8yrGA0RNpFj+7Mib/JgmQepcytoAG3nEmTP
	WuQhgfs1ljBGdOIED1jlfW2tYUb1b5t7mRSRbXoobg5GWO5fAM2oUHMZY5fAnn7FkCDAa2Tc2kq
	yqYwt7w==
X-Received: from dldyr5-n2.prod.google.com ([2002:a05:701b:4505:20b0:18c:3061:3bca])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:e4a:10b0:190:716:4822
 with SMTP id a92af1059eb24-1b618e73552mr228427c88.8.1796958044698; Thu, 10
 Dec 2026 19:00:44 -0800 (PST)
Date: Thu, 10 Dec 2026 19:00:38 -0800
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
Message-ID: <20261211030041.2301648-1-surenb@google.com>
Subject: [PATCH v3 0/3] alloc_tag: fixes for module tag area handling and the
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
PREEMPT_RT. It also moves top allocation reporting code from __show_mem()
into separate alloc_tag_show_top_users() function.

The series is based on mm-unstable.

Changes since v2 [1]:
- Added Reviewed-by, Hao Ge
- Refactrored top allocation reporting in __show_mem() into
  alloc_tag_show_top_users() that holds alloc_tag_cttype->mod_lock

[1] https://lore.kernel.org/all/20261209020219.509452-1-surenb@google.com/

Suren Baghdasaryan (3):
  alloc_tag: preserve the error when reserving a module tag area fails
  alloc_tag: do not leak module tag areas when removing them fails
  mm/show_mem: avoid unsafe locking when reporting allocation profiling

 include/linux/alloc_tag.h |   8 +--
 mm/alloc_tag.c            | 115 +++++++++++++++++++++++++++++++++-----
 mm/show_mem.c             |  35 +-----------
 3 files changed, 105 insertions(+), 53 deletions(-)


base-commit: 65d3f40242fb4fe895681d992c413336cf2ff910
-- 
2.56.1.987.g2ec0ab4260-goog

