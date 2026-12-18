Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574056;
	b=Yn5M8M54wWiBYX/fZ3Bxly2JJSRuHGy64DY4OHCSw0BES8wfm7XL84oq8MeK7486IFA7
	 xIO95nJG1JBeGrRYg1gR4zeykGCDuHNlA0ctSeMenGxsSq6NsLKYdxFjxDr1vZNWlXe4X
	 JgLcOeL/HZO+kZEwAiYTMq+3FU+M/HTB1X4Xk7MGETOWmvHXrKU8VC9ozp/l2X7sqorNB
	 c2ME85iUw6nyT/RMHaThDunGpPpMxUB7xVvZgUN9AubPyJ4JHr1G2GUJCZJ3Yyvj8XrSj
	 gtpRhNYr9a5JnkeEOkLtQKWtNw0UiuYsHSgg11VOZMwCloyc+K7n+oO5zJbJo6YfJUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Iw9Qa4HZEcz5VO5FAbHUgKOij4Zvzz9eCQn3f00IRCE=;
	b=N0u25rkjGGtWqKpQCqm8l5G6w9hVLRnp5jp7N44I72mhw5fbjm0zwxYeFTMJWix3OUd4
	 vVGOaH197ZRmnT0H8udoogUjRDfaT4iOPo+7BPLpriM8iety9gc1ymb9H0Cl+LHGoiwO8
	 +sm6uasjKyUthmYoSBoE4DfG8JPU25PHCBWcV09K/daWngeV4CkotPITZovYeAxSylekx
	 z0HknmGIC4ZjpNfU4+GEnf/Xpq7SUWtmFC3HtOewMqchsQAun8g3hyTqaS0f4NtPz6tc/
	 GyFG0IydU42+rZr3OMJCNZq7pCLtleazd9On8Yrv7iyESYNoSWLKw8Evh/OldNED7aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=afRd7nIY;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 400AC606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 06:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 400AC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=afRd7nIY
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b95ca1837dso667173a91.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797574055; x=1798178855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iw9Qa4HZEcz5VO5FAbHUgKOij4Zvzz9eCQn3f00IRCE=;
        b=afRd7nIYY1XqTc5aSlpwqMsO4IeSgY3JIIWpGeTB+eOVLhSgnvWBN3AIt3szus35RL
         M6yxNJpOfbx3E6AeHHas5fw9ylbyLV7NEYK/E2bJqDe65ZDYWyfx5L9hi3URp0/KzqRi
         X6BaLhgRsPa6bUIRdnCzDVotv62LB/4eEdPp43MKcZygDgX7Uo13u0cx8HFuwkrba8He
         NcKzsFu0gz489LkQJ6dZKOUfNl/Bf6tMq5g9H6fv6U8JrvDp730x0JIzT5E660GgJH6i
         99cXu8zDqQdrrjrrozMpbc8Fj2DFzDFMVWo7fXelcph+Nrhh7hW1wXJSKzdw+FPZrKOI
         Fj0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574055; x=1798178855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iw9Qa4HZEcz5VO5FAbHUgKOij4Zvzz9eCQn3f00IRCE=;
        b=jqhUfJh2tHECcWm9F1KoSmGNhhSUnMz5Mc3lmi6AwCg06rz9aaUPy0kUWtZ0tq02eP
         FjjuN3HwYovtv4eisI04tj0gSCtS1Zs5SFGscD3aqxnT3kJrb8sG6ol23qANBXfyJXLM
         5z8tMmZ/GANLf5pXXuRPofPPiD4IgC8oZw6JCcXCrbCdaIuEzxLUVOlHat03P94byS7Y
         tP1cXb+DWnVKyDumoYvmDt3yj35Z1avwOpCsXdO81475JBQY93Phz14+igSz12p9yvF/
         6EefqrvL7X6T2+R3PxcTGVciVOA8hyAYEvpyIQ34PhGxbhufvZFr0s+G95Gdpdl61g9l
         Sw5w==
X-Forwarded-Encrypted: i=1; AL+hErFaUdQsCBqPS9etp8t9WdV6zrwZtbAUH50VdGn7lPIwhk1NRQmKyBgQlqcIEa8jANzV8Q9M9+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWg3/jKheRl62fjkxHqSTn+7D6SEw6ybeVp8XRLBgVmGTz/Hyw
	obrxBTwthGkufijLvQTPkDiaPqbScZNRxQRU3QaiTGoZz06PmtzRW/U=
X-Gm-Gg: AZFdTZe+sq2a+gyrQuf2su/6XW98abkWjeYqDLpOufGnTLOzxHM7TSh+4Q/h04ymO2l
	HZg2WENXdUDPv6Z16zKeJkfwyIcYEft2fxBBvSIU6RnHWS2tj8I066KcBysKh9bTXo6jp3gwbNu
	eoEDE40SQyqhIJlK1eGAMihvwhxVQNwzi4DPsQpxAnUVui23UNhBKxqdSTC/znTujiDC6S9CSLe
	HqDyYM8VPMMvQXQ9KzhjNdRLCsW6X12DsPCSqqsOrxFZgZllgAHVFKIHMOh+oKecjr1ztU0qC7n
	i2PXXJQBHC1hqZq1cR+DJItWgZKGpO9++nm+RKnFUvpFGqrws5S0LYdz36BVB7vxHih6RmOS5wi
	wZc/9h2J3+VbhSUcPQLxFcqVHvzlnOpAilgQmNfZexsy+bwMIkVM2wsKRkylPIfkiC8Srn2ju6n
	k1o5Ke9dZuA2TkDcgtylpPnZcWX8WE5jc3d0t5HqRcskILUGId0s0T0553j8Ys03lqXrATzgM8U
	nBGcJxAZWEGeiGY1/BEdPJhs15km0Xu1YmAOzpn4BiwWNijMbinb63zOd1U+NrTtkTEU9beRUv8
	x5M8fqNpCmcZDorM7o849L7LlRg2/w01chdy6I91uwcBhjJ9BP+qIfnhpCkihy+Tjn1A6Jh/GlK
	F
X-Received: by 2002:a17:90b:540c:b0:3b5:8d10:28b2 with SMTP id 98e67ed59e1d1-3b9702a2156mr2862064a91.44.1797574055199;
        Thu, 17 Dec 2026 22:07:35 -0800 (PST)
Received: from Jinwoo-Park.tailf4dc5a.ts.net ([220.73.47.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e34e1asm19977795a91.2.2026.12.17.22.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:07:34 -0800 (PST)
From: Jinwoo Park <jinwoopark2202@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jinwoo Park <jinwoopark2202@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] tracing/syscalls: Zero the padding of perf syscall event records
Date: Fri, 18 Dec 2026 15:05:58 +0900
Message-Id: <20261218060558.1948-1-jinwoopark2202@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216033348.1971-1-jinwoopark2202@gmail.com>
References: <20261216033348.1971-1-jinwoopark2202@gmail.com>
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

perf_syscall_enter() and perf_syscall_exit() build their record in the
per-CPU buffer returned by perf_trace_buf_alloc(). That buffer is shared
by the perf handlers of all tracepoints and is not cleared between uses:
perf_trace_buf_alloc() only zeroes the trailing u64.

On 64-bit, struct syscall_trace_enter and struct syscall_trace_exit have
a 4 byte hole between 'nr' and the first 8 byte member. Neither handler
writes it, so the record keeps whatever an earlier tracepoint record left
at that offset, for example the upper half of a kernel pointer.

Syscall events are TRACE_EVENT_FL_CAP_ANY, which lets an unprivileged,
task bound event use PERF_SAMPLE_RAW on them, and the raw record is
copied to the ring buffer as is. The stale bytes therefore reach user
space.

Clear the fixed part of the record before filling it in.

The problem was found with the help of an AI coding assistant (Claude)
during a review of the perf tracepoint code and confirmed with a
reproducer. The assistant also drafted this patch and changelog, which I
reviewed and tested.

Fixes: 53cf810b1934 ("tracing: Allow syscall trace events for non privileged users")
Cc: stable@vger.kernel.org
Reviewed-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Jinwoo Park <jinwoopark2202@gmail.com>
---
Changes in v2:
- Drop the obsolete Assisted-by tag and describe the tool use in the
  changelog instead (Masami).
- Add Masami's Reviewed-by.
- No code change.

v1: https://lore.kernel.org/r/20261216033348.1971-1-jinwoopark2202@gmail.com

Notes (not part of the commit message):

Tested on x86-64 with a mainline build from 2026-12-09 (7.4.0-rc6, KASAN):
without the patch a PERF_SAMPLE_RAW sample of syscalls:sys_exit_munmap
taken by an ordinary user (perf_event_paranoid=2) carries non-zero bytes
at offset 12..15 of the record; with the patch they stay zero. The build
is warning-free. kernel/trace/trace_syscalls.c is unchanged up to
741be8d29b7e (2026-12-14). The same behaviour is seen on v6.12.121
(e.g. 0xffff8d67 and 0xffffe01d there), where the fix was not built.

A reproducer exists. It is not posted here; I will send it to the
maintainers separately.

An alternative would be to clear the whole record in
perf_trace_buf_alloc(). I kept the change local to the two events whose
raw data an unprivileged user can read.

 kernel/trace/trace_syscalls.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/kernel/trace/trace_syscalls.c b/kernel/trace/trace_syscalls.c
index d9190fdc030d92..f1adcde8235bc8 100644
--- a/kernel/trace/trace_syscalls.c
+++ b/kernel/trace/trace_syscalls.c
@@ -1485,6 +1485,13 @@ static void perf_syscall_enter(void *ignore, struct pt_regs *regs, long id)
 	if (!rec)
 		return;
 
+	/*
+	 * The per-CPU buffer is shared with every other perf tracepoint
+	 * handler and is not cleared between uses. Clear the fixed part of
+	 * the record so that the padding between ->nr and ->args does not
+	 * hand stale data from an unrelated event to user space.
+	 */
+	memset(rec, 0, sizeof(*rec));
 	rec->nr = syscall_nr;
 	memcpy(&rec->args, args, sizeof(unsigned long) * sys_data->nb_args);
 
@@ -1608,6 +1615,8 @@ static void perf_syscall_exit(void *ignore, struct pt_regs *regs, long ret)
 	if (!rec)
 		return;
 
+	/* See perf_syscall_enter(): do not leak the padding after ->nr */
+	memset(rec, 0, sizeof(*rec));
 	rec->nr = syscall_nr;
 	rec->ret = syscall_get_return_value(current, regs);
 
