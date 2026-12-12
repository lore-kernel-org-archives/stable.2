Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061209;
	b=EdEwf4PpYTNYVW65fpLuIVJfOo9G2sVtrIQ6CghDjPh5N7/NNheNQd6OnLlVCY+1Vk92
	 XKiA6UPyVO1x4soTPpscQBf0NhPx5/jhPifNBjaci5va73Q2hYCEZucQWKwQY0z7ObhIn
	 e8UfGyCWCO0svWKSuIuDdVNhR9XD5Ua33OadGBs03kCocawFcrJyXikz8aMfO0kTZ4DmV
	 mVbEHsp9qQxshPuKmyQgYaIAAFs3Uqn9cFMhGL5ehXsj0izdgCgr7+ACmT13wRgu1bFCE
	 mzHM3ft1S3fEi8HCxKpCbj8jYE8557RqhCYz41k5fs8fM9kRUEA3woxUd6uVopUwGKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061209;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=cqYBKpIhgMqzrQTlcvqCsm4J6KzIQu+U1vTw0NFjNYk=;
	b=k+bqujRR/6AdtrsdBuNyKOb5ygTCOuNoHtBk7fnUfa08vnE1g01Ar8y8/fNtoQNxTiTX
	 ioWB+OlDgLQdOmANFGIYrN7lzHmV+DyLdEEpw8S0WheRUKlZn85HekhSUQUH8pp1ce/wP
	 fsfvKmsXFGaJZ0L+PP9vpu9YGZ6do/MOqQk1KhHUIE17Kc30ai6pIoxjfuuKwZBNx2uIN
	 V0OGnupgHIlUNpCjy9gICpzhLMmBK9mVzIAwnWcxKT7v6s/1rTholfrZqky+FhXzIEzv/
	 0ZbZkmGOC8c9smBn8wrmdNzkTeZiqGH5NUf2HieNcj2ef/yaKu7aTyp1UrETbKpq5yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="SUWS/AEg";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFF0606A31A;
	Sat, 12 Dec 2026 07:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CFF0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=SUWS/AEg
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ac48fd7;
	Sat, 12 Dec 2026 15:40:04 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: jorge.lopez2@hp.com
Cc: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	linux@weissschuh.net,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] platform/x86: hp-bioscfg: allocate password data before publishing
Date: Sat, 12 Dec 2026 15:40:02 +0800
Message-ID: <20261212074003.3136197-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26931d9dd03a1kunmc066940510bd22
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSE1CVk1CGh5NHhoZS0wZH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=SUWS/AEg3qWyEeD2JNDnZSofho33ReQM4WLRTEn47m0Wh0Aiis2RUolrSnbcGGmOb/h3Bk1coCoo0PCPs4SETUDDLkFq5lRLAKxIVHjTst6rLJniOe5ppUkegmBG76bbiiyxi7w7eL0irI7mux0PLMuCTB+JlSyxKp0exvfZZNk=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=cqYBKpIhgMqzrQTlcvqCsm4J6KzIQu+U1vTw0NFjNYk=;
	h=date:mime-version:subject:message-id:from;

hp_init() publishes the string, integer, enumeration and ordered-list
attributes to sysfs before the password attributes are populated.  The
current_value store callback of a published attribute calls
hp_set_attribute(), which dereferences bioscfg_drv.password_data in
hp_get_password_instance_for_type(); the same store callback then calls
hp_clear_all_credentials(), which dereferences the same pointer.

hp_alloc_password_data() runs after the other attribute types, outside
the mutex taken by hp_init_bios_attributes(), and sets
bioscfg_drv.password_instances_count before assigning
bioscfg_drv.password_data.  A write that lands between the two
assignments iterates over a non-zero instance count with a NULL
password_data pointer and crashes in strcmp():

  BUG: KASAN: null-ptr-deref in strcmp+0x21/0x60
  Read of size 1 at addr 0000000000000000 by task sh/77

  Call Trace:
   <TASK>
   strcmp+0x21/0x60
   hp_get_password_instance_for_type+0x5d/0x90 [hp_bioscfg]
   hp_set_attribute+0x32/0x140 [hp_bioscfg]
   current_value_store+0xfc/0x1c0 [hp_bioscfg]
   kernfs_fop_write_iter+0x1d7/0x280
   vfs_write+0x602/0x7d0
   ksys_write+0xc9/0x160
   do_syscall_64+0x116/0x5f0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

On a kernel without KASAN the same access is a NULL pointer dereference
oops.

Allocate the password data before the first hp_init_bios_attributes()
call and drop the HPWMI_PASSWORD_TYPE case from
hp_alloc_attributes_data() so the data is not allocated twice.  On
allocation failure, unwind through the existing
err_release_attributes_data path.

That path calls hp_exit_sure_start_attributes(), which passed
bioscfg_drv.sure_start_attr_kobj to sysfs_remove_group() without a NULL
check.  At that point the kobject is still NULL and sysfs_remove_group()
dereferences kobj->sd.  Guard it the way
hp_exit_secure_platform_attributes() already does; this also covers the
pre-existing error path taken when kset_create_and_add("authentication")
fails.

Fixes: 8646a3b5ee3a ("platform/x86: hp-bioscfg: passwdobj-attributes")
Fixes: 63e8f906e94e ("platform/x86: hp-bioscfg: surestart-attributes")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on Linux v7.3 (KASAN + LOCKDEP) as an out-of-tree build of the
v7.3 sources, verbatim.  The natural race window is a single kzalloc()
inside hp_alloc_password_data(); the runs below widen it, using a kprobe
module that stalls inside that allocation, and an ACPI table providing
the HP WMI GUIDs so that module load reaches the point where attributes
are published.  With the unpatched driver, a concurrent write to a
published current_value attribute during module load crashed the kernel
in strcmp() via hp_get_password_instance_for_type() on every run (3/3);
with this patch applied, the same setup runs clean (no KASAN report, no
oops).  On torvalds/master e844957d87c0 the patch applies with git am
and passes checkpatch --strict; it was not runtime-tested there (the
runtime evidence was gathered on v7.3, c03c1a14507d; b83b037f934e and
e844957d87c0 carry identical blobs for the touched files).  A
reproducer is available privately on request.

 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c              | 7 ++++---
 drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c | 5 +++--
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
index 8b24e52653d0..268abf0e3d75 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
@@ -389,9 +389,6 @@ static int hp_alloc_attributes_data(int attr_type)
 	case HPWMI_ORDERED_LIST_TYPE:
 		return hp_alloc_ordered_list_data();
 
-	case HPWMI_PASSWORD_TYPE:
-		return hp_alloc_password_data();
-
 	default:
 		return 0;
 	}
@@ -1088,6 +1085,10 @@ static int __init hp_init(void)
 	if (ret)
 		pr_debug("Failed to create sysfs level attributes\n");
 
+	ret = hp_alloc_password_data();
+	if (ret)
+		goto err_release_attributes_data;
+
 	ret = hp_init_bios_attributes(HPWMI_STRING_TYPE, HP_WMI_BIOS_STRING_GUID);
 	if (ret)
 		pr_debug("Failed to populate string type attributes\n");
diff --git a/drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c
index d689ee844be2..b944c85e46d4 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c
@@ -119,8 +119,9 @@ static const struct attribute_group sure_start_attr_group = {
 
 void hp_exit_sure_start_attributes(void)
 {
-	sysfs_remove_group(bioscfg_drv.sure_start_attr_kobj,
-			   &sure_start_attr_group);
+	if (bioscfg_drv.sure_start_attr_kobj)
+		sysfs_remove_group(bioscfg_drv.sure_start_attr_kobj,
+				   &sure_start_attr_group);
 }
 
 int hp_populate_sure_start_data(struct kobject *attr_name_kobj)
-- 
2.43.0

