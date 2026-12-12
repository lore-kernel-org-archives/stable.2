Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075825;
	b=3ayB9+VPJMfZ9ZyjWGboNENcGrsUlN1aL84GIhql2XwkGpeK2/VGTkuVYczGuT8YVVdX
	 pkfVvQh4mngrfqTdTpp+IpwYXljOwgWY+92nEr8uANbDnZQwSZ5g5mmS7cuIAytuoFKeK
	 zk1ls1RmAKFFGI7mSI3KMYzRWKFw8h/Lw4U6Ne617Sxjyg2OBpRWC06zbIQCM/UFTUCUs
	 OrChYnlbD/QMtriuAv4TjkSNYhY1QuB2MeaPP0Wyrcps0rNPWeyUKkQ8ltJht/7zSQAdl
	 /MX9+xbscoAfZdIEMNo1fTqQ1jLk/5sDeFjggU+4PmjbcA4heFDS4P9U1/gicrMjz/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075825;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jIXiIJph45OMo6VIiJJdqoIY+WFbrN/RyTf4zFJlC18=;
	b=DzF1FFeeb362DKrpwr1vVVLBitYPZ6JG8SZ/4MVAuOtRRJWV4g4T2ySciuQ6s56LH3bf
	 9fyR25c41Ifs64p4eahLUTTq3TNgW3BxUWuMHAIz2llgrGdclo88EYXtb8SYyrdVfwyur
	 gCuQzDdGafDAkv34z858WK1Fj01IfvY5DTuWltRhWh3kyXdMuoqEnEejUJrSBzrIUeItV
	 Xayegk7jtXG5ALDQC7BUU6gugyqNDXwonGhbEg7docVCRLxvaBsDaOPS+3FD5z4CljML1
	 mafok+mu6dHI3u2/G81ed7MDDquAxgYF75kRU9Hwb1XIFQ9Ue/fgr/Vn+odLtp9uzjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=zCxBQ5ly;
	arc=none smtp.remote-ip=203.205.221.236
Received: from out203-205-221-236.mail.qq.com (out203-205-221-236.mail.qq.com [203.205.221.236])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF8EB606A31A;
	Sat, 12 Dec 2026 11:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF8EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=zCxBQ5ly
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797075820;
	bh=jIXiIJph45OMo6VIiJJdqoIY+WFbrN/RyTf4zFJlC18=;
	h=From:To:Cc:Subject:Date;
	b=zCxBQ5lyK0awgayXuMuP43pUejX7n04y7HxcqHo66yz16rAtSRog0kDLTfKdEmDTG
	 09LwhBLer8zj/KwlVahyC3pcNe5f4AW7Zk0xBAcLZ0KwGHA/9NXbZRZtoGRw+QuafH
	 rKinsHWA7E543ABQAk4F8QyduppKH7A5VfrFymio=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id AE53E45E; Sat, 12 Dec 2026 19:43:37 +0800
X-QQ-mid: xmsmtpt1797075817t3p07ydxj
Message-ID: <tencent_82399D4D5123EC011E84B8D81F6A482B3007@qq.com>
X-QQ-XMAILINFO: NeshAIv1+ONR//DvrdtBDC8CpeEiERDqsDkezWTRC9RBetAyB1QZqrCwp+GjeC
	 LvDjyl5uEg91N++JJ2LNCEFqLfpNGdMYZbdLSwL0EKzEHLnSGtLG4ZFAnFbDaVU6fErzASR0s/UM
	 ep8HR5IBWlVVxuFCvhCNMxzVPaSxLepSAr8C0SO3OY4JyFbwrCZZ4WDhtjwXMAXQmeLtjcPovF4I
	 94YVHs72sSU2jqnHnHx44X4uHAlcsiZZboQG/aMccvMkU8QZEsI+aZKjxWpZwIy4c8GgoX1eQaZv
	 dQXAW4NBM1shAEItNBKQxWtveZfWUccGO8YxvcTLmzKZI7dkGGb6GrryonxHVsDL+hrzBNbKKjQC
	 vzO28401KmqQnvkuPgBQ0tt+SdWLQY0MOm7wCX61clxZy9GXvNd0nwPSsk3eYDK1s6dE4qLhOmCp
	 41Na8SZ6TVLPWGu9DCkc4ECceSXBTJyZnT5FnkSzXGEM17JZ7RymwxNDqr7IN1G6EdnOT9uiY5F4
	 ceJyB0n7+ibjOpjNk6GUkzEHuY/FJEYMPb3/d6D0CC3h5JBgS4mjKN7fpF9+GuAhZZji3NA+lexN
	 DIrCXIB4xcB9RzLsPyqg6daHnEQKPVnLBGkktY0Tdt7gO1XRkKbWkrORzy5Ngm55+1BgvXrjp84j
	 /2QXxNtfC1ze1dEwjrOl5SZ3huHK3ew9xSctiyK0cyMxhEUAK/LMBFfpKzfoGl7zSxEXPcCZUdPO
	 7r9OfjBLwyyN7ok5SY/QC6HoxtnxGvYmB+MqsuJhgYVMZvJ+xN4ER3oPe9hDd3A/uX0bl+tWk2TN
	 f4xAD8x1c618Utso02qI3FtgUFouW2pua693T3S7igxvuAnXTxysaJYja0evwHsxaZKMfdrsxhp/
	 h4vPw7Zd/kbsexRJu4kASRp5G+lN2wMCHJPKB1gAs98RmgefoZk2oG0ttN0KdG8y3G8osyauJzcb
	 LBkEEHgNdr46X9htoKqb7+FLkIaiHLQ/TTJf4cT8OW40Tb2GJoIjWrpQhkQeuzpLOOpkkrzYkOPo
	 J3AVk7A6AoAGcPDX5MsFGXfpTJOqtmYAqsTfvkdHYH7vevIIzS5p2zgLSkIDb0WBIjP7w0jY9Xsn
	 VTYSX3ZJNPrU34U9raQj35UqEciA==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Ajit Khaparde <ajit.khaparde@broadcom.com>,
	Sriharsha Basavapatna <sriharsha.basavapatna@broadcom.com>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Lingfei Cheng <chenglingfei@foxmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: be2net: unregister hwmon before freeing the netdev
Date: Sat, 12 Dec 2026 11:43:23 +0000
X-OQ-MSGID: <20261212114323.2074262-1-chenglingfei@foxmail.com>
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

be_probe() registers the hwmon device with
devm_hwmon_device_register_with_groups(). Its cleanup runs after
be_remove() returns, but be_remove() frees the netdev and its private
adapter first. A concurrent temp1_input read can therefore make
be_hwmon_show_temp() access freed adapter memory.

KASAN reported the following error in the QEMU reproducer.

  BUG: KASAN: use-after-free in be_hwmon_show_temp+0x3a/0xc0 [be2net]
  Read of size 1 at addr ffff88801474b770 by task cat/357
  Call Trace:
   __asan_load1+0x70/0x80
   be_hwmon_show_temp+0x3a/0xc0 [be2net]
   fixture_show_temp+0x35/0x80 [l240_stub]
   dev_attr_show+0x4d/0xc0
   sysfs_kf_seq_show+0x159/0x280
   kernfs_seq_show+0xc7/0x100
   seq_read_iter+0x34e/0xa00
   kernfs_fop_read_iter+0xb6/0x100

Register the hwmon device without devres and unregister it before
free_netdev(). This removes the sysfs attributes and waits for active
callbacks before their private data is freed. Skip unregistration when
hwmon registration failed, preserving the non-fatal failure handling.

Found by static analysis and confirmed with KASAN in QEMU. Helper modules
prebuild the adapter and netdev state, register an unmanaged hwmon device,
bypass be_probe() using a kprobe, and widen the window after
netdev_release(). The driver callbacks be_remove() and
be_hwmon_show_temp() are unmodified in the reproducing runs. The same
reproducer reports a use-after-free before this change and no KASAN
report with the fix.

Fixes: 29e9122b3ab2 ("be2net: Export board temperature using hwmon-sysfs interface.")
Cc: stable@vger.kernel.org
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
 drivers/net/ethernet/emulex/benet/be_main.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

Validated on Linux 7.4-rc6 (292ac9b693fa) with KASAN in QEMU. The unmodified
driver produced the target use-after-free in three runs. One run with
this patch removed temp1_input before the widened release window and
produced no KASAN report.

Injecting ERR_PTR(-ENOMEM) into the fixture's hwmon device pointer left
the netdev registered and allowed removal to complete without calling
hwmon_device_unregister(). A separate driver module build with
CONFIG_BE2NET_HWMON forced off compiled and linked with no undefined
hwmon symbols.

No physical adapter or VF runtime testing was performed. 

A reproducer is available privately.

diff --git a/drivers/net/ethernet/emulex/benet/be_main.c b/drivers/net/ethernet/emulex/benet/be_main.c
--- a/drivers/net/ethernet/emulex/benet/be_main.c
+++ b/drivers/net/ethernet/emulex/benet/be_main.c
@@ -5695,6 +5695,16 @@
 	return status;
 }
 
+#ifdef CONFIG_BE2NET_HWMON
+static void be_hwmon_unregister(struct be_adapter *adapter)
+{
+	if (!IS_ERR_OR_NULL(adapter->hwmon_info.hwmon_dev)) {
+		hwmon_device_unregister(adapter->hwmon_info.hwmon_dev);
+		adapter->hwmon_info.hwmon_dev = NULL;
+	}
+}
+#endif
+
 static void be_remove(struct pci_dev *pdev)
 {
 	struct be_adapter *adapter = pci_get_drvdata(pdev);
@@ -5723,6 +5733,10 @@
 	pci_release_regions(pdev);
 	pci_disable_device(pdev);
 
+#ifdef CONFIG_BE2NET_HWMON
+	be_hwmon_unregister(adapter);
+#endif
+
 	free_netdev(adapter->netdev);
 }
 
@@ -5862,10 +5876,8 @@
 	/* On Die temperature not supported for VF. */
 	if (be_physfn(adapter) && IS_ENABLED(CONFIG_BE2NET_HWMON)) {
 		adapter->hwmon_info.hwmon_dev =
-			devm_hwmon_device_register_with_groups(&pdev->dev,
-							       DRV_NAME,
-							       adapter,
-							       be_hwmon_groups);
+			hwmon_device_register_with_groups(&pdev->dev, DRV_NAME,
+							  adapter, be_hwmon_groups);
 		adapter->hwmon_info.be_on_die_temp = BE_INVALID_DIE_TEMP;
 	}
 

