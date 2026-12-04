Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392296;
	b=vJd0vf8gm8VXl8Dh85YMQO+4NScbf3ZOeLYSBg+4E+YK5Ozsf98uwqbfKdHNn1o/RZ9Z
	 +lwN1uQXV6xWFxb7Ck7sW5l0QbxjBEyVT6K15K4kAP+EknvPKwcs8RD9YD9EIJWczXsat
	 PLooGPnx6XcgqE+fb+HM5oye95kKBRgygSNb/xVZ4AvlxKMXTVCwCJJS+Yd/8l3VVc75S
	 XEQ33ETzuO6sddl/LJ+0ZNkxkCDcSdPCsqFaUax2961CAIoy6ankcjApqoSQSYuRn4Daf
	 ibWk1LRRTe+uhCsXjaoEJRidG4mXsIOL2nBV3SRzWSMQhslnKeM/PpnZm6LbSSh2Tig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9MWq/vvErMwN161k49zgDz6IHEKN1tapmR8tQGJ3FrU=;
	b=BWCTruFRkRq5JUcIOxq5rKAXwuKUMi+46g6krd02Yf+MDJ7+UdxHfC0U4yWzb+ceb9+L
	 0rW47+ZZaEyxsNfO6vj8mq5SbQAHiS0h+QV3isRlxauGdy55V5egW54SaANON30BW9NKY
	 4W8UqToePkLVrvk55oqN94EDWLAQvp00n3fSNq2DEdq8G5l9VEypOey72nplIfhuq365S
	 Nd7SNfx5AepPlgZuy64qRu7aFz+QpM3bkFAlCq1iObiZOTc/LiWMQMLJuEsxrmcng4Nl+
	 gyCMcQXBNaw+kTblsdPeuwGP5lnsn1+EviGjWqwILfjBeyxuskV2QEKuyD40yPKWaOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xc0Xy3IR;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DFD3606A336
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 13:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DFD3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xc0Xy3IR
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386c71feeeaso1182165eec.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 05:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392295; x=1796997095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MWq/vvErMwN161k49zgDz6IHEKN1tapmR8tQGJ3FrU=;
        b=Xc0Xy3IRIQQb0I76wvnL/dMiK83coDV5bfh/0MY5yixgriFcekCFMRWyZJMcmvvJHu
         mAngfeVixiIPAOM75rAl1Vmcqr4z5CdJm7TMrNmdR5rR2Bg7hFcmMUIStvRaFhkRMNhg
         pxDznX1aewKV0pAErkgFrt3LdZaA2DhrVMsTT2GTKBNxllpmipQMYRHsNGOl7WLwFSlk
         4/OlLBrK6Q3S4Svq/x2wlxbjYu+yDoSbg2kIvDKWEqidYdzju8v+K1rjjfekZfe6Z8zp
         Zes1lCwnhfeSpF0+sd3a7JpTLcdARUVJZUDpI4uMyNIOwSkwfIcazF8/TKvmcm4eLYBu
         IOwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392295; x=1796997095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9MWq/vvErMwN161k49zgDz6IHEKN1tapmR8tQGJ3FrU=;
        b=gmSqiKAaQR/LxUxV/eZmODNj+uA4+vGqveRmSvMIHVWTj4+3LtLBJgf+L7PL4xvHBc
         I1ORHnWdLRmhQksPo/W4ENriLZVP2lOPK5GkG1idLKtLyYMOu61aSmWL2NTInZeeiEEQ
         KEpI+eBFUgmHDGzIaLXgz1NuEDgALmvgQfTbwEWMNOmUIDp5KRZwDeHeyf+ZawgVvUGc
         Gzwbt9eg73QwT//H+KHdbJPjYAwnaP7Z3JaWki3CP5TrXmCS5aH7THd3hfVj+LEpG/Dw
         otl3EUpfR0Maa7tnOhv3ZryPT0NW/F7Zgxufyb61oHgJRTP+DaF7UTIpnywLrkg1e+lw
         E4tw==
X-Forwarded-Encrypted: i=1; AL+hErEzFr3vUxAxcFIi8t/+EogjvOYjxwqHExJsDXmnxkhOvGBJlfvl3hhBwZ0Xwumh2vOxkOQw1O0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHG2aTvJl0tV2xraaGBWBlLE9aJGGonpASdggTJ4p22wfSL/xXQ
	Bq6qkKaCcwLdtGezFkiyaobxHWWDjE4WOQlMq9zSEBPu62z9z8FhrE55
X-Gm-Gg: AZFdTZcQgKRWHvZojVmox0J7qXvpCkjEjgk9X5tKnTBBp1hJBmE/nnvKYoGt7q5zm/o
	yAPQJtJH5aWloT8l5yWHqxr+uXXQ2PGCiZBMjiltgilFXtfkPaR+1dZJjL6aMsgULe7zT0VTYrZ
	suo/9dgq7/M4tU8Q5e3fpw/FhbZFs6vUT4vFrGswnU6RbsrgymqQ2k1FKJEUI5zPXhN6U/rnIUb
	Ctffv262fky5V8Fs5dsVB3LpNeuw1Vv2C9Ii8pbQTL3TjFMvaRxzIpwnQiSVKY69TXsW1qVpAnu
	m7aSQ6nUd2y3IDTpfIUH9ShTUsUlQH5MhYnhDJq1cXrV+g8Pz+IOD3F6u4ZbEaB7ePFAqEAHoEw
	ukijQlY9x1rKzbynS7jdZJ6xKm6BN2bht6PGCddlMQs4neDmkroD5qBaA+w0XEv8waXtnvGUiWg
	SmgIHr51l+3gVblL0gG7uw31LlLTg2mfjS5WP4QXfyT++GfEN86V9JFsn7oOr+3xwWQDniHzPys
	JRdc9vp2K8t/a9OR2DElEuTlMNE1AYUyeOVibwrUCjvxhLLvM2pyICuEb19zuUHThOKOrOO+0EH
	ZU9boRqE3ahGVneVdMNwEUxY++ATbdCBd84PWlUFCB3YvwSNlu6t8fUjZyG6748QRQ==
X-Received: by 2002:a05:693c:880a:b0:385:5b47:8aad with SMTP id 5a478bee46e88-3875219f3f9mr1885892eec.19.1796392295122;
        Fri, 04 Dec 2026 05:51:35 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm8972759eec.25.2026.12.04.05.51.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:51:34 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Waiman Long <longman@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Matthew Ruffell <matthew.ruffell@canonical.com>,
	Caron Wills <caron.wills@pulsar.com>,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH cgroup/for-7.4-fixes 1/2] cgroup/cpuset: Don't migrate the parent's memory on CLONE_INTO_CGROUP
Date: Fri,  4 Dec 2026 13:51:25 +0000
Message-ID: <20261204135126.598380-2-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204135126.598380-1-hang.zhengyang1010@gmail.com>
References: <20261204135126.598380-1-hang.zhengyang1010@gmail.com>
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

Since commit 65e510cd30d0 ("cgroup/cpuset: Move
mpol_rebind_mm/cpuset_migrate_mm() calls inside cpuset_attach_task()"),
cpuset_fork() rebinds and migrates the mm of a child created with
CLONE_INTO_CGROUP in a cpuset with other mems. The child has not run
yet, so its pages are still shared with the parent, which stays in its
own cpuset. With CLONE_VM, the mm is the parent's.

posix_spawn() with a cgroup attribute, which systemd uses to start
services, passes CLONE_VM | CLONE_VFORK | CLONE_INTO_CGROUP. With the
parent in mems 0 and the child in mems 1, a region the parent bound to
node 0 with mbind() goes in /proc/self/numa_maps from

  bind:0 anon=4096 dirty=4096 active=0 N0=4096

to

  bind:1 anon=4096 dirty=4096 active=0 N1=4096

Don't migrate the mm in cpuset_fork(): its pages can't move without the
parent's, and
commit 42a11bf5c543 ("cgroup/cpuset: Make cpuset_fork() handle
CLONE_INTO_CGROUP properly") already noted that the memory use of a new
task isn't known. Drop the flush of the migration, and rebind the mm
only if the child doesn't share it.

Fixes: 65e510cd30d0 ("cgroup/cpuset: Move mpol_rebind_mm/cpuset_migrate_mm() calls inside cpuset_attach_task()")
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 kernel/cgroup/cpuset.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index aa82080dd1fa..420d519b11ae 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -364,6 +364,7 @@ static struct {
 	bool mems_updated;
 	bool task_work_queued;
 	bool many_dest_cs;	/* Have many destination cpusets */
+	bool in_fork;		/* Called from cpuset_fork() */
 	struct cpuset *old_cs;	/* Source cpuset */
 	nodemask_t nodemask_to;
 } attach_ctx;
@@ -3350,6 +3351,22 @@ static void cpuset_attach_task(struct cpuset *cs, struct task_struct *task)
 	if ((task != task->group_leader) || !attach_ctx.mems_updated)
 		return;
 
+	/*
+	 * A child created with CLONE_INTO_CGROUP hasn't run yet: its pages are
+	 * still shared with the parent (current), which stays in its cpuset.
+	 * Don't migrate them, and with CLONE_VM, don't rebind the parent's mm.
+	 */
+	if (attach_ctx.in_fork) {
+		if (task->mm != current->mm) {
+			mm = get_task_mm(task);
+			if (mm) {
+				mpol_rebind_mm(mm, &cs->effective_mems);
+				mmput(mm);
+			}
+		}
+		return;
+	}
+
 	/*
 	 * Change mm for threadgroup leader. This is expensive and may
 	 * sleep and should be moved outside migration path proper.
@@ -3877,11 +3894,9 @@ static void cpuset_fork(struct task_struct *task)
 	 * and so there shouldn't be a competing cpuset_attach() operation.
 	 */
 	attach_ctx.cpus_updated = attach_ctx.mems_updated = true;
-	attach_ctx.task_work_queued = false;
-	attach_ctx.old_cs = oldcs;
+	attach_ctx.in_fork = true;
 	cpuset_attach_task(cs, task);
-	if (attach_ctx.task_work_queued)
-		schedule_flush_migrate_mm();
+	attach_ctx.in_fork = false;
 
 	dec_attach_in_progress_locked();
 	mutex_unlock(&cpuset_mutex);
-- 
2.53.0

