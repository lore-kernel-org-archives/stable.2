Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669617;
	b=dPdKe81epBg0AT7O4F4u45yqy06D7Z1J4NZBIPjsqx+TroZVlGVmkjujnYrPUvjdUjWI
	 K+RVJo3LZDKgACV+R9zUmfh/1yeFg8NSHjjePviRLt6WsSC6SIjwKFn+Kf8i8I7Y869BQ
	 3Dfce6iR9RP/f0reCMSKpwDpvvmkVW/JM0h5xRQA9S73lsc0qsR4vIZRS7X8w/J3qHdzQ
	 M8Pj26Z6idTxvv2blm3wkKCX8K3iGnrk3EJt3j9HByFRk2Bs8z6/iPLgHluqFoDSIV9Nc
	 6A2zwfNZVTdTWONUO+ANBYfHsJDwJLaR30rWrqjftSwd0viuBdQmkynjWf36qQsI8gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669617;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=uNqi/vlIPpRVnpuUJND3kdc7gCtolhBflgwPr4Kz2Rs=;
	b=DfR+rVBs7edS274kaRfI3n5OmCEt6b4I8DvGQPDPASfNc3aWYwOxCOROGzUNhfpMMOVi
	 LMIyc4J2HQmaWgAwXPhZFSWg4ct5lMiK1LebzgV4aLmza3YVxeTpBSqnzHIpxEKYUtwc+
	 eccgXMSRp/kwxlL+Qh0u2NtyQLa10Ho6ubvFWyTjNqi0+mJgs8tSLCs8ARtO6KxoO7Y4N
	 iI1PZqR89Pez5l6gnZJ1O8H+v3mBZigOF5Lo5/O8RrRo2yx+37nf0JeA7vH228EhaJPSX
	 q9XP5hdX67oZcKARdDRRq817InszivI7EhwXHZzSggqnq9dszJNHe+saQs9JGxXFFkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=NbQVk+Yc;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 558E6606A31D;
	Mon,  7 Dec 2026 18:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 558E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=NbQVk+Yc
Received: from smtpclient.apple (unknown [IPV6:240e:305:1b9d:c001:b47a:e9f6:978c:2c06])
	by smtp.qiye.163.com (Hmail) with ESMTP id 700a38d23;
	Tue, 8 Dec 2026 02:53:32 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] coda: init vc_mutex before register_chrdev()
Message-Id: <18302B6B-381B-4F3A-96F0-AD42DD743F1B@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 02:53:21 +0800
Cc: codalist@coda.cs.cmu.edu,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Jan Harkes <jaharkes@cs.cmu.edu>,
 coda@cs.cmu.edu
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa251daa02203a1kunm82ed55b81260e5
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQhhDVhhNGU0aHU9OGUlISVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJT0seQUhLTkFKGUIfQRhLS0pBGU9MGkEeQh1NQUJMQxhBSR
	hLTVlXWRYaDxIVHRRZQVlPS0hVSktJSE5DQ1VKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=NbQVk+Ycd6l3GAE/vd7SkTCDLmLbCt9PAexLGjDJVaOorPc7NYBA/ut1NTVHNrMgUEbSRfZFilXQ/Cca0h6p6t1tHcQm1oCehmFgFnMKn7iSoE2nAnUNMHdqCacU8GkjUPA50g+8wwpHykzpAucqkejMnlBE4xysiY+0FqDZ1TY=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=uNqi/vlIPpRVnpuUJND3kdc7gCtolhBflgwPr4Kz2Rs=;
	h=date:mime-version:subject:message-id:from;

init_coda_psdev() calls register_chrdev() before it runs mutex_init()
on coda_comms[].vc_mutex.  coda_comms is a zero-filled static array,
so once register_chrdev() has returned, an open() of a device node
with that major number reaches coda_psdev_open(), which locks
vcp->vc_mutex while that mutex is still all zero.  The module's own
/dev/cfsN nodes are created in the same loop, after their
mutex_init(), so reaching the window takes a node that is already
there: someone with CAP_MKNOD creates a major-67 node, coda is
loaded, and an open() that lands in the window hits the lock.

With CONFIG_DEBUG_MUTEXES the first lock in that window trips the
magic check in __mutex_lock().  The check runs through
DEBUG_LOCKS_WARN_ON(), which also switches lock debugging off for the
rest of the boot.  One WARNING is printed, then the open completes.
Trace from a v7.3 KASAN/lockdep test kernel with an unmodified coda
module:

 DEBUG_LOCKS_WARN_ON(lock->magic !=3D lock)
 WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0xa42/0x1500
 CPU: 1 UID: 0 PID: 88 Comm: coda_open_loop Not tainted 7.3.0 #1 =
PREEMPT(lazy)
 RIP: 0010:__mutex_lock+0xa49/0x1500
 Call Trace:
  <TASK>
  coda_psdev_open+0x75/0x1a0 [coda]
  chrdev_open+0x159/0x370
  do_dentry_open+0x253/0x850
  vfs_open+0x5a/0x1b0
  path_openat+0x96d/0xe40
  do_file_open+0x17c/0x2a0
  do_sys_openat2+0xbe/0x160
  __x64_sys_openat+0xd0/0x140
  do_syscall_64+0x116/0x5f0
  entry_SYSCALL_64_after_hwframe+0x77/0x7f
  </TASK>

Without debug options nothing checks the mutex, and a zero-filled
struct mutex already has owner =3D=3D 0, an unlocked wait_lock and no
waiter, which is what mutex_init() sets up, so a single open()
completes silently.  With CONFIG_DEBUG_SPINLOCK alone the zeroed
wait_lock can trip the spinlock magic check when a contending open()
gets as far as wait_lock in the slow path (from code reading; only
the debug kernel was run).

Initialize the vc_mutex locks first, so that no open() can reach them
before they are set up.  The /dev/cfsN nodes are still created after
class_create(), as before.

Fixes: da47c19e5c74 ("Coda: replace BKL with mutex")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Tested in a QEMU guest on a v7.3 kernel with KASAN, lockdep and
CONFIG_DEBUG_MUTEXES=3Dy, with the unmodified coda module: an open()
between __register_chrdev() and mutex_init() produced the WARNING
above in 4/4 runs of a tight open()/close() loop on a second CPU and
in 3/3 runs with the window stretched to 1 s by a kretprobe test
module.  With this patch applied the same two tests gave no WARNING
(4/4 and 2/2 runs), and open()/close() of /dev/cfs0..4 after a normal
module load is unchanged.  fs/coda/psdev.c is identical on v7.3 and
on master d14d00a5fea1, where the module builds without warnings
with this patch (not run there).  Retested on v7.4-rc6
(292ac9b693fa): the unmodified coda module from that tree still
reproduces the same WARNING in 3/3 boots, with the same
DEBUG_LOCKS_WARN_ON signature at kernel/locking/mutex.c:625.
A reproducer is available on
request.
---
 fs/coda/psdev.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/coda/psdev.c b/fs/coda/psdev.c
index 3c3148588491..d12006c05ed1 100644
--- a/fs/coda/psdev.c
+++ b/fs/coda/psdev.c
@@ -356,6 +356,9 @@ static const struct file_operations coda_psdev_fops =
=3D {
 static int __init init_coda_psdev(void)
 {
 	int i, err =3D 0;
+
+	for (i =3D 0; i < MAX_CODADEVS; i++)
+		mutex_init(&coda_comms[i].vc_mutex);
 	if (register_chrdev(CODA_PSDEV_MAJOR, "coda", &coda_psdev_fops)) =
{
 		pr_err("%s: unable to get major %d\n",
 		       __func__, CODA_PSDEV_MAJOR);
@@ -367,7 +370,6 @@ static int __init init_coda_psdev(void)
 		goto out_chrdev;
 	}	=09
 	for (i =3D 0; i < MAX_CODADEVS; i++) {
-		mutex_init(&(&coda_comms[i])->vc_mutex);
 		device_create(coda_psdev_class, NULL,
 			      MKDEV(CODA_PSDEV_MAJOR, i), NULL, "cfs%d", =
i);
 	}

