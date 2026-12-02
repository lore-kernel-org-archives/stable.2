Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221315;
	b=dF3x0DtNvxTFytaDYzW+V+GVt58yo9x01XVzg03I5bBlMbHtvqvJY8reBx/0Vxt4QZ1w
	 9g6TIDzPmqwDQD0XajaOkdbS2NUXuPnXi3KIuUIacEah7so8YQnH82pz1GuScB+rbz3k6
	 qNxU1Y/utHvS4mk2OEkyPPPHGTbCGyDO2sYapjY3Xyyil+qBQOG17VuMUYcYAZzrFaySb
	 WSLZV18XsaUgs22Rc5xN3TdacQM9Yhdv5WHxF9BNMohpFGF95/P/pHcxipiqQZvZ4RH0v
	 4oDXEgjU25q+hDAskGEmIAxBSxasItghIQgzcbDY1TS0oUQNGEIzKseWsS0rUZa6hEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221315;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7hNG6um59nmm7ciDhbsW2JHkKd4h+8DlSivN22f6I80=;
	b=cIedpJ2SnL7EYXw+HlMTqBFSeDXX19aZu8vo7UHu8qPxIgU6SqQHsvOtnU9lCrO3FZuZ
	 YxC/jlnSi/EnaR0VGDGwG+5Joxg/bbeN8qZc1KD+eu3QhpkhuFd0+VFGwM/PYbtyPMZcF
	 GfskgjP89wg/5snPuUdh6olMoU8I3gGl1PiThPU5pUHbB6wqOQUCX5M232hLa3olx7eDT
	 zf87DjuJn94LguyhXNSoR3lh+cg5cdFzJNq8E13DAE10Pb/XouK5DVerNfijI+5Ug1+Py
	 3Pgf8CKYCHK7BqZ8BmlGqa11GHzajDUAGFUe4vq+lMBimlJV9TZv0oeNbJ0kZA1UsAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lx3M5FXV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD30606A329
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lx3M5FXV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C09251F000C1;
	Wed,  2 Dec 2026 14:21:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796221315;
	bh=7hNG6um59nmm7ciDhbsW2JHkKd4h+8DlSivN22f6I80=;
	h=Subject:To:Cc:From:Date;
	b=Lx3M5FXVVPIA3FAFBXmMWrw+WpV05mHPF2nICGMSae8kexNHzm+j7Gsj8WQ5udPYC
	 /ko43ltuC06mu8Qfs+D9FG7NNVODFrOlWueMY73kY4p8RIKvLxiC92ftFc49yG6+2B
	 41Vz1xX98gFV3UtBVX/OHWWQgLC8EEy+6+JxpJqc=
Subject: FAILED: patch "[PATCH] RDMA/mlx5: Skip vport context query on FW without ib_virt" failed to apply to 6.6-stable tree
To: moshe@nvidia.com,edwards@nvidia.com,leon@kernel.org,tonyb@cybernetics.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 14:38:51 +0100
Message-ID: <2026120251-distrust-daytime-9fba@gregkh>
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
git cherry-pick -x e7732ec135b501e87ab060d992b3b5f2ec4396c9
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120251-distrust-daytime-9fba@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From e7732ec135b501e87ab060d992b3b5f2ec4396c9 Mon Sep 17 00:00:00 2001
From: Moshe Shemesh <moshe@nvidia.com>
Date: Thu, 12 Nov 2026 15:27:19 +0200
Subject: [PATCH] RDMA/mlx5: Skip vport context query on FW without ib_virt
 support

Since commit b02289b3d60f ("RDMA: Validate grh_required when handling
AVs"), mlx5_port_immutable() unconditionally issues
QUERY_HCA_VPORT_CONTEXT on InfiniBand ports to read grh_required.
Devices that do not support the InfiniBand virtualization interface
(ib_virt cleared) are not guaranteed to implement this command. For
example, Connect-IB with FW 10.10.5020 rejects it and mlx5_ib fails to
probe:

  mlx5_core 0000:01:00.0: mlx5_cmd_out_err:810:(pid 731): QUERY_HCA_VPORT_CONTEXT(0x762) op_mod(0x0) failed, status bad operation(0x2), syndrome (0x3590f5), err(-22)
  infiniband mlx5_0: Couldn't create per-port data
  mlx5_ib.rdma: probe of mlx5_core.rdma.0 failed with error -12

All other HCA vport context users in mlx5_ib are already gated on
ib_virt, either directly, as in set_has_smi_cap(),
mlx5_ib_get_plane_num() and mlx5_ib_modify_port(), or via
mlx5_use_mad_ifc(), which selects MAD_IFC for port queries when
ib_virt is not supported.

Skipping the query loses nothing. grh_required indicates a GID-based
vport, which only exists with InfiniBand virtualization. Without
ib_virt the port is always LID-based and the field is zero, even on
firmware that accepts the command. This also matches the behavior
before b02289b3d60f, when grh_required was filled in only by
mlx5_query_hca_port() and was never set on the MAD_IFC path.

Fixes: b02289b3d60f ("RDMA: Validate grh_required when handling AVs")
Cc: stable@vger.kernel.org
Reported-by: Tony Battersby <tonyb@cybernetics.com>
Closes: https://lore.kernel.org/all/064dfa67-8fd4-40f0-b925-6d1e0cd42e6a@cybernetics.com/
Tested-by: Tony Battersby <tonyb@cybernetics.com>
Signed-off-by: Moshe Shemesh <moshe@nvidia.com>
Signed-off-by: Edward Srouji <edwards@nvidia.com>
Link: https://patch.msgid.link/20261112-moshe-ib-virt-guard-v1-1-6d2caf8bdb1b@nvidia.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>

diff --git a/drivers/infiniband/hw/mlx5/main.c b/drivers/infiniband/hw/mlx5/main.c
index 65455aedd559..2ab38068db83 100644
--- a/drivers/infiniband/hw/mlx5/main.c
+++ b/drivers/infiniband/hw/mlx5/main.c
@@ -3536,7 +3536,8 @@ static int mlx5_port_immutable(struct ib_device *ibdev, u32 port_num,
 	if (err)
 		return err;
 
-	if (ll == IB_LINK_LAYER_INFINIBAND) {
+	if (ll == IB_LINK_LAYER_INFINIBAND &&
+	    MLX5_CAP_GEN(dev->mdev, ib_virt)) {
 		if (ibdev->type == RDMA_DEVICE_TYPE_SMI)
 			port_num = smi_to_native_portnum(dev, port_num);
 

