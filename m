Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686595;
	b=LiWJsSv1HX5uog4F835tvwVGcVJtRD7Y4kLXKS9bFcZSTu7vq/JQRlYvoI7IL0CySx6b
	 Ucp70X+mgEgQp3+rO2xRU3Fi7krhcrUJoAS3QxeSabAnREH4UUOvEBfI9b7X4ihBSsz3d
	 9cMXynWlS4GACuR7FoOzKsHLeS3Rs/oEt0jrK/F1Hcr1vnkuFZcfBOgGCCU7NN1tHaZFK
	 RmW29E8WqPI+ZGbEt7ljh7Ij5eQPgHU0yydgb7YzEeskorl19TsgJkn6WybKWiuN9EBET
	 +6n+KhRh49YKVpdoyejw6vxKUOKlAzYVmBnjWXdG5I6WbboueCmAdAtZly9lY2Gg0JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686595;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/QulUAf4iMzvMqfAkMFgkOhDqa4Y8Bb8kQN5up/UZSI=;
	b=V9AGK2EsVqT/5zfTPNLB1B/JLoUWHMPwiIylKs8TAwO90KtpKVN+GnTv5da7WWNBCSup
	 /FtagyegYLXLuLriv6id+lRBTFXnVP2vxU97Geu7whBNtEooGamvn80FQkJPa668Oackn
	 PLqfPVrzETsMfuvqdkGJifYImhMaQd4kZR1FtaPcTT3erauz9S6z3Ko9WbW9XiBfHZV/K
	 tP7vbgiCvFWcWSDEUCOu7lg5JBaX7YOyP5Q8S0ToVv773+FiCiKoMOWuW7TjU7Wm3UkGw
	 xq8HO8yFQQIPBOcpu1Exl3wqCOo7QGuP2GxfR9KF+Xc8gLPAytRSWfVLl6COritCvKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VmQu0IS+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34DED606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VmQu0IS+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AF771F000D9;
	Sat, 19 Dec 2026 13:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797686595;
	bh=/QulUAf4iMzvMqfAkMFgkOhDqa4Y8Bb8kQN5up/UZSI=;
	h=Subject:To:Cc:From:Date;
	b=VmQu0IS+5YWA2qvaGV5lMwIAHctfAVe5zwQm9aAFbHgiZPp0aKvncm18pI917/Mj6
	 Z51wmM9paMtjD5Db1IXiwH19HtU80DTTZVChBEFDIbUgno/AUZalkW4H920XoKH5Xu
	 QiDNWxEZiaNKcPKudFWiosERvfWfUqN0trP4a/9M=
Subject: FAILED: patch "[PATCH] PCI: hv: Hardwire PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN to" failed to apply to 6.1-stable tree
To: hamza@kernel.org,askariv@microsoft.com,mrathor@linux.microsoft.com,wei.liu@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:15:29 +0100
Message-ID: <2026121929-sterile-headrest-5098@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 93a045ac0282ae8ad66f6d8c17858cc489bea762
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121929-sterile-headrest-5098@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 93a045ac0282ae8ad66f6d8c17858cc489bea762 Mon Sep 17 00:00:00 2001
From: Hamza Mahfooz <hamza@kernel.org>
Date: Wed, 2 Dec 2026 09:43:45 -0500
Subject: [PATCH] PCI: hv: Hardwire PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN to
 0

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

diff --git a/drivers/pci/controller/pci-hyperv.c b/drivers/pci/controller/pci-hyperv.c
index ff66b093c78f..132ef7a4a745 100644
--- a/drivers/pci/controller/pci-hyperv.c
+++ b/drivers/pci/controller/pci-hyperv.c
@@ -1213,8 +1213,7 @@ static void _hv_pcifront_read_config(struct hv_pci_dev *hpdev, int where,
 		   PCI_CAPABILITY_LIST) {
 		/* ROM BARs are unimplemented */
 		*val = 0;
-	} else if ((where >= PCI_INTERRUPT_LINE && where + size <= PCI_INTERRUPT_PIN) ||
-		   (where >= PCI_INTERRUPT_PIN && where + size <= PCI_MIN_GNT)) {
+	} else if (where >= PCI_INTERRUPT_LINE && where + size <= PCI_MIN_GNT) {
 		/*
 		 * Interrupt Line and Interrupt PIN are hard-wired to zero
 		 * because this front-end only supports message-signaled
@@ -1256,6 +1255,14 @@ static void _hv_pcifront_read_config(struct hv_pci_dev *hpdev, int where,
 			mb();
 		}
 		spin_unlock_irqrestore(&hbus->config_lock, flags);
+
+		/*
+		 * Make sure PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN are
+		 * hard-wired to 0, since they may be included in a 32 bit
+		 * read, which is skipped by the above emulation.
+		 */
+		if (where == PCI_INTERRUPT_LINE)
+			*val &= ~0xffff;
 	} else {
 		dev_err(dev, "Attempt to read beyond a function's config space.\n");
 	}

