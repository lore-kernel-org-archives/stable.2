Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832281;
	b=R1B2QdnmN+A+Xr4xogDb3SEiHyzos9ID1EBptgsH/Ll5I9kczlDrwWzAgR0QH0Dq3WoZ
	 uxuIydSqIMU2NeMun3Cc+HInD4onbkaAS7NRFcWhhZUTwdmKt0lE35FTzl7DQdu8sbMcY
	 4+U9MaHf7IcsoZOEL/MeHzbvdN51bbbdFFj6hMl9GpNoF86v7Xqlz5SYruNZvcDUefYvE
	 AtA/+lQ4q+gqdoTNI9p1TzvOaNKv4Imz7WgT2EPBtnG3N9qJOD54Bt3u4KuxfwU4S7L5C
	 h4ERDB8CwSldJQEFHaMAPu3NDM8hY0gNPCU6YMvCoDhDp7qp86P/OxA2/MFFfZPrzgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=heQhgZZlZfkTpzSVyVdC8u4Y+uokqciYIQs8hpWtweU=;
	b=bCQEhS5UG6dsoPvvDZjyS0/ZVnvnJPd/lFWGCAwY7XAftDhTU78J5tMjCf4nnN6UiQkG
	 4N+vV4ATvDMs4BVQm0Q6ZTP450o2Ugc34zNbAXCmIOuRxhud6NB3ZjuC0evWe+Qd/gVex
	 9QO9KMpX2o+qpZVNMq7lR6e/7NRAX27JVtX4OmFc6kBLfFJEwZ6ka8mFj4anC2L2QRDFa
	 /1w+M0KM7vQF9+Asu9Xsi5tER4bbzIo7KzAPvPqBHfHVQhPSDNaeSVfiaawr0kExSLoO1
	 2o34ZgTL+DUjHUvvz5SvHhA1mmDMHcdZIX00x88KpGMAJmBF/bzHCuno13qqRU5ETnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bg0BRXYE;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9419D606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 05:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9419D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bg0BRXYE
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so2445229a91.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 21:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797832280; x=1798437080; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=heQhgZZlZfkTpzSVyVdC8u4Y+uokqciYIQs8hpWtweU=;
        b=Bg0BRXYE34xzp1LMWyBhAG0U/GXIPFhxsUASpP7ia/+LNBNKAa25BJCRfXEX7DXwVx
         I7/0nthjJ0CFVb67LlEWFIaZqt7K8UwgKUJNVtIqck3oE+tr0miKxv3b1nP5TAV4kxWJ
         KVXUTSda0Pn8x2XUOQdjveSja02eIwMfgtplGQsnSPXuY7ihY3AXn7WgYYI9MSUVDDJE
         DZg4q0s8xjg/GSpcCYqfVIT9Ejl5JKx1r3kchNnPgPZ2iVr+4z6IOTWaKG5Efp4R8ljD
         +LSI/8vEHKTPdS2l4P+OTl6rV5AgqrA8g1nml6pkwbmiz51eSa90p/iJJ+VZ+ynTMByg
         iW7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832280; x=1798437080;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=heQhgZZlZfkTpzSVyVdC8u4Y+uokqciYIQs8hpWtweU=;
        b=2h2l4M/+AG1bCnrmICvk85jxIox0FK0LAnpc2k0c2lvP1nH7Zl4w6OGfSOZAJNtByY
         eDL5DsFOnHnSZXCpt7N16KExMTgV/phkOjVL4n/LaxfdN6pml1kUPYE+JBFub7BGJMEA
         kPM/udyZsNvH1H4XfLCDwBXeQrFLdmjgLm84yZbaF/uSPo41IDpk5vI/JFLiUuZg6clc
         njEgBkZviDzvi4fin1sEz507SwnerIN8h3shR6HKWjf4TFC7Q3V2R2++bE2qdwD68qPD
         Yeeqzr/v8wLXavttmoMmoaaW6MpbKc3BgpHrI+VhsU7z1N7yEZU2iNKv0f5xEOriTBXh
         cbfg==
X-Forwarded-Encrypted: i=1; AL+hErHD78seG+FuJHxK6tw2aJtVsTJZO7DO9mMuqnSqaKcECDWYGPq31iTU1wNlofLXzHPYwztqRBQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2eeEdYJ90g7qM+iKoRtbtjUVJTqXZl7tsCEHf4cZRtmrxHlbt
	50Li1SJC5zGXmuxiTdaHxfewcgP+9NLY0E924lsgQ9YSmqvLcohvUmiI
X-Gm-Gg: AZFdTZejwgeQfjNDoYDSLI+yaqG2SRLBIyXOZUtXvkenUXD4AUCoYP8RzBzvj3SBr3P
	2N6BdJXNiShNyYm8Gz6IGZgJHFzLj630Xo87LxdM4cRA0csksdZWhEqwIk/l6QfaxCqCuZNdGKm
	aos5WuouyWhvo4QBSutVxZPrgkSIuUyKx+3qaVhiid2jlGnY120KtYqwaaWNi/3hhDlCkr7mFqO
	c7J+uILpEb6wQbSZKiCPojcDMg6dRsrRbENWfLZTpKMJH8Pcit06jXK0lWr9GeYFTkxMMlsdINl
	E1cPDb3/ZCMQYMmUIIYXNMEQfIqMn/evSTKVW69wTC1ISb8/jSRyf4E7J1Fr82XFuFboRfpw3Ck
	2BVTZwgRKxM3wQv1G7BHE0MVrDzj4MQAkDit0Yjvd+D/jJO8Ltk04knkvHj79jRfyq+mUpErqEh
	DC1laDOI8nZSCTP307x0uMYQy9ye/mYh4+LFkEABLqCcAsc8A4dPKNa+2NpYZmpP7Jkfj9/TF+u
	uqosPoX5MGd+CMktJ7aslkIm9A3LzbUbiOzk9qOW/Ajv/vQdWOfqfczIiSjEOiioqtyAz8IZlbW
	1v/WWgUURrZtdeiu+xpG/xFnB3jQAhKRanwMGA1UG402Rm+Yr/QbVp8Msuo=
X-Received: by 2002:a17:90a:d2c7:b0:3b9:497c:9dc7 with SMTP id 98e67ed59e1d1-3b9b5ef8c1cmr4046418a91.0.1797832279500;
        Sun, 20 Dec 2026 21:51:19 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm3997877a91.1.2026.12.20.21.51.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:51:19 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Ilan Elias <ilane@ti.com>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH net] nfc: nci: avoid flushing rx_wq under device_lock() in nci_dev_down()
Date: Mon, 21 Dec 2026 13:51:09 +0800
Message-Id: <20261221055109.1866352-1-xyangxi5@gmail.com>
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

Commit 4527025d440c ("nfc: nci: fix circular locking dependency in
nci_close_device") moved flush_workqueue(ndev->rx_wq) outside
ndev->req_lock in nci_close_device(), but nfc_dev_down() ->
nci_dev_down() still calls nci_close_device() while holding
device_lock(&dev->dev). Meanwhile, nci_rx_work() processes notification
frames via nci_ntf_packet() -> nfc_targets_found() / nfc_tm_activated(),
which acquire device_lock(&dev->dev), deadlocking with
flush_workqueue(ndev->rx_wq). Because device->mutex uses
lockdep_set_novalidate_class(), lockdep does not report it and both
tasks hang in state D:

  sysrq: Show Blocked State
  task:kworker/u8:3    state:D
  Workqueue: nfc0_nci_rx_wq nci_rx_work [nci]
   __mutex_lock+0x77b/0x1090
   nfc_targets_found+0x4d/0xe0 [nfc]
   nci_ntf_packet+0x763/0x11b0 [nci]
   nci_rx_work+0xf1/0x140 [nci]

  task:repro           state:D
   __flush_workqueue+0x167/0x4d0
   nci_close_device+0x19e/0x210 [nci]
   nfc_dev_down+0x57/0x90 [nfc]
   nfc_genl_dev_down+0x2b/0x50 [nfc]

Move flush_workqueue(ndev->rx_wq) from nci_close_device() to
nci_unregister_device() (outside device_lock() and before destroying
cmd_wq). In nci_close_device(), purge ndev->rx_q after clearing NCI_INIT
so frames received during the reset phase are dropped instead of being
processed after nci_close_device() returns, and guard nfc_tm_activated()
with dev->dev_up and dev->shutting_down so any already-dequeued
notification completing after nfc_dev_down() releases device_lock() is
ignored.

Found by static analysis and reproduced on Linux 7.4-rc7 in QEMU with
virtual_ncidev (not tested on physical NFC hardware).

Fixes: 6a2968aaf50c ("NFC: basic NCI protocol implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 net/nfc/core.c     | 5 +++++
 net/nfc/nci/core.c | 7 ++++---
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/net/nfc/core.c b/net/nfc/core.c
index f521669..cbc1b80 100644
--- a/net/nfc/core.c
+++ b/net/nfc/core.c
@@ -670,6 +670,11 @@ int nfc_tm_activated(struct nfc_dev *dev, u32 protocol, u8 comm_mode,
 
 	device_lock(&dev->dev);
 
+	if (!dev->dev_up || dev->shutting_down) {
+		rc = -ENODEV;
+		goto out;
+	}
+
 	dev->polling = false;
 
 	if (gb != NULL) {
diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
index 73e3a96..08eed90 100644
--- a/net/nfc/nci/core.c
+++ b/net/nfc/nci/core.c
@@ -596,6 +596,7 @@ static int nci_close_device(struct nci_dev *ndev)
 	ndev->ops->close(ndev);
 
 	clear_bit(NCI_INIT, &ndev->flags);
+	skb_queue_purge(&ndev->rx_q);
 
 	/* Flush cmd and tx wq */
 	flush_workqueue(ndev->cmd_wq);
@@ -612,9 +613,6 @@ static int nci_close_device(struct nci_dev *ndev)
 
 	mutex_unlock(&ndev->req_lock);
 
-	/* rx_work may take req_lock via nci_deactivate_target */
-	flush_workqueue(ndev->rx_wq);
-
 	return 0;
 }
 
@@ -1329,6 +1327,9 @@ void nci_unregister_device(struct nci_dev *ndev)
 
 	nci_close_device(ndev);
 
+	/* Flush rx_wq outside device_lock() and before destroying cmd_wq */
+	flush_workqueue(ndev->rx_wq);
+
 	destroy_workqueue(ndev->cmd_wq);
 	destroy_workqueue(ndev->rx_wq);
 	destroy_workqueue(ndev->tx_wq);
-- 
2.34.1


