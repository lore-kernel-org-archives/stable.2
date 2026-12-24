Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143538;
	b=LTSenjA1zKft0FBNnYMo+yBkYjw0n5eSbpary9D0UQykkO4z9DT6dZcQk6cLCwrSpbH5
	 YtF/Fd1hZys4hGbVxs9J4C/m1MNry9idh1VmCAEd8ojhU4HDN6ov0M0onkfrWGGm578ds
	 EB+z4B5kfNlGvwa7iSSMP2mv92l5A51jWZzAFlqq9vBNMUbBBbpmpYd8RMGxiPATwdGAG
	 6B6cCeyykmpwbUlO0FebwdfBBQHyB9Tzl5yNw9ergyF2R30Vo869cU6Hou+aWVa9n8Y0E
	 SnZjC5I+KfZ1u22kKBqD9KfpDgUagVOLsxBx7wKaFSP14pXrxke+KmoO6IrDYFridxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iNJ9b+sxLJ5E+/q8AVB+jECvN6WIxFc8WjmXt0cuG5M=;
	b=jDS2M2YAHL3TwnetC39iya8Y5wFwgxpzlNg0rdYlYr9FXYwGXw5MH8b+pU4Wwv+tz+Ux
	 LeKND0UFoitnpF/o76FZJ9zs9ZekiH7Y7Sdo59tY7abEz+AattK8pcTLSPRaM+pp7PyoW
	 slPDUy8b4aQSmskMWNY0IA1bZpY06uNzIRGdDPPhFKhW3gVelj+uOHbxE870R8SqI781C
	 alQAseWc3NqhUHOEqqYs2F6Rg6gTnhZRU2lRlPSikP1eBU088Zvgqy9zR1c3yZUwwJzMW
	 VYDI0GCJ1dfU739TisR3tNTRGQ/iDGjbYZPlGhB/ACXkxwLrCv8d6YjHbuZ4vWgf4OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HBeTS/ej";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA87E606A322
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 20:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA87E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HBeTS/ej
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f1579078b9so63228f8f.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 12:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798143536; x=1798748336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iNJ9b+sxLJ5E+/q8AVB+jECvN6WIxFc8WjmXt0cuG5M=;
        b=HBeTS/ejRJtY6qMs30vCThTM7vcE0XHWUFhUkWBuoslw15ak9THSLKdPmSAuEWIeEy
         Qx00i/t1dGkTqX7ynbXz30D+1NLNctxiKMBuzysX205B+10rFRwN2eZQSxxf6Oi/5rIQ
         apFsr0Zf2AiB7XgLC7dCtYtaZ9ijgUbZfmN+Ng30fTjmn6oabbUl1Qa/gfTAQ6/hbSdj
         tCE8IjyWWNcv871oVzygDFEO8rAmFVw4zojn29whiRrqhSRQ8pfmr1UYFXKJGJbcRuHG
         l1Z4kV06+1LF14QWqGQcozjn0tYMwli54yLFvWHdB/G6CGf5mHIKxpvyp3vKS7o0g1y6
         EHzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798143536; x=1798748336;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iNJ9b+sxLJ5E+/q8AVB+jECvN6WIxFc8WjmXt0cuG5M=;
        b=nqwR2N2WqT2d9jVr14wHPu39HaYgCeGWj+hMQAqQl28cOEf99cSKIPa1MJfual2FtO
         Bbmj4ybp/JujI/z4qEIwVpBEnwIkUWT3koSzqQ7c89etwgovEftEtA2af22im7MoXH+d
         nvmLAOAM4Y4iXZOCt6YImyMFr+QwL/bMPyooDRQB9bbyvBqHXVI9SIrxUVADcRwxEPCj
         QLf5NKpK3/+JQw4Mf9GysqgfqTMeZFHXa78KXqzDqdtCg6H26SkpBd1j75G3FXxJCK/A
         lBoNWXRvRm4Sl0lFQQ7MPregssRNZfMydiP2BAC/xBbBPUFohSYsquCHLHBGcxb2XSSt
         w8zw==
X-Forwarded-Encrypted: i=1; AL+hErEWDYDJW+7VHdQ/FLRfMqVXlpmlQX8hFotHt+FiZgpYddploSJwHVGyLe6RQ/KE7G4PKbOaC04=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfqKwIGI2JOtp1vDJqV7mN7OGqf+tKinI8/+d50ZIfQXgfRiKJ
	7t4ldVQbA/fQ/GsMhXEumccayzrQiVIlRxUUiyN5yNhqOyI380kEZ2o=
X-Gm-Gg: AZFdTZcFAJgt05Nby2B3IWrOWP5Hu102a84HhkBBBBVbg3hLnDmn4CrpY7QcIQW7UG4
	Dn9e/eBSitndDXF1tRiAHwmgmBtDDrjBcIv4dhSjm2BNOstj/+n0xV6zfRd2nkP9MW9c3mzsmh+
	FlgolDYL8TYbWX5SFqii088lbTfZ5V4S88ymMAx2GZ+HywEt/IkLfyTrT34fJIzfI4a4/oRMDCC
	8R8L31F1QddcfcyDdOzMhgz4JO/EL2NTUXk6I0J9Z90NenaYb11cLzZOR5Tc8y3SEvSxsYhldoX
	cRWIp5495XW1GOPlDBqflj606d30FArk2Q/eHeKRjTrOfG3CNTI9jGXvT12v8slTrTV2g4L6jup
	2mx+ZPuxtdXIhE1ZBz9AGPVlUHJWzoS7v5YmWuUHyKn4RGkyOZNErdKH7RXQmd6w91YmbeZ9yAI
	zjsN4qdt4lxPzZqCNfk0U3la8cLs0qTci7fx2967tBpVmEu4Vvu+Ov9HYWZnqtVfD5W3ep/9t92
	uxzYCGUeFlCbd4DS+44uWhH9us/Tb8Jge6z/v43ffig7VnlyuVWWfS8viEYkegTJ9yDa3g5ckJq
	373SMfHxQ+0mEITA+9sDzF8wNbkj2v33LOWu
X-Received: by 2002:a05:6000:4a12:b0:4f1:3640:a85b with SMTP id ffacd0b85a97d-4f13640a991mr16431821f8f.39.1798143535866;
        Thu, 24 Dec 2026 12:18:55 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm37489017f8f.30.2026.12.24.12.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:18:55 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v2 0/2] perf: Fix use-after-free of ctx->task
Date: Thu, 24 Dec 2026 20:18:44 +0000
Message-ID: <20261224201846.3749435-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

perf_install_in_context() and perf_event_addr_filters_apply() both
read ctx->task without holding a reference.  The clone-context-swap
race fixed by commit 6f85bca6e8f03 for event_function_call() affects
these two sites as well.

Patch 1 fixes perf_install_in_context().
Patch 2 fixes perf_event_addr_filters_apply(), including a guard for
CPU-wide events where ctx->task is NULL.

Changes since v1:
  - Patch 1: Added note about pin_count being a performance
    optimization, not a lifetime guarantee
  - Patch 2: Added NULL task guard for CPU-wide events where
    ctx->task == NULL (not TASK_TOMBSTONE).  Without this, the
    unconditional get_task_struct() would oops on CPU-wide events.

Tristan Madani (2):
  perf: Fix use-after-free of ctx->task in perf_install_in_context()
  perf: Fix use-after-free of ctx->task in
    perf_event_addr_filters_apply()

 kernel/events/core.c | 53 +++++++++++++++++++++++++++++++++++---------
 1 file changed, 42 insertions(+), 11 deletions(-)

-- 
2.47.3
