Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689613;
	b=q176DQpUmveB0NUUD7VFv4Y6+3h6v/86KHczgKNaSUf8bdB/nDtedDgaNtuloDu5maEN
	 RGa9ka10i64OLjfPApyoJqwxEP7WvEc/0Rw6xBgTX/OeQiUx3e2ia7PCxcc/0wHjtRFJE
	 MqIKqsWuItw3M2W0qM0exBmEDhlzLf6mN0/NiZC+CquFWwez80Fest67U1cJQQnmoOEvp
	 rirqLeDAY3U2R/m0lXss2HaJFMAhX4wSfhtgAE+QxNaen8pvPdPGA2hIIiMpOYxHEKoDK
	 gS/yjvywgtviNEiIGZzOEGudknCPKqcjtK1zaM56cgI8BgLzEvQhEO5zlmlkogDCNeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689613;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JeJLQ4+msMqLuDvoeLGNUuhqBhIejntEGJrfzcEJ9fY=;
	b=ZPfg7R906c/KnFOfMRa8XPXP/MD1KP5NaLj1lcPwTdQCJc4hesXS1vxu1uPniqfJ9cFR
	 Sxs1OC7BiTQQS8Kz+KedIxQjGKzHNK7BtwIgNrS73MgKNDdSntEt/zSSUXzBjF8AkOtNn
	 4+cUT/YFmhH+0f3jBjDsINbzw+9VAF0iVtO9waweYoeeKRcb0NME+rN7N267/d1Pmv+Ed
	 Zzf0vFn+zGonDm8EtU7plJ/MgUWUoMlLQNincljUxWwSG7G24gr4zgPxlRyLVm62tniSo
	 avBbdsU1HndgGjsnznztdF/TUVw5QtimWTLHPHRZ0KAkUPcZlshNGidZw+EnBOWo7YQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMk0Ate5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7312F606A32F;
	Tue,  8 Dec 2026 00:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMk0Ate5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796689613;
	b=FeethqIXiHaRCq5uJGRhq6/++nM/CJPuLAxGvAIT3PHCGt/nC4Uf889Fnk+/NxERzim/
	 qzyPUuxgbNQ5pdJcz1gCr/BxC3Us0D+gJ4L9UNuqOa2jksm279bzbmhn73On4qSFhpUi+
	 XvmvwklP96nWCtLewDJFQR+bn6+CgPctbcwIyf63s1gVXrO5Wg0zanM40tLnAGWtJVroC
	 SCwcguPNi5mO6BRdGV7pxtb0QHAPnF9oLi2+K7CP+u2NUIxngqefrs8gF+R3nR2nct5D9
	 TfWmiOiKdEjmvnR4bJ8gQnNpsTmQppqe+clPjIq2t8PuU46J7PMja/FfvECojCsH5Ng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796689613;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JeJLQ4+msMqLuDvoeLGNUuhqBhIejntEGJrfzcEJ9fY=;
	b=UkyxmQC5EUYTjyhwxrzFeziq31qe+vjJqQYd5Qfh3thujTp2EKijOXR3MhBa2dtGw/T4
	 w6uXbxLS9E7458TiME093TJIzK5lPy3sloz034MfvI+64Ox3ohpBzsyaGC0XgiZIZh7Sw
	 gEVBHoRORorwm6aL3CHqUzDi47hJfqXexsaKzm2cr3eIJjSAqMbZcEQGkHWtuhahyZeAC
	 VgWrLglSwrg6EDDBlrj7F/mW5hKtiRwURWY6/pBVHlC4i7gmJvhrR0qHgVCzpMQm2NkxX
	 b8g8ozghmDheLzZwvVi9hvWDQiZXpF75w30nJbtXf/et+WMuXXJ91h3HsdCWVYw6MXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 745B91F00A04;
	Tue,  8 Dec 2026 00:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689613;
	bh=JeJLQ4+msMqLuDvoeLGNUuhqBhIejntEGJrfzcEJ9fY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SMk0Ate5tOcRBH01BRZjlgwyyxW0zP3a4WzF79YGhoon8W0Br1EV5JNfN3pIgx6Ib
	 cYbSAk2zrRsULzCjQ7bliLAyaxtqM3c1qxzrk6ZClk44TS9IxotIeS4jaRFSu/FmPp
	 VkPDmO/glayjdpQ4iOfn9JlQBhcklauzge9zCgCzPI1h+UPivxYqH5LVxRqw70Gftq
	 Gj2r0n/AtIvNtEuSwfnpm1D3qyHvnN/cWXUFrxVjKrCniEIcERpxgPxYmiQsZbHiLx
	 m4e+J3eyFV6vr1Lc++5Ql2NuW311iFkLZrW/LM1apnZcnboglO1DfSpWralculk2vO
	 iMLZeRIwB3DMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 01A6E50FDA;
	Tue,  8 Dec 2026 00:26:52 +0000 (UTC)
From: Bernd Schubert via B4 Relay <devnull+bernd.bsbernd.com@kernel.org>
Date: Tue, 08 Dec 2026 01:26:33 +0100
Subject: [PATCH 2/9] fuse-uring: run commands issued without uring_lock
 from task work
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-fuse-fixes-for-7-5-v1-2-eb4f38af7c76@bsbernd.com>
References: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com>
In-Reply-To: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com>
To: fuse-devel@lists.linux.dev, Miklos Szeredi <miklos@szeredi.hu>, 
 Bernd Schubert <bschubert@ddn.com>, Luis Henriques <luis@igalia.com>, 
 Shuah Khan <shuah@kernel.org>, Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <mszeredi@redhat.com>, 
 Joanne Koong <joannelkoong@gmail.com>, 
 Pavel Begunkov <asml.silence@gmail.com>, linux-kselftest@vger.kernel.org, 
 Bernd Schubert <bernd@bsbernd.com>, stable@vger.kernel.org, 
 Lee Seong Hyeon <ihopenre@gmail.com>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=3773; i=bernd@bsbernd.com;
 h=from:subject:message-id;
 bh=o9C8MuJre8x2CNxPBq/pHd568OFtYgZNNTmocrsmIbc=;
 b=owGbwMvMwCFm9Dnz3fRepz+Mp9WSGLLF/Y43yk7iDTjcfmLTnf9Z7DfZv/BUtBd87en8LjCP/
 0CGesr2jlIWBjEOBlkxRZYuiT22U/7xyap9XX8dZg4rE8gQBi5OAZiI6SaG/6X7cmSv/G+690X/
 kEeYxjnWxcvv7mg8dDrlJLND/cpJn98w/I9xM+G1m273i89+he7Wb6UMgucyWLom+O78PYd3wVH
 RU0wA
X-Developer-Key: i=bernd@bsbernd.com; a=openpgp;
 fpr=8A18BC3D94FE0E1D26F5AFD732F369EE978D42FC
X-Endpoint-Received: by B4 Relay for bernd@bsbernd.com/default with
 auth_id=772
X-Original-From: Bernd Schubert <bernd@bsbernd.com>
Reply-To: bernd@bsbernd.com
Content-Transfer-Encoding: 7bit

From: Bernd Schubert <bernd@bsbernd.com>

A FUSE server that set IOSQE_ASYNC on a COMMIT_AND_FETCH SQE had the
commit issued from an io-wq worker, without uring_lock.
fuse_uring_send() completed cmd A after dropping queue->lock, while A
was still on the io-uring cancelable list.

The server could commit the next request on the same entry with cmd B
before A completed. fuse_uring_cancel() runs under uring_lock, which
did not keep it away from the io-wq worker:

  CPU0 (io-wq, IOSQE_ASYNC, cmd A)      CPU1 (server)

  fuse_uring_commit_fetch(A)
    fuse_uring_send(ent, A)
      spin_lock(&queue->lock)
      ent->state = FRRS_USERSPACE
      ent->cmd = NULL
      fuse_uring_add_to_pq(ent)
      spin_unlock(&queue->lock)
                                        fuse_uring_commit_fetch(B)
                                          ent->cmd = B
                                          fuse_uring_ent_avail(ent)
                                            ent->state = FRRS_AVAILABLE
                                        io_uring_release()
                                          fuse_uring_cancel(A)
                                            ent->state == FRRS_AVAILABLE
                                            io_uring_cmd_done(A, -ENOTCONN)
                                            kfree(ent)
      io_uring_cmd_done(A, 0)
        // A completed twice
                                          fuse_uring_cancel(B)
                                            uring_cmd_to_ring_ent(B)
                                            // use-after-free of ent

Solution is to re-enqueue requests to task work, similar to how
ublk_drv handles it.
Generic recommendation is that IOSQE_ASYNC should not be used for FUSE
SQEs, there is no gain: the queues are per core, and an io-wq worker adds
a thread switch per command.

Fixes: b6236c8407cb ("fuse: {io-uring} Prevent mount point hang on fuse-server termination")
Fixes: 198f45eeb9f7 ("fuse-uring: fix moving cancelled entry to ent_in_userspace list")
Cc: stable@vger.kernel.org
Reported-by: Lee Seong Hyeon <ihopenre@gmail.com>
Signed-off-by: Bernd Schubert <bernd@bsbernd.com>
---
 fs/fuse/dev_uring.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/fs/fuse/dev_uring.c b/fs/fuse/dev_uring.c
index 460776cd69cd..2697607fb906 100644
--- a/fs/fuse/dev_uring.c
+++ b/fs/fuse/dev_uring.c
@@ -1644,6 +1644,21 @@ static int fuse_uring_add_bufpool(struct io_uring_cmd *cmd,
 	return 0;
 }
 
+/* Runs a command that io-wq issued without uring_lock again, under uring_lock */
+static void fuse_uring_cmd_in_task(struct io_tw_req tw_req, io_tw_token_t tw)
+{
+	/* fuse_uring_cmd() checked IO_URING_F_SQE128 before queuing this */
+	unsigned int issue_flags = IO_URING_CMD_TASK_WORK_ISSUE_FLAGS |
+				   IO_URING_F_SQE128;
+	struct io_uring_cmd *cmd = io_uring_cmd_from_tw(tw_req);
+	int ret = -ECANCELED;
+
+	if (!tw.cancel)
+		ret = fuse_uring_cmd(cmd, issue_flags);
+	if (ret != -EIOCBQUEUED)
+		io_uring_cmd_done(cmd, ret, issue_flags);
+}
+
 /*
  * Entry function from io_uring to handle the given passthrough command
  * (op code IORING_OP_URING_CMD)
@@ -1664,6 +1679,15 @@ int fuse_uring_cmd(struct io_uring_cmd *cmd, unsigned int issue_flags)
 	if (!(issue_flags & IO_URING_F_SQE128))
 		return -EINVAL;
 
+	/*
+	 * SQE issues with IOSQE_ASYNC flag, which is not recommended for fuse.
+	 * Avoid code exception and run via task work to acquire io_uring lock.
+	 */
+	if (unlikely(issue_flags & IO_URING_F_UNLOCKED)) {
+		io_uring_cmd_complete_in_task(cmd, fuse_uring_cmd_in_task);
+		return -EIOCBQUEUED;
+	}
+
 	fud = fuse_get_dev(cmd->file);
 	if (IS_ERR(fud)) {
 		pr_info_ratelimited("No fuse device found\n");

-- 
2.55.0


