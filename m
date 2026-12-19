Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720601;
	b=A9s6EtPqgdOYvsBU1MISCrCr/cHArStMuiclrbtI9Megm/jNI1uuiLUO7UnfLyR3eaNA
	 StMn0/FPnSB87lAKnq6NcG6zPAzNgcK5OmOfMPw05gECc81aV6u8sDfCY/aq4sL/qLbXe
	 g6GR7h1F2BhIGtQE/+diiZUzlwp2V+50ABhHHUJbwa5704V2LUDkEELSuSqH4TjYNu+/7
	 Aey/h9BByOeiwtjLKOIQ76uqQAhO/+ubhY1KE0m44sNgh4mGQA/E3RklEAIN663o5Cmd9
	 nBHxF5vW5bgQ7bScWk8AiIbrsvknn8LiEJ7uOwgAus9BSWzpg9Zqn5bc03ZtSMTAguQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720601;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nTT+FhsZrXr5kVWyn74f8y7Oplwh44j5xXSQmxNzHqM=;
	b=TJ7i0Dd9qXTIntTM7f+fYM17J0u/5bZjJXfmEeP1cbOojPerbV9pv/EWgFLVW2yQaAB3
	 XVzdkMbr0SiDG3LVLZXJ9d5sVOY/VGIIYSW/cghV955YXftwq1gtWpbU++rYh2dKo4dSF
	 SvRvRI70dXhhi+bcIFq0DkL6KsOCPTDLaojbaZH+yn06g9WdBQvcKvnjQchMXsHmJ9TOz
	 m+mM5W+yWBTlyxrLxkXaSB8hGOMoaHvaGCnXeKXNcksMh2Soz09krmxq2Muu2xYnr5Ru0
	 mByNhisBiHQWV8r7m/cwGknQgnUlehDaJ8kBVzY1BzO4N2OmjnmshQGyP03IyYW1W+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYxUiPDU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CC0606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 22:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYxUiPDU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A78411F000D9;
	Sat, 19 Dec 2026 22:50:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797720601;
	bh=nTT+FhsZrXr5kVWyn74f8y7Oplwh44j5xXSQmxNzHqM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lYxUiPDU7MNZFMm37pmOVlwVHMCl0JGIQUEJaO3JVqRoPSMqiEe50Uo3HZah8liBD
	 rrD813jhpPK18gmpgx8UgrMor9Vstt6jSDkxjIWaqtIyfL3OTtbw4tgVEMBfBbdPmZ
	 xrO/b2lUOouydUmdEkK1e4QnnbMv+ppdcYBtYxFpU+afz9J19zoKAiYANbSrQusAc/
	 ReWG8+aZ6yWYbOky2KSFwlpZNy4cPd25w3OmTmN1RDDHjldBA8J+wZ/6l2sydBZCr6
	 TBpmn/MgIKKAPSUkNjbp4n1M1DmNZTw6ADWlgA0Z+bO5GBEAyko7O1DISB2mF01Sl7
	 XlZ1eSUmqBbjw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Hungyu Lin <dennylin0707@gmail.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] splice: also clear FMODE_NOWAIT for io_uring splice and sendfile
Date: Sat, 19 Dec 2026 17:49:59 -0500
Message-ID: <20261219224949.3077286-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121934-hedging-oboe-0838@gregkh>
References: <2026121934-hedging-oboe-0838@gregkh>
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

From: Hungyu Lin <dennylin0707@gmail.com>

[ Upstream commit af992e15b9c0696f8faf51e1dd5e6b3ee186de6a ]

Splice holds the pipe lock around I/O, so commit 0f99fc513ddd ("splice:
clear FMODE_NOWAIT on file if splice/vmsplice is used") clears
FMODE_NOWAIT on a pipe that splice uses. It does this with
pipe_clear_nowait() in __do_splice(), which only splice(2) goes through.

do_splice() is also used by io_uring for IORING_OP_SPLICE, and
sendfile() to a pipe calls splice_file_to_pipe() directly, so neither
clears the flag. If either one blocks with the pipe locked, e.g. on a
socket, preadv2() or pwritev2() with RWF_NOWAIT on that pipe sleeps on
the pipe lock instead of failing with -EOPNOTSUPP as it does after
splice(2).

Move the pipe_clear_nowait() calls from __do_splice() to do_splice(), so
they're done for io_uring as well, and clear the flag on the output pipe
in do_sendfile().

Fixes: afed6271f5b0 ("pipe: set FMODE_NOWAIT on pipes")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Link: https://patch.msgid.link/20261209224600.4033-1-dennylin0707@gmail.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
[ sashal: Changed pipe_clear_nowait(fd_file(out)) to pipe_clear_nowait(out.file). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/internal.h   |  1 +
 fs/read_write.c |  1 +
 fs/splice.c     | 21 ++++++++++-----------
 3 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/fs/internal.h b/fs/internal.h
index 576026e1ce3aa..596d02f97d6a7 100644
--- a/fs/internal.h
+++ b/fs/internal.h
@@ -236,6 +236,7 @@ int do_statx(int dfd, struct filename *filename, unsigned int flags,
 /*
  * fs/splice.c:
  */
+void pipe_clear_nowait(struct file *file);
 long splice_file_to_pipe(struct file *in,
 			 struct pipe_inode_info *opipe,
 			 loff_t *offset,
diff --git a/fs/read_write.c b/fs/read_write.c
index f8969809a90d6..df23e29a2fad0 100644
--- a/fs/read_write.c
+++ b/fs/read_write.c
@@ -1257,6 +1257,7 @@ static ssize_t do_sendfile(int out_fd, int in_fd, loff_t *ppos,
 					  count, fl);
 		file_end_write(out.file);
 	} else {
+		pipe_clear_nowait(out.file);
 		if (out.file->f_flags & O_NONBLOCK)
 			fl |= SPLICE_F_NONBLOCK;
 
diff --git a/fs/splice.c b/fs/splice.c
index d4a042c1a24f1..777dd8a2a17f0 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -45,7 +45,7 @@
  * here if set to avoid blocking other users of this pipe if splice is
  * being done on it.
  */
-static noinline void pipe_clear_nowait(struct file *file)
+noinline void pipe_clear_nowait(struct file *file)
 {
 	fmode_t fmode = READ_ONCE(file->f_mode);
 
@@ -1262,6 +1262,11 @@ long do_splice(struct file *in, loff_t *off_in, struct file *out,
 	ipipe = get_pipe_info(in, true);
 	opipe = get_pipe_info(out, true);
 
+	if (ipipe)
+		pipe_clear_nowait(in);
+	if (opipe)
+		pipe_clear_nowait(out);
+
 	if (ipipe && opipe) {
 		if (off_in || off_out)
 			return -ESPIPE;
@@ -1352,16 +1357,10 @@ static long __do_splice(struct file *in, loff_t __user *off_in,
 	ipipe = get_pipe_info(in, true);
 	opipe = get_pipe_info(out, true);
 
-	if (ipipe) {
-		if (off_in)
-			return -ESPIPE;
-		pipe_clear_nowait(in);
-	}
-	if (opipe) {
-		if (off_out)
-			return -ESPIPE;
-		pipe_clear_nowait(out);
-	}
+	if (ipipe && off_in)
+		return -ESPIPE;
+	if (opipe && off_out)
+		return -ESPIPE;
 
 	if (off_out) {
 		if (copy_from_user(&offset, off_out, sizeof(loff_t)))
-- 
2.53.0

