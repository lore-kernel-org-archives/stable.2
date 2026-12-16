Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386837;
	b=X40wzoLMfuh0mCoUD6VS2amKXcmF64d0VW4Im7Fg1j63Eep2m8p+QK8a9ruzPI1JFAGG
	 5OK3+ui5f77lTqKKV5qDDmUBpRG3oql9n8a0EpLBRyl9BcFY5DG5UxPeBlhkpau0irMc1
	 k6TP2fD4LooQoT/DAipNCDn4szClb0QafGWTSuIeyOK4Z3Mq3gym/J7bvTT17ZiYiMHKR
	 z8v+TovARUaoVueaTUXOKDqLC/Epjwr52giala8YtlKKyQqrfx4/EPhEzTwUY1+Sk4p3H
	 s+nThm/3AWVQnchQO8GcoBAwms2cjHZQ1l/VyHJO6L2tGv4Ky6Z+rg6U6OsJ3z1j3bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386837;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=leEoW07iLH27NqhPnIKXob+jB3fMhT7ElXP2Jc/aypI=;
	b=JvZbtYoBFk0D7SL2taxjCCLrzAIiMwA8CTPF/hw9hdcyrX88q56/lXpFC6aHvaapPW9j
	 oz53TTf69dKfS6zLp6qLQEosVl4zFQprucPFe/1CY4WGxh8tEQL8LUZ2QfpyfppYOHqW2
	 egRdw98TdTf98bgXI+1DGOsiWst3qKj+7sYNc02jQVN3K/fmv92uXV5UWenTLdBLP0I35
	 7UhqIevnmf+YCBshRQWjhyUy3CBMikDCVbh+EdFJGvV19YiY/cICgbsktMdCUXDsY+jRs
	 rFqLBQPuuqlf57kQjYnTPf/W+3+aF7Eebndh7BtL7ov14hFn3aqcD0C601zhajLi3vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsXlKk0m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4C3606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsXlKk0m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B483D1F01565;
	Wed, 16 Dec 2026 02:07:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386837;
	bh=leEoW07iLH27NqhPnIKXob+jB3fMhT7ElXP2Jc/aypI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EsXlKk0mjsIXHe8TMPnnlWIM5fAtwvHozmaSC+VBKfWSSerZFBC91rD3EcQ4zijkx
	 hMTt0mrCmt7UdwgdfhaBSC1MKF5jgYF31afsiIG4KiiWpxUaX892IaIBFV6W8J6AvZ
	 RVM4MB7HWImA2J0ZUaxvs0V+jxsrBgv2GTIUAedfl8JQ+OBRtcMfbQjCm4vyuACnm6
	 PHSz+5PNNVyBP5KMU13KvVXI7/LRPUI9HGUPwIvT4GR6XWqP+GKTOlhnGDy2XpZXEg
	 o05tbxnT2ZNa5IoTadCxtwRq2rqTECljWb4HBUW1y7Omt5oxxdnesiYOGCXpgDFrDM
	 6D9Tn1LZLZ1dg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: David Carlier <devnexen@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/3] fprobe: Terminate the fgraph_data list when the reservation is not filled
Date: Tue, 15 Dec 2026 21:07:13 -0500
Message-ID: <20261216020659.1505835-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216020659.1505835-1-sashal@kernel.org>
References: <2026121504-punctual-crock-95a5@gregkh>
 <20261216020659.1505835-1-sashal@kernel.org>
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

From: David Carlier <devnexen@gmail.com>

[ Upstream commit 1d653a183973f5283a3db5a38cd5e195eb152244 ]

fprobe_fgraph_entry() reserves shadow stack space for every fprobe with
an exit handler, but only fills it for those whose entry handler returns
0. fgraph_reserve_data() does not clear the area, so fprobe_return()
parses the unused tail as headers left over from an earlier call, and an
exit handler can run twice or despite its entry handler asking to skip
it.

Write a zero word after the last entry to terminate the walk. A zeroed
slot does not decode to a NULL fprobe on the arches that encode the
header into one unsigned long, since arch_decode_fprobe_header_fp() ORs
in FPROBE_HEADER_MSB_PATTERN, so make read_fprobe_header() return NULL
for a zeroed slot.

Link: https://lore.kernel.org/all/20260917212407.384468-1-devnexen@gmail.com/

Fixes: e0a384434ae1 ("tracing: fprobe: do not zero out unused fgraph_data")
Cc: stable@vger.kernel.org
Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Stable-dep-of: 9b053c350a4a ("fprobe: Use unique IDs to tell fprobes apart")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/fprobe.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 6b1b832e488ef..5262a67f2aeff 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -175,6 +175,11 @@ static inline bool write_fprobe_header(unsigned long *stack,
 static inline void read_fprobe_header(unsigned long *stack,
 					struct fprobe **fp, unsigned int *size_words)
 {
+	if (!*stack) {
+		*fp = NULL;
+		*size_words = 0;
+		return;
+	}
 	*fp = arch_decode_fprobe_header_fp(*stack);
 	*size_words = arch_decode_fprobe_header_size(*stack);
 }
@@ -207,6 +212,12 @@ static inline void read_fprobe_header(unsigned long *stack,
 {
 	struct __fprobe_header *fph = (struct __fprobe_header *)stack;
 
+	if (!*stack) {
+		*fp = NULL;
+		*size_words = 0;
+		return;
+	}
+
 	*fp = fph->fp;
 	*size_words = fph->size_words;
 }
@@ -510,6 +521,10 @@ static int fprobe_fgraph_entry(struct ftrace_graph_ent *trace, struct fgraph_ops
 	if (used < reserved_words)
 		memset(fgraph_data + used, 0, reserved_words - used);
 
+	/* Terminate the list, fgraph_reserve_data() does not clear it. */
+	if (used && used < reserved_words)
+		fgraph_data[used] = 0;
+
 	/* If any exit_handler is set, data must be used. */
 	return used != 0;
 }
-- 
2.53.0

