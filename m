Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697276;
	b=CLtN/44s1hzZBRWMHsuF+NLXDt3c9zuiHe+5nAVymkioFOWuPZUrj46p19dJZUZrBe5h
	 gJnMVKp1GtPs70UDTJhkrE7AyXLIiY6PiASoTQww5YEb0NTpWvBw1dLFHQpZrCbAL0vin
	 pbssVear5OhQSY96NzYrdaHONZ67TukKBpGW/k9cs5z2egq9Kmwf2t2zJeb/7z3yr9t20
	 7pn65GhcbpZT6pSsJTokIeQVSJgjpxxzLELFqOHIC9C4wOKgvoYAx6kBdOtLzeliEpiKF
	 2/IyDZ+GE0dvfnwsZHqBVKefHbA/jrWsd0lmcT6H/0GtlAnFeO/RKoB2jkZQ+mUCtDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697276;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3qoW1PnplH2Xv/H+iGQDvfO8i/MFtARbWjDQ5NEiN14=;
	b=GPZ5gmDldknaUwmdvS9TD4AkSmLwqSbtMgBsshEEgq3RAPFKK15FgT8SVb0IDX624P8H
	 tLEzHnQZaxus1rHmZY1St5FtqTURFGaI7ZRjXwtwVKuzRClSvbO94BWx5H3FES7Pnt9Zo
	 sdiPuPrWHQhx3Zk1W7v9hrQIId91R01GcspaXKmCFatITn3gkfNMXFwA5zadJtugpvYQ2
	 nX9It4IKFaTSBRbuk9nNbzc/IbIz+O3/E49FVnit2SCBgozfqe4Di0ZsbfWZeNEn7JcRt
	 1GmrGsqHN76Q5sN1V0aOuyhFAxR5Wrc7bWR53oliXUiFrHfGJ8Gd7T/ixwdHlNOShhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FxZwn3/F";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B4A606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 16:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxZwn3/F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CBEC1F000D9;
	Sat, 19 Dec 2026 16:21:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797697276;
	bh=3qoW1PnplH2Xv/H+iGQDvfO8i/MFtARbWjDQ5NEiN14=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FxZwn3/F5FWUi7yHYT1CbptLCYA0HNvPtmTNKwyoR5+euyFcEu/sOG9zIxkHE8tqu
	 Q7pboc+1pBtznmUAx6cBlpOUEbCBlMNxORcDsFmltWXmrl1OnpZuLgJScGyhee1iKO
	 ei0Cl5uSSqCS+0cvgZlBfjboG8O8mSp0lYgAWG3KVbMJKOck5sNiATjGKCi5QIjU18
	 nAbL2HiW3rAqhyXHOTtF3yzpHQViQNIH0bG5M380SuE19rHqRf/C302uYVWNnuiSgQ
	 LLw0u3GvucE3F7spord2xgXwxiM6f3SAZPgef8BmY/ZSEk+UMXu5pImHvb8bJAB3RN
	 fWu/Cen8Oxezw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Hamza Mahfooz <hamza@kernel.org>,
	Asher Kariv <askariv@microsoft.com>,
	Mukesh R <mrathor@linux.microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] PCI: hv: Hardwire PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN to 0
Date: Sat, 19 Dec 2026 11:21:14 -0500
Message-ID: <20261219162059.4051682-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121929-sterile-headrest-5098@gregkh>
References: <2026121929-sterile-headrest-5098@gregkh>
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

From: Hamza Mahfooz <hamza@kernel.org>

[ Upstream commit 93a045ac0282ae8ad66f6d8c17858cc489bea762 ]

Hyper-V Discrete Device Assignment (DDA) does not support legacy (INTx)
interrupts.

The current code recognizes PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN
reads and forces a zero value, but only for 8 bit reads. If a 16 or 32
bit read overlaps these fields, they may be returned as a non-zero
value. Fix this by recognizing such overlap, and forcing the
PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN bytes to zero while retaining
the adjacent bytes returned by the host/HW.

Cc: stable@vger.kernel.org
Fixes: 4daace0d8ce8 ("PCI: hv: Add paravirtual PCI front-end for Microsoft Hyper-V VMs")
Co-developed-by: Asher Kariv <askariv@microsoft.com>
Signed-off-by: Asher Kariv <askariv@microsoft.com>
Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
Signed-off-by: Hamza Mahfooz <hamza@kernel.org>
Signed-off-by: Wei Liu <wei.liu@kernel.org>
[ sashal: Adjusted context in _hv_pcifront_read_config() due to missing Hyper-V confidential VM support. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pci/controller/pci-hyperv.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/controller/pci-hyperv.c b/drivers/pci/controller/pci-hyperv.c
index 4ff94e93a538f..77bf2f02b2704 100644
--- a/drivers/pci/controller/pci-hyperv.c
+++ b/drivers/pci/controller/pci-hyperv.c
@@ -1092,8 +1092,7 @@ static void _hv_pcifront_read_config(struct hv_pci_dev *hpdev, int where,
 		   PCI_CAPABILITY_LIST) {
 		/* ROM BARs are unimplemented */
 		*val = 0;
-	} else if ((where >= PCI_INTERRUPT_LINE && where + size <= PCI_INTERRUPT_PIN) ||
-		   (where >= PCI_INTERRUPT_PIN && where + size <= PCI_MIN_GNT)) {
+	} else if (where >= PCI_INTERRUPT_LINE && where + size <= PCI_MIN_GNT) {
 		/*
 		 * Interrupt Line and Interrupt PIN are hard-wired to zero
 		 * because this front-end only supports message-signaled
@@ -1124,6 +1123,14 @@ static void _hv_pcifront_read_config(struct hv_pci_dev *hpdev, int where,
 		 */
 		mb();
 		spin_unlock_irqrestore(&hpdev->hbus->config_lock, flags);
+
+		/*
+		 * Make sure PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN are
+		 * hard-wired to 0, since they may be included in a 32 bit
+		 * read, which is skipped by the above emulation.
+		 */
+		if (where == PCI_INTERRUPT_LINE)
+			*val &= ~0xffff;
 	} else {
 		dev_err(&hpdev->hbus->hdev->device,
 			"Attempt to read beyond a function's config space.\n");
-- 
2.53.0

