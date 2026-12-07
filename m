Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649760;
	b=qZTnGviV8LxU1VG6cOed7bl5tutgYNpF9TJ+K5oj6UXouTGxiIu09ktUcIzNhTClALbM
	 vDTlMJ+uwIE9zJ2t6c1KUSzNJFwyQpjl5XVHkNUPlJmkKHWrFjLvEu75tBkf3btTro+Zo
	 3OjydeVmNCQK71A2N1n92qBIHyarBnDp9u9KMkexWexMt+lAfP3Y6tLSmNyUteFBa/xls
	 laW57dUzkbMdyUSf2PJalfUNaUH/T16YPP4AZrNYVpMmfKaBTgFNuXzbnkW45sQ5u1AcL
	 LkoX0cH6csfj0okspVy4amiq35zIzDKr/ZW0+etAOxHJ4XcB/XqPoze7W2JyCzYOe+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649760;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=q5dbbHTfcCPYqmaB7BlpH2gV2gmw451UkkGq3Ete+tk=;
	b=co4YjHPO3KkPD5x15al7SCcOYNXZsZifaI6FDu6Ugs+GL1pJfzgkkOdPGE8700kyODUs
	 ABnY6Fs3Qtfx4K0uLWIH4lmKRkBQ3yuZ3QHP4VynM9d3behJz3JNELPH0b33BjcFrMigu
	 Zk6IlyQVJf4XFg4bOWB/yhMjd6Uk0rTbQd37Nss+/YM2nDR36qnKJtXB1RFBtr1ORvULd
	 I7EL5Sre9E2eUswGl8J88itHrr46YPGbjPdYFAIziK8hwG9utz2cFpeePBS8Lf/N8Av3l
	 E8gJuzzSRC4Z3v2gD8Da4Ye/2tD3yFLgUWpwP8aUY2qnm55oVZ3/OURmyMP3bhssfeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pfu8KxxD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CEF4606A692
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:22:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pfu8KxxD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC1521F00936;
	Mon,  7 Dec 2026 13:22:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649760;
	bh=q5dbbHTfcCPYqmaB7BlpH2gV2gmw451UkkGq3Ete+tk=;
	h=Subject:To:Cc:From:Date;
	b=Pfu8KxxDwrYwPQT1HHmIAD2M+meTa0x3nQLyGqFTWRJubYCGHRaXGHK3oP6GD1y/2
	 dUKJFbB3ehnc35I/cJEHekhuO0+AGUQ3WiRrkz8WmCuQCld/5IRSYE4e0EWfIP3mG3
	 nu2rF/8IWEW7bTCS0YY8iLq+E1Fm1dI3HFInFNx4=
Subject: FAILED: patch "[PATCH] mm/migrate_device: fix ksmd oops on a migrated KSM page" failed to apply to 6.1-stable tree
To: mason@kernel.org,apopple@nvidia.com,balbirs@nvidia.com,chris@chrisdown.name,david@kernel.org,gourry@gourry.net,ljs@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:22:29 +0900
Message-ID: <2026120729-stump-graves-060c@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 0f41c57aae7fb679e77e8a36f22acc34bc097fe8
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120729-stump-graves-060c@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 0f41c57aae7fb679e77e8a36f22acc34bc097fe8 Mon Sep 17 00:00:00 2001
From: Chris Mason <mason@kernel.org>
Date: Fri, 13 Nov 2026 21:45:26 +0000
Subject: [PATCH] mm/migrate_device: fix ksmd oops on a migrated KSM page

After a KSM page is migrated to device private memory, ksmd can oops,
and KSM then stops until reboot. A process that maps the page can also
loop in page faults when it next accesses the page.

The problem arises because KSM doesn't know not to try to look at device
private memory that does not exist in the direct map.

In addition, ksmd skips all device pages when it scans, so it drops its
rmap of a KSM page which was migrated to device private or device
coherent memory.

Disallow migrating a KSM page to either by explicitly testing for this
in __migrate_device_pages().

Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ ljs: tweak commit message, comment, also refuse device coherent ]
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Acked-by: Balbir Singh <balbirs@nvidia.com>
Reviewed-by: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261113-mason-migrate-et-al-fixes-v2-8-50a2ed382b61@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index 45e571dbfb4c..141d60d27e90 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -1207,6 +1207,11 @@ static void __migrate_device_pages(unsigned long *src_pfns,
 
 		if (folio_is_device_private(newfolio) ||
 		    folio_is_device_coherent(newfolio)) {
+			/* KSM does not scan or track device pages. */
+			if (folio_test_ksm(folio)) {
+				src_pfns[i] &= ~MIGRATE_PFN_MIGRATE;
+				goto next;
+			}
 			if (mapping) {
 				/*
 				 * For now only support anonymous memory migrating to

