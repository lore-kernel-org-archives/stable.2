Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357765;
	b=bso/ZNNYcwSduN0crUA31i4laGq1jVmduW4mz3mJJxI6oIJusp61UPAkKWpzfOipH3RE
	 ZPOYNgV8zvohWXmbzTNdF1ZShaQZJKIwR4PxpjvJD8eVl6hQv8vQYXpT9tyxzEcM4wGzo
	 mFF7stn3WhUsn4XPb4oPjuo5mv5ctOHUnSFPPjrEUJloFCr8TiYsXHoRGObV645uGE2K8
	 ZWPTPyFjGS1iOwSIJxRXo2oX0HbyQjDI1qkl2N8YSxAaj5ilq/SZnW6uYKAe9chfsaV6Y
	 RKSBRnNACnA7aSFeaGXMIVPa/nxI24Ys1ca007q3hxAQKVoj3Wk6f0ATkcFfWgzVjzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357765;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oIFQbzQW9ABtxVt+JND/n6/GgFxSCrcJi6qJxK5qA0o=;
	b=jcs+SaUL14bJ0M2YWVL6e0oa1AcXiKxIRfx/zAXhFMIKSovXMMlV4TX3vGoZbMMYez9N
	 fUeLOiFyA4ccHwcnqkmQJ2tMYaEpvA/Ra5vhx8BvEXTPbti0xSwgUJnKHl+HM/RDQ++uC
	 sLxrVCtWrgvyWTX/8E67pCERHjH7dEjD9Sut5nsOZvKawV40rAs68BhJN80BS+3f8Igki
	 62HrUguaUAwMldLin2SOyTiSPqgZ0VeYV5sXZo5AZBPXEBsTS8DuN6O5MtuLKpzsc2d2i
	 Wj2bx/XGXSKyT52wHQUZjsWAfVPtjpkKvnKc15x6N/eJ7j5Pr163mFOHwAgN5M4nmJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cv9QbfSw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4344C606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 04:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cv9QbfSw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 203291F00897;
	Fri,  4 Dec 2026 04:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796357764;
	bh=oIFQbzQW9ABtxVt+JND/n6/GgFxSCrcJi6qJxK5qA0o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cv9QbfSwjhUhAclVbZmbOHnvBwKMw6Zbfk0FJHlcpjTFSDQ1Cdw/XlyMmUc9mJMMd
	 mM32dptPqpc4JNSxmuB8/E/q4gBBc4pR0Vu68K+LlXIMtmiC21R7jH+YSYs4uq5JI5
	 dPxu3oy4DxDh2i82Ci3xOIZIV1smfKUCueSBDQ5q/9Ri3P2QeJbgWaTKjN8ag04Ejr
	 yHDn8H/q5/zP9U0MppD5Ox7B6PULKElowSu5UTbF3DyixegCzO0U90l4qzZEQPIJzb
	 IgBMV1PapFsXqCqMg/fMKKuuMbaxraxkGJADDT99jGhfxr+th6vUnD0zoytyRw3AmQ
	 ZzwB4WirAmVXg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Moshe Shemesh <moshe@nvidia.com>,
	Tony Battersby <tonyb@cybernetics.com>,
	Edward Srouji <edwards@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] RDMA/mlx5: Skip vport context query on FW without ib_virt support
Date: Thu,  3 Dec 2026 23:16:02 -0500
Message-ID: <20261204041538.2573451-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120251-distrust-daytime-9fba@gregkh>
References: <2026120251-distrust-daytime-9fba@gregkh>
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
[ sashal: Dropped the SMI device-type lines (smi_to_native_portnum) from the hunk context because this tree lacks them; the ib_virt gating change itself is identical to upstream. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/hw/mlx5/main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/mlx5/main.c b/drivers/infiniband/hw/mlx5/main.c
index 86512e9627045..599f441e41a17 100644
--- a/drivers/infiniband/hw/mlx5/main.c
+++ b/drivers/infiniband/hw/mlx5/main.c
@@ -3104,7 +3104,8 @@ static int mlx5_port_immutable(struct ib_device *ibdev, u32 port_num,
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

