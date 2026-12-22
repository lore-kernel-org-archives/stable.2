Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934957;
	b=FrYbkCZkU1Tfxh9oGVz9Cz8gOZT0sjupFCl2GX1mB/mIdaNfyqTupBvUSwsq2s2tT90p
	 WIrAW1nR6777j3F3CSfZ00fjV+yMda4MQUeGGjPMbWX2nY7H50uJycKgI335zNG5soLRN
	 tgRlcQwySqgLTtPvt7Omqs6pxsbs2WzQCtBBEuQqSBXcgi8Fw+kh8EAVrhfRuqP4clth1
	 109b4xwQqaZ65un5lpThNEiuEP4YFXqHy0aa+h1CSss4U3MI+sxo637YGFetxN8gT7XBk
	 TXzbffsr9ifMWP3rOC325E0ehvEgceyGeXDFLtCKclaj9MXe9XBgKrmyKiIlbezmXIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aMb6HbnXf8gz2+whsacISDz8AxN2rxUtZ/r2ObE7UT0=;
	b=sMElgUahE3fW7OtcOY99in8yeoUrttaA4yu89hT5VbcW3ixwYIyMoDfxOfGAU303ZAlp
	 oojHsHSvBPXZE76Jzs5LoWD+jO9sHyEfSHWcJntc3j/w5hmeDCPaRDcsAJCVmcxxRFbBh
	 +uZt7xgsf80C5wSHrWgjVrSPqzuNK+fk1TFY/IZzsnqsAHwCaKJ88c5gj9ff+kNRmqr4Z
	 URfZw46Ibz5vaAdaLH8o2wfyVel/wHNmRmVYNy3MRbHBlydgTwDr9K9/0G0qoQ1e8Wnp8
	 penopm1d7yt8BIXfJRKqK5JthmW98Mcw75tIkd5yZfqnreedx+6ctKt64Kr9wVxTt0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8E7AATN;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C9C606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 10:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2C9C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8E7AATN
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f237ff31d0so344169b3a.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 02:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934956; x=1798539756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aMb6HbnXf8gz2+whsacISDz8AxN2rxUtZ/r2ObE7UT0=;
        b=g8E7AATNu3dqpkB8bqNLelDKUgEhzc8RdINnhWhXh/JFsTrOcaUDHxjT/R575BD0in
         TSjbeOGH8izH1h2/N2kHbyA2vSmDpfUSn3BNXIfPh/dbixV9xgopWWejfW7uQlHoIw8C
         tY/uqKTOSteevf/M0ZELfXjve4ye/6GQ6KnJN02f/JeChpE+1phn5ksUlY1kvLQB+NOf
         sfG9uiKjC5mMpWMv8r//UIYj/l4MC3zXljLQjLMgQUEKtRc4OwDiA0kYwjd0h+I7eY9I
         8wf3CGs8qfgpf/oAJiVhPALTvgbjOp1VB0f4utrh9Kr+oS5KiJeX8YJHWu7nR9KmEAo6
         Rc/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934956; x=1798539756;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aMb6HbnXf8gz2+whsacISDz8AxN2rxUtZ/r2ObE7UT0=;
        b=1NJ6ClCOfwdi0qj1Uu+OV6j0RfjkaNI/xJh2WzLIIPziKf4yxcASj4VRY3kJwllgbp
         k69xCViCjyRJUlLl9wOf8DUkwl6iQY96hV5Zy2Xdp43hh9ZLvOAnwmKp4kv+HD95+3kN
         86L/DMBdujrqR/iUFJdJNXCx004O5kJD4GzeujPUsD+66C4n+NKWd5kal1baO3qU/xc1
         vIKF3a07AWhK+VpC/wc2SLzpYaLsxPeAl9/2+jwk20LdZ+3RiqcHSWU3J5hFylddtxoQ
         BQQNZiZL10Kp3SE+oX8ml74W9tQEVE2mxzQj/C3v/pWhJoT1xw+RYNZebTOfKn+Bgjoy
         i1+Q==
X-Forwarded-Encrypted: i=1; AL+hErFH0JXZrW9EvyOCtlq5ameVbCIM+ZoKiBNLXGpAZHgxEjjkfxp2lgF6a98LAP5eDoyC0QkhBWU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4wosWeNCX02xyqK8XQJk47XZfn0mOlgi16iCrWLxFe4nrmoln
	keQpy9YNn2ugZxajvwFVXgJPg7Yy52Gl/jA5r39sWk7l0bAdpsEyQktl
X-Gm-Gg: AZFdTZcGC+JXpMoNu2/A9N3NBfVPFZC9ZkUOy2rtKdX5Bj9/SM6Rz4U0Hfbf9FvNEZX
	eTluod4QKKWGT+DnoPqnc8YUO4xTWCc0UvI3c1bi4YBfvhdRajO8KibTisbZIrodP5pfg8Jlzgo
	N9lQgOaYQTGNHyDET6RTk7+SPlecyTpPIgzx3yShJ8emBwjbYn8Ov9sHcnm6fbODfdOvHWd9+QR
	JxRANnPNGiAyIBJ6NzQ2z/euy+vezVTzXwEH1mT8k45zjYJ44jY6TTZmP+FTlB50kkclRMPKtqg
	aUVRwGeQVN5xdQaQSmpfPaxSDHWA2YhO5fgcL+5qAqqI0xugZ4CIDRYJh/6xY/hfnemCWIfnDOd
	AEF9f2rZMdr3b+vsjLKmwYB3Q0szXx0/XilPRliugckv3tC8C5imNxt8ZqpV8QMs6tknpO2pC/O
	mk7bvjeCfwF/9OJMut7Nk//Hqqo9LVN/q8zoKlcF+E8tZYy605cX7fbLc0eB1Xuqjk5bJkOYuvu
	8Yju/lGfYnm+tAi7J/VTuFZjLi0kDfVn5TV6tvHrxNyxcOFrIESQHsZabGauSK1HAPIOUyKdFKH
	//pePGgs/0cF1rx7fpeWa+R0XCl6zv84bU7EBYZtJXkREBLHfOZvbKmlLns=
X-Received: by 2002:a05:6a00:138e:b0:8e0:6a84:66f0 with SMTP id d2e1a72fcca58-8f274d8977amr1361592b3a.41.1797934955628;
        Tue, 22 Dec 2026 02:22:35 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm7976620b3a.12.2026.12.22.02.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:22:35 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Gabriele Monaco <gmonaco@redhat.com>
Cc: Nam Cao <namcao@linutronix.de>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] rv: cancel HA timer after RCU grace period in da_destroy_storage()
Date: Tue, 22 Dec 2026 18:22:27 +0800
Message-Id: <20261222102227.2480342-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

In per-object RV monitors, da_destroy_storage() cancels the hybrid-automata
(HA) timer via da_monitor_reset_hook() before unlinking the entry with
hash_del_rcu() and freeing it with kfree_rcu(). Under CONFIG_PREEMPT_RCU,
the exiting task can be preempted between da_monitor_reset_hook() and
hash_del_rcu(), and even if reordered, concurrent tracepoint readers that
already looked up mon_storage under RCU before hash_del_rcu() can still
re-arm the timer via mod_timer() or hrtimer_start() after
da_monitor_reset_hook(). As a result, kfree_rcu() can free mon_storage
while its timer is still armed, leading to timer list corruption and
use-after-free (reported under CONFIG_DEBUG_OBJECTS_TIMERS as):

  [   10.928302] ODEBUG: free active (active state 0) object: 0000000082af4b76 object type: timer_list hint: ha_monitor_timer_callback+0x0/0x4e0
  [   10.928426] WARNING: lib/debugobjects.c:629 at debug_print_object+0xd6/0x120
  [   10.961700] Call Trace:
  [   10.962269]  <IRQ>
  [   10.963898]  debug_check_no_obj_freed+0x38f/0x3f0
  [   10.969212]  __rcu_free_sheaf_prepare+0x160/0x250
  [   10.972055]  rcu_free_sheaf+0x1f/0x100
  [   10.973675]  rcu_core+0x4e7/0x1390

Unlink mon_storage with hash_del_rcu() first, cancel any pending timer
with da_monitor_reset_hook() (leaving monitoring set so a subsequent
da_monitor_reset() will not skip cancelling a re-armed timer), and defer
final teardown via call_rcu() to da_free_storage_rcu(). Once the RCU
grace period elapses, no reader can look up mon_storage or re-arm the
timer; da_free_storage_rcu() then calls da_monitor_reset() and frees
mon_storage with kfree_rcu() so any in-flight timer callback completes
before the memory is freed. In da_monitor_destroy(), call rcu_barrier()
after tracepoint_synchronize_unregister() and before da_monitor_sync_hook()
so pending da_free_storage_rcu() callbacks complete before waiting for
in-flight timer callbacks.

Fixes: 4a24127bd6cb ("rv: Add support for per-object monitors in DA/HA")
Fixes: 74e17bd6fc8e ("rv: Ensure synchronous cleanup for HA monitors")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 include/rv/da_monitor.h | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/include/rv/da_monitor.h b/include/rv/da_monitor.h
index 6fc5ef8..51241f3 100644
--- a/include/rv/da_monitor.h
+++ b/include/rv/da_monitor.h
@@ -543,6 +543,15 @@ static inline monitor_target da_get_target_by_id(da_id_type id)
 	return mon_storage->target;
 }
 
+static void da_free_storage_rcu(struct rcu_head *rcu)
+{
+	struct da_monitor_storage *mon_storage;
+
+	mon_storage = container_of(rcu, struct da_monitor_storage, rcu);
+	da_monitor_reset(&mon_storage->rv.da_mon);
+	kfree_rcu(mon_storage, rcu);
+}
+
 /*
  * da_destroy_storage - destroy the per-object storage
  *
@@ -562,9 +571,9 @@ static inline void da_destroy_storage(da_id_type id)
 
 	if (!mon_storage)
 		return;
-	da_monitor_reset_hook(&mon_storage->rv.da_mon);
 	hash_del_rcu(&mon_storage->node);
-	kfree_rcu(mon_storage, rcu);
+	da_monitor_reset_hook(&mon_storage->rv.da_mon);
+	call_rcu(&mon_storage->rcu, da_free_storage_rcu);
 }
 
 static void __da_monitor_reset_all(void (*reset)(struct da_monitor *))
@@ -600,6 +609,7 @@ static inline void da_monitor_destroy(void)
 	int bkt;
 
 	tracepoint_synchronize_unregister();
+	rcu_barrier();
 	da_monitor_reset_all();
 	da_monitor_sync_hook();
 	/*
-- 
2.34.1


