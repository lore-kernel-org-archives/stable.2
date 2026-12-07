Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670193;
	b=b5Mhq2ldgWHYEwFUtn7PRT2r6EtA2C383IAW+Ty0gnBe+thvwQ3XuPHZicogfouVp0j4
	 GA8jkfR+8jUkUbBYb6BDyfOXNN1fW1PGM/wRKhJb39juH5vDIrmuvIoTeznoAMET6kn32
	 DWkp9gAsD8hkIrdrAbfqkzGIkPmxxaE1xpgTPW0hRthRTO3LOfWCEb5uBGiJvoWhUaJnu
	 8Wxw0mB0cVedJ5ziHQ0A1CCBk3ozoUeiVW5FExrb7ZianR5kXXM65kmIXVyuCA0jsBzJG
	 kfbSl6Cg7Jro8X0kvNqrI+AcJHWs7zd1nz0tL4jap32vSQDJkp844nGB5PC+CTI0azA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670193;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=9KChCnpMeoD5wlqjjUV2wgqsvKEGI0pj6KEHunioqKI=;
	b=3bpfDpSzI2FQZ87yKgpEh2WhSbSvtTtf/AAvXAaOu3ehfKj4GipLKIMUM3nRqke3gv3U
	 mJYo+tjywpoVPVPpyRDsh6nh39Mkr3g/XyJvLqjwTtacyrMifL3bjpv8saKd/MATawIoC
	 829R8yCnhIGHTYXdvHhaIpIekGkfz8pi2eP9ZTa+PRM6ag4Kp5ls6Ap0Ixj0NkONfeqxG
	 RhHEOJ4zOmP1eJaDAfgZX9og8VQ2C8IeczcKabGwTx/nXkJhXotWUOL6vhOCzttKTtPXT
	 WQDx/RGQKQVWM/jLOKTWUsNUkhDIgOUAaM8peED6w0Lj3JhOquRFFfgzmDIR6cfXHog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Rf3zoGlq;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D5B5606A32F;
	Mon,  7 Dec 2026 19:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D5B5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Rf3zoGlq
Received: from smtpclient.apple (unknown [219.143.180.254])
	by smtp.qiye.163.com (Hmail) with ESMTP id 700a6b382;
	Tue, 8 Dec 2026 03:03:07 +0800 (GMT+08:00)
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
Subject: [PATCH net] pktgen: set t->net before publishing the proc entry
Message-Id: <B985763C-143A-436C-8898-B0C25DD7E32B@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 03:02:56 +0800
Cc: Simon Horman <horms@kernel.org>,
 Chengfeng Ye <nicoyip.dev@gmail.com>,
 Qi Zhang <marsy12010123@gmail.com>,
 "Paul E. McKenney" <paulmck@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Alice Mikityanska <alice.kernel@fastmail.im>,
 Cong Wang <amwang@redhat.com>,
 "Eric W. Biederman" <ebiederm@xmission.com>,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>,
 netdev@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa251e366c503a1kunm8e52603612665f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSR1LVkwfT0hJTkhDGRoeSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSkJVSk9IVUpDS1VJTk9ZV1kWGg8SFR0UWUFZS1VLVUtVS1
	kG
DKIM-Signature: a=rsa-sha256;
	b=Rf3zoGlqTCbQfXYUy7i6VOlclbh7D5NyMr33ZEuHygUNbeekzuaa4L90lGvMCMWGcbIXXj50lZbwYs/cdbZ7DumAbmwqR7OGsWSuGW6mEoI+sQ1G9Ff5l6vvh/QT673YCD4f1RAGUo7EPeXSWQsnMcRR5XoCfwTMzSTFfji7erM=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=9KChCnpMeoD5wlqjjUV2wgqsvKEGI0pj6KEHunioqKI=;
	h=date:mime-version:subject:message-id:from;

pktgen_create_thread() creates /proc/net/pktgen/kpktgend_<cpu> with
proc_create_data() and stores t->net =3D pn only after that call =
returns.
In between the entry is already live: a write of "add_device <if>" that
arrives then reaches pktgen_add_device(), which passes the still-NULL
t->net to __pktgen_NN_threads(), and the first list_for_each_entry()
there reads address 0x10:

  BUG: KASAN: null-ptr-deref in pktgen_thread_write+0x32c/0xc60 [pktgen]
  Read of size 8 at addr 0000000000000010 by task repro/76
  CPU: 1 UID: 0 PID: 76 Comm: repro Not tainted 7.3.0 #1 PREEMPT(lazy)
  Call Trace:
   <TASK>
   pktgen_thread_write+0x32c/0xc60 [pktgen]
   proc_reg_write+0xe0/0x140
   vfs_write+0x1b1/0x7d0
   ksys_write+0xc9/0x160
   do_syscall_64+0x116/0x5f0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>
  BUG: kernel NULL pointer dereference, address: 0000000000000010
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:pktgen_thread_write+0x32c/0xc60 [pktgen]
  CR2: 0000000000000010

(pktgen_add_device() and __pktgen_NN_threads() are inlined into
pktgen_thread_write().)

The writer dies holding pktgen_thread_lock, and the mutex is never
released again.  =46rom then on every later add_device or rem_device_all
write to kpktgend_* (the two commands pktgen_thread_write() takes
pktgen_thread_lock for), the NETDEV_UNREGISTER notifier
(pktgen_device_event() runs under rtnl_lock) and the exit path of every
network namespace block on that mutex.

The window opens once per CPU and existing network namespace while
pktgen.ko is being loaded, which takes CAP_SYS_MODULE.  The entry is
created with mode 0600; in the initial namespaces it is owned by root,
and in a network namespace owned by a non-initial user namespace it
belongs to uid 0 of that user namespace (fs/proc/proc_net.c:382-390).

Found by a static analysis pass over kernel init paths that looks for
objects published before they are fully initialized.  The window is the
few instructions between proc_register() making the entry visible and
the store.  Without any instrumentation the window was hit in 3 of 5
runs of pktgen insmod/rmmod loops of 500 to 1500 loads (hit on the
78th, 493rd and 734th load; 2305 loads in total across the five runs),
and with the return of proc_create_data() delayed by 1 s by an
out-of-tree kretprobe module (no kernel code modified) it was hit in
3 of 3 runs.  The trace above is from one of the uninstrumented runs.

Store t->net before the entry is created.  pn is a function argument, so
nothing else needs to move, and the error path after proc_create_data()
does not use t->net.

Fixes: 4e58a0275015 ("pktgen: support net namespace")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on Linux 7.3 (c03c1a14507d, KASAN and lockdep) with pktgen built
as a module from that tree with and without this change:

- With the return of proc_create_data() delayed by 1 s by an
  out-of-tree kretprobe module (no kernel code modified): unpatched,
  the in-window write oopses 3/3; patched, 3/3 the write takes the
  normal pktgen_add_device() path, and the steps that block forever
  after the unpatched oops (a second add_device write, unregistering
  a netdev, tearing down a netns, rmmod) all complete.
- Normal use: tools/testing/selftests/net/proc_net_pktgen passes 49/49
  with and without the change (identical TAP output), and an
  add_device / count / start sequence that sends 100 packets over lo
  gives the same result with and without it.
- Module build with W=3D1: no new warnings.  checkpatch.pl --strict: =
clean.

A reproducer is available privately on request.

Not compiled or run on mainline.  The patch applies to d14d00a5fea1 and
pktgen_create_thread() is unchanged between 7.3 and 292ac9b693fa.  The
unmodified driver still reproduces on master: with pktgen.ko built
unpatched from Linux 7.4-rc6 (292ac9b693fa) and the same out-of-tree
kretprobe module delaying proc_create_data() by 1 s, the same KASAN
null-ptr-deref signature was hit in 3 of 3 boots.
---
 net/core/pktgen.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/pktgen.c b/net/core/pktgen.c
index d63eeadddfcc..116f3c6f13fa 100644
--- a/net/core/pktgen.c
+++ b/net/core/pktgen.c
@@ -3942,6 +3942,7 @@ static int __net_init pktgen_create_thread(int =
cpu, struct pktgen_net *pn)
 	}
=20
 	t->tsk =3D p;
+	t->net =3D pn;
=20
 	pe =3D proc_create_data(t->tsk->comm, 0600, pn->proc_dir,
 			      &pktgen_thread_proc_ops, t);
@@ -3954,7 +3955,6 @@ static int __net_init pktgen_create_thread(int =
cpu, struct pktgen_net *pn)
 		return -EINVAL;
 	}
=20
-	t->net =3D pn;
 	get_task_struct(p);
 	wake_up_process(p);
 	wait_for_completion(&t->start_done);
--=20
2.43.0

