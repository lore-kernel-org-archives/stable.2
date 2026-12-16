Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452573;
	b=2V7RVMo8KidONuiN3QX4WsNyXnnB3Ql7KgdVR8dq1K2ObJhL2d6PDdK7yx53efgficIb
	 OhG3LldH3ivN0JBsSg30hepKNUgGTum+AlyT2mtuMG7bigID+qkqx0nSf6P0bX6b8HmhK
	 7aF3O2PcxcB+rq3PL0EtTu0h4Q87gppMhQvYynEQXmmjqUKJKXLe3y/cMgShqMa6aZzGX
	 uwzLrY7yBqGStDYplDlVDqd16KO90qr0L7oZkL8H98tbujr9jtIyBfxcPjMfiaA2KhLK6
	 biSwHgtfF6S47UtGdZGH+v+e7/BnoaJFqO4e4iZ2zCDXScM2+dEsnOmT110C6YMe5tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Us4baydyF/DVadZAhchOXXpVgG+9cxeH+LBJntgvJyI=;
	b=JUSlueN+TIz6B+N/2pPa26AILvD8Bjg4ieCN/Y0mpUVq8uhnXV6KGj2qZeZnrQWkq+Sq
	 JbSxdYq/f0awj+wI1pifMaAM4rTNw4SOr8r2SP1VagOy3B1f8L0UmPJlkiZ4Wy8O9Ptgw
	 ZAk5KyOOj62zEd8a24eHY1YB2ZgMj7xAQ458ulzlhK9bK7VhgnxOR20l8yVXom7Y8hbtB
	 E9tWuJg5CPvDSfhFtz6+pZTIZkkDwaaRPYK/HCWYgsQhjV08CIcB8KSSk+0avYTlkDAGq
	 +YbUKfLPtcm3/Pz/NgnCa/LLkoTi5YMk0FqbXU1zMtv0AMbkjOK77ccodvPMMr7+3KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f2nJSH/x";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CB1606A331
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 20:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0CB1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2nJSH/x
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f5298ef30cso83485ad.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452570; x=1798057370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Us4baydyF/DVadZAhchOXXpVgG+9cxeH+LBJntgvJyI=;
        b=f2nJSH/xnIakstmrHCiJuu0HD2OJTakxUEihj/3x99XMbtzGy1Jr+5t9YRXnYpDdRe
         leuRgLC9qY3ay5ue8j7KCE2Emxproe63XcwA9eB/xnLzOEsFytlg+u1l0WKTG2maZTUw
         AM7oHmVEm2k2Wny7JBLTYAaYOFX9nydBkaYR/gISnX6qW28w9S8t0LKnj5+JaSnQ1pHj
         q2XmVzwfmtueZ+OcPBAL3HCVXl44+C98zlhLw4sGx9ZjtwTleRDMepCAoy/sW5BhNsiG
         SZuCLy4wV/4RmfmCnnqJVJKwdfAz0vGZFuIIV9afzagZvJvwH5HGQotdk0lpuUxnbg6g
         YdtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452570; x=1798057370;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Us4baydyF/DVadZAhchOXXpVgG+9cxeH+LBJntgvJyI=;
        b=h+iOAEg2b/fwAC/gH5QTtiNWO7Gj7usAEfDUTm+DNDZeb4j7Bdt3lrZvbuHkGVbgsr
         oeOdZskH9jAWdq8+FKMbVSk/k4KJvz4Il8k8IzsURA4oFD8vfHHkR2rNW7jwzSojbw01
         XfcY5WSWStv9gMcid0BFU56zuO0gaoK5Ow5zVU3WUxc7YRdNvihgXsT4ywsSbxLdb13f
         bWNfwzJx/jYIIAOnCLF3C5ZnUM+z2mwdozrgz24F4IvOijn2Gg7O+TpHI6WfYfPyNHKL
         w5N/QRHaIckweKadQeEXmMWKrVnDEBMZoM3lWyuAacoMdfFR+b+KBZ7I1EGhC8hGPtw8
         2rBA==
X-Forwarded-Encrypted: i=1; AL+hErG8S/rxDi8qFx/6CazGNUfhwSpdnzyA6QsIvqURCK+pJxnMuBqHyqCNnhH0y1Q+EXnA3Ev9mWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqbEKF6Q/thVxFG55kmonRZogKbrJ8WDfhchqQEeBwr/ZEYJHv
	PO8xQAAu50HB8eRsNlu2pt0dFmMCeCuMo6irjJCHxQiojsWYaywq2Pk=
X-Gm-Gg: AZFdTZde5ukpJgPmPI6rpSnZaQ4zNCLugkXyj811CNfE1DUQtqBDKapJAkpOGWAPWkQ
	bt7yruaCGAvlAq1/391uonewiBmlBNwCK76cJv2sSOIykuj7a/c0PFZTB7YrW8akqpLbKXRx8Gj
	UP+TDcIchHVPQ9ZsVOw2hzWdZKvZmefXkmcMOGEyDaKaAHJrsItcnxgOuZeNqYL+IIAYSpMIHnS
	qI3x6vwOev6y6DDN5xcs7kF3wylr+YF/nCDqdc6o/Dc7H5I1RL2tGZaK14wQFpickuYMvB4pELc
	LWWHiZSMTzsCfJ7kjPQ+gMmIduvQv0DtxejIvv+FX6YaTX9lailr5yOD+ldGLptRpycB4G3JUSH
	ga1ITI+rNjXR/L6ED+z4FLnbfLqyU3qHLGV2XJFPH3j5JYVeLvm5Isrm5LdapydwrtihVZQ5Y54
	lpu34AvFc4kqAyHr5o9t+IKT/Hy4kmUeL41zhWph3ALX2Bb3+tc12L1natk0O+xg22fuMVNLxhG
	XfzldvyX7NPckrIS+LStIplrMj/o4UN7Gro5OOJ0W5onHoVZS6vm1QQQQLhww/oY3g6HpuidnQ/
	kL8dI0vzjlV/y94NLjqDvAkxvqLft1kP8mbQK8CwRvAk4QeX81CZlenKDaSBotfXAA5swnOo2te
	XuevAWcscwCP5WbaJpj7P3fNZFhkCZqdekE6N
X-Received: by 2002:a17:903:2a85:b0:2f5:3ada:3bab with SMTP id d9443c01a7336-2f53ada3bcamr12532575ad.40.1797452570000;
        Wed, 16 Dec 2026 12:22:50 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm57391085ad.7.2026.12.16.12.22.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 12:22:49 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: pmcraid: Do not put the host when resume fails
Date: Thu, 17 Dec 2026 04:22:43 +0800
Message-ID: <rc-900-20261201-vc-423-c141c2d95bd9@gmail.com>
X-Mailer: git-send-email 2.50.1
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

pmcraid_resume() takes no reference on the Scsi_Host, yet when the
interrupt handlers cannot be registered again or the IOA does not come
back to operational state, its error path calls scsi_host_put() on the
host that pmcraid_probe() registered. The PM core only logs the error
and the device stays bound, so a later pmcraid_remove() (unbind, rmmod
or PCI hot-unplug) frees the host, together with the pmcraid_instance
in its hostdata, while they are still in use, and puts the host once
more. This needs an adapter that fails to come back on resume, thaw or
restore.

Remove the scsi_host_put() from pmcraid_resume(); the reference belongs
to the bound device and pmcraid_remove() drops it. The interrupt
registration failure now jumps straight to the exit, as
pmcraid_register_interrupt_handler() already unwinds itself. That
pmcraid_remove() then frees interrupts that are no longer requested is
a separate, pre-existing issue.

Fixes: 89a368104150 ("[SCSI] pmcraid: PMC-Sierra MaxRAID driver to support 6Gb/s SAS RAID controller")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_PCI=y CONFIG_SCSI=y CONFIG_NET=y CONFIG_PM_SLEEP=y CONFIG_SCSI_PMCRAID=m (object only, no new warnings).
Not runtime-tested.
Trigger: the adapter does not return to operational state (or its interrupts cannot be registered again) on resume, thaw or restore after a root-initiated suspend or hibernation, which the device controls; the use-after-free then needs root (unbind, rmmod) or a PCI hot-unplug to run pmcraid_remove().
Found by our LLM-integrated static analysis tool under development.

 drivers/scsi/pmcraid.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/scsi/pmcraid.c b/drivers/scsi/pmcraid.c
index 34f10df..9a1325d 100644
--- a/drivers/scsi/pmcraid.c
+++ b/drivers/scsi/pmcraid.c
@@ -4813,7 +4813,6 @@ static int __maybe_unused pmcraid_resume(struct device *dev)
 {
 	struct pci_dev *pdev = to_pci_dev(dev);
 	struct pmcraid_instance *pinstance = pci_get_drvdata(pdev);
-	struct Scsi_Host *host = pinstance->host;
 	int rc = 0;
 
 	if (sizeof(dma_addr_t) == 4 ||
@@ -4836,7 +4835,7 @@ static int __maybe_unused pmcraid_resume(struct device *dev)
 		dev_err(&pdev->dev,
 			"resume: couldn't register interrupt handlers\n");
 		rc = -ENODEV;
-		goto release_host;
+		goto disable_device;
 	}
 
 	pmcraid_init_tasklets(pinstance);
@@ -4863,9 +4862,6 @@ static int __maybe_unused pmcraid_resume(struct device *dev)
 	pmcraid_kill_tasklets(pinstance);
 	pmcraid_unregister_interrupt_handler(pinstance);
 
-release_host:
-	scsi_host_put(host);
-
 disable_device:
 
 	return rc;

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
