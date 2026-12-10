Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902259;
	b=KIl+KM5Qco98z1zeV5GiCP0E9jEDCA6V6OOraZ27DhXvP5xZXoL/yHtM8ZopmF3SaUrg
	 AmXaHLVtPa9cfkrN/fTYEGQgd2lY+XrHXwykhsMopoyuAPJ8AFte92u5cDCOo5YqU8RJz
	 koGZqQfeAwB4NDorTZ7FFyF36D5PHgK6Yq47sVmK6GfA5U+0FYiq+LeO5gUKka7KVP1Ya
	 kvhSxZKWBrPw2q+n8yOYblthJQ8jesosQIt1GYgnNsUg3+SVmhEa+3DptFgBW5KDE5sr7
	 XBqXODJtwtAsgHr8e77swiu61AyUWw5EFL/9/vCVVAYOASlEwVi/yFAU0hzBwdWlfbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902259;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hq2pNMwMrol0FrqM0r32AN8yx08m4TVpu6bvNRjhOnc=;
	b=0ccXxu1oQanFqNks/E7i77eIOi74wfQt+Sm/Phj69PmsXilk0JULSixg4WZxIHVhDGtC
	 4BaNe+JS/JJJX8A2wTSPW/VqFOXpzanJaK9HRRps/DbUO81t+GxDHqihs3CwXFw3c5Sov
	 FvfaXwK0ENi0vXApxcesmhhkyGPLuIIjhEd4ETyvV/csMehvgwwdkEq/V4yLzzOND0RHd
	 QpZige8sOmkTMmNkHnr09qZiwQjZBkThznsHBoVQNkZWowNs/du8djsvtRm3FrjWnnUyf
	 kDWSoq+e++LyTfREGgRcLV3/f0vOMPeXXXRFkNAoI7HYcxt22V9cbYjYWQYaQKbVhLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HT03lLLp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549F1606A327;
	Thu, 10 Dec 2026 11:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HT03lLLp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 233661F0092B;
	Thu, 10 Dec 2026 11:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902258;
	bh=hq2pNMwMrol0FrqM0r32AN8yx08m4TVpu6bvNRjhOnc=;
	h=From:To:Cc:Subject:Date;
	b=HT03lLLptcqrmGuHAtI9WfGakh9jDv9GKFuuDWyedbTWBvPN0+Gd6qr/5+aJXd/a5
	 jlmbrSq88irZ8O3VY3hw53zL8u8v7vDMdAYLJC2biqpFbpDCYvI3UmZwtVrTIzZHB0
	 7/ThukV+SDvYHAVro93dGMtRLOGetUiYthjLyoPJ57/E67osy+ed50K0jDgfyYdIll
	 9AmQUmpandMNhu7jckePlBkzw+FjneZAnMoS/cKGTCXbWgiL7oUf4XufgLN8AYPaB1
	 2Rn1wKcQuv+go7nu/6lbZqEKUWLVwlTxHlTWAuA8C+w9yV4/IkRKpp5VGZltnEw87h
	 T8S2D4Jzfxmuw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Prabhakar Kushwaha <pkushwaha@marvell.com>,
	Omkar Kulkarni <okulkarni@marvell.com>,
	Shai Malin <smalin@marvell.com>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2] nvme-tcp: Use RCU-safe netdevice lookup in nvme_tcp_alloc_ctrl()
Date: Thu, 10 Dec 2026 11:30:46 +0000
Message-ID: <20261210113055.2110235-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

nvme_tcp_alloc_ctrl() calls __dev_get_by_name() without holding
rtnl_lock(), racing with concurrent netdevice registration and removal
and risking list corruption or use-after-free.

Use dev_get_by_name_rcu() under rcu_read_lock() instead.

Fixes: 8b43ced64d2b ("nvme-tcp: use __dev_get_by_name instead dev_get_by_name for OPT_HOST_IFACE")
Closes: https://sashiko.dev/#/bug/linux-8edcdd49-7446-4c9f-86a0-f1b1561c3867
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Drop the redundant local 'found' boolean and release RCU directly in
   both the success and error paths as suggested by Christoph Hellwig
 - Rebase onto nvme-7.5 (adapting to ctrl->net and dropping the seven
   already-applied patches and two upstream duplicates)

 drivers/nvme/host/tcp.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index df6670e0fd79..4a2f27a8b91c 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -3452,13 +3452,15 @@ static struct nvme_tcp_ctrl *nvme_tcp_alloc_ctrl(struct device *dev,
 	}
 
 	if (opts->mask & NVMF_OPT_HOST_IFACE) {
-		if (!__dev_get_by_name(ctrl->net,
-				       opts->host_iface)) {
+		rcu_read_lock();
+		if (!dev_get_by_name_rcu(ctrl->net, opts->host_iface)) {
+			rcu_read_unlock();
 			pr_err("invalid interface passed: %s\n",
 			       opts->host_iface);
 			ret = -ENODEV;
 			goto out_free_ctrl;
 		}
+		rcu_read_unlock();
 	}
 
 	if (!opts->duplicate_connect && nvme_tcp_existing_controller(opts)) {
-- 
2.56.1.987.g2ec0ab4260-goog

