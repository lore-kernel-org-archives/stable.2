Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426201;
	b=2ORXML9jomiXsygwJXemYmpwfcsrVPf/gIktS3+PSbcQ1bLWXyPQr/ennu5wjuYkxLXt
	 1kZ6RzTksW4RM4iyu4q0ddluqfxzPKpHpd4FTYMGjMdfbdYR6xfOxgrLk+7G7bag/LzTE
	 ts4fyc4erfl7UJMB3elFwc44JE6y+XNcesXQSc1gscKWdt/hFjB8I6xmJHd/vmJ6+g8JD
	 IKeD+6dKpG2OG8lS6hVX1b57LIjJ7KFys9Dzl4Kfu+Z4heQgffnevEloItAlEwKdVzIPk
	 JMXq8cfVHwSZgv9+s1i3wHlrRqxSJDG0zy1eThlpIOD7u5kLrDTspKPy15mLVvG2vsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426201;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gp9uBkJL6oOGT9e/V4X5MUqe4qRGnDUciMsNSGkMA90=;
	b=hm+L6LAQriPdJEMcLpeGNs2VEew1jc+shijooZnz2sgcusmM8rfd3r3rMpAnaqJWg+6W
	 dq32DdYjfgkbM6W9n1z0qlOfowYByahGJVkOAhjxKmTlLKYidNtHYNOZJu/Us8wURDf8K
	 OCrDgBjDUs7Hw3i8fwUOo3htBibI5XLoM1GM73q7+5NLUN7Owf9B8nrz91y2Hp/ENx6vS
	 zzNAH68iyOLE03RzRJtRqMvAb7TkjIs25K5YXovJI1tZzUqzFbeG9v1hmOAfb3rmBNZkk
	 sNARsgZbp/Mx41oCztQFhrMCMRnYKY6XamIdl+ozmp4CCehrGsc2sBoQ8rkg9dpXJyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eWSnx5Aj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D374606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eWSnx5Aj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FD3B1F00936;
	Wed, 16 Dec 2026 13:03:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797426201;
	bh=gp9uBkJL6oOGT9e/V4X5MUqe4qRGnDUciMsNSGkMA90=;
	h=Subject:To:Cc:From:Date;
	b=eWSnx5AjjUOQN6AqggIy1r0C+8DEpCp/VrkG9DSTghcwSH+1utNVcJrI8zJxhRDPu
	 BhYRKkeqVJOo0m6vH3Nlq5leSVkzPAV1+smt37M+CDMluw9IFM2mxjWquhbxKENp0K
	 edhU7lWvs0ow+0w4fFHrJjr1fCEp3xNKYIQGWErE=
Subject: FAILED: patch "[PATCH] selinux: keep pending boolean values across policy loads" failed to apply to 6.6-stable tree
To: cgzones@googlemail.com,paul@paul-moore.com,stephen.smalley.work@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 13:03:45 +0100
Message-ID: <2026121645-ruby-blob-3c7d@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 6c86abb463d23a25683aba4b884a85de697638ed
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121645-ruby-blob-3c7d@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

