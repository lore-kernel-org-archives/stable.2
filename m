Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426198;
	b=dWX9ajt4I0qx/HoQ3wBiXTfe9r3fr8bPpGt63iEgdRCb2qaKZVTDZ+xJ4SGkG/4bI5kp
	 zntDvYI10WRcme8iwIun4uVT5Sef/CpDsJpBXla6yvHBl6eKVRw1ol+nXNl16W6q+OHzu
	 HF1e2Q64vNWwAa5UiMfMmgoN6czAu4a0lwnu6iTTxKQ7qpntNSFTmgthZSSGAYIR9T1NT
	 t3CpS9iBr1KfDBrwY/eEpHewGM4xFruXOCf2b/gXDFIQStq1cWFPrHGRpFrj791WclOpc
	 btvYeLAXflYsLzAjBbdb7gpWBi5H2E5NRXEXB/kFmU8TbvrmMUD+I7ojPy910CGRCkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426198;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3IV9x/hKIcsZ2w82o18CWPDCa71VXuD0J/N1WoPm59s=;
	b=u3iu4o3CQVtIfXTt6ueqCttP2d+FLlNe0wZPoZQyZrBKDKGRDz/SBRPirXoc3GE1RyaR
	 CsVNCZQ2p4zZOKtOfkVowlES8Kv4QzgP9AqPCUqHxdk9s4YWMLSFQ6jR/xWE+2DPB/rpL
	 DXRgskYirxtLGr3PKoRFdOrEg8N7W1ultI0bKewdpzW4KQXMzudZ/ExUUyC2qHiSJIrTY
	 YbSfZI8UMKRJqavJKSios6u45+a02QzRXxC4U10K5JeoKq6+ZV8g6FD/StC/1tuioZ1JO
	 tdiorB3wUlnuJmOp/Mbj+8/9UG1lz76gNtBRLMGsE0vsI3AJBZLlsv3DNTy7dlY8BGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NfXSqFte;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78832606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NfXSqFte
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC9611F00936;
	Wed, 16 Dec 2026 13:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797426198;
	bh=3IV9x/hKIcsZ2w82o18CWPDCa71VXuD0J/N1WoPm59s=;
	h=Subject:To:Cc:From:Date;
	b=NfXSqFteh6EzGnrV0DRjVgDICw4zbVU1rz37y5kgDlvLCHXgauB5dqAg6Xh3U16Wd
	 a03JRQSvRF/D0Q5ToNOpCxDZx9jtGcjq7fji7dzHoRV7D9M2yHcxgmYwATUm7zVGUl
	 LhlmF9U8ZhzQWbAoNMv6zhTRXKUnQ1oNNx+EzXsI=
Subject: FAILED: patch "[PATCH] selinux: keep pending boolean values across policy loads" failed to apply to 6.1-stable tree
To: cgzones@googlemail.com,paul@paul-moore.com,stephen.smalley.work@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 13:03:45 +0100
Message-ID: <2026121645-antennae-support-63b5@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 6c86abb463d23a25683aba4b884a85de697638ed
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121645-antennae-support-63b5@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 6c86abb463d23a25683aba4b884a85de697638ed Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>
Date: Mon, 9 Nov 2026 16:38:00 +0100
Subject: [PATCH] selinux: keep pending boolean values across policy loads
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting a boolean via selinuxfs takes two steps: writing the pending
value to /sys/fs/selinux/booleans/<name> and then committing all pending
values via /sys/fs/selinux/commit_pending_bools.  A policy load in
between recreates the pending values from the committed ones of the new
policy, so the subsequent commit silently drops the change, while both
writes report success.  With concurrent policy loads, setsebool(8)
therefore occasionally loses updates.

Carry over the pending values of the booleans present in both the old
and the new policy.  For booleans without a pending change this is a
no-op, since security_preserve_bools() already transfers the committed
values to the new policy.  Both the pending values and the policy load
are serialized by the policy mutex.

Cc: stable@vger.kernel.org
Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>

diff --git a/security/selinux/include/conditional.h b/security/selinux/include/conditional.h
index 060833e2dba2..aa29189179fa 100644
--- a/security/selinux/include/conditional.h
+++ b/security/selinux/include/conditional.h
@@ -20,4 +20,6 @@ int security_set_bools(u32 len, const int *values);
 
 int security_get_bool_value(u32 index);
 
+int security_get_bool_index(struct selinux_policy *policy, const char *name);
+
 #endif
diff --git a/security/selinux/selinuxfs.c b/security/selinux/selinuxfs.c
index 310e19efff1d..96a33b7d2b7b 100644
--- a/security/selinux/selinuxfs.c
+++ b/security/selinux/selinuxfs.c
@@ -447,6 +447,27 @@ static void sel_remove_old_bool_data(unsigned int bool_num, char **bool_names,
 	kfree(bool_values);
 }
 
+/*
+ * The pending boolean values of a new policy start out as its committed
+ * values.  Carry over the pending values of the booleans that exist in both
+ * policies, so a value written but not yet committed is not silently lost
+ * if a policy load happens in between.
+ */
+static void sel_keep_pending_bools(const struct selinux_fs_info *fsi,
+				   struct selinux_policy *newpolicy,
+				   int *bool_values)
+{
+	unsigned int i;
+	int index;
+
+	for (i = 0; i < fsi->bool_num; i++) {
+		index = security_get_bool_index(newpolicy,
+						fsi->bool_pending_names[i]);
+		if (index >= 0)
+			bool_values[index] = fsi->bool_pending_values[i];
+	}
+}
+
 static int sel_make_policy_nodes(struct selinux_fs_info *fsi,
 				struct selinux_policy *newpolicy)
 {
@@ -481,6 +502,8 @@ static int sel_make_policy_nodes(struct selinux_fs_info *fsi,
 	if (ret)
 		goto out;
 
+	sel_keep_pending_bools(fsi, newpolicy, bool_values);
+
 	ret = sel_make_classes(newpolicy, tmp_class_dir,
 			       &fsi->last_class_ino);
 	if (ret)
diff --git a/security/selinux/ss/services.c b/security/selinux/ss/services.c
index 6bc120ce23a7..d7e5932d8b4a 100644
--- a/security/selinux/ss/services.c
+++ b/security/selinux/ss/services.c
@@ -3077,6 +3077,22 @@ int security_get_bool_value(u32 index)
 	return rc;
 }
 
+/*
+ * security_get_bool_index() - look up the index of a boolean by name in the
+ * given policy, e.g. one not yet committed.  Returns -ENOENT if the policy
+ * does not define the boolean.
+ */
+int security_get_bool_index(struct selinux_policy *policy, const char *name)
+{
+	struct cond_bool_datum *booldatum;
+
+	booldatum = symtab_search(&policy->policydb.p_bools, name);
+	if (!booldatum)
+		return -ENOENT;
+
+	return booldatum->value - 1;
+}
+
 static int security_preserve_bools(struct selinux_policy *oldpolicy,
 				struct selinux_policy *newpolicy)
 {

