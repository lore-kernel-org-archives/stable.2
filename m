Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640125;
	b=iXRr2JSGhHttq3Sx2LCrNcF5YkyxuhVNSOHggBb/7sgJWwKNhFqOLDnvrJtRlMePNI00
	 7YftKosU9LcBASzLbvRw/VfiTABzYurdd7stBYd5R7C6w+L1f+nIYrF5DTX0XjFn6OaKQ
	 asbe3TT09+dsq+b8YbveKf9nfCIJKGzyeQbMBl50mP8Zdh3PiycYC+MkRP5uFw3w9XVr8
	 pamNq2/rYjCJv5c2mnU4U8zzJFebOeejY8QIAR89pCItUVJyWDqFSWZ4rCHJnSwNKvWfR
	 MK05sVLEIqHfN+McTLa1VOUd4U1py9IPzvakE/lOdp1dN0ar6KKXwS0Rg7xUa+vhWSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640125;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=tQ5xy5/ZFdINGcuXfguXfxHMVixzyzPK32JBaGWZqjY=;
	b=GIDXnqkiH2N/DKs3XlpdYd84kmYY4M0NIIh1X317YEUzfz0aEyOBOLK2gwnSjunWqKl0
	 2lWL5HdpUBIkwQs+Av49dZszp4Q/kwxUbHaqn/4iXFvMsdsxzb3cmOTu9V9DR5ou3v8XE
	 ZoXnEYdKNN/qOcTNCoVBJlSvQVZmJDQMGeQlhm3SrcTADqTKGDRxMGKUO+9nino+83DCE
	 fQKISghde7BLSacDcSQk9EDjPsX1OnykvED3eN+hHoGn/M+F4G6NVoX+mhRIPbktofaW1
	 4HUJjxch0scMGiQyN2x3s8KTqV4Z5ITyn0g+vuoZ82kayoGsPtXco9awqQE1qCMDM9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MIPvOHYt;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lHlv99F2;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1149A606A33C;
	Mon,  7 Dec 2026 10:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1149A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MIPvOHYt;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lHlv99F2
Date: Mon, 07 Dec 2026 10:42:01 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796640123;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tQ5xy5/ZFdINGcuXfguXfxHMVixzyzPK32JBaGWZqjY=;
	b=MIPvOHYt5zzCUOIsNUwJnH4J9LHKuWNh8EaHXSNu9jSBbsljJ8vWRX/4bJ46dldF5mBZm2
	5sgByx7mUuEMGnfq/pwFfCE9NtLLN8AAI1ok+f3P1u4Z5xnBVnTzOV8cB4Kxloll3tSKP6
	TFzw4en3JlsQgGCC0N2p2lAQ4aATZ7/PjOs4w4Ofq/1ftcr9aHRXDsPwHwbg5dCxATgSM7
	Bo00OFBz/N9gJw5nzUB07A7reVZ72A4am3mNPPYQ+nEBk0OqZUXflGszb5JvQj8XdDCF0f
	UUly6qkFOyiGVMgywZFyIi26Hsydt1CzsKtU0BoAmBUHYESQ7JH0VtxaKv52/A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796640123;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tQ5xy5/ZFdINGcuXfguXfxHMVixzyzPK32JBaGWZqjY=;
	b=lHlv99F2pqx/y48t8ce5tLOdQVKYDW1z8JpSuKiNrRWNHgOdRkVFNh1G3PrONk10sYc1qf
	6G8u4yeZfQQPimCw==
From: "tip-bot2 for Juri Lelli" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: sched/core] sched/deadline: Reject SCHED_DEADLINE on exited tasks
Cc: Weiheng Qiu <weihengqiuu@gmail.com>, Juri Lelli <juri.lelli@redhat.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, stable@vger.kernel.org, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C3a0a9885dc017068281e1bea820e11970718fbb5=2E1795115?=
 =?utf-8?q?075=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3C3a0a9885dc017068281e1bea820e11970718fbb5=2E17951150?=
 =?utf-8?q?75=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179664012174.2286038.12595266507349149269.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     da6fc316d5e8a9fd90db6a6c016956f15dea389a
Gitweb:        https://git.kernel.org/tip/da6fc316d5e8a9fd90db6a6c016956f15de=
a389a
Author:        Juri Lelli <juri.lelli@redhat.com>
AuthorDate:    Thu, 19 Nov 2026 14:07:09 -05:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Mon, 07 Dec 2026 11:33:04 +01:00

sched/deadline: Reject SCHED_DEADLINE on exited tasks

sched_setattr(SCHED_DEADLINE) on a zombie task succeeds and charges
total_bw via sched_dl_overflow(), but the task has already done its
final schedule() and will never run again. Nothing releases the reserved
bandwidth. Repeating this fills total_bw to the admission cap, after
which sched_setattr(SCHED_DEADLINE) and CPU offline fail with -EBUSY.

Reject sched_setattr(SCHED_DEADLINE) on exited tasks with -ESRCH.

A task of the class that exited, switched to another policy, runs
switched_from_dl(), which decrements the count of deadline tasks of its
cpuset that cgroup_task_dead() decremented already: at 0 with a deadline
task left in it, the cpuset is skipped by the next rebuild of the root
domains' accounting, and that task's bandwidth with it. Reject that as
well. The deadline_bw_test selftest added later in this series has the
case, death_zombie_switched: on v7.4-rc1 the switch is accepted, and
the one-CPU partition root the zombie ran in admits 9 tasks of 10% after
a rebuild, with a task of 30% still in it, where 6 are due.

[mathieu: reject a task of the class leaving it too, found by the
 Sashiko AI review of the patch]

Fixes: 332ac17ef5bf ("sched/deadline: Add bandwidth management for SCHED_DEAD=
LINE tasks")
Closes: https://lore.kernel.org/all/3f6e6c87-645b-45fd-8fc6-8da5bc5b82d8@gmai=
l.com/
Reported-by: Weiheng Qiu <weihengqiuu@gmail.com>
Signed-off-by: Juri Lelli <juri.lelli@redhat.com>
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20261103-b4-sched-dl-bw-fixes-v1-4-dd761fe0=
05b4@redhat.com/
Link: https://patch.msgid.link/3a0a9885dc017068281e1bea820e11970718fbb5.17951=
15075.git.mathieu.desnoyers@efficios.com
---
 kernel/sched/syscalls.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 7c9edca..92cc2da 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -613,6 +613,19 @@ recheck:
 		goto unlock;
=20
 	/*
+	 * Reject SCHED_DEADLINE on exited tasks. A zombie will never be
+	 * scheduled again, so sched_dl_overflow() would charge total_bw
+	 * that nothing will ever release. And reject a change of policy of
+	 * one in the class: cgroup_task_dead() took it off the count of
+	 * deadline tasks of its cpuset, which switched_from_dl() would
+	 * decrement a second time.
+	 */
+	if ((dl_policy(policy) || dl_task(p)) && p->exit_state) {
+		retval =3D -ESRCH;
+		goto unlock;
+	}
+
+	/*
 	 * If not changing anything there's no need to proceed further,
 	 * but store a possible modification of reset_on_fork.
 	 */
