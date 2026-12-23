Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016657;
	b=jhexsQ6obbdoCL0hqqaDTyW4embEZ/sOcEa4sMBDhtC9H7GUGz8/Ndxk/1UzFms2+CdE
	 mTFJMNTirwgc567cz8WCOsiuVvevZsH4fkUPj6I/zYVBbyr5Bh5Yyl2NW6g70JmCaBgCM
	 xlqbwNhe+lZS9SOanB7gDYZ3d96vU4lYflbtdvCoS8Q+ERqwn/hA8+alRQtgSf/svPxXP
	 5ll2ruBwTECcxUs7DrKdWlPMGfC4So6qeqD5uqFtiif0LzKVqSBoXcI+y8dcC7aTKR1zw
	 FRK/YRvpxlKXvXlSZH9IfCt5c3tPAOMB/iGGMheqc557LosCzV1NCg5zl34vgAp/GxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016657;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=AvAtJdaRL93INStRgk7o1d1MiNwneNUoNeMOYIgokno=;
	b=ELi/+9hjNTBxtcqhklwMTP0DLsQxSt+7j6BJr5cam5RoKeYTuqQrE6Hkcez8tNK6bToA
	 SBTSegWN68UF60NfWPSMQqD6waZsCdA0yiRfHuyyl5oOcWyno4y+8chgHddPOXJKGu1gm
	 Pqk7u5nEm9giW/jH6nVtoTZq+84jy6fMXl3BsnpxWwPg1F9KXaM5OQHVtP+StiMJIk6MB
	 m9XX6RVnum5PNWKVQMt4cL26/PeFIE6WOGgeHpFYCT2gfgJ9lZJKMz6fTjWv/EYyhGp2y
	 iVH/+erXY86sswkmbURhlgHIGfUn0Sc0G9HllPfHhIJcvKpBVIxbsGRzbxufrM+3VAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=1HpwoCBG;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C3CA606A31A;
	Wed, 23 Dec 2026 09:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C3CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=1HpwoCBG
Received: from mxct.zte.com.cn (unknown [192.168.251.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jvQzM5Nhgz8Xrrg;
	Wed, 23 Dec 2026 17:04:15 +0800 (CST)
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jvQzF47Nlz4xNtR;
	Wed, 23 Dec 2026 17:04:09 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798016649;
	bh=Z8YDcudUKjnSDO8XUmFLlENWjO/S3N5yEdbSdpv0SV8=;
	h=Date:From:To:Cc:Subject;
	b=1HpwoCBGMXNsWzWA2EUMgo/kKRH3fYaqRLMISMDCP9wYMctvV9BvGPrjw5b3oxW3T
	 S3BmJNGOKLfiXjChERLnCCr21w32TO5smWxBnAgdNC+NkG5Zt7hWYGZJbT4/7S4PdM
	 PcuFdCooXI+wdw5K9sjIuvNeKamvBhO/YVIiFp6/xPwcgA4+qUTuUtUDOYmz8sjYvT
	 6KGO4soe4Hk36LOVF2VjpeeKVWe6uyjXnw4vBamWCe3NhOr4ABGuhvR/LJ4VUk7FH9
	 dFULturoCeI57MHM5xX/GPSW9AN0gcuPuF9uQ9IF7BwDOHt4b4n6CvIznLuQ/7TtL1
	 /XiX++1Ov2HSA==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl1.zte.com.cn with SMTP id 6BN947rn029214;
	Wed, 23 Dec 2026 17:04:07 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 23 Dec 2026 17:04:09 +0800 (CST)
X-Zmail-TransId: 2afc6b2b8e897d9-747dd
X-Mailer: Zmail v1.0
Message-ID: <20261223170409914RGKb6BdVwpLfnSn8Ld5P4@zte.com.cn>
Date: Wed, 23 Dec 2026 17:04:09 +0800 (CST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIXSBudm1lOiByZWplY3QgYW4gaW52YWxpZCBOU0lEIGluIHRoZSBhY3RpdmUgbmFtZXNwYWNlIGxpc3Q=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BN947rn029214
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 192.168.251.13 unknown Wed, 23 Dec 2026 17:04:15 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2B8E8F.000/4jvQzM5Nhgz8Xrrg

From: Shao Mingyin <shao.mingyin@zte.com.cn>

nvme_scan_ns_list() trusts the NSID list returned by the target.  The
list is only required to be ascending, and the driver assumes it while
using each entry as the cursor for the next Identify:

	if (prev + 1 < nsid)
		nvme_remove_nsid_range(ctrl, prev, nsid);
	prev = max(prev + 1, nsid);

A target that reports 0xffffffff pins prev at 0xffffffff: prev + 1
wraps to 0, the range removal is skipped and the next Identify is
issued with the same NSID, so the loop never ends.  The first entry
also removes every namespace, and the scan holds ctrl->scan_lock for as
long as the loop runs, which blocks commands that need the lock and
makes controller teardown hang in flush_work(&ctrl->scan_work).

Reject the list as soon as an entry is not strictly greater than the
previous one, and never accept the broadcast NSID.  A conforming target
returns an ascending list of real NSIDs, so nothing changes for it.
Rejecting the list still runs the trailing stale-namespace removal, so
namespaces above the last valid NSID are not left behind.

Fixes: 4ed7f3d7d435 ("nvme: remove stale namespaces by NSID range during scan")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on 7.4.0-rc5-next-20261130 (QEMU/TCG guest) with an nvmet-loop
target whose Identify Namespace List handler returns NVME_NSID_ALL for
every entry.

The guest connects and counts the Identify commands issued within 3
seconds and the number of invalid NSIDs it reported:

  unpatched                            patched
  identify_calls=2 invalid_nsid=0      identify_calls=1 invalid_nsid=1

The unpatched host never rejects the list and keeps issuing Identify
with min_nsid=0xffffffff; the patched host stops at the first entry.
The invalid list is injected by a test-only hook; a controller returning
it is not expected in practice, but the list is not validated today.
---
 drivers/nvme/host/core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index cb2773773398..549be0d880d3 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -4684,6 +4684,12 @@ static int nvme_scan_ns_list(struct nvme_ctrl *ctrl)
 
 			if (!nsid)	/* end of the list? */
 				goto out;
+			if (nsid == NVME_NSID_ALL || nsid <= prev) {
+				dev_err(ctrl->device,
+					"invalid NSID %#x in NS list\n", nsid);
+				ret = -EINVAL;
+				goto out;
+			}
 			async_schedule_domain(nvme_scan_ns_async, &scan_info,
 						&domain);
 			if (prev + 1 < nsid)

-- 
2.34.1
