Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083625;
	b=gR4gsRjzsxuyy2VnX/WEq0bxHTTJAz2OOFYdnyXOWuB5Mr+xx7ZkgBcR+Sa4IaMWsWEc
	 unpAGHCXN5rBUYay2QwO9cclhjYR+OHXCVHJjEAmF53XJP1dwfleZsJzQTVjNXOgIcw24
	 WQZruEJW89RGxyiWMfkKVOkjvud9oIZ6ac/cm1w0H6yKDyBn0hAGfPqlzwVomwnJf2LUr
	 XTDGCDK88DKkNUKys4/UhgvUd/taFBk70Sf+gz9/Es4Tj9Ah9GdDtMiSbOgMngaqbII50
	 JqP6Nv1nUVhVB57EdWstYAZGRzBDbMlzlmgL+Dd2OwZc6NIMlzPoMnXkDWpSI1rfh6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083625;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:In-Reply-To:
	 References:To:Cc:X-Mailer:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=R7fVQew3/xHv5P3qM8j2kyjM9C0xNgg/mGOLRr2OZd4=;
	b=DOQb5eOYg5Zm/2h9zQf64e3Z2Uib2fHlqcFMmDRwKGXcNdjzq8h4XkPalaR+vtYjKz9J
	 CCTTmia2ME9ctmUNEsEueYukHPoeFFMLuP8CQrN1QNWOu5XvAN/8GZVY5j/BaLs/lyZ3r
	 R8HsMkSykQSMvj7tbr1V+J2qkjgtWo7xPb5IcaRR1FAob9iyVPr8L4QqjAoIIN9uulrX3
	 HDpPAI7Ueg1NO77D26h992aHWeL6HlQVuYMzi3CkGyAFrSrJfdDcQojZ4vyLMyPuCa0WC
	 YSNHYrWhGHYH97kiKB4r/P0BdOe47AjsmFP5orFdx6XEWU6yIf/ZaMLLF/sgSJ5MHIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=R+wXJyzS;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA196606A681
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 13:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA196606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=R+wXJyzS
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70afe7bc6;
	Sat, 12 Dec 2026 21:53:42 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sat, 12 Dec 2026 21:53:42 +0800
Subject: [PATCH v2] drm/arm/komeda: Publish sysfs attributes only after
 probe succeeds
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-b131-v2-v2-1-acfdf4ab84c0@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAOVRHWsC/z3MQQqDMBCF4avIrJvgJLHSrrxHcaFmrEMhSmKCI
 t69qYsu/8fjOyCQZwrwLA7wlDjw7HKoWwHD1Lk3Cba5QZXqjgqV6FGjSEpYjX1XGdPbsob8Xjy
 NvF3Sq809cVhnv19wwt/6N8raYIVSo36YGgWKPXZujBtTE9Yol0+UZKMcHLTneX4Bfe9A8KMAA
 AA=
In-Reply-To: <20261212074151.3139471-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212074151.3139471-1-yuanfuxie@stu.pku.edu.cn>
To: liviu.dudau@arm.com
Cc: dri-devel@lists.freedesktop.org, simona@ffwll.ch, tzimmermann@suse.de, 
 mripard@kernel.org, maarten.lankhorst@linux.intel.com, airlied@gmail.com, 
 stable@vger.kernel.org
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26a87ea7803a1kunm0b2ecedf11e121
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTB4fVkgYShhOHkxJTB4YGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=R+wXJyzS9vaAFrSFKf4mUfA7VEl8zmTuKvoM+HD+wG0c2ZrxbkiY+Prk8jyYh8gcaU+T3IoiLjJo7ZiQyx0SGTPLmwa59LZltH4ofEJeZsNf5MOa4iLFkJDvOkeOH8/lyhTSnThp0IPoxSW0irOVeBgoXMQGwv8s31GcLGLEPGM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=R7fVQew3/xHv5P3qM8j2kyjM9C0xNgg/mGOLRr2OZd4=;
	h=date:mime-version:subject:message-id:from;

komeda_platform_probe() publishes the core_id, config_id and aclk_hz
sysfs attributes from inside komeda_dev_create(), but only assigns the
device driver data after komeda_kms_attach() succeeds.  The show
handlers resolve the komeda_dev with dev_to_mdev(), which returns NULL
while dev->driver_data is unset, so a user reading one of these
attributes during probe makes the show handler dereference NULL:
core_id_show() reads mdev->chip.core_id at
NULL+offsetof(struct komeda_dev, chip)+4 and the kernel oopses.
config_id_show() and aclk_hz_show() have the same problem.  Observed on
a fabricated Mali-D71 platform device during module probe:

  BUG: KASAN: null-ptr-deref in core_id_show+0x1f/0x40 [komeda]
  Read of size 4 at addr 0000000000000014 by task cat/96

  Call Trace:
   <TASK>
   core_id_show+0x1f/0x40 [komeda]
   dev_attr_show+0x3b/0x90
   sysfs_kf_seq_show+0x129/0x1b0
   seq_read_iter+0x2a3/0x7d0
   do_syscall_64+0x11a/0x610
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

  RIP: 0010:core_id_show+0x1f/0x40 [komeda]
  CR2: ...

Register the group through the driver's dev_groups, the way
malidp_drv.c does, so that the driver core adds the attributes only
after ->probe() has succeeded, when mdrv->mdev is fully set up, and
removes them again before ->remove() runs.  No sysfs read can observe a
half-initialized komeda_drv any more, and the attributes are no longer
created and removed on every -EPROBE_DEFER retry.

Set the driver data right after allocating mdrv, before
komeda_dev_create() and pm_runtime_enable(), so that the runtime PM
callbacks find it, and drop the now duplicate store at the end of
probe.

Fixes: 55223394d56b ("drm/komeda: Add sysfs attribute: core_id and config_id")
Fixes: 5fcd055193c5 ("drm/komeda: Add ACLK rate to sysfs")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Changes in v2:
- Register the sysfs group through .dev_groups, so the attributes appear
  only after ->probe() succeeds and are removed before ->remove(); the v1
  NULL guards are dropped as dead code.
- Drop the duplicate dev_set_drvdata() after komeda_kms_attach().
- Point the Fixes: tags at 55223394d56b and 5fcd055193c5, which added the
  sysfs group and the aclk_hz attribute.

Link to v1: https://lore.kernel.org/r/20261212074151.3139471-1-yuanfuxie@stu.pku.edu.cn

Testing: v1 was run on 7.4-rc6 (KASAN + LOCKDEP, QEMU) with komeda built
out-of-tree from unmodified sources and the window widened by a 1500 ms
kretprobe at the return of komeda_dev_create(): reading core_id in that
window hit a KASAN null-ptr-deref in 3/3 runs, and the same read without
widening also faulted in several runs; with the v1 patch the read returned
-ENODATA and probe completed without warnings. v2 compile-tested with
default and W=1; v2 runtime negative control was not rerun.

A reproducer is available privately on request.
---
 drivers/gpu/drm/arm/display/komeda/komeda_dev.c | 15 ++++++---------
 drivers/gpu/drm/arm/display/komeda/komeda_dev.h |  2 ++
 drivers/gpu/drm/arm/display/komeda/komeda_drv.c |  5 ++++-
 3 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_dev.c b/drivers/gpu/drm/arm/display/komeda/komeda_dev.c
index 1732f4574638..9c54f9fc2d09 100644
--- a/drivers/gpu/drm/arm/display/komeda/komeda_dev.c
+++ b/drivers/gpu/drm/arm/display/komeda/komeda_dev.c
@@ -101,10 +101,15 @@ static struct attribute *komeda_sysfs_entries[] = {
 	NULL,
 };
 
-static struct attribute_group komeda_sysfs_attr_group = {
+static const struct attribute_group komeda_sysfs_attr_group = {
 	.attrs = komeda_sysfs_entries,
 };
 
+const struct attribute_group *komeda_dev_groups[] = {
+	&komeda_sysfs_attr_group,
+	NULL,
+};
+
 static int komeda_parse_pipe_dt(struct komeda_pipeline *pipe)
 {
 	struct device_node *np = pipe->of_node;
@@ -253,12 +258,6 @@ struct komeda_dev *komeda_dev_create(struct device *dev)
 
 	clk_disable_unprepare(mdev->aclk);
 
-	err = sysfs_create_group(&dev->kobj, &komeda_sysfs_attr_group);
-	if (err) {
-		DRM_ERROR("create sysfs group failed.\n");
-		goto err_cleanup;
-	}
-
 	mdev->err_verbosity = KOMEDA_DEV_PRINT_ERR_EVENTS;
 
 	komeda_debugfs_init(mdev);
@@ -278,8 +277,6 @@ void komeda_dev_destroy(struct komeda_dev *mdev)
 	const struct komeda_dev_funcs *funcs = mdev->funcs;
 	int i;
 
-	sysfs_remove_group(&dev->kobj, &komeda_sysfs_attr_group);
-
 	debugfs_remove_recursive(mdev->debugfs_root);
 
 	if (mdev->aclk)
diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_dev.h b/drivers/gpu/drm/arm/display/komeda/komeda_dev.h
index 5b536f0cb548..41fb415880e5 100644
--- a/drivers/gpu/drm/arm/display/komeda/komeda_dev.h
+++ b/drivers/gpu/drm/arm/display/komeda/komeda_dev.h
@@ -235,6 +235,8 @@ void komeda_dev_destroy(struct komeda_dev *mdev);
 
 struct komeda_dev *dev_to_mdev(struct device *dev);
 
+extern const struct attribute_group *komeda_dev_groups[];
+
 void komeda_print_events(struct komeda_events *evts, struct drm_device *dev);
 
 int komeda_dev_resume(struct komeda_dev *mdev);
diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_drv.c b/drivers/gpu/drm/arm/display/komeda/komeda_drv.c
index 703ff7827835..4a0a0d72856f 100644
--- a/drivers/gpu/drm/arm/display/komeda/komeda_drv.c
+++ b/drivers/gpu/drm/arm/display/komeda/komeda_drv.c
@@ -67,6 +67,8 @@ static int komeda_platform_probe(struct platform_device *pdev)
 	if (!mdrv)
 		return -ENOMEM;
 
+	dev_set_drvdata(dev, mdrv);
+
 	mdrv->mdev = komeda_dev_create(dev);
 	if (IS_ERR(mdrv->mdev)) {
 		err = PTR_ERR(mdrv->mdev);
@@ -86,7 +88,6 @@ static int komeda_platform_probe(struct platform_device *pdev)
 		goto destroy_mdev;
 	}
 
-	dev_set_drvdata(dev, mdrv);
 	drm_client_setup(&mdrv->kms->base, NULL);
 
 	return 0;
@@ -100,6 +101,7 @@ static int komeda_platform_probe(struct platform_device *pdev)
 	komeda_dev_destroy(mdrv->mdev);
 
 free_mdrv:
+	dev_set_drvdata(dev, NULL);
 	devm_kfree(dev, mdrv);
 	return err;
 }
@@ -164,6 +166,7 @@ static struct platform_driver komeda_platform_driver = {
 		.name = "komeda",
 		.of_match_table	= komeda_of_match,
 		.pm = &komeda_pm_ops,
+		.dev_groups = komeda_dev_groups,
 	},
 };
 

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261212-b131-v2-d31ba544bd07

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

