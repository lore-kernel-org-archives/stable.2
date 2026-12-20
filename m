Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797247;
	b=yadUGMgv8BHGg9FXJbrjuX23I66HbvRjnSu5zOfWO8FoKA1q41U+e0djmiUa1C0e+43i
	 DRvc4APB8e0J5XZh1yA5pEW15HBXwfZZB9C/AhnTPiQDKXmAOvYS69gDmCcRpvhdi7Vrc
	 zhFmdkVp+t5H+gic4iXAfRAGzfar+W8Ygiw1eEKrFf7a1XUao/CuV/VZXyrjyj/gvXRa6
	 4cqi2XtvdIq73wfT4p5mrd/sRwZ8JLt9qbOIg0nE7pOnbmnXVYVKmJZtF2c4mCu6ldih9
	 Q1GO91xxGxyj9mXioZUOc3fTM+bMxrWI9luHljl9zTiWdsoZJvjAd7diatADRRc/IHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797247;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=de3esUzvF3wxJ3fVnelg0W14kDpn1pSZ2ANZdl874fA=;
	b=r7xMOC15ek0A08UuGHENIBWTLK4pClmIYxNQ35JvL5t3X6Ovo4P5KWPgFcx4FZLm5vIY
	 zPUA4iZQX9lK5Uh3SMHZrEF8PTb+mRJP8KqO2oDW+IWVnmACQcnCyKwytpgBp8uFAdJjG
	 ISu/EJJ58c7agZRfS93AnAKgnAo38ZAKUriSRNUjduaqVKfR5qey8IUY7LsY+dgWjRN4M
	 2w6+Lam8YvQLKrvrfi38lq5bs8vGvtAB0LePphWKIqkZvmiBK6nwSelDJJgYUB0DwLuvS
	 KivnP4VZJLxU3UZig1L8DuMuRbMxXpHo3f1pSZ7sav/Tg90fDyNjjlVupRoUU+7DByQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JE0zscm5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B13E606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JE0zscm5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88CB81F000D9;
	Sun, 20 Dec 2026 20:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797797247;
	bh=de3esUzvF3wxJ3fVnelg0W14kDpn1pSZ2ANZdl874fA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JE0zscm5iZnmG/faCsncMU5oG/+lpt9flNhJvudk9sBo+cx6tkBqeODYcfR/dZkYi
	 +QVSxwzjJVlOmOOj2Zyv4/osigaHyURgT6t0dLwTZVuxwQOP9U7dWZx1yth6gRGPa3
	 YoDOz8rziG7NAUv5BYp/3C/VCxzAsr3IDEqjTiZA0WVMA/X/d+00SsozyGul4oOMgj
	 hUT4tuXFmerIWW/kDHSAnSULindQ//FjJARv/Mddzyfakj815QI1mvDzu05tuo7osr
	 9vJga5uDY9wdWOiufRStith2GWZY0RE3erHKqBN7oGOyIutVxA3Z5LhQUuKadm34oQ
	 VuddLXDuq06Cg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dragos Tatulea <dtatulea@nvidia.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] vdpa/mlx5: Don't flush the workqueue under reslock
Date: Sun, 20 Dec 2026 15:07:25 -0500
Message-ID: <20261220200710.827964-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122030-mystify-unified-a713@gregkh>
References: <2026122030-mystify-unified-a713@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Dragos Tatulea <dtatulea@nvidia.com>

[ Upstream commit 13fabb4426578993ab4b1947c30f62549a249894 ]

The control VQ work (mlx5_cvq_kick_handler()) runs on mvdev->wq and
takes reslock. Device reset and the error path of .set_status take
reslock and then call unregister_link_notifier() which flushes the same
workqueue. A deadlock occurs if a CVQ kick arrives just before the reset
for the CVQ work.

Lockdep caught this when QEMU quits (pkill qemu) and closes the
vhost-vdpa device:

 ======================================================
 WARNING: possible circular locking dependency detected
 ------------------------------------------------------
 qemu-system-x86/5785 is trying to acquire lock:
 ff110001cd292940 ((wq_completion)mlx5_vdpa_wq){+.+.}-{0:0}, at: touch_wq_lockdep_map+0x7a/0x180

 but task is already holding lock:
 ff11000136eb4928 (&ndev->reslock){+.+.}-{4:4}, at: mlx5_vdpa_compat_reset+0xed/0x760 [mlx5_vdpa]

 which lock already depends on the new lock.

 the existing dependency chain (in reverse order) is:

 -> #2 (&ndev->reslock){+.+.}-{4:4}:
        lock_acquire+0x126/0x330
        down_write+0x87/0x1d0
        mlx5_cvq_kick_handler+0xb1/0x1180 [mlx5_vdpa]
        process_one_work+0x8df/0x1660
        worker_thread+0x62c/0x1030
        kthread+0x377/0x490
        ret_from_fork+0x4d7/0x720
        ret_from_fork_asm+0x11/0x20

 -> #1 ((work_completion)(&ndev->cvq_ent.work)){+.+.}-{0:0}:
        lock_acquire+0x126/0x330
        process_one_work+0x874/0x1660
        worker_thread+0x62c/0x1030
        kthread+0x377/0x490
        ret_from_fork+0x4d7/0x720
        ret_from_fork_asm+0x11/0x20

 -> #0 ((wq_completion)mlx5_vdpa_wq){+.+.}-{0:0}:
        check_prev_add+0xe8/0xdb0
        __lock_acquire+0x1801/0x23e0
        lock_acquire+0x126/0x330
        touch_wq_lockdep_map+0x93/0x180
        __flush_workqueue+0xed/0x1090
        unregister_link_notifier+0x10c/0x170 [mlx5_vdpa]
        mlx5_vdpa_compat_reset+0xfe/0x760 [mlx5_vdpa]
        mlx5_vdpa_reset+0x15/0x30 [mlx5_vdpa]
        _compat_vdpa_reset+0x29b/0x3b0 [vhost_vdpa]
        vhost_vdpa_release+0x16f/0x380 [vhost_vdpa]
        __fput+0x36a/0xaa0
        task_work_run+0x111/0x1f0
        do_exit+0x7ba/0x2590
        do_group_exit+0xb8/0x250
        get_signal+0x1f46/0x2020
        arch_do_signal_or_restart+0x79/0x4a0
        exit_to_user_mode_loop+0xbe/0x450
        do_syscall_64+0x257/0x4f0
        entry_SYSCALL_64_after_hwframe+0x4b/0x53

 other info that might help us debug this:

 Chain exists of:
   (wq_completion)mlx5_vdpa_wq --> (work_completion)(&ndev->cvq_ent.work) --> &ndev->reslock

  Possible unsafe locking scenario:

        CPU0                    CPU1
        ----                    ----
   lock(&ndev->reslock);
                                lock((work_completion)(&ndev->cvq_ent.work));
                                lock(&ndev->reslock);
   lock((wq_completion)mlx5_vdpa_wq);

  *** DEADLOCK ***

 locks held by qemu-system-x86/5785: 3, last CPU#9:
  #0: ff1100021d7c2068 (&dev->mutex#3){+.+.}-{4:4}, at: vhost_vdpa_release+0x4b/0x380 [vhost_vdpa]
  #1: ff11000136eb44c8 (&vdev->cf_lock){++++}-{4:4}, at: _compat_vdpa_reset+0x16b/0x3b0 [vhost_vdpa]
  #2: ff11000136eb4928 (&ndev->reslock){+.+.}-{4:4}, at: mlx5_vdpa_compat_reset+0xed/0x760 [mlx5_vdpa]

vhost_vdpa_release() resets the device before stopping the kick
handlers, so CVQ kicks can still be queued while the reset runs.

The fix is to move unregister_link_notifier() calls outside of
reslock. The function doesn't need the reslock.

Fixes: c384c2401eed ("vdpa/mlx5: Avoid losing link state updates")
Cc: stable@vger.kernel.org
Signed-off-by: Dragos Tatulea <dtatulea@nvidia.com>
Acked-by: Eugenio Pérez <eperezma@redhat.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261123135646.3962652-5-dtatulea@nvidia.com>
[ sashal: Moved the extra unregister_link_notifier() call in the suspend path before acquiring reslock. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vdpa/mlx5/net/mlx5_vnet.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/vdpa/mlx5/net/mlx5_vnet.c b/drivers/vdpa/mlx5/net/mlx5_vnet.c
index b217aac870aed..e0685ad04fb36 100644
--- a/drivers/vdpa/mlx5/net/mlx5_vnet.c
+++ b/drivers/vdpa/mlx5/net/mlx5_vnet.c
@@ -2538,6 +2538,8 @@ static void unregister_link_notifier(struct mlx5_vdpa_net *ndev)
 
 	ndev->nb_registered = false;
 	mlx5_notifier_unregister(ndev->mvdev.mdev, &ndev->nb);
+	/* mlx5_cvq_kick_handler() work needs the reslock. */
+	lockdep_assert_not_held(&ndev->reslock);
 	if (ndev->mvdev.wq)
 		flush_workqueue(ndev->mvdev.wq);
 }
@@ -2818,6 +2820,7 @@ static void mlx5_vdpa_set_status(struct vdpa_device *vdev, u8 status)
 {
 	struct mlx5_vdpa_dev *mvdev = to_mvdev(vdev);
 	struct mlx5_vdpa_net *ndev = to_mlx5_vdpa_ndev(mvdev);
+	bool unregister_nb = false;
 	int err;
 
 	print_status(mvdev, status, true);
@@ -2848,12 +2851,14 @@ static void mlx5_vdpa_set_status(struct vdpa_device *vdev, u8 status)
 	return;
 
 err_driver:
-	unregister_link_notifier(ndev);
+	unregister_nb = true;
 err_setup:
 	mlx5_vdpa_destroy_mr(&ndev->mvdev);
 	ndev->mvdev.status |= VIRTIO_CONFIG_S_FAILED;
 err_clear:
 	up_write(&ndev->reslock);
+	if (unregister_nb)
+		unregister_link_notifier(ndev);
 }
 
 static void init_group_to_asid_map(struct mlx5_vdpa_dev *mvdev)
@@ -2872,9 +2877,9 @@ static int mlx5_vdpa_reset(struct vdpa_device *vdev)
 
 	print_status(mvdev, 0, true);
 	mlx5_vdpa_info(mvdev, "performing device reset\n");
+	unregister_link_notifier(ndev);
 
 	down_write(&ndev->reslock);
-	unregister_link_notifier(ndev);
 	teardown_driver(ndev);
 	clear_vqs_ready(ndev);
 	mlx5_vdpa_destroy_mr(&ndev->mvdev);
@@ -3161,9 +3166,9 @@ static int mlx5_vdpa_suspend(struct vdpa_device *vdev)
 	int i;
 
 	mlx5_vdpa_info(mvdev, "suspending device\n");
+	unregister_link_notifier(ndev);
 
 	down_write(&ndev->reslock);
-	unregister_link_notifier(ndev);
 	for (i = 0; i < ndev->cur_num_vqs; i++) {
 		mvq = &ndev->vqs[i];
 		suspend_vq(ndev, mvq);
-- 
2.53.0

