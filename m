Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702293;
	b=WIEjUV+gl4DoHPRb4EOlPZtGfTUJ9/LkgC/xkfaSCTUix4w4jpD1pvqo+HTnRBfwArV5
	 svVRkChtWKW4PQwnfFyskTbnuvdbwkGQms0gXr24J/p0bO9PBqvkiytXt4rhKizr4Ktht
	 Lq9nW6UMVO/PXbGzt6CkTfjA3OxzqSbRQoWa6pOWZiZjUGOrasUmKNJxPBhj7CeqNA+gB
	 CJJ7PR8IIYoCdRQKA+dpQFU3LoReCLQgjgznzYTrqelcbdLkiP4KS2hA36mtMROz/R/S9
	 G2hHedXfjddiZiraj5/Ryeo8HT0v1hqOi7IFNyzTI7e9sX3jywBBEH1piJ6xb4CpA6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702293;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=M++6qFZ5ZFX+mHlUMcsSmIK4nR/lOLseV+LDME8EPXY=;
	b=e45tISuCg/NDtMciu1Q3HGd/hC5POhOAVpyqU+9eD582fQHxEm0u9FLQCxe9ITsuUfO7
	 E9bOsmegjskao99LRSxy+zdMKBMEtl8AvIBDJH5fxrd8z3HCTZuReKMkr+FU6NJIvJfru
	 7LlV92s+oq40MYkuztWaxruJvPq+cbXqLdFDcjeaFhDhu1M0ePEWEiY0CizcJIunysvO2
	 8mc2SAlz4tl0LNfcYQpkFm087NfEceEvDX1cx81xTuVEKSrkzvMHbHTmJHqrmKRds/HbS
	 zTdIs+bgVbqUF5twnspojJ0fbxOqj/g0EYl75DBncK+8cDTboFyyyX8zmZxYsSt2fkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMTpBGjJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412F7606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 17:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMTpBGjJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6395F1F000D9;
	Sat, 19 Dec 2026 17:44:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797702293;
	bh=M++6qFZ5ZFX+mHlUMcsSmIK4nR/lOLseV+LDME8EPXY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jMTpBGjJEroQ6+SpJw/86TjuePmc9LlJgbkh2UcLLrFBJJR65EfeXtw+hoMFLLrVV
	 qd7rkSzO/RPIJPbaFWhHL+/HN2jnnuRusdmiSX3AQ41TSNMBi8kn7VwQPKq/NY/XRJ
	 D0ocxYLuMOF5pRYiUlOuaFuf59gU6vlA4Rq7nltk+79oUygd7BFzFMTMvMR4PKlcnV
	 29ODdBZvznPBOso1j+HE3o9WpTXZg4rLb72WSrG4pAdjV0AyZ1Q6ui1SGskXtDXasH
	 MfwA/gNxAjkpkTwkN5JwNdSwFEJ3r0GdZrlrPx0wckex3HuRep4o50raCYWFWYDcXa
	 WXZK0owh9OxuA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] kernfs: check the active count only before a node's first activation
Date: Sat, 19 Dec 2026 12:44:51 -0500
Message-ID: <20261219174431.808873-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121908-starting-chaos-0a9c@gregkh>
References: <2026121908-starting-chaos-0a9c@gregkh>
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

From: Shakeel Butt <shakeel.butt@linux.dev>

[ Upstream commit 4ac90b9c4e94981da57e50768ebc1fcd2db79a94 ]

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
[ sashal: Adjusted context because the existing warning uses kn->parent instead of rcu_access_pointer(kn->__parent). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/kernfs/dir.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 7d422925fc8de..2ec59b78d2772 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -1352,13 +1352,20 @@ static void kernfs_activate_one(struct kernfs_node *kn)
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
 
 	WARN_ON_ONCE(kn->parent && RB_EMPTY_NODE(&kn->rb));
-	WARN_ON_ONCE(atomic_read(&kn->active) != KN_DEACTIVATED_BIAS);
 
 	atomic_sub(KN_DEACTIVATED_BIAS, &kn->active);
 }
@@ -1554,8 +1561,10 @@ void kernfs_unbreak_active_protection(struct kernfs_node *kn)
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
-- 
2.53.0

