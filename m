Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063309;
	b=nabiZa+kLeGTohxVQJgn8N6ZYu0uTOAqSmV8daSOU2AQYl0ovbMkso7DjR+ZwjqI4hwJ
	 nRkTiTeqTjKOimNrmKr6JIzzrSgVaYQh2O4CUqUw0DRJDxxoM3jnpykgVOyrNNZUHQv68
	 bAOGi9IjVWsHv5+Gkj6pos858lg4gacceKH7b7Api9Iu1Ueeqp+xdrbxa1xD4OzvGp3xj
	 /oJHsEznrdNeInQ84xdxiKC+1XgbWiNinHIrX1PkTjKwLwgyT8cY4fA6O6UtGBKaPyLgz
	 R9/hBWIKlJ8OKRLbVmgKzeGUpefdCF4zvoCg8bWTvl0cY68uk01ZNFtTBpTrRIHmfmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063309;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=ZgN96U+FeJeyhMyi8tMRnnUr1UJ2oiYEQwliVl8Hd/U=;
	b=D8xqcxvKrOAFsFrA7tCYG+Gt+X8s7BqRSOEL0T9+I77oQT7UeCU9PAoZb4VZzL3qg5a2
	 3JuEucBq2+rHEhoZws+41kPGqs8wLcfJ1R4HUuMsOI9j2LF8NuWD1kgFA7rnrSOY0q82g
	 tpxQXJ02pLoYgwdJrIC9pfMEsaefAcn3260fTG+9bDIVrZEym4McbE0y/+aHQy4cKYrti
	 lxDmNFbe7MUPLoqiZmu+gcULmt23igwekiuMrsbx/exew4fEZW1c5ltfSZchc00vuMlmV
	 mN1nunqkBcwRfpR+QCShtCL/8qtMUEXnmDB559B+GPDT+32DkZ3/3hOCxYfEULb6a5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC89606A31D;
	Sat, 12 Dec 2026 08:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBC89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jmfPZ4F9fz8vYF;
	Sat, 12 Dec 2026 09:14:58 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=listout@listout.xyz
From: Brahmajit Das <listout@listout.xyz>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: Neill Kapron <nkapron@google.com>,
	Yun Zhou <yun.zhou@windriver.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Mike Christie <michael.christie@oracle.com>,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	syzbot+bf0634f9baaa60c04f8e@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: [PATCH v3] usb: gadget: f_tcm: don't hold tpg_instances_lock across configfs_depend_item_unlocked()
Date: Sat, 12 Dec 2026 13:44:43 +0530
Message-ID: <20261212081443.2018773-1-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212060950.1928521-1-listout@listout.xyz>
References: <20261212060950.1928521-1-listout@listout.xyz>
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
X-Rspamd-Queue-Id: 4jmfPZ4F9fz8vYF

usbg_make_tpg() calls configfs_depend_item_unlocked() with
tpg_instances_lock held. When the target lives in another configfs
subsystem (the usb_gadget function instance vs. the target fabric), that
takes the configfs root inode lock, recording

  tpg_instances_lock -> configfs inode lock

Combined with existing dependencies this closes a cycle that lockdep
reports, e.g. when writing a UVC gadget attribute:

  frag_sem -> gadget_subsys.su_mutex -> func_lock -> tpg_instances_lock
    -> configfs inode lock -> frag_sem

  configfs_rmdir()                          configfs inode -> frag_sem
  function_make() -> tcm_alloc_inst()       su_mutex -> func_lock ->
                                            tpg_instances_lock
  uvcg_color_matching_*_store()             frag_sem -> su_mutex

Commit 9dbf74f4022f ("usb: gadget: f_tcm: fix deadlock in
usbg_make_tpg()") removed dep_lock from this path for the same reason,
but left the call under tpg_instances_lock.

Pick the slot and check opts->ready under tpg_instances_lock as before,
then pin the function instance with config_item_get_unless_zero(), drop
the lock and take the configfs dependency. Once the dependency is held
the item can no longer be removed, so the temporary reference is
dropped (outside the lock, as the final put frees the instance through
tcm_free_inst(), which takes tpg_instances_lock). Re-take the lock and
recheck that the slot still refers to the same instance and has no TPG
yet; if a concurrent usbg_make_tpg() won the race, undo the dependency
and fail with -ENODEV.

With tpg_instances_lock dropped, the function instance can be rmdir'ed
concurrently, which unlinks it (clearing ci_group and cg_subsys) and
may free the parent gadget. configfs_depend_item_unlocked() walks
target->ci_group without any lock to find the target's subsystem and
root, so it could dereference a NULL or freed parent. Add
usb_gadget_depend_item() to the gadget configfs code, next to
unregister_gadget_item(), which calls configfs_depend_item() on the
statically allocated usb_gadget subsystem, and use it instead.
configfs_depend_item() takes the same configfs root inode lock, does
not look at the target's parents and only finds the target in the tree
under configfs_dirent_lock, failing with -ENOENT if it is being
removed.

The legacy has_dep path (try_module_get()) does not take any configfs
locks and is left unchanged.

Tested with the syzbot C reproducer on a PROVE_LOCKING kernel in QEMU:
the splat reproduces without this patch and is gone with it. Also
checked that tcm.0 can't be removed (-EBUSY) while a TPG pins it, that
removing and re-creating the TPG works, and that a second TPG is
refused while the slot is taken. A KASAN kernel running threads that
race TPG mkdir/rmdir against tcm.0 and gadget mkdir/rmdir showed no
reports.

Reported-by: syzbot+bf0634f9baaa60c04f8e@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=bf0634f9baaa60c04f8e
Fixes: 4bb8548df632 ("usb: gadget: f_tcm: add configfs support")
Cc: stable@vger.kernel.org
Signed-off-by: Brahmajit Das <listout@listout.xyz>
---

Notes:
    v3:
    - Add usb_gadget_depend_item() and use it instead of reading
      fi->group.cg_subsys without configfs locking (reported by Sashiko).
    
    v2:
    - Use configfs_depend_item() with the subsystem read from
      fi->group.cg_subsys under tpg_instances_lock, instead of
      configfs_depend_item_unlocked(), which walks target->ci_group without
      locks and can race with rmdir of the function instance and its parent
      gadget (reported by Sashiko).
    
    v2: https://lore.kernel.org/all/20261212060950.1928521-1-listout@listout.xyz/
    v1: https://lore.kernel.org/all/20261212052340.1858591-1-listout@listout.xyz/

 drivers/usb/gadget/configfs.c       | 20 ++++++++++++
 drivers/usb/gadget/configfs.h       |  1 +
 drivers/usb/gadget/function/f_tcm.c | 50 ++++++++++++++++++++++-------
 3 files changed, 60 insertions(+), 11 deletions(-)

diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
index 568b2a0a6df8..b14d726c8aff 100644
--- a/drivers/usb/gadget/configfs.c
+++ b/drivers/usb/gadget/configfs.c
@@ -2091,6 +2091,26 @@ void unregister_gadget_item(struct config_item *item)
 }
 EXPORT_SYMBOL_GPL(unregister_gadget_item);
 
+/**
+ * usb_gadget_depend_item - take a configfs dependency on a gadget item
+ * @item: item in the usb_gadget configfs subsystem
+ *
+ * For use by other configfs subsystems that need to pin an item of the
+ * usb_gadget subsystem, e.g. a function instance. Unlike
+ * configfs_depend_item_unlocked(), this does not dereference @item's
+ * parents, so it may be called while @item is concurrently being removed,
+ * as long as the caller holds a reference on @item; it then fails with
+ * -ENOENT. Must not be called with the configfs root inode lock held.
+ * Release the dependency with configfs_undepend_item().
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+int usb_gadget_depend_item(struct config_item *item)
+{
+	return configfs_depend_item(&gadget_subsys, item);
+}
+EXPORT_SYMBOL_GPL(usb_gadget_depend_item);
+
 static int __init gadget_cfs_init(void)
 {
 	int ret;
diff --git a/drivers/usb/gadget/configfs.h b/drivers/usb/gadget/configfs.h
index 3b6f5298b2e8..7abad1c72a66 100644
--- a/drivers/usb/gadget/configfs.h
+++ b/drivers/usb/gadget/configfs.h
@@ -5,6 +5,7 @@
 #include <linux/configfs.h>
 
 void unregister_gadget_item(struct config_item *item);
+int usb_gadget_depend_item(struct config_item *item);
 
 struct config_group *usb_os_desc_prepare_interf_dir(
 		struct config_group *parent,
diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index 3af28419a8bc..34676a39e020 100644
--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -1664,6 +1664,7 @@ static struct se_portal_group *usbg_make_tpg(struct se_wwn *wwn,
 {
 	struct usbg_tport *tport = container_of(wwn, struct usbg_tport,
 			tport_wwn);
+	struct usb_function_instance *fi;
 	struct usbg_tpg *tpg;
 	u16 tpgt;
 	int ret;
@@ -1682,8 +1683,8 @@ static struct se_portal_group *usbg_make_tpg(struct se_wwn *wwn,
 	if (i == TPG_INSTANCES)
 		goto unlock_inst;
 
-	opts = container_of(tpg_instances[i].func_inst, struct f_tcm_opts,
-		func_inst);
+	fi = tpg_instances[i].func_inst;
+	opts = container_of(fi, struct f_tcm_opts, func_inst);
 	if (!READ_ONCE(opts->ready))
 		goto unlock_inst;
 
@@ -1692,17 +1693,44 @@ static struct se_portal_group *usbg_make_tpg(struct se_wwn *wwn,
 			goto unlock_inst;
 	} else {
 		/*
-		 * configfs_depend_item_unlocked() may acquire the configfs
-		 * root inode lock when the target belongs to a different
-		 * subsystem. Calling it under dep_lock would create a
-		 * circular dependency:
-		 *   dep_lock -> configfs inode lock -> su_mutex -> dep_lock
+		 * Depending on the function instance takes the configfs root
+		 * inode lock, as it lives in another configfs subsystem.
+		 * Doing that with tpg_instances_lock (or dep_lock) held would
+		 * invert the lock order against the configfs/VFS paths that
+		 * end up taking those locks, e.g.:
+		 *   tpg_instances_lock -> configfs inode lock -> frag_sem ->
+		 *   su_mutex -> func_lock -> tpg_instances_lock
+		 *
+		 * Pin the function instance, drop tpg_instances_lock across
+		 * the call and revalidate the slot afterwards.
+		 *
+		 * The instance may be concurrently rmdir'ed, which unlinks it
+		 * from its parent and may free the parent gadget. So don't
+		 * use configfs_depend_item_unlocked(), which walks
+		 * target->ci_group without any lock. usb_gadget_depend_item()
+		 * only looks the target up under configfs_dirent_lock and
+		 * fails if it is being removed.
 		 */
-		ret = configfs_depend_item_unlocked(
-			wwn->wwn_group.cg_subsys,
-			&opts->func_inst.group.cg_item);
-		if (ret)
+		if (!config_item_get_unless_zero(&fi->group.cg_item))
 			goto unlock_inst;
+		mutex_unlock(&tpg_instances_lock);
+
+		ret = usb_gadget_depend_item(&fi->group.cg_item);
+		/*
+		 * On success the item is pinned by the dependency; on failure
+		 * we no longer touch it. Either way the temporary reference
+		 * can go. Do this without tpg_instances_lock held, as the
+		 * final put ends up in tcm_free_inst().
+		 */
+		config_item_put(&fi->group.cg_item);
+		if (ret)
+			return ERR_PTR(ret);
+
+		mutex_lock(&tpg_instances_lock);
+		if (tpg_instances[i].func_inst != fi || tpg_instances[i].tpg) {
+			ret = -ENODEV;
+			goto unref_dep;
+		}
 	}
 
 	tpg = kzalloc_obj(struct usbg_tpg);
-- 
2.56.1

