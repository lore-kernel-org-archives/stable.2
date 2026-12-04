Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358012;
	b=L99+95FmVYgfWOApTNMYu0DSiGGTRPO1rGkLo2bvMUCMCvinuq1wu8s2pKb6ZQprYkyl
	 mKukTC1HyA72nkDdfg6W5jJSt/CbJ1Wc3OLPCPbZGunYC80rUH265Klvylo0PWVkyfDmu
	 SAn0NWt/siBS+U2qiK7yi8ugODOAItVh8deAJ1upkn4uFE4mjwDHhBxOhusVWMLPZv7HE
	 T5nY34/kDKJGlaCe461HX7/sS1agYDWGmPBkfjGaKcf1rnTXBO9E/F/IkDFvz4izh+V1o
	 geSj8yt+mqOwmgb8knrHBMjF5CUTlWVta/HeYnkjbY/J2L5lXyn8PBa1hXG9BbnKqHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358012;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MZKRoV+2QXHZdhrb7j7FlLt6H7GiTRSxLSLUN2USXmU=;
	b=dfGDA9uRiBHQUjhNuC3dyAO2qcOgTwDvxqh//QIGoL4QaHn0YYw2/SbhLOUyNZlnrpvW
	 2Kcb61lDdUWFdT9oBeUJkw1Uab5rWPyTICrvSLY4utY21/Ty/YuYkL3PzNMg6yilB3GIU
	 ucYYUWJVdDRvlcDyO6xuMY0ci0Z7oy8H5BOQXop5iO/hTU18w06JyekQou7SafKJ3SC35
	 Xs7MHL2iHHI456/KfZdHvcajsG+z4H7LgnziHtfDPpWSfO9QGxAPOPLAm5aZuEaF9c/22
	 AMR9XFMcl0tDMlc9kFeUz/9qdXflYGQuk6pTagSkCoi9kQXMTeBqoBMMWTCSjEUMPOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwZ+vRQS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0EDC606A699
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 04:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwZ+vRQS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCE6B1F000C2;
	Fri,  4 Dec 2026 04:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796358012;
	bh=MZKRoV+2QXHZdhrb7j7FlLt6H7GiTRSxLSLUN2USXmU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LwZ+vRQSDaHRXkzzsiqtvHEeDbvY4NnrFzBS0KLndI3HmapVVu8eU/4X3X1WfRSMF
	 fPCya6z9w3i+c2ypzSXb0FC/QKLy9VB5QezIz3S/2E4RJ9cuwr0MBCBLRc6Sr0y4Zm
	 BVEHRZWK7VNMn8syFOQuS1bZ3IZD+UC2FZIKF/a8l0HFoLPKfeeOY1bjs5A694hKdW
	 qJJ/2qNOBoPXkxE5GtCiWtMYT4/eNSaJQ1J8/qnkPAN+X40SW+Oszx43IcdlKeuU1Q
	 ugk3vhVDgNJnMlqB4G43AVbN0OrGlxOsO0ogIKHs4h/1RX850FqPm5IWHhPpVmXAUF
	 jcg9aQ7ivpCDA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Moshe Shemesh <moshe@nvidia.com>,
	Tony Battersby <tonyb@cybernetics.com>,
	Edward Srouji <edwards@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] RDMA/mlx5: Skip vport context query on FW without ib_virt support
Date: Thu,  3 Dec 2026 23:20:10 -0500
Message-ID: <20261204041937.2586332-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120252-growing-fifth-4da3@gregkh>
References: <2026120252-growing-fifth-4da3@gregkh>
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

From: Moshe Shemesh <moshe@nvidia.com>

[ Upstream commit e7732ec135b501e87ab060d992b3b5f2ec4396c9 ]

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
[ sashal: Context lines adjusted: the backport's surrounding code calls mlx5_query_hca_vport_context() directly, without the upstream smi_to_native_portnum() port translation. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/hw/mlx5/main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/mlx5/main.c b/drivers/infiniband/hw/mlx5/main.c
index a1a6aca8aff1b..598f356623648 100644
--- a/drivers/infiniband/hw/mlx5/main.c
+++ b/drivers/infiniband/hw/mlx5/main.c
@@ -2928,7 +2928,8 @@ static int mlx5_port_immutable(struct ib_device *ibdev, u32 port_num,
 	if (err)
 		return err;
 
-	if (ll == IB_LINK_LAYER_INFINIBAND) {
+	if (ll == IB_LINK_LAYER_INFINIBAND &&
+	    MLX5_CAP_GEN(dev->mdev, ib_virt)) {
 		err = mlx5_query_hca_vport_context(dev->mdev, 0, port_num, 0,
 						   &rep);
 		if (err)
-- 
2.53.0

