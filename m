Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340415;
	b=x6ujtSJWp0W2fUtrPYfcip16jG+5oaDaA1JFMqibaQxoPriQoqmc0aOCHb3FkzMyS4SC
	 n3jJI4AZFy1vz/fufWESxw9HoMieZTfcQmcgqZ2MkccWHHIlBGIBt93wNLSvnm0XHDHJu
	 w6C0dJ5n82TZk847UXe3rCUEJ4FId2jgw5qPJwj4IcbhhlKaftaBbrXjPvM2CsYhfnAPH
	 r1wXzQ5jfZ0U3pYf20t7HWWEtnQIuKeq7M0b5Ccajou4TRChtsMDhF8d3GxQsZxf2Ewhy
	 Ug0ulgE3pJC9sTxrkC2/WmkJcC+TRBbOqDy8tMAZj2a7JFHeU3UB14DTWdynL6J5bIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340415;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OiRTMvzln15WCpcaVPA0hzLaeNRG2IGMzQULR6s70TE=;
	b=lIDfRJCSXQ6TIwUOsdWsQ9bpeCTzLdD1MyIN+RDnXe+b4/O0ib19IL7E62H93DWRaP7p
	 sD76uRcWBbyaTKe2cp6ekwleRtJKsOyl6enIg+0US1kAogAzlKgU/rQZLOCkimA3voYJq
	 gzHoU5DU9EpNb+FwGnXEqc7eF8CJBOQrrnBilY8uVd7jChPmFhUFlSQvBMBYlXFyN7mG4
	 Winrk3YAdIwCL6Ju6/nj4eA182ctznbobYd4BuLJHJ+kg/sS1YXH6iiuHtawPZ9QPlwNm
	 XPjorAT7610eLU0EtJ+JL6b1K6dm3Wh9Qy+cl1kpx/Fm6qlwOr5dHZBAaiPKubzEucw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ko3RNsXn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F82D606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ko3RNsXn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A67A1F00936;
	Tue, 15 Dec 2026 13:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340415;
	bh=OiRTMvzln15WCpcaVPA0hzLaeNRG2IGMzQULR6s70TE=;
	h=Subject:To:Cc:From:Date;
	b=Ko3RNsXnTpsSpS1eQ+eF+ICEeqib5bhHKMYD4TpZaRoVMmDELO3JtS9+cjEUZ5CtX
	 g4WqqMvevSEpIJTrEZzQiysjrqMVDcKlEv+z3Q/9lbEKyWk0+QFGB0Vm52k9zJLNfB
	 /ph5W+3KjuPfKMZhyH/DWhvnNx+f5pEunQH4GcJY=
Subject: FAILED: patch "[PATCH] mm/swapfile: really fix integer overflow in swap_show() and" failed to apply to 6.6-stable tree
To: oleksandr@natalenko.name,akpm@linux-foundation.org,aquini@redhat.com,baohua@kernel.org,baoquan.he@linux.dev,chrisl@kernel.org,kasong@tencent.com,nphamcs@gmail.com,shikemeng@huaweicloud.com,stable@vger.kernel.org,youngjun.park@lge.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:07:18 +0100
Message-ID: <2026121518-scrabble-wispy-37d4@gregkh>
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
git cherry-pick -x 190936e7a5da594ffcc3bee75eabb586a3866443
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121518-scrabble-wispy-37d4@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 190936e7a5da594ffcc3bee75eabb586a3866443 Mon Sep 17 00:00:00 2001
From: Oleksandr Natalenko <oleksandr@natalenko.name>
Date: Wed, 18 Nov 2026 12:26:10 +0100
Subject: [PATCH] mm/swapfile: really fix integer overflow in swap_show() and
 swapon()

One of the enterprise customers uses 6 TiB of swap, and the values
reported in /proc/swaps as well as in dmesg are still not correct.

Cast si->pages to long explicitly so that the bitshift in K() doesn't
truncate the value to 32 bits.

Also do the same in swapon() for the same reason.

Link: https://patch.msgid.link/20261118112610.122799-1-oleksandr@natalenko.name
Fixes: 642929a2ded0 ("mm/swapfile: fix an integer overflow in swap_show()")
Signed-off-by: Oleksandr Natalenko <oleksandr@natalenko.name>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Nhat Pham <nphamcs@gmail.com>
Reviewed-by: Youngjun Park <youngjun.park@lge.com>
Cc: Rafael Aquini <aquini@redhat.com>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Kemeng Shi <shikemeng@huaweicloud.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Barry Song <baohua@kernel.org>
Cc: <stable@vger.kernel.org>

 mm/swapfile.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 4451f178ce39..226230dda0aa 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -3452,7 +3452,7 @@ static int swap_show(struct seq_file *swap, void *v)
 		return 0;
 	}
 
-	bytes = K(si->pages);
+	bytes = K((unsigned long)si->pages);
 	inuse = K(swap_usage_in_pages(si));
 
 	file = si->swap_file;
@@ -3968,8 +3968,8 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 	/* Sets SWP_WRITEOK, resurrect the percpu ref, expose the swap device */
 	enable_swap_info(si);
 
-	pr_info("Adding %uk swap on %s.  Priority:%d extents:%d across:%lluk %s%s%s%s\n",
-		K(si->pages), name->name, si->prio, nr_extents,
+	pr_info("Adding %luk swap on %s.  Priority:%d extents:%d across:%lluk %s%s%s%s\n",
+		K((unsigned long)si->pages), name->name, si->prio, nr_extents,
 		K((unsigned long long)span),
 		(si->flags & SWP_SOLIDSTATE) ? "SS" : "",
 		(si->flags & SWP_DISCARDABLE) ? "D" : "",

