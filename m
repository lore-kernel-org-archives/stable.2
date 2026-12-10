Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892898;
	b=K8TWXleU9Xp45k/raDLgr7nEv7fa7L8NlmT6kOHn0jxdaKkWiEM4wzGubJ1jTLAlUdGO
	 v0R9GtBUVSKZ3Wgf+wZMqd4mQzKunU1mGTKRqYTnbnQwk9y4C9P+cqiWIkcQm4M08PZC0
	 droQ2tiJY7yAmX3Nq2W5HTfeL3jUafwdoyvsshKSY2ZeIIzra/jtU/SpYtep/CmubvqIU
	 DaGZ7tEAjHNioNqybwT+gCwEwOTo125QytqAHYSvXuSSlciw0HcWRo+j5mHKI86MG1mTq
	 EpzjODiv7n2q45W0L0b9J9tBqYgIGBamaPSD8MTxGXmmEYWnjkR2pjdMU9TDIbnjrcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892898;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=5JLBHobROaRKdhJ7uwOC5/3MtSv3Ge3VpyA/a2tTrbo=;
	b=Y/T7DHs8E5HNiDVj5ANrW01uFT5ic/OYVL6ideqAkA718Un+EDiN/Jnz+sSvWVmFSPaq
	 bw8GMxkKNu4v99cyJGASb0Jbv9RXnHfi8AvJADUZdeIKIc17JDMLgpHQ61RqLPtO9bVmJ
	 kQVhz13jPOZ4mKMIAAWJyVpelG29RbzUwgxo0HA6tdFJqAFn2flAEI0j2tOK3iGHNa6ge
	 m2WAqIr7edKMypclTR/7pdw4BedJtU6ZbulMQnPQlxcMQQ9rNou+9LkIvZd64kVtUKOsh
	 Buh2Z+98g9XZFuUfMLfjpQ7cj/QuvBMckKsLnda8UmGW+wFZhPu7+p8QbZsJtnYP2Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="E/35ENYK";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="I/Krj+VJ";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09047606C1E6;
	Thu, 10 Dec 2026 08:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09047606C1E6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=E/35ENYK;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=I/Krj+VJ
Date: Thu, 10 Dec 2026 08:54:54 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796892896;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5JLBHobROaRKdhJ7uwOC5/3MtSv3Ge3VpyA/a2tTrbo=;
	b=E/35ENYKsoMZDJPzav3yvpnPQlM+m64fii+YA2Y38JqBmbzZ43izvIsPB1bpdctJ6IMp4S
	exeguG5rEtjhipQwKdVrG7DDLLZNJ87iCQsdXIN3zRBxZwbv9GLS8HhpkAfZCsSBwU3aRU
	0scjAsjjxPjenH6QY2iQo+lJnNVwWSb5QoDXVyWkSp8qine1Xnwy3QJ/dtQrMJpSEY6Htm
	7DH0VS96iE2z5I3novQwTh61NpIT/h9UZFxbg5FgwFdgKNIpZYjzdnxoCGFHgv8kJLDk+H
	wzlukbfxfVnT18thISzHk4s9725L31oGxO+Sgbn31qBg/LeSULp6F+SvIbp4uQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796892896;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5JLBHobROaRKdhJ7uwOC5/3MtSv3Ge3VpyA/a2tTrbo=;
	b=I/Krj+VJ5P8REkGDeXosrB8XpKUTL7tLktrRGtGVSDy2Ozsih0/WHeLxtqNByv9/mhRmg2
	dzQ6cvNTSAI27JBQ==
From: "tip-bot2 for Jingyi Sun" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/urgent] perf: Avoid 32-bit truncation of pgoff_start in
 perf_mmap_aux()
Cc: Jingyi Sun <1045704958@qq.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, stable@vger.kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <tencent_40A131780634A296AB532F77305DD80A5B07@qq.com>
References: <tencent_40A131780634A296AB532F77305DD80A5B07@qq.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179689289465.2286038.11207316138524012386.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/urgent branch of tip:

Commit-ID:     c9ff120c9d6f2f38b029552bb24bd9d8158766bf
Gitweb:        https://git.kernel.org/tip/c9ff120c9d6f2f38b029552bb24bd9d8158=
766bf
Author:        Jingyi Sun <1045704958@qq.com>
AuthorDate:    Wed, 09 Dec 2026 20:56:28 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Thu, 10 Dec 2026 09:30:02 +01:00

perf: Avoid 32-bit truncation of pgoff_start in perf_mmap_aux()

In perf_mmap_aux(), `pgoff_start` is a pgoff_t (32-bit unsigned long on
32-bit architectures), while `aux_offset` is a 64-bit u64 read from
rb->user_page->aux_offset:

    if (aux_offset !=3D pgoff_start << PAGE_SHIFT)
        return -EINVAL;

On 32-bit kernels, mmap2() accepts a 32-bit page offset (up to 16 TiB
with 4 KiB pages), so `pgoff_start << PAGE_SHIFT` truncates the upper
PAGE_SHIFT bits before promoting to u64. As a result:

1. A valid AUX mapping with aux_offset >=3D 4 GiB matching vma->vm_pgoff
   is falsely rejected with -EINVAL.
2. A mismatched mapping whose vma->vm_pgoff has non-zero upper bits
   (e.g., pgoff_start =3D 0x100002 with aux_offset =3D 0x2000) wraps to
   0x2000 and bypasses the offset check.

Observed on QEMU ARM32 (multi_v7) with vma->vm_pgoff =3D 0x100002:
perf_mmap_aux() returned -EINVAL for aux_offset =3D 0x100002000 and
returned 0 for mismatched aux_offset =3D 0x2000. With the u64 cast,
ARM32 returns 0 and -EINVAL respectively, matching ARM64.

Cast `pgoff_start` to u64 before shifting by PAGE_SHIFT.

Fixes: 45bfb2e50471 ("perf: Add AUX area to ring buffer for raw data streams")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/tencent_40A131780634A296AB532F77305DD80A5B07@q=
q.com
---
 kernel/events/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 365fe0e..0adb02f 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -7418,7 +7418,7 @@ static int perf_mmap_aux(struct vm_area_struct *vma, st=
ruct perf_event *event,
 	if (aux_offset < perf_data_size(rb) + PAGE_SIZE)
 		return -EINVAL;
=20
-	if (aux_offset !=3D pgoff_start << PAGE_SHIFT)
+	if (aux_offset !=3D (u64)pgoff_start << PAGE_SHIFT)
 		return -EINVAL;
=20
 	/* already mapped with a different offset */
