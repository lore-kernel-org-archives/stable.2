Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237257;
	b=NsIlt+UBuFJb2WQ6cAovj+1xkT9LnCLQuy4xO0ZyXT33seypMGFRrI8s4H9phjFPjtZu
	 fEj4Z9rM+m5qN8eczRKIJUngVkBGBEKhNf+ghgDGIZJjn2nwYCD9f080lK9KGl+dAQlnc
	 IT0cvrUwBUw7vavY/x6ZHL2xMp7dOIw6Ge+xuY46cjg8NJUWYfWLbJS6YIladdiNh8es0
	 yOJAf32F8s24wuN1yu8GwZhheEvI2bF+eVUbnhHmz3yV/MSPR4G4rgxw8H9/Ha3QX65Q3
	 9M1prcyQRfiNyPxXSM/r9qTwfhCLTw3QjC0w3MIbqsuYNT3uwHzxfz4290FJDyBRAvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VSYYdVLVmxa9Gaof6UwSLU5fmpfbvq80GsQiAbJLgyU=;
	b=TO8dI38GFsCMxckBwGMxpcSfee3wWd5pV4oxcCJGuY8TIB9KJNXbuSFskUZAauj1oVBD
	 9RZh2rKaNaAz4D1HlqMCNKLXSdnDmP7r9AaMIINBGueQ3BOYksFCJyhYyFFAu1rM5yCV3
	 Q5lCxf6+su5EKUlfVz7UMLbZAHOYaC38zLxDsWFb3KQPid5JKT3phY1GnpNAKQmMZawSF
	 rVIDyr4tV48UvjWohTIhVZwtGEtu5Z7nA/SKDpVR34YJLL3YAQvDCWm4z5hYHj9LnnD9T
	 sCNeESMo6EF4/dWYTBtpCZPjTzlAscOwC1hn0RCCZwixK6QhKTBF0inKeMmjxgyZGZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGXCNQPi;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2156A606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 08:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2156A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGXCNQPi
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38699cf08dfso4640993eec.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 00:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237256; x=1797842056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VSYYdVLVmxa9Gaof6UwSLU5fmpfbvq80GsQiAbJLgyU=;
        b=qGXCNQPiGmcBkJK6lPoqu5Ko1QahsHSN/mRlb/Qr0qaPzzmIvaje9+QsOjUbc4fUt1
         JnjvDu0397bF0iI+WSkHPXh9roHstAc7vAtoWmHMjk23VNxgA3p6djWxvQ3MPCRavudO
         4Fu10ycsex/g7i02pcKnvvV56dAYa5PkP0oQ88fBxc81NyqUBYzWjNFEDo+JX4S2Ae7o
         InyGJKZyRNeTZ7PXhxFlzVaYu8toMcaNXQt1o9cK0qc6myMytkKdAHk4mMRPoQ5yirwZ
         VdXE5SCHwyhYrrkytZIaMc3oC5wtZ7Au28AbclIU7GixpKbATExOvP1qyrbqe925Q8lb
         FZoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237256; x=1797842056;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VSYYdVLVmxa9Gaof6UwSLU5fmpfbvq80GsQiAbJLgyU=;
        b=AHSomyfeAGT1Y4xJA3Grzf/h5hTB/5iPE74LEC4gFvOj1W0NU+NUYeoHWrHhv9M7Jt
         6kOej0z9U7JXcvFTI96XFHexabe7yP3cH6v454yc64Iv1pm+Iv1Ok3vKwAJ8gpk7Lth9
         JttstCMcS516Lff3ar5DuubNtihe98PCvLg1vkOvsqf6oV0x3IbGDirLql7wNMwl0BxJ
         +vAp9guMmydGRg5p2n0D50rvfJaRysr0WRhBdsBj7qkLiJunISwHjPSNoe5DR/nGRD4+
         PibtDx8tLeuPPMA8u+bHaV0jwmJKCnNxPc7KKXRbBJfhnzxMsTHzwjZ4Fzuk+N4ljra3
         iOjQ==
X-Forwarded-Encrypted: i=1; AL+hErH0QZgk0McVUsJI1fjfxGRjcpGCsKL7I/BH7KuTmOD/zsW6XAMQwlg+fLU5rvfA9546NKjTmNg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8+HIVoLyqlAqTNyZhLkQiayJei59JRprErLJPSpK2Rl1L3kXq
	/UpLJLbxHFqYlhygycMVVkrhLVL6PdD7dzUat56e5uRyhYGtovWqI0S3
X-Gm-Gg: AZFdTZfmTCiV+1skFYFO5aMOR/G9wXw6Syq+C9aVWZgceKCusQLs64VnZaoqWsmg/Yf
	vpqEA2Dr8wINSUcmA/83gUQSPl2tOQKkmxYJ1dgcqdU60pgGhtvqJj377aCznpgzy1X1Tlhmd34
	8EsfpejJMV1J+z3nFnvdl5XsNilqM2R6VUB7Ev18dcYkSp5IzVuERQFnIIMCGJ1gOggPdKiE6Kg
	j3UHueu+ehxm450pPEJdv1LpukoEJ//UGHFuCdQJsDgWn9j5nKs+pHnyr4IqtZxBZpL2XY/bVKm
	iGVhIYWbEZTl2JI6+mP/kfwL2/2aS4ri4euEO3g5lK7scFztTyTm4usBD9XLgjRuIdrSBwjgdwE
	8DXiwxLR3D+srRsqKuzPEQ8iVQMv6wOgGTef5NtIKbHyJHbW+ZqECqsjcwc07RUCI11T2qmh1MH
	/lShrNi4W5g31b7vSoAobN/iX6sV2ddjgiNiGZ4iEOibxPTdHgFwrXKgA6T4kg7NICDDjjMtvtt
	BceslMs7d438jyAutaN8tDwijoJFqhcbUKNsb4m0EX+J9tIOnsjVb/1vAsgCZW+Gl5imPXrd3R3
	MYInZCGZnEziLE8Y7D6UfwXb/g==
X-Received: by 2002:a05:7300:3b1a:b0:386:b494:8642 with SMTP id 5a478bee46e88-389fc90a273mr6478330eec.13.1797237256033;
        Mon, 14 Dec 2026 00:34:16 -0800 (PST)
Received: from dell.vpn.host.chaitin.net ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm27450492eec.25.2026.12.14.00.34.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:34:15 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Nilesh Javali <njavali@marvell.com>,
	Manish Rangankar <mrangankar@marvell.com>,
	GR-ETH-Storage-Upstream@marvell.com,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: qedi: Fix double host removal on iscsi_host_add() failure
Date: Mon, 14 Dec 2026 16:34:08 +0800
Message-ID: <20261214083408.3846488-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

In __qedi_probe(), when iscsi_host_add() fails it jumps to remove_host,
which calls iscsi_host_remove(qedi->shost, false).  However,
iscsi_host_add() transitions shost->shost_state to SHOST_RUNNING via
scsi_add_host_with_dma() before device_add(&shost->shost_dev) fails and
undoes scsi_add_host_with_dma() internally.

Calling iscsi_host_remove() afterward drops the blk_mq_tag_set and host
references a second time, triggering a refcount underflow warning and a
null pointer dereference in device_del() when scsi_remove_host() runs on
the already cleaned-up Scsi_Host:

  refcount_t: underflow; use-after-free.
  WARNING: lib/refcount.c:37 at refcount_warn_saturate
  Call Trace:
   scsi_remove_host
   iscsi_host_remove
   __qedi_probe
  Oops: general protection fault
  KASAN: null-ptr-deref in range [0x00000000000000d0-0x00000000000000d7]
  RIP: device_del

Jump to a dedicated dbg_host_exit label before iscsi_host_remove() when
iscsi_host_add() fails so only debugfs teardown and host freeing run.

Fixes: ace7f46ba5fd ("scsi: qedi: Add QLogic FastLinQ offload iSCSI driver framework.")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/scsi/qedi/qedi_main.o` (0 warnings).
  Reproduced the refcount underflow and KASAN null-ptr-deref in QEMU using
  a probe harness failing device_add() inside scsi_add_host_with_dma(),
  and verified 10/10 iterations pass cleanly with this patch.
 drivers/scsi/qedi/qedi_main.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/qedi/qedi_main.c b/drivers/scsi/qedi/qedi_main.c
index f394fcbb97e..b76e2cc7a95 100644
--- a/drivers/scsi/qedi/qedi_main.c
+++ b/drivers/scsi/qedi/qedi_main.c
@@ -2714,7 +2714,7 @@ static int __qedi_probe(struct pci_dev *pdev, int mode)
 			QEDI_ERR(&qedi->dbg_ctx,
 				 "Could not add iscsi host\n");
 			rc = -ENOMEM;
-			goto remove_host;
+			goto dbg_host_exit;
 		}
 
 		/* Allocate uio buffers */
@@ -2802,10 +2802,11 @@ static int __qedi_probe(struct pci_dev *pdev, int mode)
 free_uio:
 	qedi_free_uio(qedi->udev);
 remove_host:
+	iscsi_host_remove(qedi->shost, false);
+dbg_host_exit:
 #ifdef CONFIG_DEBUG_FS
 	qedi_dbg_host_exit(&qedi->dbg_ctx);
 #endif
-	iscsi_host_remove(qedi->shost, false);
 stop_iscsi_func:
 	qedi_ops->stop(qedi->cdev);
 stop_slowpath:
-- 
2.53.0

