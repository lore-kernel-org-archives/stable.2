Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485086;
	b=hgr3XU6PgSUEhaXaPlbNwYd74L28HANzPL8o3iUhgluxfSuP1H44ODeV/RCKBDGI75Zt
	 NXItmGI0CIE/KnEA83lNFPCqOJOJN1gZ0D28xukzeF0GSxzxjYbcpcjNO9Ap0w8K3HyHv
	 B/hutLnhgWq3/s8ajz2jK2dv+GSBE2W1wqVmOyVYutyxghRNlyGNkzrmuFtMreHfLu7e1
	 IOUY48AeYsXi2Qnysh+A83aRC7nbh8nRaZE1kKm6m8X4KafvGDnLVufT+Vb0xiqjiTVD/
	 Bu4U0OmwyIz4jUOHJWdpKpWbz4iZfnpSr0q/e4W81irCI8b8rj5erHLHJZV/bZ/F77g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485086;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=QVKMBNMJkZa3s43t9Fgp93UNUMVnVS0LFabWyouwzII=;
	b=zYdMgHFW1Dz1s0nFaKrwDJ0PuZ1MCNEyu777sFVdP9ddEjKXnfHn0eeh+gCpO9KUev8U
	 d/QYhCQ+h7w+gZ/YggjRp9VUeNgujYnAKLl1KgL35+sOmuIkqeYFXongtKsYymKdVE4xD
	 xm+URRYph23aikmxiYICjVu3iYiEncaNVyOPqCxoNwtO9JXkNDm4A7H/YsOH8qlC3dl3L
	 X09ybcCzrp18CkqgpmxiLgCwCUwr0qaxTZ7DrASU4humVKOLCt6f+fzjGOg7CfcF9hBAJ
	 IYdBd/KO/Mw9D9OA7A0tJTdT8Zw3lq3JeUORWVmynlZlOgj27tK6XITPWgjXgBp6T0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F8A5606A31D;
	Thu, 17 Dec 2026 05:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F8A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=QVKMBNMJkZ
	a3s43t9Fgp93UNUMVnVS0LFabWyouwzII=; b=qNJ0A/ujvFeaSKx0LyCuByZRbW
	l8ouVqbXT6K5VQxNPtIpV8fqdteOGh5ci+X1ElyS5MQT30Iod65ed25qDV6DnehT
	EKQJnXipD67xxGEjEcVSasB4YszgPy5TMoUSLmkpZHOUVzDKrQdhXSG4imUYfAFl
	QKKUM/1CcIHuAz1rk=
Received: from localhost.localdomain (unknown [113.200.174.23])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkBWe5FzcSNr4rJgAA--.6885S2;
	Thu, 17 Dec 2026 13:24:16 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] net: wwan: iosm: Skip ASPM checks when there is no upstream bridge
Date: Thu, 17 Dec 2026 13:20:48 +0800
Message-Id: <20261217052050.40021-1-23159100078@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkBWe5FzcSNr4rJgAA--.6885S2
X-Coremail-Antispam: 1UD129KBjvJXoW7tFWrKr43tFy8Ww43KFyrtFb_yoW8XryUpF
	45XF109F98tr4rXa17A3ZIga45uwn0yry5KrW2ya4rZrsYyF1akry8Za43WFy3Cay5Wa4I
	yFWUtF17ur15G3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBI14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr
	0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVAC
	Y4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJV
	W8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI2
	0VAGYxC7M4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxAIw28Icx
	kI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2Iq
	xVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42
	IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY
	6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aV
	CY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7VUbQVy7UUUUU==
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUKCWsipIFmswAAs+

A QEMU Q35 fuzzing run hit a NULL pointer dereference during probe.
ipc_pcie_config_aspm() checks the upstream bridge before the endpoint.
On a root bus, bus->self is NULL, so the first PCIe capability read
dereferences a missing bridge.

Return early from ipc_pcie_config_aspm() when there is no bridge.
This covers both the ASPM support and enablement checks. Codex helped
analyze the logs and draft the fix. Testing was limited to x86-64
driver builds with W=1.

Fixes: 7e98d785ae61 ("net: iosm: entry point")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/net/wwan/iosm/iosm_ipc_pcie.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wwan/iosm/iosm_ipc_pcie.c b/drivers/net/wwan/iosm/iosm_ipc_pcie.c
index 49052eb511baa78a9094f9b2e470d4213ada3223..6f7f735881112ca4415b89d9efd1fd3316b6ebab 100644
--- a/drivers/net/wwan/iosm/iosm_ipc_pcie.c
+++ b/drivers/net/wwan/iosm/iosm_ipc_pcie.c
@@ -203,6 +203,9 @@ void ipc_pcie_config_aspm(struct iosm_pcie *ipc_pcie)
 {
 	bool parent_aspm_enabled, dev_aspm_enabled;
 
+	if (!ipc_pcie->pci->bus->self)
+		return;
+
 	/* check if both root port and child supports ASPM L1 */
 	if (!ipc_pcie_check_aspm_supported(ipc_pcie, true) ||
 	    !ipc_pcie_check_aspm_supported(ipc_pcie, false))
-- 
2.34.1

