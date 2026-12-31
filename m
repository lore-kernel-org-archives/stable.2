Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718863;
	b=hIqrRE3jIgj7sH3WQoBs+LKBlJFtWek72RpDjsPTEoy5dmrYC3DgcmB9fw39ojYusJQ5
	 e/YpGLT8OSxBh7areZtY4WnsCLSiF5Vq3ZW8s8BpjwCxkhi50SWwmBlzWht3WLwFpOvJ+
	 PaAU2PcDebfDH19YyYMJtgeKxf39yuSnc3nQnU/A6Fcy3WL+gtyeLk+PP1JzHfq1Kuhjg
	 n6RxbOIhwF8fHv5sf0EqK9T8TcH9PyGd/1qgT6eN8RpT7014C24dQnW0RD8qONcpqE20c
	 6Phekjyed+SQWUYAv1S044zBlY/t1tQYmyoRwkCzzE0WpbSO6L23nn/Jh5nICbRO7qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718863;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jfAXcDdpJbCPDTYhLcVY+Mb3oxHCsmnGpvWwGmewTgo=;
	b=l/j4+2997E4l0lKbrzD90ENv+/u4/yYkYMyCmZDZ5y4rqnU3rWx8k125vcS8UETvjRGI
	 yU4EBQvh3oYJrCl99eDyxExAOH112/etVDv9iXiNmKcJe33d5Ht1IqCUw5T2QJqAW9zc3
	 mZFWkqA/6gv25NWyPac24C1DxvxNfbHZ84mKhVQW92CEYH3cM/PRV43+D1/VnlqGPO9Q9
	 kBTJNS8KgCRuH4my/qgjpArXy3cFwOejsf0M2KSdzKvJqxOc230HHh+/OCSyQCO9YIP0N
	 XhoUH3TcmA4/b8/DZLOeS0za8uh/8HEnQvL14V2D2XkTFfYmE+r4WGEzvki6GxdT2Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Xb0YrESV;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F122606A31F;
	Thu, 31 Dec 2026 12:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F122606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Xb0YrESV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=jf
	AXcDdpJbCPDTYhLcVY+Mb3oxHCsmnGpvWwGmewTgo=; b=Xb0YrESVAw0wr3d904
	NGYEkmz9RjcqBwaB67IPkqAjSimDNtn6c92w7PoxQs8sJgAlFDQ41xpGKecuvyca
	dC/ngFjsS7erPoujztIvHwvfBDvh9hiJrzEmPH6AdqVkhVRbF7kneLkbXFn1Aqa+
	v3x974L3iSkSCTIZNIro6C240=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3f3t9RTZrWncpSg--.20231S2;
	Thu, 31 Dec 2026 20:07:26 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Ilan Peer <ilan.peer@intel.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Yedidya Benshimol <yedidya.ben.shimol@intel.com>,
	Shaul Triebitz <shaul.triebitz@intel.com>,
	Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>,
	Daniel Gabay <daniel.gabay@intel.com>
Cc: stable@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wifi] wifi: iwlwifi: mld: free mld_link_sta with kfree_rcu() on error
Date: Thu, 31 Dec 2026 20:07:19 +0800
Message-ID: <20261231120725.2951980-1-junlin_0118@163.com>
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
X-CM-TRANSID:_____wD3f3t9RTZrWncpSg--.20231S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww1kJw17Cry7Jr43Zw4Dtwb_yoW8Cryrpr
	WxCrZFgw4xXF4kZ3W8AFyfuF98Xa1UCF4DCFZ3uwn5uw1rtrsayr109a43XwnIyFs8XF1a
	vrnrtFsxGFWUtwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jhID7UUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC9x7YbGs2RX5QagAA3B

iwl_mld_add_link_sta() publishes mld_link_sta into
mld_sta->link[link_sta->link_id] via rcu_assign_pointer() and maps
its fw_id in mld->fw_id_to_link_sta[] before sending the firmware
command in iwl_mld_add_modify_sta_cmd().

If iwl_mld_add_modify_sta_cmd() fails, both pointers are cleared with
RCU_INIT_POINTER(..., NULL) and mld_link_sta is freed immediately
with kfree(). Concurrent RCU readers in
iwl_mld_fill_stats_from_oper_notif() and
iwl_dbgfs_link_sta_fw_id_read() dereference mld->fw_id_to_link_sta[]
and mld_sta->link[] under rcu_read_lock() without holding wiphy->mtx,
which can lead to a use-after-free.

Use kfree_rcu(mld_link_sta, rcu_head) on this error path, matching
iwl_mld_remove_link_sta() and iwl_mld_cleanup_sta().

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: d1e879ec600f ("wifi: iwlwifi: add iwlmld sub-driver")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/sta.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/sta.c b/drivers/net/wireless/intel/iwlwifi/mld/sta.c
index 97f013330f06..b37ed272ba53 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/sta.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/sta.c
@@ -641,7 +641,7 @@ add_to_fw:
 		RCU_INIT_POINTER(mld->fw_id_to_link_sta[fw_id], NULL);
 		RCU_INIT_POINTER(mld_sta->link[link_sta->link_id], NULL);
 		if (link_sta != &link_sta->sta->deflink)
-			kfree(mld_link_sta);
+			kfree_rcu(mld_link_sta, rcu_head);
 		return ret;
 	}
 	mld_link_sta->in_fw = true;

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

