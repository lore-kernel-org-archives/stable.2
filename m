Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797697638;
	b=i43NPSPc9ApFDvuR5pouqYoe85ooxdOVtGZE0f+9iYtItzFlwSw8ENTt/Yp/80gihWw3
	 1uflDZ9IltDfiRWDr3XDRLBeAz+ghoUvR9VRuKVxLl8bsMx03XSd76YXrD/2EVFwWSDwS
	 6rkfVsZctmX2/0j/M2mOF6UPRaTq/iwBsGC36eF/GZxm+tRVZQqyiRuBVTXlKyw6A3jJ9
	 BCWihqdsgncZP4ghWeAJGyRG5MDHttyoD2q9/Lt00q14HPO4BbGqEjUI2HEKIFL9xHItX
	 Zgi+ggUN2r1OOA9+ufZJwqsVIE5rXcrhu8Qv/0cU79d+WhAo+Dww2gv4uXkjvtOETZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697638;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K6NPqSKP+FGH/Ie3eD+jIsrkyzI1LeIxZWEf7zYytII=;
	b=4lZFUMD6XFzHA8TQY72YqOf4RsHOQZlObyTzhT8t/mon73fwFlUwygfxvQdjo6+7sU32
	 JhJmOwDYwGC/Rhpk5a1TcHot/gqzsEfxFoWEwlVZH2Kl43pIwWpHUksxIahp/97t0K8f3
	 rMHxjyjIkBrnD34sbehqzdSIJ+wylAW33j6Krf75gPnlOjRU7riG/b711JbdHVGcTt12Q
	 7Fm1Z8JJyiitSHjNrbmfrokRkVhLwaRfpEMT344iB7L7Os1nWvPyuW/xG6kWIdvYLXfpA
	 sfKiuWTZlnHERV4bU+4ubef9T4gghayVzBbpQpKvL2TUXfOtqiAAw2RR3c24dzS815Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYLj1NcC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 871B1606A32F;
	Sat, 19 Dec 2026 16:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYLj1NcC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797697638;
	b=GOmfm4XCs+dznko6jIvUc2SYax/s87dCxoMOL9dK/GOLp4VA/Hbj+GIc8daA7Wry/vIu
	 dmKdv5SPlZyzkla15ShhvfqAfsCNW6oWLDNjDGuRnR8BdCegCWR6kdNYR5N+8PWLOACL2
	 g1YVM5Dy7O8SYQ0s26a45PP9d+Vk58RtGSBZNs4g14q51226CqU3PJlpWBL3RV/VsrxbX
	 qLSa/xOQxQm0peSrqRut+i4QFasYeofaus1a5BND/feyODnlogwk31/iwOo2G+LAbsdXO
	 HYA3hE3qnYxKz0v1AGRJEL5WoB2IhDb3jkrKNOxbE9MhNKri0DtXLqipJ7wexMcM7RA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797697638;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K6NPqSKP+FGH/Ie3eD+jIsrkyzI1LeIxZWEf7zYytII=;
	b=cnOmLjvcRJXk3yT7I537+vJ/LeDQ9+FcomtqGbpBm7ZZQxnJr0akIBGQkXZnLvyP+xTk
	 N3BNtJGCx7zt3BaiFiO0mHnNLm5Hsl1b1PTUTnHjx+UHb9Tqh35poji54ZoEhFsyuC8xE
	 1BNcdySJYTtplmmjLVnA3JBhTOHQyoHjhds9Ztvb3sloAhWayK6k94vCuKeQYVAtMiLN3
	 1Hgox8w144hmVAXHzrwwUeRSuhOCZ4ui/0TzWqmLjvJ7VRJRZbFPBS9skpoepR9zOEzcp
	 k525Of/9qudlNlzemQf+dMteIugaBlXrHsExlHPmq+n5HecuY1YT46Vx5JYrQ4b76pw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CBF581F000D9;
	Sat, 19 Dec 2026 16:27:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797697638;
	bh=K6NPqSKP+FGH/Ie3eD+jIsrkyzI1LeIxZWEf7zYytII=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=mYLj1NcCggiD0srDtTfUN2hm2+C4+HlSk8N2l1rML/Qo+qMwLN1LDknrzABWQ4lZI
	 31Ek7wOFNdmkqidnAA/ww/r+z4Ak8TMEH51XXG3faoBzQeuVs5MVN/TH/Tub2Vbr6O
	 K5RHz1fpavn+yMvzo0n/4+7RI+rACFgjv83obrjTyBDMQNubClLcZNq8g7nznLeOf0
	 1dklxaUv1b5kT8ENlGdMFRtazdKKi7m3ttUbTxkMwr3OnKvKdViRcy2ZrcAcuiHNoH
	 vnb5VIYXeW3hdi1O6lB3sUu3sjpGYD1/lyBywvqI6p7co3h9k9jxuhOSzuKo3W4Wz1
	 xS8yUPwtNQWvg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4E1EB55950;
	Sat, 19 Dec 2026 16:27:17 +0000 (UTC)
From: Joshua Warren via B4 Relay <devnull+joshua.s.warren.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:27:16 -0600
Subject: [PATCH net v3] net: atlantic: drop redundant PCI state restore in
 atl_resume_common
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-atlantic-net-v3-v3-1-554ff351e8e4@gmail.com>
X-B4-Tracking: v=1; b=H4sIAGSwJmsC/yWMQQ6CMBREr0Jm7U9sS6xyFeOiLV/9hFTTVkJCu
 DtFlm8y7y3InIQzumZB4kmyfGIFc2oQ3i6+mKSvDH3WF6XVjXxLrowuFgkUudBkyBkO2lrl7bV
 FFb+JnzL/o3fUDx7HmH9+4FD2HNZ1AzmgFZl7AAAA
X-Change-ID: 20261219-b4-atlantic-net-v3-a3ec2771b784
To: Sukhdeep Singh <sukhdeeps@marvell.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Joshua Warren <joshua.s.warren@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797697637; l=3445;
 i=joshua.s.warren@gmail.com; s=20261219; h=from:subject:message-id;
 bh=iTtjLMviNK90C7lEv2/14HhKJH+8BDc474qjL1pCFtU=;
 b=op2YtmRySTPWpHW1N6NMsXBcEHaKgF3/VQk5G8DqYP0DFEY6d6tDl8b4VMpzmjHV4uQHC0fr0
 i973t64zxCqCuvoTidK6W/+b07cKNe8n3A7JNPpGaNveXoxQsoYGo6m
X-Developer-Key: i=joshua.s.warren@gmail.com; a=ed25519;
 pk=gWXk6dgJENx57crDiv+dwLFKB9yZU9q6+oi/N54jOuo=
X-Endpoint-Received: by B4 Relay for joshua.s.warren@gmail.com/20261219
 with auth_id=1933
X-Original-From: Joshua Warren <joshua.s.warren@gmail.com>
Reply-To: joshua.s.warren@gmail.com
Content-Transfer-Encoding: 7bit

From: Joshua Warren <joshua.s.warren@gmail.com>

aq_pm_ops uses generic dev_pm_ops callbacks and relies on the PCI PM core
to save and restore PCI configuration space and power state across sleep.
aq_suspend_common() never calls pci_save_state(), yet atl_resume_common()
unconditionally calls pci_set_power_state(pdev, PCI_D0) and
pci_restore_state(pdev).

If system suspend aborts after dpm_suspend_start() and before
dpm_suspend_noirq() (for example on an early wakeup event, another device
failing suspend, or pm_test=devices), pci_pm_suspend_noirq() never runs
and pci_save_state() has never populated pdev->saved_config_space. Because
pci_restore_state() does not check dev->state_saved, atl_resume_common()
overwrites PCI_COMMAND (clearing PCI_COMMAND_MEMORY and
PCI_COMMAND_MASTER) and the BARs with zeroes before pci_restore_msi_state()
sets DisINTx+, leaving PCI_COMMAND at 0x0400.

The immediately following aq_nic_init() -> hw_atl2_utils_soft_reset() then
writes HW_ATL2_MCP_HOST_REQ_INT_CLR_ADR (BAR0 + 0x0f08) to a
memory-disabled endpoint, triggering an AER Unsupported Request, 0xffffffff
MMIO reads, "atlantic: Boot code hanged", a WARN in aq_a2_fw_deinit(), and
a -ETIMEDOUT (-110) resume failure that leaves the NIC unusable until
driver reload and PCI reset.

On normal resume, thaw, and restore, the PCI PM core already restores D0
and saved config space in pci_pm_resume_noirq(), pci_pm_thaw_noirq(), and
pci_pm_restore_noirq() (and guards the error path in pci_pm_resume() and
pci_pm_restore() with pci_dev->state_saved). Drop the redundant calls from
atl_resume_common().

This issue was observed in production on an Apple M5 Max MacBook Pro
running Linux with a CalDigit Connect 10G Thunderbolt-to-10GbE adapter
driven by atlantic, where it reproduced on every sleep cycle. The fix
was tested on the same hardware and resolves the resume failure.

Fixes: 8aaa112a57c1 ("net: atlantic: refactoring pm logic")
Signed-off-by: Joshua Warren <joshua.s.warren@gmail.com>
---
v3:
  - rebase onto latest net and resend without mail-client line wrapping
v2: https://lore.kernel.org/netdev/CADjP6_BWD0opw9QBK3hANUUzkTG+cvOMJW-LA_FTGGZZiSyRfQ@mail.gmail.com/
  - rebase cleanly onto latest net tree
  - document production discovery and hardware testing in commit message
v1: https://lore.kernel.org/netdev/CADjP6_DcFfzn3MvzurrSkXAoA=ybCQeGkV-_7JqCYXHj1fPjrQ@mail.gmail.com/
---
 drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c b/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
index 7a4afd25d240..c58cf898647b 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
@@ -399,17 +399,11 @@ static int aq_suspend_common(struct device *dev)
 
 static int atl_resume_common(struct device *dev)
 {
-	struct pci_dev *pdev = to_pci_dev(dev);
-	struct aq_nic_s *nic;
+	struct aq_nic_s *nic = pci_get_drvdata(to_pci_dev(dev));
 	int ret = 0;
 
-	nic = pci_get_drvdata(pdev);
-
 	rtnl_lock();
 
-	pci_set_power_state(pdev, PCI_D0);
-	pci_restore_state(pdev);
-
 	if (netif_running(nic->ndev)) {
 		ret = aq_nic_init(nic);
 		if (ret)

---
base-commit: d8c41f8aceb7fa355df5af7c0ea51675489c25f6
change-id: 20261219-b4-atlantic-net-v3-a3ec2771b784

Best regards,
--  
Joshua Warren <joshua.s.warren@gmail.com>


