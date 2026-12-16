Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392221;
	b=K1PipXKDHC0+ceOtyufpkb8pKHv8JZPbA7NrOvaDGMadNLUHFdd8OoCtCgvmeSnqdKOY
	 o2HyPI3IrM6o0IcIXpb+v6ZHkgesqMXBA/R5WbfQI/vCs9+HIHsT3fYfloDKWYCuzxPpD
	 WBSFjCspjvtDGnaU0hXLZvXxJJDiP1aHQfqZkOS0xlPg8e0QjlEUXbEVcJ1XalJy6gpKs
	 bS1YCiWYC2PPscQTeiUgLmR6VcHlPeXyq7B+JhfpP6v/Ct0DTjoKYtsA7115A1FNEtQXN
	 w2O9Qdhm5zBfk3s5t9LFFcs6xz25nbncPspyRtiMs+jUo8FDFtZCE3IkacWdDm6mJSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p/6m1cAVFsbzZLeH+5f5zDrKoPJBpyByaGoDWjjVf+U=;
	b=Z/tH5WKgoZ2g5y6BgbDcpFolmDCl0TzgdOkYCkckg34N9sILv894Ckw0ZuDa0NvDkcgG
	 cFm8FuUpqe2fujFex5vhOWpNQJ3b+AWS9Wr3QAz8HuROjht8XO8DVtiFb7CEcyo98G37b
	 kLIq/G9OxeHKsBmGITg/WJKGfqICg5J8ot94qVVmLiW2bo1zNdBVnf8FUibyMyYL92Mzg
	 UpWplvfRr8QyYJGCZJlTW9L9ypJ+VXoSjZ0eJ6i3QFZHfT2X2qfiZRmQex4z672ONZMDd
	 oLJrSkRVMQiMVeWGFngGiDdeaPyuAyc8K3JjELNdfNNdjOowelzpeemQVg4jb87SpGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPfBjex2;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE05A606A324
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 03:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE05A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPfBjex2
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e62bd929acso749435b3a.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 19:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392220; x=1797997020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p/6m1cAVFsbzZLeH+5f5zDrKoPJBpyByaGoDWjjVf+U=;
        b=hPfBjex2XVvRwT4QmXzEC6HHu7h5sAqZsM3Y8lx8kWMC1hGqUCIHn5ILb/Q40arEZ7
         hfcLpV1sXN3ZA0kssPHJPKXAy5jvN5vmv5SUrvqpjSGXPDSaxafQhtTlg4+2vtbYW8iG
         qbG3F3fSu3rHkuV1FVXcGFOughSGZQXcf4HKUpuAWpMWYvAVMAIDAj5rLIJRMLIHSZr9
         xiLyE7O7r9l3/FKXek0pfFISN1jnEqe097fKELWrSKGZPCQ706kVC55LgIBIvt7d7s/q
         hiwoYcQhp4CFhvPSL99XE5xueGq4Oz71odxTHXFbT0pzDzT7RagHqNRoc/FPASCWTo1N
         P+UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392220; x=1797997020;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p/6m1cAVFsbzZLeH+5f5zDrKoPJBpyByaGoDWjjVf+U=;
        b=Bjph2AN74T3rP8BfBk5sacmFDxj/CqHkyCyIkeKZbMbJ1fdYvFY53FvwA6bAliPECi
         /ItgQ/zors0xEMPZ9Y0Ss/z6jWnZem+tnldPiXcyPSiZhXAXafVlfvHP7CvCyCJb7kES
         kWF7lnF7KxLh5tgkWdY6uRX+sfVt6Px//5n9tsmvClX3lUnyA5IOfp5Jupdz/+W1A3sL
         h3VkkWB/Mzypn34fzIoX50fbcjC2K11cm/YmeyhkOfc06suhBeHNNsvra7iKzSEF2PQE
         8/tyFZwSroOyK/q89mwSf7TST+B1wkKFNACZ2Lrmsp0mOksRc8wNe0NZhiGqpOmABFGM
         Xi1Q==
X-Forwarded-Encrypted: i=1; AL+hErGGN4Ji+Xw/CgYohDxbDnzdekT8ARrmj0InXXCsz+lQFTmWO6QISuJmuMaX8cOdCvvy8A1IcZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOjm9OXdD7hx9s4wFknDD8TXAwScrkNMFpCk9EUsB9Dy7sCz1T
	F29BSvGEeTwN5AtS/SAMMxGkqg+pVH8KywG5aeppX6fJ828FK0VFyCo=
X-Gm-Gg: AZFdTZdXilFhoTpiWeNG8BPUcNQ1HWkmdG45KK0ZzAuDzYFpS3Foqn7Z6Kr1WOaaaBg
	LgsJ/7dz+Q4RVVH3hfpLElmbpKmwnRpNK8mA6yIB2sH58G6pquwAdKMFhYfgOfSWFYgNA7FZZnk
	7Erh84PQzFx+EBfEQ31hb5C3QFnsHAJxquACJHZn7lNO9cPUN5/n5icdhXKQ2//Oy+qUyWEtUeH
	aRAIvXSYYHtaU0FIt155ku5Ns3mH6s16EWOF5lLsEq2FOyFrdzo4NefnP1s236HoVpBK5Av7EFp
	cVhrv3KKRo8J0DtfS9viRlMOHnXIM/qzPAyofPnICv1InCfXsqfgy9D/rsqRGOZ8uk5akx6ppwl
	s12QvzPeVw861yimpOeCwPPRpw5wUP4q6rWL1oQPwybdfjWAb0OPbn8YBrUy6H2MHIdh6u85j+k
	gQMfls2NBgJcVjR6hlQspVNX+/hVlt1iT7VPEzm0Ol+al/RVmfOdvfHlYxzUY9/996NWAlAVzHz
	5I46104h7VUPYcTqmYGco/uWFkc7r6Ai3UlL08MhPf/HAx5ffi4BkluSj/pSW4QVY32ROpoCmfN
	vZS57ccs0OrZY/z5Fp993RFbT/aF+riapllBWBAnlVaTB6su51clZRHlT8aEyYwK4+vv6vY7Xws
	p
X-Received: by 2002:a05:6a00:800c:b0:88b:9eca:951a with SMTP id d2e1a72fcca58-8f0a0586d10mr749044b3a.1.1797392220091;
        Tue, 15 Dec 2026 19:37:00 -0800 (PST)
Received: from Jinwoo-Park.tailf4dc5a.ts.net ([220.73.47.51])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab74110sm3487585b3a.57.2026.12.15.19.36.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:36:59 -0800 (PST)
From: Jinwoo Park <jinwoopark2202@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jinwoo Park <jinwoopark2202@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing/syscalls: Zero the padding of perf syscall event records
Date: Wed, 16 Dec 2026 12:33:48 +0900
Message-Id: <20261216033348.1971-1-jinwoopark2202@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The problem was found with the help of an AI coding assistant during a
review of the perf tracepoint code and confirmed with a reproducer.

Fixes: 53cf810b1934 ("tracing: Allow syscall trace events for non privileged users")
Cc: stable@vger.kernel.org
Assisted-by: ClaudeCode:claude-mythos-5-2
Signed-off-by: Jinwoo Park <jinwoopark2202@gmail.com>
---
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
 
