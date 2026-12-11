Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981635;
	b=Vn5aoJ4a9OJzUREbt22P91k3YlrbkjdlEa67HZ5Jfu5O2Ssgg380cjCFAoZvl6Gnqnk3
	 5obt6hQCwTyOpnjj3Ll07KIcwmthqeK5vDnR+KMMzR4fFRQU+L0cqlUukv3K2L5qUMf3o
	 ZxD/7ksQXIoGat/bXJzcZY1gQ6st+nb8tHhs0CmM8cIoMjCKb/gRo5RhkKsuFgoRs3Ebg
	 JxmKFpO6/G4Cm1fCTspdQ+/ZWEGidH/IjsZ5zsrcSoT6x11hpYNcqSO35tG5Z7JPrFJWl
	 ZB7XQ9fgokzNLcjpq6HT3rHwhEu9l4RN299oZXyF+ml0FTR7+kmBolNg64i04WA27TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981635;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=M8N36hZviwBC4oKzDbeaVN6qeL3gdgPel0nZdSYcRz4=;
	b=y+xcjsjFeVeCmD1gQnPRK2bgeuU+Y8sDQctAL74536pk0xQFdlaI6kkLhjxF7CivT/oq
	 C2/7iFlkag/RxeQDKafGAosftqd/s5bpndQy2E/VwX2Ru3yPGbgIVBKM+TViDVQB57nXE
	 GNKQvoyMGviAJ36iMB8y8n6pZWCVF8aK3+FtBqrXL7Rbiqscu6KCckXfm6LB5ndNXxPiP
	 3+auHADCEhhtsjUmfNhaHTEKm4aNq4PZc/1IFLYx/XGiC9OZ2Bo4pB2sFXuoRB5nqbIh8
	 djTHf/dzARTaR/O7jvV72ySuC7c5PQdVzS+x2hnpUzUY9v5WJl7XZJwc0IPOsHb5rqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=b3gtmW7A;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 855A2606A329;
	Fri, 11 Dec 2026 09:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 855A2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=b3gtmW7A
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7096f7bf2;
	Fri, 11 Dec 2026 17:33:51 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Vadim Pasternak <vadimp@nvidia.com>,
	platform-driver-x86@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH] platform/mellanox: mlxreg-io: initialize io_lock before hwmon registration
Date: Fri, 11 Dec 2026 17:33:49 +0800
Message-ID: <20261211093350.599985-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26473ab0703a1kunm27c20064d15b4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSUpDVkoeHh8ZQkhKTxkZTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=b3gtmW7ArXzt6w8JvgeXbHEXv8xsjiL1SjDj/jYoQhaDbWd4GomRa6rySqmIluhdHwBpUsjPddLWOPhU5ClbhpcCJ0pnEOUWsEsMNEBgtmh4eACI3jSq1S8nqFf/NVa0Omefv5lBWW4//Hf7NVxBHNN2OYF5D/Tl2DqTiRGnIUU=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=M8N36hZviwBC4oKzDbeaVN6qeL3gdgPel0nZdSYcRz4=;
	h=date:mime-version:subject:message-id:from;

mlxreg_io_probe() registers the hwmon device, and with it the sysfs
attribute files, before initializing priv->io_lock. The attribute
callbacks take that mutex, so a read or write that arrives while
probe() is still running calls mutex_lock() on an all-zero mutex.

Initialize the mutex and set the platform drvdata before the hwmon
device is registered.

The warning seen when the attribute is read during the window:

 WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0xa42/0x1500, CPU#1: cat/87
 RIP: 0010:__mutex_lock+0xa49/0x1500
 Call Trace:
  <TASK>
  mlxreg_io_attr_show+0xca/0x1b0 [mlxreg_io]
  dev_attr_show+0x3b/0x90
  sysfs_kf_seq_show+0x129/0x1b0
  seq_read_iter+0x2a3/0x7d0
  copy_splice_read+0x2e5/0x590
  </TASK>

Fixes: 7964f8fc52b1 ("platform/mellanox: mlxreg-io: Add locking for io operations")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

The window was reproduced on v7.3 with KASAN, lockdep and DEBUG_MUTEXES:
a stub platform device provides platform data with one 0644 attribute,
a kretprobe delays probe() after
devm_hwmon_device_register_with_groups(), and a read of the attribute
from another CPU produced "DEBUG_LOCKS_WARN_ON(lock->magic != lock)"
in __mutex_lock() with mlxreg_io_attr_show() on the stack, 3 of 3
runs. With this patch on the same setup the read returns 0 and no
warning is logged. The same ordering is on v7.4-rc6 (292ac9b693fa) and
master (b3b75d4f18c4); this patch applies to both. Builds with W=1 and
default options add no warnings; checkpatch.pl --strict is clean. The
reproducer can be provided privately.

 drivers/platform/mellanox/mlxreg-io.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/mellanox/mlxreg-io.c b/drivers/platform/mellanox/mlxreg-io.c
index 1190861de1f6..4fcaf90db5f6 100644
--- a/drivers/platform/mellanox/mlxreg-io.c
+++ b/drivers/platform/mellanox/mlxreg-io.c
@@ -246,6 +246,9 @@ static int mlxreg_io_probe(struct platform_device *pdev)
 		return err;
 	}
 
+	mutex_init(&priv->io_lock);
+	dev_set_drvdata(&pdev->dev, priv);
+
 	priv->hwmon = devm_hwmon_device_register_with_groups(&pdev->dev,
 							     "mlxreg_io",
 							      priv,
@@ -256,9 +259,6 @@ static int mlxreg_io_probe(struct platform_device *pdev)
 		return PTR_ERR(priv->hwmon);
 	}
 
-	mutex_init(&priv->io_lock);
-	dev_set_drvdata(&pdev->dev, priv);
-
 	return 0;
 }
 
