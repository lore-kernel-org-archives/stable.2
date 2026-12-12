Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061147;
	b=0brrLFrL+C97bMcuBQCPi6AchmKCvulM86K6MM1GprFeAD0u5zhk8Ts1JXvRGF9IDf5G
	 BclegFnojTrfWvfP5K/agMdiFwppxSAgkr+tI5SaQ4UCVLQPWZi0MdzLRnWuhmcrzBTxh
	 6sa6LXrw/iFzSeg9NGYTUstuWulVWjs9UGYVKDwQGMj6His9ww6bWWGfD+frisp4YvnDT
	 nWMr2u2o+vgZUejQ+BBgPHEHuodDWVpsJCoYXr05fvRRR/mj9CuEz3SGERcLfXVepJw9c
	 XH8whDtPDy4iWJupPkRt5XDOj/6Baenl8g7Sq8UXC1bFJ3rtZDoi7lK/4NayYDjLlwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061147;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=PF3iAPFWDIpAo/2B3mxM7rO5kpbanCspCazG75ubtRo=;
	b=ptWIx6VUciUUlF5xQuVBbTG7sELGx/zUTxlgij/b0yZPdRJxXs5unx+wgWY2SF+mvjkx
	 KhRdCOlEQHnfr/t+9i3HmcRYRAQTfDB0k3+EaVKATqrhefa0Qk5Wy8Cj3R4Evr4iSAjEi
	 BmPArSomwU4IRlhPXBXDCGMZD16f2i6G8J14uG8QbRpfAUC1DQhBZearOi9qvNgXYFB5/
	 3I0XrXycQwRYMUdZo3bfnlBQtnN+M4k1r67UGMJxWgmym9K0g37JwXxJujtI+bNFJL5ue
	 8LAgWbhrksTbCRJtvRt6t1d3Jn8evKwDID2IRuTvTgVCNhut2eOx99XdJR76bWM6JHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="SH/UdYRi";
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99CC3606A31A;
	Sat, 12 Dec 2026 07:39:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99CC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=SH/UdYRi
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ac456d2;
	Sat, 12 Dec 2026 15:39:02 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Daniel Almeida <daniel.almeida@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: visl: init bitstream state before video_register_device
Date: Sat, 12 Dec 2026 15:39:00 +0800
Message-ID: <20261212073901.3135279-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa26930e71a03a1kunmd9296d8910bc63
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSU9OVk9JTE9ISh5CHUoeTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=SH/UdYRiXOJQ8jHa0UQ8p7dj4vVAX4+rJjSPKvV3j/hTt6gwFv452qKFPV15kWZFndE+UuSOa6XGOGPy7g0aa9xH/QP3vVrlyM8FoKiePkgPgCZFDG3w4vddHu1OohPpWwyNtY/xX3vBu1cWPcKT+dl4FoU0Hfvglun/1ECGztE=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=PF3iAPFWDIpAo/2B3mxM7rO5kpbanCspCazG75ubtRo=;
	h=date:mime-version:subject:message-id:from;

visl_probe() publishes /dev/videoN with video_register_device()
(drivers/media/test-drivers/visl/visl-core.c:479) before the bitstream
tracing state is initialized.  INIT_LIST_HEAD(&dev->bitstream_blobs)
and mutex_init(&dev->bitstream_lock) only run later in
visl_debugfs_init() (visl-core.c:501, drivers/media/test-drivers/visl/
visl-debugfs.c:20-22), which visl_probe() calls after the device node
is already openable by userspace: __video_register_device() sets
V4L2_FL_REGISTERED (drivers/media/v4l2-core/v4l2-dev.c:1111) before it
returns, so a concurrent open() can reach visl_open() in that window.

With CONFIG_VISL_DEBUGFS=y, the module parameter
bitstream_trace_frame_start set to a value >= 0 and
bitstream_trace_nframes >= 1 (both default off: -1 and 0), debugfs
mounted, and a decode job started in that window so that
run.dst->sequence falls into [frame_start, frame_start + nframes)
(visl-dec.c:641-644), visl_trace_bitstream() locks the still-zero
bitstream_lock and lists onto the still-zero bitstream_blobs head:

  mutex_lock(&ctx->dev->bitstream_lock);        (visl-debugfs.c:68)
  list_add_tail(&blob->list, ...);              (visl-debugfs.c:69)

Trace from a v7.3 KASAN + lockdep test kernel with the unmodified visl
module (QEMU x86_64; the window between video_register_device() and
visl_debugfs_init() was held open by a test module to make the race
deterministic):

  DEBUG_LOCKS_WARN_ON(lock->magic != lock)
  WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0xa42/0x1500, CPU#1: visl-run/87
  Call Trace:
   <TASK>
   visl_trace_bitstream+0x1e5/0x2f0 [visl]
   visl_device_run+0x8da/0x2760 [visl]
   v4l2_m2m_ioctl_streamon+0x9d/0xb0 [v4l2_mem2mem]
   __video_do_ioctl+0x317/0x650
   </TASK>
  list_add corruption. prev is NULL.
  kernel BUG at lib/list_debug.c:25!

With CONFIG_DEBUG_MUTEXES, CONFIG_DEBUG_LIST and
CONFIG_BUG_ON_DATA_CORRUPTION this is DEBUG_LOCKS_WARN_ON(lock->magic
!= lock) followed by "list_add corruption. prev is NULL." (kernel BUG
at lib/list_debug.c).  With CONFIG_DEBUG_LIST but without
CONFIG_BUG_ON_DATA_CORRUPTION it is only a WARN and the list operation
is skipped; without CONFIG_DEBUG_LIST, __list_add() writes through the
NULL head pointer.

The same uninitialized state is also reachable without the race:
visl_probe() error paths after video_register_device() succeeds call
visl_debugfs_deinit() via visl_device_release(), which walks
bitstream_blobs with list_empty()/list_for_each_entry_safe().

Split the two initializations into a new visl_bitstream_init() and call
it from visl_probe() before video_register_device().  The helper is a
no-op static inline when CONFIG_VISL_DEBUGFS is disabled, since the two
fields only exist inside that #ifdef in struct visl_dev.
visl_debugfs_init() keeps creating the debugfs directories, otherwise
unchanged.

Fixes: 0c078e310b6d ("media: visl: add virtual stateless decoder driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Tested on a v7.3 KASAN + lockdep test kernel (c03c1a14507d, QEMU x86_64,
no hardware: visl registers its own platform device), with
CONFIG_DEBUG_MUTEXES, CONFIG_DEBUG_LIST and CONFIG_BUG_ON_DATA_CORRUPTION
all enabled. With the unmodified visl module and
bitstream_trace_frame_start=0, bitstream_trace_nframes=1, an M2M decode
started in the window between video_register_device() and
visl_debugfs_init() hits DEBUG_LOCKS_WARN_ON(lock->magic != lock)
followed by kernel BUG at lib/list_debug.c:25 in visl_trace_bitstream()
(4/4 runs). With only this change applied to the same setup, the same
test completes cleanly with no warnings (1/1 run with this patch; 1/1
with an earlier equivalent revision of it), and CONFIG_VISL_DEBUGFS=n
builds with the patch. Tested on master b83b037f934ea2bca only by
git am and checkpatch --strict (no full build there). A reproducer is
available privately on request.
 drivers/media/test-drivers/visl/visl-core.c    | 2 ++
 drivers/media/test-drivers/visl/visl-debugfs.c | 8 ++++++--
 drivers/media/test-drivers/visl/visl-debugfs.h | 2 ++
 3 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/media/test-drivers/visl/visl-core.c b/drivers/media/test-drivers/visl/visl-core.c
index 5e9bdd425d4a..513ac81cb42e 100644
--- a/drivers/media/test-drivers/visl/visl-core.c
+++ b/drivers/media/test-drivers/visl/visl-core.c
@@ -476,6 +476,8 @@ static int visl_probe(struct platform_device *pdev)
 	dev->mdev.ops = &visl_m2m_media_ops;
 	dev->v4l2_dev.mdev = &dev->mdev;
 
+	visl_bitstream_init(dev);
+
 	ret = video_register_device(vfd, VFL_TYPE_VIDEO, -1);
 	if (ret) {
 		v4l2_err(&dev->v4l2_dev, "Failed to register video device\n");
diff --git a/drivers/media/test-drivers/visl/visl-debugfs.c b/drivers/media/test-drivers/visl/visl-debugfs.c
index dd0ca5d8126c..9517a5b4f8a1 100644
--- a/drivers/media/test-drivers/visl/visl-debugfs.c
+++ b/drivers/media/test-drivers/visl/visl-debugfs.c
@@ -15,11 +15,15 @@
 
 #include "visl-debugfs.h"
 
-int visl_debugfs_init(struct visl_dev *dev)
+void visl_bitstream_init(struct visl_dev *dev)
 {
-	dev->debugfs_root = debugfs_create_dir("visl", NULL);
 	INIT_LIST_HEAD(&dev->bitstream_blobs);
 	mutex_init(&dev->bitstream_lock);
+}
+
+int visl_debugfs_init(struct visl_dev *dev)
+{
+	dev->debugfs_root = debugfs_create_dir("visl", NULL);
 
 	if (IS_ERR(dev->debugfs_root))
 		return PTR_ERR(dev->debugfs_root);
diff --git a/drivers/media/test-drivers/visl/visl-debugfs.h b/drivers/media/test-drivers/visl/visl-debugfs.h
index 81508f611918..f44eb81d6f7d 100644
--- a/drivers/media/test-drivers/visl/visl-debugfs.h
+++ b/drivers/media/test-drivers/visl/visl-debugfs.h
@@ -13,6 +13,7 @@
 
 #ifdef CONFIG_VISL_DEBUGFS
 
+void visl_bitstream_init(struct visl_dev *dev);
 int visl_debugfs_init(struct visl_dev *dev);
 int visl_debugfs_bitstream_init(struct visl_dev *dev);
 void visl_trace_bitstream(struct visl_ctx *ctx, struct visl_run *run);
@@ -22,6 +23,7 @@ void visl_debugfs_deinit(struct visl_dev *dev);
 
 #else
 
+static inline void visl_bitstream_init(struct visl_dev *dev) {}
 static inline int visl_debugfs_init(struct visl_dev *dev)
 {
 	return 0;
-- 
2.43.0

