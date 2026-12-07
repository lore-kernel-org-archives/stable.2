Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649751;
	b=BzN/UfwHX4qlXhvH9hsujWttqNERk59bgdsELvr3O6WyCU8eEVUvzgm7dj6Gknn+8j9e
	 ihiy+9srW3lNBL0xEUnqBRvaDQ/r7qPg9OklZ06h2Rr6vSrfbx2JwTVSO94Q959tySXQR
	 K/n9SME8VJ0aOUctiJpMH9HiXSB/3yf0X0yM69CtaxYVuM12FSzKe93yrxLzUP+wirBEw
	 RQbIUZF4AiJ94g5Wvv9HCQ9HIypsEUDbicCSY5yDv2BDEs9tjS+ketaVb8e8lvf6igK0K
	 v2HZvnhe9A/5PfJRdDGR7K1TX4aNUGIBtb71MFqelumug0s7tHKqW8nwXrvwM7MdpwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649751;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uYSsQqwhemH06fv1EnRgxtYK0pT6bmIhverljnXKemM=;
	b=c2HRpeUy0p6xZrc4EnSJxa26cHRUjegQHrV7+zHIKjTC3/qiUhzi6NS4Y0bUi0oavNDN
	 s8Wbj5HHEKUPDsYmd0xVSJQf7hk4L/pYkTckBNLIyHoTJdXuFwrGmLhr2esPhYW9X1yTt
	 FAROXXp7JWRV22+a7BA1pPcunPc5P8APreQ8ARs9P0F8YilEAhWzW1xMkxYHkZIwP6EAc
	 bsRLmjabjQ9A3TJ3dBwQTblU0cLn8JcNNsJB4E5WeFRnPrKkn1yZykAmOYsv/w+bWTZG0
	 oOLIzfsCNFJP2zzM7BZvtq2C+0YexeDsoMEYJGNvj7xLQmb+znhG6GjR7e+TNP+z3/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fOcammot;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C644F606A689
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fOcammot
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5B351F00936;
	Mon,  7 Dec 2026 13:22:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649751;
	bh=uYSsQqwhemH06fv1EnRgxtYK0pT6bmIhverljnXKemM=;
	h=Subject:To:Cc:From:Date;
	b=fOcammotF8lACW/Yit3bfnY8wiTMIEStRAT5X1L62ncgHkxXt2Q+kDU3H3BgHaiG3
	 0yNg7o4p7pnG86WhVQP7TA4epM3Mi+ZXO3AXbAftmLK2xtwsy7BV8gR+LrRPgwvRgH
	 EvCuKaAVCv4WWYp4GU8t4YFD/hrXWh/ig/LK6QPk=
Subject: FAILED: patch "[PATCH] mm/migrate_device: fix ksmd oops on a migrated KSM page" failed to apply to 6.6-stable tree
To: mason@kernel.org,apopple@nvidia.com,balbirs@nvidia.com,chris@chrisdown.name,david@kernel.org,gourry@gourry.net,ljs@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:22:29 +0900
Message-ID: <2026120729-simple-heave-3d4c@gregkh>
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
git cherry-pick -x 0f41c57aae7fb679e77e8a36f22acc34bc097fe8
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120729-simple-heave-3d4c@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

