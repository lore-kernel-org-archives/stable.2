Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796456711;
	b=1cPhPO5h5+IcG1t55qPVplV6Y/JG44l+rQc7GsODFcfOOgsINor+7o+uRb/vaZRwO0nW
	 DbaJgG0TP9Udc121L0fYjni+0TZVPflu5a/Rz6DJ0iRZenGbx93/yEWzBD5aBighRumZb
	 tq4ZeXpjS8QS4C3n/gWD/cSqqkURTtzkoaCbM5G9A2wZt4R1k2saCv8CnkA58f9eCWcmc
	 B0vAuDg0E/Dj8EhEVEgzkS3+ZbhP1q45/KPcQlSc4uChLDeiMXX2aZHARSWcstrYGHrJt
	 d7vSoZ5bhop6feuKdfAesK4Oy6ei9JxrQj9u64uLvjG3fa83mBzewYM56OxkmQ7038w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796456711;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Vm0DcFBX4SisIbCjRq6jhZYUZKIOe6ntEIrRa9/eBSM=;
	b=Np6J1BMctQhuIqXmEUbdK0tzlFGAR6Lav9L7Wp0hiM9kTb1QIddI1pZ5NI6be4BZzFjG
	 I/h/s+vjNHp57joCQZkI/tShKUpWV9DyBe+kxLcliKDfgygOItR4Y6xE/RTQI9Orkwf94
	 zlZSi1xb+1MRyeuhudugb6iDvQIJeoPH6BwkeZ7nZrZ9vVUx4Jsy5LUbMtyHAZW8hueMT
	 iNZDcoxU/3f2XTJrRrP3f2e3UPVxfUI4ySUkxMjdhukrtXBKZlFpOcYk1MzuYZpx250Tm
	 dSUA+w1W40O3Y1MDJ9aoMmWZjKgycNR1oFE2NKrC0dOLf0lsDIZhbnWuNzv2N4cDDfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=A3k+jNnV;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB585606A330;
	Sat,  5 Dec 2026 07:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB585606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=A3k+jNnV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Vm
	0DcFBX4SisIbCjRq6jhZYUZKIOe6ntEIrRa9/eBSM=; b=A3k+jNnVQOsz95cbfu
	0VlmfIeaEdAbuH2kN8O6qBGTNK4hIgHpmX2fzoVqp/UPVIG42j8t95JYa4XP6+/8
	rscS/UD/PXEOgAjMhvtVAwU1HbrCaSw4cASyoCVOVxZ8cXS5+Yv9+TpZn3hFCDsz
	rim8FVRNsyOsNVwafBAaurink=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgD3UXXawBNrB9PpIw--.46930S2;
	Sat, 05 Dec 2026 15:44:27 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Horatiu Vultur <horatiu.vultur@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: lan966x: defer vcap deinit until after ports and debugfs teardown
Date: Sat,  5 Dec 2026 15:44:26 +0800
Message-ID: <20261205074426.84167-1-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:PCgvCgD3UXXawBNrB9PpIw--.46930S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww4DXw1DKryrZr4rJFW8WFg_yoW5JF1fpa
	18Ja43G3ykKF43J3W8J397A3yYga45KryvgFWxCw1rW3ZxCr4q9r1UArWa9r1DtrWFgF13
	Jw4Yyw18Xr1DZwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jXb15UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hsGVmsTwNut0AAA37

In lan966x_remove(), lan966x_vcap_deinit() destroys ctrl->lock and frees
lan966x->vcap_ctrl before lan966x_cleanup_ports() unregisters the netdevs
and before debugfs_remove_recursive() tears down the vcap debugfs entries.
Unregistering a port with active TC flower rules, or concurrent TC, PTP,
or debugfs accesses, can dereference the freed vcap_ctrl pointer.

Move lan966x_vcap_deinit() after lan966x_cleanup_ports(),
lan966x_ptp_deinit(), and debugfs_remove_recursive(), and clear
lan966x->vcap_ctrl before freeing it.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: b053122532d7 ("net: lan966x: Add initial VCAP")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/net/ethernet/microchip/lan966x/lan966x_main.c      | 2 +-
 drivers/net/ethernet/microchip/lan966x/lan966x_vcap_impl.c | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/microchip/lan966x/lan966x_main.c b/drivers/net/ethernet/microchip/lan966x/lan966x_main.c
index b8696fc7e..7b0c82cc9 100644
--- a/drivers/net/ethernet/microchip/lan966x/lan966x_main.c
+++ b/drivers/net/ethernet/microchip/lan966x/lan966x_main.c
@@ -1329,7 +1329,6 @@ static void lan966x_remove(struct platform_device *pdev)
 	struct lan966x *lan966x = platform_get_drvdata(pdev);
 
 	lan966x_taprio_deinit(lan966x);
-	lan966x_vcap_deinit(lan966x);
 	lan966x->ops->fdma_deinit(lan966x);
 	lan966x_cleanup_ports(lan966x);
 
@@ -1342,6 +1341,7 @@ static void lan966x_remove(struct platform_device *pdev)
 	lan966x_ptp_deinit(lan966x);
 
 	debugfs_remove_recursive(lan966x->debugfs_root);
+	lan966x_vcap_deinit(lan966x);
 }
 
 static void lan966x_shutdown(struct platform_device *pdev)
diff --git a/drivers/net/ethernet/microchip/lan966x/lan966x_vcap_impl.c b/drivers/net/ethernet/microchip/lan966x/lan966x_vcap_impl.c
index eb28df80b..feeb9fd33 100644
--- a/drivers/net/ethernet/microchip/lan966x/lan966x_vcap_impl.c
+++ b/drivers/net/ethernet/microchip/lan966x/lan966x_vcap_impl.c
@@ -780,6 +780,7 @@ void lan966x_vcap_deinit(struct lan966x *lan966x)
 		lan966x_vcap_admin_free(admin);
 	}
 
+	lan966x->vcap_ctrl = NULL;
 	mutex_destroy(&ctrl->lock);
 	kfree(ctrl);
 }

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

