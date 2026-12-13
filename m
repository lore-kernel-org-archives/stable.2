Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797133077;
	b=gqKK2uIzAKEu7+yObWi/3sRvzILji8KrHg2hqV7GuH3XYuEojUMND7ixlEI0LRvDHC0h
	 IvRMOGo2RiYW274WXo6+KuSTcvpf8B8GToZcMRrIvW1LxRoY3kiXMt1BTz0YnitD/wIC/
	 H88V4bXIS0wv6oBHh6oBRRcZYgnAOkxQ2ywVP/FjK0vX5Wa1p5h1JVDwi8O01s6zfsTwM
	 /Kndb/DBOp6dMrzVJ9dNiA2v5A5NX/g7hWZyGzmw/zjMbQg0ZyC67F1NOGQQxDPJ+RcKQ
	 RDPbywnive+JBcnma9mqC1Q1cXa0A1cvpW7b2xHB+TsfaZ3hkheHmSWOHPPJjV58utg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797133077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rn0BJHmm6INE2rcw7KG8hd7V4gz10HP1A/q/2QmpPfg=;
	b=1tR89GihutF3798EbaNNNkve0KRqhX/VtpzRf1J6vTIHdlN0QAvtFavTO1GDF6QdB8XY
	 HRrqvblk0SInbB+cXsd5aAxM9yBoBU876egFFPq9sQUqMVSxcSQevGpza00VaS5RkP+jB
	 sN1FVORCKBmLhGSsrD8dep8CArFNztoq9pJer5YrF/Qtrudmg75jm3mrcK/nFWrBWoKoc
	 SkjkixojTv8nLWIGv9cnh5zM/f8rQxvAiavWfzsuLXojSz/F17Yfmf0cFN7dAHWMto/A5
	 Sb+XXVRwP2yutkgKCuvUxVkE608fD6JEfTVNyITmSsUwyiajoSdWNBv5B1JbF3LD1CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtQynIQo;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A39A5606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 03:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A39A5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtQynIQo
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e47347279so1271357f8f.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 19:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797133075; x=1797737875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rn0BJHmm6INE2rcw7KG8hd7V4gz10HP1A/q/2QmpPfg=;
        b=JtQynIQopC4vJ91bOD7xTY1W42ZJTlC90QDQNk0EnqpnoWTouNJLe3aNFKhnCMg747
         ETbY8UyY18U0yHSr3qD8qKcnLPLPJFKwUdgfsUhj1WWWqruDNV70XSfCCk3B0FbkD6OZ
         CRVOnWaBIYz4xMe5wH2YnDY1JqrKVv56Foz+9mKNGPFU4ebsH9lDjk2z8ip1ksgD22yI
         MbRaJ1xpc+bttVgsI44pEfFCMDjc4o7Mcgka8NNaa4Gt1vAsRo0ql/ovzOpDwSLcvSSr
         lh3VTzBZUfPi5IxZCKvbf507hz3edS0JuIfK8u8gZlNyWl8M8JZUEi096aXGUg4bvLFl
         Cb0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797133075; x=1797737875;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rn0BJHmm6INE2rcw7KG8hd7V4gz10HP1A/q/2QmpPfg=;
        b=HijHY8ukEE4bFaQtwFKbNEHV5VdsGmxoHj90EeMvoc1eELTkrZdCxAQCKRja9D+act
         wNAfRJO9wHM4eZx9KYE1GnIKw7iy7OJUIChbV43+lL0dFZDIydsak7hQYggvMhpdy46K
         TlhUyOHJduRT/yWWYDnINKRXG3W++wEqmPLDXVCRRot1uRFb/gqXbVjPvbYGsfmnjA27
         EFVmKycPizvNBlerD+OKxzKc8Mzo7WebyuSXn8IeQfE5mTjo7nFXqfAGH7jgQ0ApPs8L
         oYBpUgcAropNvskHP5W8xm5RVWs70/bfIvkUF2GxCj750Di/MbZESB820ZBQYXmouFtE
         ACVQ==
X-Forwarded-Encrypted: i=1; AL+hErFqs1Y7n+/sULBg4yIUeHi53t8bFtKEdA2lveTh7tqt9dUP4/EFwBcc1NxuJj1unNWubUyCZGc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIwPdjj/NB6fGvbQkFtkCljLdiPRW/43M0/nSwp9fw4j02KVJa
	Kspmb8e8T3NhbolyKjBKpQ2ELVLkFKNi8MWPokyGkod3sS8OH1bzDTwQ
X-Gm-Gg: AZFdTZfvjxUEztdewgAJ6t0y5v9Hlz7kCe4kxpRQQHULwUcaU9ykVh39KrBCzuHfH3R
	5UVvaQpjXPIL9bN6V8YHehXnDQ6WLVpPkzF59NY0ODz+u5U559MF2XxaswXVqOlimVP9rjpZVty
	N+DD9Vj3MwhVNQskTG4OA2zZ9dR3wnfK5g/I7lcJimwx8NYxuYU+uyJG6/SrX/HSfKXjP/kS6SY
	kiKg5fmKfoUTRXY5rPM2FowxtSEdkIwP0KhBdTMh3bPVdTcohcQIEaQfHN9RUXlInnO9wzxTU+i
	WSLryPAQnhuU4wizMgLLOLF+K3CFIeqrdwbeG3b4Xg4/7JYMkUCWDV3Iuf00tCBjxkye8WHGYvy
	g2oZBXI6NbFUeD0orhTb+O5HBsrWdIZJN2A//92Fe40RSiPIXsoP5gX0Mztfvlf1vXmxPP2zksQ
	cWqIRrAriSYzmtx6pk4BUaf8lCBA1cUtEWw3DPo9wFZBtIdKnfRlN6pehV4zG1sLMCp8/PN24OO
	OWMKQKcbHgk3GRYW+UOSeJxO0xZ3aHi6zO0w63ZNQacgomMDooyTYsQMvQYnDcWeiC3FY7nrWrr
	ID1BOKrAYnYkbBQqw9behvRvnNTlUCMz1DfCnqhzkO/mXEnHdJGGmK8hufQbGNQLqUOSxEXkDcm
	30OIC0u+XDduPLA==
X-Received: by 2002:a05:6000:1acb:b0:4b7:6dcb:e92f with SMTP id ffacd0b85a97d-4e55ad99808mr3758510f8f.21.1797133074814;
        Sat, 12 Dec 2026 19:37:54 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15279csm1133816f8f.7.2026.12.12.19.37.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 19:37:54 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing/syscalls: Fix the user string argument of kexec_file_load
Date: Sun, 13 Dec 2026 03:37:25 +0000
Message-ID: <20261213033725.29486-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The cmdline pointer of kexec_file_load() is argument 3 and its length is
argument 2, but the event was set up to read argument 4 (flags) as the
pointer with argument 3 as the size. The read always faults, so the
command line is never recorded.

Fixes: 011ea0501daa ("tracing: Display some syscall arrays as strings")
Cc: stable@vger.kernel.org # 6.19+
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 kernel/trace/trace_syscalls.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_syscalls.c b/kernel/trace/trace_syscalls.c
index d9190fdc030d..94ac05c8929f 100644
--- a/kernel/trace/trace_syscalls.c
+++ b/kernel/trace/trace_syscalls.c
@@ -1087,10 +1087,10 @@ static void check_faultable_syscall(struct trace_event_call *call, int nr)
 		sys_data->user_arg_is_str = 1;
 		break;
 #ifdef __NR_kexec_file_load
-	/* user arg 4 with size arg at 3 as string */
+	/* user arg 3 with size arg at 2 as string */
 	case __NR_kexec_file_load:
-		sys_data->user_mask = BIT(4);
-		sys_data->user_arg_size = 3;
+		sys_data->user_mask = BIT(3);
+		sys_data->user_arg_size = 2;
 		sys_data->user_arg_is_str = 1;
 		break;
 #endif
-- 
2.55.0

