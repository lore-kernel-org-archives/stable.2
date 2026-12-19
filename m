Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697459;
	b=hCOSvhP1WURuci4JRjoOEqrE8+qcwfAKhZOIvhxymKKqxPPJjFbf6cv8TWY6gR6jKaut
	 cat6uENZatoQi/0C3NWbP4n1p/El87kEEzM31bx9WLqjXfc0+rD/dWwt/YWVaQKTL0JLg
	 B8ov8xq7z8Z/zB439F3yMz5v7DN8njnc40ro9KPS8rM6Tdv0W+0pDwxmLpAc/J1KlWwEC
	 9OrKpF8g/vQStIVDLrQBfPXXqBKUJzI24oV0yBzQ5OEwQ/vIu15dvuwaSRRD4dzOVKetE
	 MAqXpINQyQgKuhGQGtdIsN0yBOzgExdYtEQrMMLTbM9o1WnmIDTSNME1Z3380Ot11nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697459;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cEZJn8la7S7zrMdYDacyX3lm0a5QW6+Ow7/UmI8ChM8=;
	b=zp5y3Qsb0ekMLqtX+tQObOcl8u5bUl6mrX+plv7yzfMBhNGWCdZxv/gTMEBzLs8EbpMY
	 rArnrZwTM7XFqlniepURa+c70ee5dYBuxsI78mLCY3PyIA+ukQwDCBdhGkaBz1FIwz0vf
	 COUu9BDDVQy8X7noFWCoX8G8PzHFKy7J8x8pUcs4uNqww1ec/MLzdc8koev3W8Wjp2v8t
	 7dOx8T+lmZuK7Sjo4r81mii00tToP7dYRM0L12Wso8SmP7S5LJnADP1ilC8IYzGtaF13j
	 PJRbJyhc+ICjmlSU76QoZ0k0T0NCybvOJgBsGgmWzVnp+SxbNTWitN9amXoC+qzxgeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="AJWcF/yA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C2F606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 16:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AJWcF/yA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 859831F000D9;
	Sat, 19 Dec 2026 16:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797697459;
	bh=cEZJn8la7S7zrMdYDacyX3lm0a5QW6+Ow7/UmI8ChM8=;
	h=Subject:To:Cc:From:Date;
	b=AJWcF/yAviE2E3BuXVEF3eSx3hLiXnJe2kNdXOacpGUxwtUSaa8nd5bEK7uDMKXpa
	 zC2yDRNFKpbc82UgKlaIvGgGisPYGf1l2lsMhkYVP/qXRVJbqUsjCwEgRYnoHdxZXx
	 7bFbzhkTF06q4vOUH1vOvCTxflWaAhDjGpiJp5eg=
Subject: FAILED: patch "[PATCH] splice: also clear FMODE_NOWAIT for io_uring splice and" failed to apply to 6.6-stable tree
To: dennylin0707@gmail.com,brauner@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:49:34 +0100
Message-ID: <2026121934-hedging-oboe-0838@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x af992e15b9c0696f8faf51e1dd5e6b3ee186de6a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121934-hedging-oboe-0838@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From af992e15b9c0696f8faf51e1dd5e6b3ee186de6a Mon Sep 17 00:00:00 2001
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Wed, 9 Dec 2026 22:46:00 +0000
Subject: [PATCH] splice: also clear FMODE_NOWAIT for io_uring splice and
 sendfile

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

diff --git a/fs/internal.h b/fs/internal.h
index 3f2fbac40f8e..d3d6b071afc5 100644
--- a/fs/internal.h
+++ b/fs/internal.h
@@ -265,6 +265,7 @@ int do_statx_fd(int fd, unsigned int flags, unsigned int mask,
 /*
  * fs/splice.c:
  */
+void pipe_clear_nowait(struct file *file);
 ssize_t splice_file_to_pipe(struct file *in,
 			    struct pipe_inode_info *opipe,
 			    loff_t *offset,
diff --git a/fs/read_write.c b/fs/read_write.c
index b15522cf96cd..24081ecb4777 100644
--- a/fs/read_write.c
+++ b/fs/read_write.c
@@ -1351,6 +1351,7 @@ static ssize_t do_sendfile(int out_fd, int in_fd, loff_t *ppos,
 		retval = do_splice_direct(fd_file(in), &pos, fd_file(out), &out_pos,
 					  count, fl);
 	} else {
+		pipe_clear_nowait(fd_file(out));
 		if (fd_file(out)->f_flags & O_NONBLOCK)
 			fl |= SPLICE_F_NONBLOCK;
 
diff --git a/fs/splice.c b/fs/splice.c
index 968a98fca238..7d269b4893e8 100644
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
 
@@ -1268,6 +1268,11 @@ ssize_t do_splice(struct file *in, loff_t *off_in, struct file *out,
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
@@ -1362,16 +1367,10 @@ static ssize_t __do_splice(struct file *in, loff_t __user *off_in,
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

