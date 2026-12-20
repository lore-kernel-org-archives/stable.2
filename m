Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774186;
	b=SET+4H+ZpC0yExCzaY3DJdNHKsnvbxUujs46AnwAp39rJn2eC3nKY10Up4GYrHCC++U/
	 HRO76/oiTfMrKtSt0KSq0K6kcevfqyk6XPlId8Lg8H+ltqrgZfW9MWpke5JykhUKH/74F
	 bzVX3cPrPwOJnGgJSC685/oFEzfNJl8KFCL1Vble5erEhzRsUem2lQBpmFq6v6GzOA2DX
	 8hF7gbjEwzJJp3ggPdncLWykL0TxnUwIVGXLjwgBfi5KQO0gfy/PGQjzjoe/XJ4wTDQkY
	 Rv7EaUotjBM0Ib6YaI+aFC+EIFG35HR9daNCjTtin2GcV31Zc84GKMUIsvfj/5cMtTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774186;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=r2wOEEjZ46iRfdCXREdK+KsOSDAEzTQSkUcEaDSkmPQ=;
	b=4OX7uM/Hq0lYIPdqbcnLLX/symYfya6oRQxbt03Vzf8RGtUwclaf1/utNEVd62WLQexh
	 694sBTkMdn+IXbNmrmcPoJakbYvho18O6Rx4RNsXG6Yl+CIoesjKH6UtVOhjOeJEprNas
	 cSh3mZeled8kGgJ8pGhU9dT75sG588BC90T5pRnJrWnrZ/Q6vX9LaDifZ329YBLVSRuZn
	 c/rKemS0+L59VHdO7DMCm8oBbLRXIKf5SRRA7fcceUmmWHDTvVF259aUmc6jCE7BNich7
	 LrJjMGROhl4491+WZ8xaPnth3quta7eSTlcAYEM2IqfJynBOToBuAgySPmMUmcOncyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=Y1oPgBxP;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE3E8606A69A;
	Sun, 20 Dec 2026 13:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE3E8606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=Y1oPgBxP
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71925ea46;
	Sun, 20 Dec 2026 21:43:01 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Ayush Sawal <ayush.sawal@chelsio.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH net] ch_ipsec: Fix uld_ctx_list locking and teardown ordering
Date: Sun, 20 Dec 2026 22:43:01 +0900
Message-Id: <20261220134301.4173829-1-runyu.xiao@seu.edu.cn>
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
X-HM-Tid: 0aa293b105eb03a1kunmb63bba86b4de3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSxodVkJMShkdHxgaGR8aTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=Y1oPgBxPwZw+CovvFEmTwi+wXa2mD2GRVqlFo0N8UNr/vOkUEQnQYYOahcACj85RtdRloJOo1ydVzhDdBig7fLqm0UvLAqHRIEKqi2WHfqB1Mgq/DeTnukac6FdLpjamWrYefpivATqFTvYsy2TYg8ByVwzFq0/xr8n5fDOxkrg=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=r2wOEEjZ46iRfdCXREdK+KsOSDAEzTQSkUcEaDSkmPQ=;
	h=date:mime-version:subject:message-id:from;

uld_ctx_list is protected by dev_mutex in CXGB4_STATE_UP and
ch_ipsec_exit(), but ch_ipsec_uld_state_change() calls
list_del(&u_ctx->entry) without holding dev_mutex in the
CXGB4_STATE_START_RECOVERY, CXGB4_STATE_DOWN, and CXGB4_STATE_DETACH
cases. In addition, ch_ipsec_exit() frees u_ctx entries on uld_ctx_list
before calling cxgb4_unregister_uld(CXGB4_ULD_IPSEC), allowing a
concurrent state_change callback to dereference a freed u_ctx.

Initialize u_ctx->entry in ch_ipsec_uld_add(), guard list_add_tail()
with list_empty(&u_ctx->entry) in CXGB4_STATE_UP, serialize removal
with dev_mutex using list_del_init(&u_ctx->entry), and call
cxgb4_unregister_uld(CXGB4_ULD_IPSEC) before draining and freeing
uld_ctx_list in ch_ipsec_exit() (matching chcr_crypto_exit()).

This issue was found by a static analysis tool and validated by manual
code inspection (not reproduced at runtime). An LLM assisted with this
patch.

No Chelsio Terminator hardware was available for runtime testing.
Compile-tested only (x86_64 allyesconfig and allmodconfig W=1 builds
with GCC 15.2.0 and CONFIG_WERROR disabled; zero warnings in
drivers/net/ethernet/chelsio/inline_crypto/ch_ipsec/chcr_ipsec.c).
Kernel selftests were not run.

Fixes: 76f919ebffe2 ("cxgb4/ch_ipsec: Registering xfrmdev_ops with cxgb4")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 .../chelsio/inline_crypto/ch_ipsec/chcr_ipsec.c       | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/chelsio/inline_crypto/ch_ipsec/chcr_ipsec.c b/drivers/net/ethernet/chelsio/inline_crypto/ch_ipsec/chcr_ipsec.c
index efbe07a3ba07d..c7998d3052cc1 100644
--- a/drivers/net/ethernet/chelsio/inline_crypto/ch_ipsec/chcr_ipsec.c
+++ b/drivers/net/ethernet/chelsio/inline_crypto/ch_ipsec/chcr_ipsec.c
@@ -109,6 +109,7 @@ static void *ch_ipsec_uld_add(const struct cxgb4_lld_info *infop)
 		u_ctx = ERR_PTR(-ENOMEM);
 		goto out;
 	}
+	INIT_LIST_HEAD(&u_ctx->entry);
 	u_ctx->lldi = *infop;
 out:
 	return u_ctx;
@@ -123,14 +124,17 @@ static int ch_ipsec_uld_state_change(void *handle, enum cxgb4_state new_state)
 	case CXGB4_STATE_UP:
 		pr_info("%s: Up\n", pci_name(u_ctx->lldi.pdev));
 		mutex_lock(&dev_mutex);
-		list_add_tail(&u_ctx->entry, &uld_ctx_list);
+		if (list_empty(&u_ctx->entry))
+			list_add_tail(&u_ctx->entry, &uld_ctx_list);
 		mutex_unlock(&dev_mutex);
 		break;
 	case CXGB4_STATE_START_RECOVERY:
 	case CXGB4_STATE_DOWN:
 	case CXGB4_STATE_DETACH:
 		pr_info("%s: Down\n", pci_name(u_ctx->lldi.pdev));
-		list_del(&u_ctx->entry);
+		mutex_lock(&dev_mutex);
+		list_del_init(&u_ctx->entry);
+		mutex_unlock(&dev_mutex);
 		break;
 	default:
 		break;
@@ -801,6 +805,8 @@ static void __exit ch_ipsec_exit(void)
 	struct ipsec_uld_ctx *u_ctx, *tmp;
 	struct adapter *adap;
 
+	cxgb4_unregister_uld(CXGB4_ULD_IPSEC);
+
 	mutex_lock(&dev_mutex);
 	list_for_each_entry_safe(u_ctx, tmp, &uld_ctx_list, entry) {
 		adap = pci_get_drvdata(u_ctx->lldi.pdev);
@@ -809,7 +815,6 @@ static void __exit ch_ipsec_exit(void)
 		kfree(u_ctx);
 	}
 	mutex_unlock(&dev_mutex);
-	cxgb4_unregister_uld(CXGB4_ULD_IPSEC);
 }
 
 module_init(ch_ipsec_init);
-- 
2.34.1

