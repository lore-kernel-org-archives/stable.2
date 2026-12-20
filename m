Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762823;
	b=YkCL30z+REP/qHAUWgdDzqvdbyTqf342cO/IQScF8wUHSj5yZLrsMmFH8SpTyQPWBBHt
	 +XALnJejPhkPV2gI8rzZLmk10InPL2CnkrPROEYTbPAZ8S1cmVsr6QHrGj2rYAWaMcbZm
	 MtmdAEKsLhnnVIAsWxRKf/c4NkAwuCMq44FMaGlwNQYIVTpTCkWpln735l26pYjS2OlUT
	 /JB/nhqBdwW2EQ6gbvv7G92wa+9d1qGjN171hbxM20nVvMdZ4CahvvsW7fiZSqH0Y6bsY
	 A/bGueXK65h23Lyq4a0AoUdppyP9afB1XI0wD7GlVe5R6MznqyMiq5+FmVdq4IzrBmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762823;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=hKrbMOLMlDEPcNcvPu/TsMRSDY854CQyNg0peXHBID4=;
	b=GqcnyeyOfrME9W8i5/ASxd96MHwtap7GBoMWXqT/0HYqpsXd6OEWo7FzAFESJKRoJHj0
	 tVA05ez7Ncu7hAhZzSnl8AU9sbfWrLSZ4wO43dZagZ0VJgUCKQJNXxinz5LvEuvGEGise
	 J7Ti5Z7b4SWJa3ihRvRVq0X0u81PzpAEuoSlG5mF0uPs8uKWV/jXagBZX78NI01t+tcWN
	 HZo4IXqj9UDv5DV4EGsK7C1ejf60Xz9YQtRMIkMerVRndZ3TT/gRemL2X2fP3DjIilLaK
	 gwspbFHjZlKPQwWWRaGro5guzV7QfeFvJcDtWWF/PRFvs3bc+0VWasIAzB3KOQ0VcfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=ewTWWU59;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A41606A684;
	Sun, 20 Dec 2026 10:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16A41606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=ewTWWU59
Received: from PC-202605011814.localdomain (unknown [223.112.146.162])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7190f7466;
	Sun, 20 Dec 2026 18:33:37 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Sunil Goutham <sgoutham@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Ratheesh Kannoth <rkannoth@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH net] octeontx2-pf: macsec: Fix RCU dereference usage
Date: Sun, 20 Dec 2026 19:33:37 +0900
Message-Id: <20261220103337.4086040-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa293039ebc03a1kunm64e9e213ac0d1
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHUxMVkhLGkIfHRhJTk9CTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSkpJVUpPTVVKTUlZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=ewTWWU59wpEVPEXxafmXt2o+WowkDKbSBSuO5V5FlzToTI0PgE6SxUQtGxQ3rgmPXCxqMSvCeMyTCKz9qvB5FhSFsOUP6bbmI3WmjXZysRgdheAQm4zPRmBdP2qa8oCb9IYrMdqgDRLPF/i3f18E/q6PAx1fpt9HqGQ6CiEhXGI=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=hKrbMOLMlDEPcNcvPu/TsMRSDY854CQyNg0peXHBID4=;
	h=date:mime-version:subject:message-id:from;

All rcu_dereference_bh() calls in cn10k_macsec.c run in process context
without holding rcu_read_lock_bh() or disabling bottom halves, triggering
suspicious RCU usage warnings under CONFIG_PROVE_RCU:

- cn10k_mdo_open(), cn10k_mdo_upd_secy(), cn10k_mcs_secy_rx_cfg(), and
  cn10k_mcs_disable_rxscs() are macsec_ops control paths invoked under
  rtnl_lock() and acquire sleeping mbox->lock while iterating RX SCs/SAs.
  Use rtnl_dereference() in these paths, matching drivers/net/macsec.c.
- cn10k_handle_mcs_event() runs from the otx2_pfaf_mbox_up_handler
  workqueue without rtnl_lock() or rcu_read_lock_bh(). Wrap the
  rcu_dereference_bh() lookup and macsec_pn_wrapped() call (which only
  takes spin_lock_bh(&tx_sa->lock)) in rcu_read_lock_bh() and
  rcu_read_unlock_bh().

This issue was found by a static analysis tool and validated by manual
code inspection (not reproduced at runtime). An LLM assisted with this
patch.

No Marvell OcteonTX2/CN10K hardware was available for runtime testing.
Compile-tested only (x86_64 allyesconfig and allmodconfig W=1 builds
with GCC 15.2.0 and CONFIG_WERROR disabled, plus ARCH=arm64 defconfig
W=1 build with Clang 21.1.8; zero warnings in
drivers/net/ethernet/marvell/octeontx2/nic/cn10k_macsec.c). Kernel
selftests were not run.

Fixes: c54ffc73601c ("octeontx2-pf: mcs: Introduce MACSEC hardware offloading")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 .../marvell/octeontx2/nic/cn10k_macsec.c       | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/cn10k_macsec.c b/drivers/net/ethernet/marvell/octeontx2/nic/cn10k_macsec.c
index 9524d38f15822..6fc27f4a12fc8 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/cn10k_macsec.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/cn10k_macsec.c
@@ -1034,14 +1034,14 @@ static int cn10k_mcs_secy_rx_cfg(struct otx2_nic *pfvf,
 	struct macsec_rx_sa *sw_rx_sa;
 	u8 sa_num;
 
-	for (sw_rx_sc = rcu_dereference_bh(secy->rx_sc); sw_rx_sc && sw_rx_sc->active;
-	     sw_rx_sc = rcu_dereference_bh(sw_rx_sc->next)) {
+	for (sw_rx_sc = rtnl_dereference(secy->rx_sc); sw_rx_sc && sw_rx_sc->active;
+	     sw_rx_sc = rtnl_dereference(sw_rx_sc->next)) {
 		mcs_rx_sc = cn10k_mcs_get_rxsc(cfg, secy, sw_rx_sc);
 		if (unlikely(!mcs_rx_sc))
 			continue;
 
 		for (sa_num = 0; sa_num < CN10K_MCS_SA_PER_SC; sa_num++) {
-			sw_rx_sa = rcu_dereference_bh(sw_rx_sc->sa[sa_num]);
+			sw_rx_sa = rtnl_dereference(sw_rx_sc->sa[sa_num]);
 			if (!sw_rx_sa)
 				continue;
 
@@ -1067,8 +1067,8 @@ static int cn10k_mcs_disable_rxscs(struct otx2_nic *pfvf,
 	struct macsec_rx_sc *sw_rx_sc;
 	int ret;
 
-	for (sw_rx_sc = rcu_dereference_bh(secy->rx_sc); sw_rx_sc && sw_rx_sc->active;
-	     sw_rx_sc = rcu_dereference_bh(sw_rx_sc->next)) {
+	for (sw_rx_sc = rtnl_dereference(secy->rx_sc); sw_rx_sc && sw_rx_sc->active;
+	     sw_rx_sc = rtnl_dereference(sw_rx_sc->next)) {
 		mcs_rx_sc = cn10k_mcs_get_rxsc(cfg, secy, sw_rx_sc);
 		if (unlikely(!mcs_rx_sc))
 			continue;
@@ -1155,7 +1155,7 @@ static int cn10k_mdo_open(struct macsec_context *ctx)
 		return -ENOENT;
 
 	sa_num = txsc->encoding_sa;
-	sw_tx_sa = rcu_dereference_bh(secy->tx_sc.sa[sa_num]);
+	sw_tx_sa = rtnl_dereference(secy->tx_sc.sa[sa_num]);
 
 	err = cn10k_mcs_secy_tx_cfg(pfvf, secy, txsc, sw_tx_sa, sa_num);
 	if (err)
@@ -1229,7 +1229,7 @@ static int cn10k_mdo_upd_secy(struct macsec_context *ctx)
 	if (txsc->encoding_sa != secy->tx_sc.encoding_sa) {
 		txsc->encoding_sa = secy->tx_sc.encoding_sa;
 		sa_num = txsc->encoding_sa;
-		sw_tx_sa = rcu_dereference_bh(secy->tx_sc.sa[sa_num]);
+		sw_tx_sa = rtnl_dereference(secy->tx_sc.sa[sa_num]);
 		active = sw_tx_sa ? sw_tx_sa->active : false;
 		cn10k_mcs_link_tx_sa2sc(pfvf, secy, txsc, sa_num, active);
 	}
@@ -1722,6 +1722,8 @@ void cn10k_handle_mcs_event(struct otx2_nic *pfvf, struct mcs_intr_info *event)
 	if (!(event->intr_mask & MCS_CPM_TX_PACKET_XPN_EQ0_INT))
 		return;
 
+	rcu_read_lock_bh();
+
 	/* Find the SecY to which the expired hardware SA is mapped */
 	list_for_each_entry(txsc, &cfg->txsc_list, entry) {
 		for (an = 0; an < CN10K_MCS_SA_PER_SC; an++)
@@ -1733,6 +1735,8 @@ void cn10k_handle_mcs_event(struct otx2_nic *pfvf, struct mcs_intr_info *event)
 
 	if (secy && sw_tx_sa)
 		macsec_pn_wrapped(secy, sw_tx_sa);
+
+	rcu_read_unlock_bh();
 }
 
 int cn10k_mcs_init(struct otx2_nic *pfvf)
-- 
2.34.1

