Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478112;
	b=l9k8jcQz3eRr6oc/28oaqhdyCvkHHQUseQcNX2O8HduOV6RVD5Q+U4fwWWx6+PfB4Bye
	 IsE6T3FiU8SyrpiR+z4HrKsmGLBBZsy/4h8bf3J1DXA3vb16utUOhf2ZB2nwHbqGI5b/3
	 IS7Gioul+nWQaWwIi159qJjUBmT/R7xASC8geMeR4iz54pDz0jvgMhjJU6NS/faSBTZ2w
	 dUYfNbZE4F4YEGOQZE7+FhufQeF0V0slEbGgZxzy4hRCSMHfEfwtcoS6SVyS/6fg9bUnb
	 glZD6eZSbNjqeEcMNM4MUyGve34fYG0YvKWhWqy788WiXDLXNVXxi6etRO0s8rjGuVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JhWWDn/hXmwCdMGsHbkwRBHhOLve+7bdkvKP6eLHV58=;
	b=OepwbUzPRtXtLKsGI1AG6Uk5UHjYV8GveJQqMT5o5dbJXs68fCbqexYDBntU9fd55hPS
	 LzB557Ox2I1yepAOoxgwztATnvQD1zi1RyF7EUyoTPNKgdmNnp2UeqyWUSYoVGdnGBQiJ
	 /k9v+mfCX9fvugR4kb458OpwmklsE6sbbQS0fytHr21REiBtnBiqAMQtnGxk7ARpgCvAb
	 ZXuFQ6WtG7sKb5p0ZnlmwN+ukJiitpapZtqSjnJxHfFhNE/bcPFRzekPefTqJmqmy/b0b
	 ulkw30GRJARBJCNj+BSo3RThbxjLrdqgR+u7vuCU6cn+Sk8fdFjIxYrDABLA0VGH+MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="j/HTx/Ar";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC19F606A685
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC19F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j/HTx/Ar
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so1313343f8f.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478110; x=1799082910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JhWWDn/hXmwCdMGsHbkwRBHhOLve+7bdkvKP6eLHV58=;
        b=j/HTx/ArF5RV83LMDsSAEV0BWuXAiWemHuHZkxYs3uMgRXuEq+Bhjk4ZYulyJVJxrn
         edtd3ogZWDrILSp/k8gnpG0ay3k5tuB3JWBFS60XirRKwVkUqpREQnirmboWGa/dQTv9
         60KaAMRbEDCq/4JWPh4sdS7p/VSiVz19fUNIg6qvUVD00TlKC6wWvG2MdEX9aEfqOOf3
         u02MRK4q2p3rr+3xEG9r5xMUMDfSM9W8XMHpIy8IxZbZYCKghz10HYRb7nHlyrfu0aHt
         sSQk9V/EsLWL/r89Qv5oECyInAUvith3E6x2fdt3ChenCkMEscgMMxqgchmUr+b/VkJA
         VdHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478110; x=1799082910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JhWWDn/hXmwCdMGsHbkwRBHhOLve+7bdkvKP6eLHV58=;
        b=drb1Zjrrrg996IpHifNsLJI89VTlDND6RvA7I/kO4KwQagaMgKMJTafvWNgkUiu7CI
         y0sbZ4k0Nxw1DTqNZ1i4T/Ht44yNyIRhQHDogS86xnzryQmVo5C0Y2emR5NLcNTVpv1f
         3OOsU5PIN4nvtychASwW9sp1/PLODk5ZLba1YV6/ZVThO1hHaoktJGJBS5rBTwuU510s
         uKsHe5hmFER7nT1ZNmGqAuFVhLYG+Ne8rn6FfXcjYxwm4XfqSkDcOUxR6NYziEf1WOtq
         FwI12OxiXLW7rLFTbdh6syGGQtmfGT3w+VzWCy933Op4ti099A9jWvbDckuKLKzPRSmd
         F57g==
X-Gm-Message-State: AB4q+uH1BX6qRbDTFI1ol40UUamTCwryeJ9onJo6Zhtskycj761d5wfX
	uiNFRmsbzf2JaWCvwSX6+qczETQr0nNEB+2OjC0fDwgxZiBUOLhAvVxEOjeOCh3K49U=
X-Gm-Gg: AZFdTZfmrVvPRundlkohDdJoktuSUCS4v7CBJffUmIHnWaib/ursoeApMBnzfsiWzRS
	wAgDDiQ6106HNgnlNkoXeq3FdgT0sumsiMt0E/9gqLVQG47STP12Mfea36rLhdWR4KSPSohzmpB
	74DgkbnDIOySiy6KqqTLwNYPFZqdiJphC7PmD3cCUDS+vDpV4eEv9xyJpg511ylszVjeqaQYH1s
	JhTJXIUiNmSBCFaJfuqlFgxQz0l6TMwm29o/YCJvPiMaArFqdjv1MSkG0BF8wpwOK+hOKCXyecx
	txxF4HvMhR3hq617qBVvF+21riens5TGz8T2xENBil7ziPN9CmimfHYx4XRC4ib+f57Ok9a/ltd
	H8v42gNsWystQanJJKgO2MGOwm11+rVVmMU1ufvYzRfMxqRa3+q1beluOtc/CYLOi0lFzQhR4b7
	5SAqzr2sBqF/2UimwslvpF8iuAM0GnXD0G7EllpfeEYWZAP9QSUKGzvnXNFKB0aScSYGJ3BLrzl
	W5izIMxPjkEwlDpBvTH6JqmUvD/OSeMXfNrp9XkQOql7OH+z10i2KXyBzJFzgPsllnwpO6xMCzS
	gL2aRQPUR21HKBNE/52pGUmuI3O0pjSo03v/oZSKv/8lWzjMZCjqDrUq7kTQ/EULaM/r
X-Received: by 2002:a05:6000:290a:b0:4ef:eff8:61f with SMTP id ffacd0b85a97d-4effe8b8e33mr34377587f8f.39.1798478110119;
        Mon, 28 Dec 2026 09:15:10 -0800 (PST)
Received: from localhost.localdomain ([2a02:810d:80b:7000:4753:7daf:a65e:5355])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm58773931f8f.30.2026.12.28.09.15.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:15:09 -0800 (PST)
From: Arold Ngoumkoue <raskteg.dev@gmail.com>
To: stable@vger.kernel.org
Cc: Hungyu Lin <dennylin0707@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Arold Ngoumkoue <raskteg.dev@gmail.com>
Subject: [PATCH 6.6.y] splice: also clear FMODE_NOWAIT for io_uring splice and sendfile
Date: Mon, 28 Dec 2026 18:15:07 +0100
Message-ID: <20261228171507.195166-1-raskteg.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Backport note: 6.6.y's do_sendfile() still accesses the file through out.file instead of
the fd_file(out) helper, so clear FMODE_NOWAIT on out.file there. The
splice.c changes are unchanged.

Signed-off-by: Arold Ngoumkoue <raskteg.dev@gmail.com>
---
 fs/internal.h   |  1 +
 fs/read_write.c |  1 +
 fs/splice.c     | 21 ++++++++++-----------
 3 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/fs/internal.h b/fs/internal.h
index 576026e1c..596d02f97 100644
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
index f8969809a..df23e29a2 100644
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
index c673b3132..5b15a6abf 100644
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
 
@@ -1261,6 +1261,11 @@ long do_splice(struct file *in, loff_t *off_in, struct file *out,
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
@@ -1351,16 +1356,10 @@ static long __do_splice(struct file *in, loff_t __user *off_in,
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
2.43.0

