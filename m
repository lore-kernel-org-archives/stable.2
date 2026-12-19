Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686619;
	b=uPvSAxXSgIRjk3kuev+HNrntL0zIb+laZ/syWsSDe3Sktm6yHbGSXb3MqOVEvOhEj8tH
	 TEldVQ6l6trodiniJRHnXcu7m1IXRjLdU4ody+LjvsImXZXsz1pU1qkPGJHqHgcEF7yM0
	 jDULxDBVsw/V2f7TjnVHl2N2AI9jWxVoLKZ8z+60mOeXI0BCHiSEh8qhgLBdxzAASV0Ex
	 GamznHhM40exuMGI/ecax9DKfmVTvu9UJyNQ1PT/lgOupYgTJ4ImGXLJ1vOFDf43QU+gY
	 090jbAcakGwRxxQRGKQgabLr6A3Msc11wBCJjtGnMGfMtOFywu1DfZmUDVFWbYg7keA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686619;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZyK3qvqkhxvHZZrLOKsQVC0TjEic8BnnvEf9sRyHI18=;
	b=n4jsEkqyGF6hK2jtgBI8UJB1F//p4eYQilYpFMncQwMZ0OXNFW3ck9kFyCkf+MDXnX1l
	 GaGM1cJGUFv784AEP78gsBTQlNBWNZdIknalb7x22A1RPTYGdlrxobKd7wrLyebMyTOiA
	 n8L8JlYpYNfV2pkK8p3SrMkkafERK0+WNzAtRNmRQfJ1J5c19LUJQUMT3vsHq3QXE8NZW
	 6njYrWo8vXrH5bnmUkdwxcl0k/hv+tn16pXRiIoHe+E6R/m5KJsIljl/H9Kq0bdR/i/vD
	 W3lPfn0FXuI8pthvfxYIZBbgJ6jW+ROR3Q9xecVj7BmqLwGrcS7bW5WQ6gmcuw7FxLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="W/Waji/H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B19FA606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W/Waji/H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB4751F000D9;
	Sat, 19 Dec 2026 13:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797686619;
	bh=ZyK3qvqkhxvHZZrLOKsQVC0TjEic8BnnvEf9sRyHI18=;
	h=Subject:To:Cc:From:Date;
	b=W/Waji/Hwcc7MmHS+3mRqZDDWIjKusP1tZcbwzg52XUqLnLEdgfWKN9kAXSy1J5T9
	 fZi1P1eSywaW14IJsMCPAf1et0C/IMuRLCxy0bAlJ06hiKCJlVsTxNRI4od4N7RteB
	 5IezkUKuBbPUB0tLuy0InARRLSOuP4v64T03VLog=
Subject: FAILED: patch "[PATCH] kernfs: check the active count only before a node's first" failed to apply to 6.6-stable tree
To: shakeel.butt@linux.dev,brauner@kernel.org,tj@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:17:05 +0100
Message-ID: <2026121905-shortcut-regulator-a1d9@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 4ac90b9c4e94981da57e50768ebc1fcd2db79a94
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121905-shortcut-regulator-a1d9@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 4ac90b9c4e94981da57e50768ebc1fcd2db79a94 Mon Sep 17 00:00:00 2001
From: Shakeel Butt <shakeel.butt@linux.dev>
Date: Thu, 3 Dec 2026 03:39:49 -0800
Subject: [PATCH] kernfs: check the active count only before a node's first
 activation

Writing 0 and then 1 to cgroup.pressure hides a cgroup's pressure files
and shows them again with kernfs_show(). If a PSI trigger is written to
one of these files at the same time, the show can hit this warning:

  WARNING: fs/kernfs/dir.c:1480 at kernfs_activate_one+0xe6/0xf0
  Call Trace:
   kernfs_show+0xa8/0xe0
   cgroup_pressure_write+0x17c/0x220
   cgroup_file_write+0x17f/0x440
   kernfs_fop_write_iter+0x20c/0x2d0

The trigger writer breaks its active protection in cgroup_kn_lock_live()
and waits for cgroup_mutex. The hide cannot wait for the writer, because
it holds cgroup_mutex. The writer then takes its reference back with
kernfs_unbreak_active_protection(), so the hidden node has one active
reference. If the show runs before the writer drops it,
kernfs_activate_one() warns. The count is still correct: the writer
drops the reference when it finishes.

Nothing can hold an active reference before a node's first activation,
so check the count only then, before the early return, which also
covers a node that is hidden at that point. resctrl can hit the same
warning since commit 2d77f9768850 ("fs/resctrl: Prevent deadlock and
use-after-free in info file handlers"): its info file handlers break
active protection on files it hides and shows. Commit 071d8e4c2a3b
("kernfs: Relax constraint in draining guard") relaxed the same check in
kernfs_should_drain_open_files().

Tested in a VM with commit 8996b7c8174a ("kernfs: recheck of->released
after acquiring the active reference") applied, which fixes a separate
crash in the same test. Six threads write PSI triggers while another
thread writes 0 and 1 to cgroup.pressure for 15 seconds. Without this
change the warning fired in all 8 runs, also when an unprivileged user
does all of it in a delegated cgroup. With it, there was no warning in
11 runs, though a debug counter showed the show still found the extra
reference. The kernfs and cgroup selftests pass.

Fixes: 783bd07d095b ("kernfs: Implement kernfs_show()")
Cc: stable@vger.kernel.org
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
Link: https://patch.msgid.link/20261203113949.1415267-1-shakeel.butt@linux.dev
Acked-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 800af10d9511..afcdaa0a5ed7 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -1429,13 +1429,20 @@ static void kernfs_activate_one(struct kernfs_node *kn)
 {
 	lockdep_assert_held_write(&kernfs_root(kn)->kernfs_rwsem);
 
-	kn->flags |= KERNFS_ACTIVATED;
+	/*
+	 * Before the first activation nothing can hold an active reference,
+	 * even on a hidden node.  A node that kernfs_show() shows again can
+	 * still hold one, taken back by kernfs_unbreak_active_protection().
+	 */
+	if (!(kn->flags & KERNFS_ACTIVATED)) {
+		WARN_ON_ONCE(atomic_read(&kn->active) != KN_DEACTIVATED_BIAS);
+		kn->flags |= KERNFS_ACTIVATED;
+	}
 
 	if (kernfs_active(kn) || (kn->flags & (KERNFS_HIDDEN | KERNFS_REMOVING)))
 		return;
 
 	WARN_ON_ONCE(rcu_access_pointer(kn->__parent) && RB_EMPTY_NODE(&kn->rb));
-	WARN_ON_ONCE(atomic_read(&kn->active) != KN_DEACTIVATED_BIAS);
 
 	atomic_sub(KN_DEACTIVATED_BIAS, &kn->active);
 }
@@ -1672,8 +1679,10 @@ void kernfs_unbreak_active_protection(struct kernfs_node *kn)
 	 * finishes and this temporary bump can't break anything.  If @kn
 	 * is alive, nothing changes.  If @kn is being deactivated, the
 	 * soon-to-follow put will either finish deactivation or restore
-	 * deactivated state.  If @kn is already removed, the temporary
-	 * bump is guaranteed to be gone before @kn is released.
+	 * deactivated state.  If kernfs_show() hides and shows @kn again
+	 * before the put, the put still drops the bump.  If @kn is already
+	 * removed, the temporary bump is guaranteed to be gone before @kn
+	 * is released.
 	 */
 	atomic_inc(&kn->active);
 	if (kernfs_lockdep(kn))

