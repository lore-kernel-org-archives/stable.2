Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640136;
	b=XNptUaA7/L2VL7AYUCwaZVmcXvmB7GXmZddw18kPz99wl61UIW50SwOMOL0wIjtt5ExE
	 M61ZsbYd8WzuWyekazTQbPJw4022YXuVCiOy8moD4hX2dYswROWsBWA7mJqrvpDPBrE+A
	 qXhRER1BXFX9WtQXUJkAKUAbqGQUziSKeJ32f0P/0/2pSjwLTuQCWRX+vc0M8gD3MbGRB
	 sqmOmCnjqjgC6qLPYnDwn5aAZ+OgyQnuVRoFvVlW01luULij7P1GVnKEkrf4ETgumaL2z
	 I5iKjeWquMEnUl8AG7yVK32CZFHWqLxyGCqfGDHiGjHMV5H+I2asAudBltZcnjV5HNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640136;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=1pNcgWjtBG0s9pPnwArGJs1EEzK0ZUqWMP1oTBsgkwE=;
	b=OjccirOoduhjm4/atTY24vmhzphopuF5zwKiljo7TNBpAqXfrHGybxGzWojJJTJuqK4e
	 FU/9GupfVEsjXRcAe6hY7tFLQ8OiTdxtfyhR1pGAaSj4+sPfdJzaGs4tfstcfITMF9BAm
	 62uqdPQ2vA9B66gywOYScNlNDOeTfKdAQJm5YJ/IpNFeOl+XDIZKmOmHySnJ/teZhzMLe
	 MO7eoeJoNyEliEasWOXujOCjSXFKPaIZxS7MgMud9ABJ5eGVR4FkHUUQX6ZZY+af1y35P
	 rPoBgh+jQKQmi+wT9HuznlzldPZMeRtKjqLEvHBD9GgW9NXxIhAOFlqPhVrU2Mzxqnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nNXze6K9;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=FTOY7z7v;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B557606A6A9;
	Mon,  7 Dec 2026 10:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B557606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nNXze6K9;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=FTOY7z7v
Date: Mon, 07 Dec 2026 10:42:12 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796640133;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1pNcgWjtBG0s9pPnwArGJs1EEzK0ZUqWMP1oTBsgkwE=;
	b=nNXze6K9G4envyAmWkSbRKCnfUfOoX1bwjFeooGcR0Eop9JDZje2szxPi+v7PhMfUoBRes
	QCHoA19Lcqef7/maPLuaUtWJlvSpwzyXQuqfyxrNm41GT3r35ur5CVCM9kLHKn5ANwWzqr
	PF3lZxU1H1OVwyibvBm8K9WkKiyUwKjoPmnjfqi1YPEFZ3knkBSV8uOl10a4uJZE50s089
	Oq40WFukhC559nBETNk8pKxLDMWlrmPE1ETX+HZJDkEHWXN9a6OVPQg/I1iEdAhwTsxFAs
	y063zYNvpBvGD7ByNi9K/F86RiTIlgaan9W1zb4b/wYMmrDl3ky4dvksSkOmkw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796640133;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1pNcgWjtBG0s9pPnwArGJs1EEzK0ZUqWMP1oTBsgkwE=;
	b=FTOY7z7vqDXed59aetVhtVOX/qvSJK0ya3YDW1lVEtsYANvzn1urxlA2Mdl2M81iEaleYv
	PnX4zdROnXf73NBA==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/core] sched/deadline: Refuse dl_server debugfs writes
 while the rq is offline
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, Juri Lelli <juri.lelli@redhat.com>,
 stable@vger.kernel.org, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C30870826885d7aa42b641d23701066e03b1a2b9b=2E1795115?=
 =?utf-8?q?075=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3C30870826885d7aa42b641d23701066e03b1a2b9b=2E17951150?=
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
Message-ID: <179664013234.2286038.2854942620624912076.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     0640c3fd65dec557d9c68102939f25030780e7c3
Gitweb:        https://git.kernel.org/tip/0640c3fd65dec557d9c68102939f2503078=
0e7c3
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Thu, 19 Nov 2026 14:07:02 -05:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Mon, 07 Dec 2026 11:32:12 +01:00

sched/deadline: Refuse dl_server debugfs writes while the rq is offline

Commit 4043f5498416 ("sched/deadline: Reject debugfs dl_server writes
for offline CPUs") refuses a write to a dl_server's runtime or period
on an offline CPU. Its message says that such a write has no meaningful
semantics.

It tests cpu_online(). But during hotplug the CPU is still online while
it sits in the default root domain. This lasts from the rebuild in
sched_cpu_deactivate() to the offline, and from the online to
sched_cpu_activate(). That root domain does not count the server's
bandwidth. A write in the window still goes through admission. With
admission control off, it changes total_bw there. On v7.4-rc2, a write
of the current value divides by zero in that window. The previous patch
removes the division, not the write.

Fix this by testing rq->online instead. It is set under the runqueue
lock when the CPU joins a root domain that counts it, after
cpu_active() is set. Test cpu_active() too. On the way down, it is
cleared before rq->online.

A write now fails with EBUSY while the CPU goes offline or comes
online, as a write on an offline CPU already does. Writes at any other
time are unchanged.

Applied without the previous patch, this patch alone also stops the
oops. The reproducer survives 20 rounds with no warning, in 3 VMs of 3.

Fixes: d741f297bcea ("sched/fair: Fair server interface")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/30870826885d7aa42b641d23701066e03b1a2b9b.17951=
15075.git.mathieu.desnoyers@efficios.com
---
 kernel/sched/debug.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/debug.c b/kernel/sched/debug.c
index 869bea8..f3dbc22 100644
--- a/kernel/sched/debug.c
+++ b/kernel/sched/debug.c
@@ -400,7 +400,16 @@ static ssize_t sched_server_write_common(struct file *fi=
lp, const char __user *u
 			return  -EINVAL;
 		}
=20
-		if (!cpu_online(cpu_of(rq)))
+		/*
+		 * Refuse the write while the runqueue is offline. This
+		 * includes the windows where the CPU goes offline or comes
+		 * online. The root domain then does not count the server's
+		 * bandwidth, and may have no active CPU. rq->online is set
+		 * under this lock when the CPU joins a root domain that
+		 * counts it. cpu_active() is set before that. On the way
+		 * down, cpu_active() is cleared first.
+		 */
+		if (!rq->online || !cpu_active(cpu_of(rq)))
 			return -EBUSY;
=20
 		update_rq_clock(rq);
