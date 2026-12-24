Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149469;
	b=4rK3CcdtEnMPSZs9LuMo8OH+AQAgkbMHN4Kntm5BV0qe+xncDgmmIPvPAMq9E+amYlq2
	 VDEb2c3DrYneYQwa2/8Sdv5N1mySox1bx5WR2Sa8QsysHWNu7LKT15P+1rEQaj0O5mnBc
	 v2p5GFQP5cGRpmrpfq5Tl5r1DYAmI/lpdw46Z3UXucBs/SlIx7LYieHjxdLP/ufJ7jUxR
	 G3+9KtgILAL1b+3FufJd251SkNjcv8EKKEAa7Wlb8J9KSk2oqYci33vPN1FNQeoXLwawZ
	 z5OeWjjnZmtJ6C/QQtW8yTubB3wvnb+OOcKwfQcMdgRrHUtHwhGzFByXDsSbLBBxINg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yswavoemGcswV3Em2ZwMDHycBN5RoJoz/k9vZ0HnYg0=;
	b=QXP5/9PQBe8V5NIP4Dz7fsSxa7Q7qNJA9FvjenLztur2YMLkZsTIhV3yQwPf4aQeKanp
	 PK1nIgU6j/xOoIaAKwDn4zgZeJc+CgDCS156NtTioC8VnpBR+yTWT4t1lf7M1Y59HEe22
	 vTadnWBEiBhW1qI1SrJ5NMyr0Si4xlre/nvoVPOcBlg8l+TTXgBnScn+kW0SRWbM9F17h
	 Ytrqs62xHdDtzYT8kMWu44+RpiQC236Pm3nJyd2VfkxPe1+Cj7+1qrFlqUJywuaqdiV8C
	 wI/63T5E8aBgJ7yjDUtH4c2qk7aajC6BVlDKMUyjlGMjQ0Jo8SwSFJl8l6SFditD1Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNadEsEd;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27393606A320
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 21:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27393606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNadEsEd
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so24235135e9.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798149467; x=1798754267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yswavoemGcswV3Em2ZwMDHycBN5RoJoz/k9vZ0HnYg0=;
        b=mNadEsEdcSzRE0pHvga20nabbYyw7wXDzNsG0mtyUA2rGPcPHj+/wyVvf9ahEf6Utw
         QD4tOp0pRYPAF/0RKsjdvPFC+sRtblAcM20Uf35wMqs/9VxPVng1x+N0JID6d3RHOYYk
         tzSSqc5dqk6ZCJsqwBOCW/3c14Aor8C8YHjnNrYnfj7d9FGFeMiFeGBS/YkQbztlPum7
         uv905j4R1aVcFMEvSeGFs837H2l61GqwVfudE2ayflqh4e3nm+wL0JlvsSo16SjhA3QF
         TgLPOF1LYkuRTrl5/T5jYvtqrKXQFR4aq9xBLmsfCiVJ7RABVK0AfSqOejQKHIZQiHf3
         PCEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798149467; x=1798754267;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yswavoemGcswV3Em2ZwMDHycBN5RoJoz/k9vZ0HnYg0=;
        b=s/kbvX2xtj1JxSjXrY2H7l04W0iWYxHlbizdwrsSKXVN3iL3ASs1cdd6JylhJ30rjr
         7tWzug1LGcM1ibzSkbi1M0RVhbF7efD0pc46yIUBjSo2NA89at9vO9GOfGaCKPbb5JxI
         MboIEvxL+YQvRwCLV7xP6MBe1J6sJhYT68xoNgsaECuVOdEYp71Q0WJi1WDazat2L43z
         QkmYSCcif3R0y/6RXbzUtPcIW3+6Z6TvOjoBAVv4UAtijamxVZ3itq97FWwtttTMQa5o
         bxmZE+jG5QIYq6GabqF5gtEQqFAOEwyapVQttR9+NtXsWuj7vi/q7dz7EaaUvX/Bl3dB
         9KBw==
X-Forwarded-Encrypted: i=1; AL+hErHIEhpNq6N+2pLj+ZOM0aikEwT9INsRxJ+/noQy9zsqnjIdJaUjU6phIQwkdnoVcRp7td5EhRM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjk/4VKYig327HDZEz5gPHR1JbL7JA7pWjAvdvpyRysEn79QU2
	qK+NPBZvYYbnSIH4AremBUy4S8sK/ZIi7dUgBOzC4QyXIrBsXqvmZro=
X-Gm-Gg: AZFdTZe+qO9nE687T8AmfjtR8fmkvyeJXlzvDpRg4+4kTugb6loSv+G+XNrrokUXaJd
	AF0OGCrpbhtWNfAY/BIXwDBAvDZSim7pEjlVZDA3lNbje4wcJHyUqa5NyoKsk/CaT9MfFf4qM4e
	1671r3WgV0oAnvC0N/0xxc7L94H1fyyBQazclEIym8E9Gq3hD348/AJNnQrazLdmdUEoefqLqzo
	jCs+MSf0uiVHj+ICO7rV/+wfeS7pJPnIq52PVF15ANAOb6iDPzfle1iArvpFJvAEYmcwjilqmpK
	Nhku7AJA24b13742mP32SPevjKXl8u1lOXSJcruRQiQGLjbbk38yd2HrJk0xD6fCe3pJTF03HJi
	nGnho54tzMEN6323WDpbdoQznHjMToGgJLB9OtYX9eC5QPW+9zrX6woKSZYjvoGa3WRaa0322le
	uEcyBoV3p5zfk2OAyes8krnhQBf5vwbNzGGDTtnE0vqkPwDzhY9HHk5eLtiR/BuhBL9ER5hpW+6
	A3DQZL+B/raZolj7A0Sjona8MIRCG7uKna69i080JrEMHbMBoKITQyhcbEJJdCyhbsw6nEOZOLh
	yUXaJWJFT8CfHqAErT27ORrKYJm7Irs3a+PM
X-Received: by 2002:a05:600c:1d97:b0:4bd:ae52:3308 with SMTP id 5b1f17b1804b1-4bdcf8d69edmr170455565e9.20.1798149467252;
        Thu, 24 Dec 2026 13:57:47 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm420444395e9.4.2026.12.24.13.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:57:46 -0800 (PST)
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
Subject: [PATCH v3 0/2] perf: Fix use-after-free of ctx->task
Date: Thu, 24 Dec 2026 21:57:36 +0000
Message-ID: <20261224215738.418632-1-tristmd@gmail.com>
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

Changes since v2:
  - Patch 1: Corrected Fixes tag from 0017960f38a2 (which removed
    the loop) to 63cae12bce98 (which reintroduced the
    task_function_call() retry loop).  Reworked commit message and
    code comment to acknowledge that pin_count currently prevents
    the clone-context swap via context_equiv(), framing the fix as
    matching the established safety pattern from 6f85bca6e8f03
    rather than claiming an active race.
  - Patch 2: unchanged.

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
