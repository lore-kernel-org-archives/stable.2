Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327933;
	b=nMCE+qYGEJF9XlVvRzliWJSwXVXsxcTl3PuWxEQnwjeCCOD8YuggxvXgdTSfHgEwYn3J
	 DpCUWnawLApDskI1LiDCt0c3vGwTwVGxKsKvnSAoc3usR2bNU271l87Dm5OLYxYJSVdlZ
	 RUVIfC4skoIVjjuMSwv0oE7eD4z5V0FNUDkyPKyTEYZ3pi2whEZ3uA3/era7Iky4KE/QE
	 XoR4OBKtm8104ie2OAmmGLYCpZRbwaZ51JuUGd+EJRwkdfzsz1ifODnF/DQmy+w71TO+N
	 erfkP+C1mVxKzmXea+5VUdlOsMknON3CQjtnxGd25WD0pGHQ09LV9jzj7P5/N8JkmpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w9vvjx0OjpMe5bc6rB1sYQurwJJxH2evOlpzVmWM8Ms=;
	b=U5GHj/20owPUfowjXToN5rFe4bqHF1pteGewt44q1LPQ7UhLH7IRPEzt7JWRkycgP41G
	 skUeEnw25wS+h8flzGIbSYHVRgINu6WbR4bS54jIzDwNb6fCoq9rc3SGi/mQxZAm2Is/4
	 sV7so70uatvXMorktD1Ik5MFVMJptBYbtn4D9ZgoNdAUQMujo8atgcr0jFnrlXt1MB3dA
	 s9qNlbO2PnUnWWR56Jys8ZGVKLgIxm3cV/Q7yGo8+/iGc5DdfpazC9rtGakgIuyq6v0ya
	 UipLa952SZn5ToQXbjyVrTjl006c9AhtQKSNhBuX4wffOXoipleVXVJ6SdEsfYCCe2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPXB8vWe;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7515D606A68F
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 19:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7515D606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPXB8vWe
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so310831c88.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 11:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796327932; x=1796932732; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w9vvjx0OjpMe5bc6rB1sYQurwJJxH2evOlpzVmWM8Ms=;
        b=oPXB8vWe7ooKZwSPqvSGkpNgikNC9hAtl2a7rOehUDAFxtQ+gpzaCHRTlyHEzbxx+z
         R4g3TNtT/0SnA+E7tJKB1KU9/uc0Rfa+lQcx4J1oMSTDk68oatd7J1w6oPGjnuoR/lq5
         T9CRgrztn6/b0ff38+eWpbfqs/NcHR0EYF8L0uI/nAoH5xBkCCWEd3o8x1Tj0zBCPZTh
         vc+mObo5lVFnddn83ZlJMlVBiiddeWdirApOjcn5VjXg/c1L3q/PjfkdbJoUBi9CA3Io
         NVyS+TPJEHUICa4wQ20utn13DneG5xMshBtjYYJqfEAi5X8Rb6aHIHpqHWY4c18206yn
         /ckA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327932; x=1796932732;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w9vvjx0OjpMe5bc6rB1sYQurwJJxH2evOlpzVmWM8Ms=;
        b=FS7f4KnXYqp/iwiJtHpQS/NSV4GJ0+3/sAPI0kvtDju/en8UGOsHnWTpWFzkAUltCz
         +YmVZE0eCCq6TVpMMK+Wz19bk4lWdxnsubaWWJBN/tSdmcDF1L3fjJ0Glb0XpA8WLYqq
         msMpbAv7KAVK6Ax1lmir+lVMh9B/mvtM/wfwxBPtkB37Lf/VkM96yP0ZvS+KRCkz3jfu
         cn1DfSG5u9qt6APAuZDIfnkPa+uIDMn9tBxKjZRYlbPjLZHG3CHiz2W7mqe/UI68YOcd
         96GAys4+myt0hHkdNHe1y71N5R22Qf6I4Pe9rntE5gsKRDZXbyCEJI/7lzlFwhLwqxwy
         /5gA==
X-Forwarded-Encrypted: i=1; AL+hErGlj1xfL2a7FaTYqOR20l2WNV3H4gLv8Lrzb8eEdVOEy1Wrf5dtHH8n7KIG7csEfptQowmydls=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Zk+UFXdpEj/jFvA5w/zRxdqPCsFkN4j47J0uVPpOh1aKo9LRB
	cUQd+3zCfAUyQg/kJckw7nAZmzccCsShkl7QH8/QEXpR8O7vZfWo1/8G
X-Gm-Gg: AZFdTZcZiByHPRzynF0LZriAI/eIS2WcsV/efCAsyTMXbTyE1lHK2ms73nPRulfEcCu
	bd200EgZVtUpl1SggQl+FZmFBdA4rarclcKSq8jQYGeAT1cnWMmg3cLk+pwHV8nHYFLeh/zBT0g
	EGofmDwDf2ZYdQsx4gK3iBgRvOXYoaTfdHHaSi+BgAJox4J3bkYX1DhsVdybRBSEYUphajttH01
	wwCWeKy1nIoh6tfsOFok+j8pEwER+TojKC8/b0Q7oaeQVkO1QQmGsApkKKjMldb8YQpFjkQu/K6
	iSMPHnAssvrwjX7m5+FP4IoDkStp/9TZZFzr0i2v2BiNUFE4+e0x0m2nlYTuAOkPWnO1l6TW+K+
	sC7BH+nQQ35P+y91G/4AQ4rgaZZGYcDigQH8gQeTiase39/uzNSnxqxqXqqQlIFMsHR724bUwW6
	ERRLgNaspdOAcH3/iHROF8VkFMsUK90u7NiDp1wo+yAAMnYvasurrFS2x/nOpiLOc7XfNK788Xg
	cPgC1K4EV2qhC0X4K8/RJK4VGb6DgXagaODHcyqGlXu6kW4G1I7QZg4vLObgyfbKblXOIGiyWix
	Ih73mXCvumqcW+Vtn+/fQO5BwH6FMgGuY3R0TDG6WGzCRoWHByvJiBdBE8usv5ssdQ==
X-Received: by 2002:a05:7022:b056:20b0:1b3:ac53:da84 with SMTP id a92af1059eb24-1b5568e371bmr47663789c88.32.1796327931396;
        Thu, 03 Dec 2026 11:58:51 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm327613c88.9.2026.12.03.11.58.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:50 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Waiman Long <longman@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] cgroup/cpuset: Update the parent when a partition switch adds CPUs
Date: Thu,  3 Dec 2026 19:58:42 +0000
Message-ID: <20261203195843.187930-2-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203195843.187930-1-hang.zhengyang1010@gmail.com>
References: <20261203195843.187930-1-hang.zhengyang1010@gmail.com>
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

When a valid partition is switched between "root" and "isolated",
update_prstate() updates isolated_cpus with the CPUs the partition has
and then calls update_cpumasks_hier(). That recomputes the exclusive
CPUs of the partition with compute_excpus(), which leaves out the
exclusive CPUs of its siblings. If the partition has no
cpuset.cpus.exclusive and a sibling has released exclusive CPUs since
the partition was created, the partition gets them, but they are not
taken from the parent, or from the top cpuset for a remote partition.
update_cpumasks_hier() does that for child partitions, but not for the
cpuset it starts from.

Example on an 8-CPU system:

  cd /sys/fs/cgroup
  echo +cpuset > cgroup.subtree_control
  mkdir A1 B1
  echo 3-4 > A1/cpuset.cpus.exclusive
  echo 2-5 > B1/cpuset.cpus
  echo root > B1/cpuset.cpus.partition	# B1: 2,5, root: 0-1,3-4,6-7
  echo > A1/cpuset.cpus.exclusive	# B1 is still 2,5
  echo isolated > B1/cpuset.cpus.partition

B1 now has CPUs 2-5, the root cpuset still has 0-1,3-4,6-7, and
cpuset.cpus.isolated shows only 2,5. Switching from isolated to root
instead makes two load balancing partitions overlap:

  WARNING: kernel/cgroup/cpuset.c:919 at rebuild_sched_domains_locked+0x4f8/0x890

The same happens when the sibling was a partition root that became a
member or was removed. A remote partition also triggers a warning in
remote_partition_disable() when it becomes a member later.

Take the new CPUs after the new state is set, as update_cpumasks_hier()
does for child partitions: with update_parent_effective_cpumask() for a
local partition and with remote_cpus_update() for a remote one. If the
parent can't give them up, for example because it has tasks and no
other CPUs, the partition becomes invalid.

With this patch, B1 gets CPUs 2-5 in both directions, the root cpuset
keeps 0-1,6-7, and cpuset.cpus.isolated shows 2-5 when B1 is isolated.

Fixes: 2a3602030d80 ("cgroup/cpuset: Don't invalidate sibling partitions on cpuset.cpus conflict")
Cc: stable@vger.kernel.org # v7.0+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 kernel/cgroup/cpuset.c | 41 +++++++++++++++++++++++++++++++----------
 1 file changed, 31 insertions(+), 10 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index aa82080dd1fa..bc5b0fa5199b 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1909,11 +1909,11 @@ static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
  * update_prstate(). An error code may be returned and the caller will check
  * for error.
  *
- * The partcmd_update command is used by update_cpumasks_hier() with newmask
- * NULL and update_cpumask() with newmask set. The partcmd_invalidate is used
- * by update_cpumask() with NULL newmask. In both cases, the callers won't
- * check for error and so partition_root_state and prs_err will be updated
- * directly.
+ * The partcmd_update command is used by update_cpumasks_hier() and
+ * update_prstate() with newmask NULL and update_cpumask() with newmask set.
+ * The partcmd_invalidate is used by update_cpumask() with NULL newmask. In
+ * both cases, the callers won't check for error and so partition_root_state
+ * and prs_err will be updated directly.
  */
 static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
 					   struct cpumask *newmask,
@@ -2081,6 +2081,7 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
 		 * This can be called from:
 		 * 1) update_cpumasks_hier()
 		 * 2) cpuset_hotplug_update_tasks()
+		 * 3) update_prstate()
 		 *
 		 * Check to see if it can be transitioned from valid to
 		 * invalid partition or vice versa.
@@ -2213,9 +2214,8 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
 	}
 
 	/*
-	 * For partcmd_update without newmask, it is being called from
-	 * cpuset_handle_hotplug(). Update the load balance flag and
-	 * scheduling domain accordingly.
+	 * For partcmd_update without newmask, update the load balance flag
+	 * and scheduling domain accordingly.
 	 */
 	if ((cmd == partcmd_update) && !newmask)
 		update_partition_sd_lb(cs, old_prs);
@@ -3008,8 +3008,9 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 				 ? PRS_ROOT : parent->partition_root_state;
 
 		/*
-		 * A change in load balance state only, no change in cpumasks.
-		 * Need to update isolated_cpus.
+		 * A change in load balance state. Need to update isolated_cpus.
+		 * The cpumasks change only if a sibling has released exclusive
+		 * CPUs, see below.
 		 */
 		if (prstate_housekeeping_conflict(new_prs, parent_prs,
 						  cs->effective_xcpus, NULL))
@@ -3077,6 +3078,26 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 		isolated_cpus_update(new_prs, tmpmask.new_cpus);
 	spin_unlock_irq(&callback_lock);
 
+	/*
+	 * A sibling may have released exclusive CPUs since cs became a
+	 * partition. update_cpumasks_hier() recomputes the effective CPUs of
+	 * cs and would include them, so take them from the parent, or from
+	 * the top cpuset for a remote partition, first. This has to come
+	 * after the new partition state is set so that the new CPUs are
+	 * accounted with it. If the CPUs can't be given, cs becomes invalid.
+	 */
+	if (isolcpus_updated) {
+		if (is_remote_partition(cs)) {
+			compute_excpus(cs, tmpmask.new_cpus);
+			if (!cpumask_equal(cs->effective_xcpus, tmpmask.new_cpus))
+				remote_cpus_update(cs, NULL, tmpmask.new_cpus,
+						   &tmpmask);
+		} else {
+			update_parent_effective_cpumask(cs, partcmd_update,
+							NULL, &tmpmask);
+		}
+	}
+
 	/* Force update if partition is disabled & update effective_xcpus */
 	update_cpumasks_hier(cs, &tmpmask, disable_partition);
 
-- 
2.53.0

