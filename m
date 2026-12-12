Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053039;
	b=WngKdLwX799PprsdqYpud+8NN9EooCRGEZ4BNeWUSCUvpB+CHtUZt7j2Fy2cC7sxi2KH
	 UPaIsBL8F8NmPs1Y/q1Sv9d1/a+PV/wL53E+93+HMqvxJcmsqiS5s0eGB90WfyZhbbAcF
	 DHmWs0kzTSnYDylh9MGnMx5XUFamVdBPIrPwHrdurPjfbnBbZrFItYgETonLAf+EBNUCC
	 2udt2VqyLhOE/lG0cQI0JYF7d8kbZ3BU3N9To+O+RH2hzNy2vug8yqQwhdcQXeVNVMel9
	 5bS47kYrCWUkkWtfaqD2EXjRabgo1XLY4NaFiUQGJOTeUwKFJLl7B8vM1LwRJ2kSy0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053039;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=4Wv/f/xxXaMyDrG2K0mtZCX4Qb0bxDDFEnxZ6F57kCo=;
	b=e3svkYpwnciEh6KnYinVfRcXK13cFUvPHWNpsVfhRDELX/3gUfUGFVfN903WTYWB8vKJ
	 IGMXZk1LyUsJjasNrn0CtbA53dh6gUEMWEnwHUtWljQGwCTsz4XP+Sf+uX1DmOgkv8Jzy
	 oxEVkhAIXNnmHQVpKhpX9TK8nYrm1FL0oxY1ntRbqXLotl+smTNY7lo7NuYJZrzBU+Zj4
	 T6prUWcyCPBuLgZDCs6Cp9//a/L29rRMFlWwqk3nDhvk2kru4Osg7E60rmocwf6G6CUqN
	 DrSPoAEDsWxwX5HCfT50zUnv5JHvTRoj9i6STVQ4s2/wmkMJgyk7tbPSUwNoAPBPWZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1921C606A31A;
	Sat, 12 Dec 2026 05:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1921C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jmZcB2MJ2zKn9x;
	Sat, 12 Dec 2026 06:23:54 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=listout@listout.xyz
From: Brahmajit Das <listout@listout.xyz>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: Neill Kapron <nkapron@google.com>,
	Yun Zhou <yun.zhou@windriver.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Mike Christie <michael.christie@oracle.com>,
	linux-kernel@vger.kernel.org,
	syzbot+bf0634f9baaa60c04f8e@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: f_tcm: don't hold tpg_instances_lock across configfs_depend_item_unlocked()
Date: Sat, 12 Dec 2026 10:53:40 +0530
Message-ID: <20261212052340.1858591-1-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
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
X-Rspamd-Queue-Id: 4jmZcB2MJ2zKn9x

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

The legacy has_dep path (try_module_get()) does not take any configfs
locks and is left unchanged.

Tested with the syzbot C reproducer on a PROVE_LOCKING kernel in QEMU:
the splat reproduces without this patch and is gone with it. Also
checked that tcm.0 can't be removed (-EBUSY) while a TPG pins it, that
removing and re-creating the TPG works, and that a second TPG is
refused while the slot is taken.

Reported-by: syzbot+bf0634f9baaa60c04f8e@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=bf0634f9baaa60c04f8e
Fixes: 4bb8548df632 ("usb: gadget: f_tcm: add configfs support")
Cc: stable@vger.kernel.org
Signed-off-by: Brahmajit Das <listout@listout.xyz>
---
 drivers/usb/gadget/function/f_tcm.c | 40 ++++++++++++++++++++++-------
 1 file changed, 31 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index 3af28419a8bc..478d23cc7a88 100644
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
 
@@ -1694,15 +1695,36 @@ static struct se_portal_group *usbg_make_tpg(struct se_wwn *wwn,
 		/*
 		 * configfs_depend_item_unlocked() may acquire the configfs
 		 * root inode lock when the target belongs to a different
-		 * subsystem. Calling it under dep_lock would create a
-		 * circular dependency:
-		 *   dep_lock -> configfs inode lock -> su_mutex -> dep_lock
+		 * subsystem. Calling it with tpg_instances_lock (or dep_lock)
+		 * held would invert the lock order against the configfs/VFS
+		 * paths that end up taking those locks, e.g.:
+		 *   tpg_instances_lock -> configfs inode lock -> frag_sem ->
+		 *   su_mutex -> func_lock -> tpg_instances_lock
+		 *
+		 * Pin the function instance, drop tpg_instances_lock across
+		 * the call and revalidate the slot afterwards.
 		 */
-		ret = configfs_depend_item_unlocked(
-			wwn->wwn_group.cg_subsys,
-			&opts->func_inst.group.cg_item);
-		if (ret)
+		if (!config_item_get_unless_zero(&fi->group.cg_item))
 			goto unlock_inst;
+		mutex_unlock(&tpg_instances_lock);
+
+		ret = configfs_depend_item_unlocked(wwn->wwn_group.cg_subsys,
+						    &fi->group.cg_item);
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

