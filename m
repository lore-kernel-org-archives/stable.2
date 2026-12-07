Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652970;
	b=z+Mnp1VWfRpK7hufDEJOTzkn9HGIwGXXdA1v3t6C6z1fUQwdagad+8FJE+X4OxNY3adN
	 300HJLhi8JgwHPlDxITgAhFJoMyd5/DcDfOOaLwBPAL26vJ5wVybePERwxWzMnuhZnfGt
	 0107LmY3viQqwAuKptXatd/E9PbUhNhbj7p/SbiXyAuNibs8X3cqD2qIMWD/tGqHm6BxJ
	 cQoKyZNJwYOQjX8xjA3JWERr1qmNYgsHJgaEv7HclsTUGLKoF+DjvCSsi4bhQwIwGoBC/
	 yPJeSen9F2Mr6KfHzB5Kmwavrks7lUNT/BbRWcdNufm1q5QkjVpf8mSH+caSl2NM4+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652970;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=N13+hlYCQc8ZvhwhccWCYIyKtymEwZCR8GzgFsVtjvo=;
	b=42BJlN3EaobiHtij3mEhw5o4HNhiqeXD2ODHtfV1VsgoNKeTbTnJlnvyCjOLlMUgoPj1
	 N3cuxphWhnaIsK6RsAliU7F1jwpcXH9nJWClmMg89jvk+EmWKZU1DOK7mRPHCRMq1ZTC0
	 qd00KJiB2LtsAdetLWOXRdPvyaVLSFHO587MMfo2jqvORBTfgg4H7ExyPhDs/uBaDXFn7
	 gRPPfsm3jv4GGbbBoSDWhuhWLV1TrOrJPRR4PjIGiofx1LaczHGGfHEtYwek6KpoQgirh
	 eSkMtwKUdH+EYaKvwVhI2PWWQNLPqkUZGBAbuTh5xd/JRhH+C9H2EzyrvPDzLtRxgfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nwRqJbWy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E643606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 14:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nwRqJbWy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47AC31F00A13;
	Mon,  7 Dec 2026 14:16:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796652969;
	bh=N13+hlYCQc8ZvhwhccWCYIyKtymEwZCR8GzgFsVtjvo=;
	h=Subject:To:Cc:From:Date;
	b=nwRqJbWyGXh12FDToohCyhTLZ5SZJ28/liKbv+GOcuVAwM9E1WD79452alMJK5e9R
	 BE7/uhcTPIT81D4ECxCSBnaetEyuXoto3s26VBDktKR+tcZws7o5B4xBXNoNzagcj9
	 xDyvnXuajmhPKRFF7K1tXM7dvCfdzFc9VqS5cVlk=
Subject: FAILED: patch "[PATCH] mm/migrate_device: fix ksmd oops on a migrated KSM page" failed to apply to 6.18-stable tree
To: mason@kernel.org,apopple@nvidia.com,balbirs@nvidia.com,chris@chrisdown.name,david@kernel.org,gourry@gourry.net,ljs@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 23:16:06 +0900
Message-ID: <2026120706-ooze-mutual-b0fe@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 0f41c57aae7fb679e77e8a36f22acc34bc097fe8
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120706-ooze-mutual-b0fe@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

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

