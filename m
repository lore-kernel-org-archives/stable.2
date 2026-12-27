Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798377703;
	b=X+3lMYc7jdtZNFsHypwCuvRTc4SnzelcvQAJRQChiy75Xs35MnbrJLqUDFCgiMeQqWXC
	 SdgCF4TciN8ZMlh3ysUFjrD38Z6nDseSQrMocI8/05M2xdTGB9gLXQULQXo3KntHzUKnw
	 PXWYtu3lIKxSDDMmX4kVxU4JeJWCW2bcLnxOzkI3xjYsAGOPrt3pU71eHFRePcpkCM09/
	 cxEj+DukT/KIVYqgTXES+1RScCQdoxxZAtKsqNVGwfDk+eHrmpNOqwGHgktqs+FTpp+24
	 Fvo+zLxlBCjE5E9AEdApCtJZEwZHZVEo0Kyas7Z0pa4zxKtk20skjvBboONydaatT0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377703;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=A9EKSbG1swAqaXj1nq+oeHBub2vMJwIdRF3KzKc4BvU=;
	b=LQE1POFpmdlRmEvamAKobK6TdJPKsLOz57mGhrsOdSh9LyZ3Dcr2shGf5Qu3dtMIauhE
	 Eai0+gVqgmf84F5uThm3udfYzJyKMw23QDiuSxaUGpVIeX+wxTy/+UyaBCywYlNmmZa8/
	 pvomJQZ/LCZWekhPnLOypoua5bQsDgU6QpywDnikeKjH2YGW7U1nknah0N87m1RJStOPe
	 OFFe9xsmFf2jnrZpErA8dhBrvOULDpjM9wMgQtC6ybZ7cQfEo0bWuCY6YWQi3KMIAvBQt
	 C7+V4XTqjZOl5jY45DTUO5vSB4uedIg9yWWCDo7ogGKBioj8sQXxjxA7LhrIzoX/bwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="EqG4lK/x";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F53606A31A;
	Sun, 27 Dec 2026 13:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93F53606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EqG4lK/x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=A9
	EKSbG1swAqaXj1nq+oeHBub2vMJwIdRF3KzKc4BvU=; b=EqG4lK/xcVooanSXqQ
	bYXJzOhl6DJmtmae2+y+uUs+nY6dVPrhoABJJotxECUep3U94BM90JrzzoD96x9/
	DUrQlyLqpgH00pGrwHo+IWFIBCD199O2sYmuZTvSLS7QJv30hFCXoo6/yBtsRdm0
	5kYEilaB7YY57htWTyD+8xZpA=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgD3rj3SEDFrE+O2OQ--.53905S2;
	Sun, 27 Dec 2026 21:21:23 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH wireless v2] wifi: iwlwifi: mld: fix UAF in iwl_mld_add_link() error paths
Date: Sun, 27 Dec 2026 21:21:21 +0800
Message-ID: <20261227132121.2034110-1-junlin_0118@163.com>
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
X-CM-TRANSID:PigvCgD3rj3SEDFrE+O2OQ--.53905S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxurW3tF4UKr4DWr17tw1DWrg_yoW5Wr43pr
	WUGr17Cr48Jrs7ZF1kAa4fAFyDXa9rCFnruFWfWwn8urnxAF9ayw409Fyftas8tFs5Ca1Y
	yrZ0qFn3AFnrJFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jf_-9UUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC2xRg82sxENQ3bQAA3Y

In iwl_mld_add_link(), two error paths can trigger use-after-free or
corrupt unrelated active links:

1. If iwl_mld_add_link_to_fw() fails after rcu_assign_pointer() has
   published link to mld_vif->link[], the error path clears the
   pointer and calls kfree(link) without waiting for an RCU grace
   period. Concurrent RX/TX RCU readers can access freed memory.
2. During hardware restart, link can already exist and remain
   referenced by mld_vif->link[] with link->fw_id zeroed by
   iwl_mld_cleanup_link(). If iwl_mld_init_link() fails (for example
   -ENOSPC when all firmware link slots including 0 are occupied),
   leaving mld_vif->link[link_id] populated causes error recovery in
   iwl_mld_change_vif_links() to call iwl_mld_remove_link() on fw_id 0
   and tear down an unrelated active link, while freeing non-default
   links without RCU risks UAF for concurrent readers.

Clear mld_vif->link[bss_conf->link_id] on iwl_mld_init_link() failure
and switch the shared free label to kfree_rcu(link, rcu_head) to match
iwl_mld_remove_link().

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64 and tested in QEMU with KASAN by
invoking iwl_mld_add_link() directly during hw restart; not tested on
real hardware.

Fixes: d1e879ec600f ("wifi: iwlwifi: add iwlmld sub-driver")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
v1 -> v2:
- On iwl_mld_init_link() failure, clear mld_vif->link[bss_conf->link_id]
  and free non-default links via kfree_rcu() so hw-restart rollback in
  iwl_mld_change_vif_links() does not invoke iwl_mld_remove_link() on a
  zeroed fw_id 0 and remove an unrelated active link (reported by
  Sashiko AI review).
- Drop the now-unnecessary allocated boolean.
- v1: https://lore.kernel.org/r/20261227095245.1925723-1-junlin_0118@163.com

 drivers/net/wireless/intel/iwlwifi/mld/link.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/link.c b/drivers/net/wireless/intel/iwlwifi/mld/link.c
index c7d50ba30b36..17f77a01bc31 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/link.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/link.c
@@ -529,8 +529,10 @@ int iwl_mld_add_link(struct iwl_mld *mld,
 	}
 
 	ret = iwl_mld_init_link(mld, bss_conf, link);
-	if (ret)
+	if (ret) {
+		RCU_INIT_POINTER(mld_vif->link[bss_conf->link_id], NULL);
 		goto free;
+	}
 
 	rcu_assign_pointer(mld_vif->link[bss_conf->link_id], link);
 
@@ -545,7 +547,7 @@ int iwl_mld_add_link(struct iwl_mld *mld,
 
 free:
 	if (!is_deflink)
-		kfree(link);
+		kfree_rcu(link, rcu_head);
 	return ret;
 }
 
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

