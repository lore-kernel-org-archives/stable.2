Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236942;
	b=iFyEAi7HATpcf2QXbQ8yoqyiUFGVspVLJohkRYHUww8IdF3+zZw8HyZoR4zQ+7bYI0u3
	 +hsiPkCjB68QngzD8nljg0Un7SUmBf9HB8Mq7+epkUmmqItCYRYZxufiGW6TXS5Y1HUNl
	 bi5N7p17BGGtQXCMc2xj++KfAtDlzZcuREI3JWtIEcCzVicoAGRof0kNxIGbZ/UpcmUPL
	 oB1hLAEa67SAuqnCBMeGD7P2IZbMJrFbQQ1LNumo/zXJheKBgqPJtXGv0EovtVJ2ZhTto
	 G/8KOgEny1dol/BEKY7nWQFGfMt3aO3q5VeV2Bd0n3SMrdhVw9Va8ZRH5zU1ggMMGSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236942;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=yqxGxxwQZsbUcOgqb/NEy2B8Ld5uylR09XHBpEEUvsc=;
	b=gmrlXZBxyUlFK+YMkU5r5gee7lb/cOVgVQnXuerYR4FLJMV7a26u849np69pDiq6dqej
	 5Nxfwq5OddufPKP+B29tqFDPgLCLCwQwzMjDWupgf8pg+BrcdIMa8788d8j66D2PvGurn
	 RKwGd/ljbLV4pUNAEZUnYmu141YArfrczQieCuTSLbbxLwbwY8Z4jTXMeM/y0rTnM8VHW
	 hAaaovCy8INWsr+6Tn+h/NEm4upFeiXMh8gjaebfaUClBFcsUhwjjUjIfgviMnoMuzNkA
	 AXMugd2nC3cn49BAhSSl+GthKlUf5UfvhF+br0gN8HMxC7LxF2rRRjBstMn2EwHkZvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=er8tAXWy;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D24A606A33E;
	Mon, 14 Dec 2026 08:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D24A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=er8tAXWy
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d380219;
	Mon, 14 Dec 2026 16:28:50 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] ice: add the NAPI instances before registering the netdev
Date: Mon, 14 Dec 2026 16:28:49 +0800
Message-ID: <20261214082849.2496810-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa273ab367a03a1kunmd9f0a0ff1901d3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTk9JVk8aSkJOQxpKH0pJT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=er8tAXWy7/5jRXbaYTTgwChkpDtQvyK2ccYZpgytdI83eZNSeafuPcQ3Sh1A1r04ru+vcmmf4TjuF48P0mtTtn2Q3djSQVUNgUFzVYJGXw6totNQNsPmJOMHbRvLH6+5xd3BGFjfeCo9dOu3MuFfPT14mqITlxjI3RuI6aKNNtM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=yqxGxxwQZsbUcOgqb/NEy2B8Ld5uylR09XHBpEEUvsc=;
	h=date:mime-version:subject:message-id:from;

ice_load() registers the netdev and only then calls ice_napi_add();
ice_sf_cfg_netdev() does the same for subfunction netdevs.  Once
register_netdev() returns, user space can open the device: ice_open()
then consumes q_vector->napi while napi->config, napi->dev and
NAPI_STATE_SCHED are still unset, which ends in a NULL dereference in
the XPS path, then in libeth, then in the napi_enable() BUG_ON.

Move ice_napi_add() ahead of register_netdev() in both paths;
free_netdev() on the failure paths releases the NAPIs again.

Found by static analysis; compile-tested only (no runtime test on
hardware).

Fixes: 5b246e533d01 ("ice: split probe into smaller functions")
Fixes: 8f9b681adb44 ("ice: implement netdev for subfunction")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Compile-tested on v7.3 (c03c1a14507d) with the default flags and with
W=1, before and after the change: no new compile warnings; the modpost
unresolved-symbol warnings from the missing LIBETH/LIBIE/PACKING/PLDMFW/
DPLL libraries are identical before and after.  The patch applies cleanly
to v7.4-rc6 (292ac9b693fa); checkpatch.pl --strict is clean.  No runtime
test was possible.

 drivers/net/ethernet/intel/ice/ice_main.c   | 4 ++--
 drivers/net/ethernet/intel/ice/ice_sf_eth.c | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 9644b25..d005700 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -5065,6 +5065,8 @@ int ice_load(struct ice_pf *pf)
 
 	SET_NETDEV_DEVLINK_PORT(vsi->netdev, &pf->devlink_port);
 
+	ice_napi_add(vsi);
+
 	err = ice_register_netdev(vsi);
 	if (err)
 		goto err_register_netdev;
@@ -5073,8 +5075,6 @@ int ice_load(struct ice_pf *pf)
 	if (err)
 		goto err_tc_indir_block_register;
 
-	ice_napi_add(vsi);
-
 	ice_init_features(pf);
 
 	err = ice_init_rdma(pf);
diff --git a/drivers/net/ethernet/intel/ice/ice_sf_eth.c b/drivers/net/ethernet/intel/ice/ice_sf_eth.c
index a730aa3..3b39a53 100644
--- a/drivers/net/ethernet/intel/ice/ice_sf_eth.c
+++ b/drivers/net/ethernet/intel/ice/ice_sf_eth.c
@@ -60,6 +60,8 @@ static int ice_sf_cfg_netdev(struct ice_dynamic_port *dyn_port,
 	netdev->netdev_ops = &ice_sf_netdev_ops;
 	SET_NETDEV_DEVLINK_PORT(netdev, devlink_port);
 
+	ice_napi_add(vsi);
+
 	err = register_netdev(netdev);
 	if (err) {
 		free_netdev(netdev);
@@ -146,8 +148,6 @@ static int ice_sf_dev_probe(struct auxiliary_device *adev,
 		goto err_netdev_decfg;
 	}
 
-	ice_napi_add(vsi);
-
 	devl_register(devlink);
 	devl_unlock(devlink);
 
-- 
2.43.0

