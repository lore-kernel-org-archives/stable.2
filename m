Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353913;
	b=OUns7zEIhCBx8WthMNTOtNg4nFhKtTtqzgV4TT034PtukqpqfVNPTOQn1rD+EpGh0fPc
	 YvHSZkpPhaL2JCTTLDBI4RiWdrMGVXuaVUTmYWM0ouI72+g1bGetMn8hxJvYI9IrG9EfE
	 uUbMPrcTTbdBTnxL9nvOaeAvBrTLrr0Mt3rN/QMlR3TPcI8UlnvZerqskGNGQ5tJG6AEK
	 R+Tb5/BGqpnFFMNOQcW4+YFT5Vi1RIbvJ/szHFGi/xU55vRiHhvLjxzeKKYjf2EXcqHaN
	 mMhNyaLvF4WAHUVs1e1T+BJKMPbYsy0hT6aXhbfTyBcYjJdu1u0mfcvSXVc6jLpMjDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353913;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kzSbJcvQTxD91xdR1eVAprT4CPGCbAjB0pxjUj9/r64=;
	b=KPR+f5IiY39PpTYf+bZNm8XupHL2XUGSPWegZXNILcZRheEdHIlA0eNKnPisqrXxNzuK
	 gCCYMr6B9eofvTSHBcZKTD56g2avp5cB194dBBy16kq1TjJhNdnDDWpoDnSVBxsZ3rRxW
	 cbkJBlz9QJptOGAO8ykhmsm96DRfbEK1PSOpBT8TQW/yjW0mh18HYWCkQArAkXSAkTi6x
	 W6KH5N+M/iQYc50sNrGHlA511RljXaWWYw+f4lwDj3fFY1pheHqiBI2Lns7rs/ruODt8x
	 +Qv4p6DuWrOjXKEl/Tu7STiQtNlWLSmIrH+nu/0+fhpyCO6FO+Mosvduyh1qJsY6yGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FpJmlTab;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBE4606A322;
	Fri,  4 Dec 2026 03:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDBE4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FpJmlTab
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=kz
	SbJcvQTxD91xdR1eVAprT4CPGCbAjB0pxjUj9/r64=; b=FpJmlTabA2f79pg1U6
	vML0Q2+fTvcfOl6WRZQOk3AycLi/qv6b6qe/q2l9FaOS/QuBcY92nh1lmXGhA0vJ
	dkWONtYYPqN+YNqbkj73WikUvbkUny30I0DjsZwvOF1y5MtJ2VruSACH3qf6SMUo
	xq2PLKljrnSuG6ol5g0pAzLBs=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3PyhOLxJr2hYpMQ--.14742S2;
	Fri, 04 Dec 2026 11:11:11 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Alex Austin <alex.austin@amd.com>,
	Andy Moreton <andy.moreton@amd.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-net-drivers@amd.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] sfc: siena: use reset_work in efx_siena_sriov_reset_vf_work()
Date: Fri,  4 Dec 2026 11:11:10 +0800
Message-ID: <20261204031110.1758569-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3PyhOLxJr2hYpMQ--.14742S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KryxWryUJF4kGrWrXrW5ZFb_yoW8WrykpF
	sxJFyUZr4fXFZYgw1kWw40vFyYk34YyryqgFyrJa1FyF9YyF15uw1ktF1Yvr15JrWrGF4a
	yrZFvayUZFsrtw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j6NtxUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7g8+jmsSL09zfgAA3F

efx_siena_sriov_reset_vf_work() is initialized on vf->reset_work via
INIT_WORK(&vf->reset_work, efx_siena_sriov_reset_vf_work), but computes
vf using container_of(work, struct siena_vf, req) instead.

When the work item runs, container_of() computes a mis-offset struct
siena_vf pointer, causing vf->efx to read an unrelated field instead of
the real struct efx_nic pointer and triggering an invalid pointer
dereference and kernel oops in efx_siena_alloc_buffer().

Use the matching reset_work member in container_of().

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: cd2d5b529cdb ("sfc: Add SR-IOV back-end support for SFC9000 family")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/net/ethernet/sfc/siena/siena_sriov.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/sfc/siena/siena_sriov.c b/drivers/net/ethernet/sfc/siena/siena_sriov.c
index df7157275..6178d03fc 100644
--- a/drivers/net/ethernet/sfc/siena/siena_sriov.c
+++ b/drivers/net/ethernet/sfc/siena/siena_sriov.c
@@ -1007,7 +1007,7 @@ static void efx_siena_sriov_reset_vf(struct siena_vf *vf,
 
 static void efx_siena_sriov_reset_vf_work(struct work_struct *work)
 {
-	struct siena_vf *vf = container_of(work, struct siena_vf, req);
+	struct siena_vf *vf = container_of(work, struct siena_vf, reset_work);
 	struct efx_nic *efx = vf->efx;
 	struct efx_buffer buf;
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

