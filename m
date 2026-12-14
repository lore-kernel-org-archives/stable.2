Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236195;
	b=u77MpZx0Zwx6vgkVbik9Lb9Hy1LaWAuuKwp9DtleikSU0enYqVlM//mSuZh786unCnzY
	 WL2XTnem4HcZF3t+naBkDdyWlb9sndfKGNQCLM7WM0qSbX1tMl+DMYQ1wUApuWBhVnN16
	 yjKLEZbnkUXW3Y1YX8CYVsCkA/jo1NrF99EA3O5SHyvyohZhEQHdt6KRspU9Ct4H+d1mU
	 9ZVHe5Frq8Fx5wP+zq0WWQPy4nyVPqe/Cym+ZjKxwfjyNLT3nsMUV5TAcNJrzw7HwCf47
	 ZJCNzJt3YF9Ka5PkyGbPtF+7L26ImMnb2YLjO+P+mHng2/PsmNPlhieWZ/bbWnagWQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236195;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=K3oeMewHqHzmhll+8st+uPK5D8Qgnoj22B51R4jO+wo=;
	b=knVwtu6bq5sCR8ad5EROb/rIpRwGOqcRK7dtCjATSyU4+Y/jEteupJoWYEBm9BAYHc6y
	 4f5poRqHBHVLboCEM4KsBA5dld84H4PzRYmU8Czy6MQzXxWAS0v4igFbTPuF3EQq1NOFT
	 onCI5M/VjQPxCAbtPuN45144OxNqItNksQqa+LGoSjEr3nbijoAvwPpykGVFJwb97oyJR
	 Lj/lElaYfB0Q5j3kFO27jxtfd3ZWnhY/IzJrtAv7SBkGRnLFnjJWhCnvfj0EXQlT0VF4u
	 5l49A0q40thL2sYjSGzdCbmX0Sk+XsfKdxzuWd4Annj4Wuex2BbPllN6uDvw8BAu/uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q8gD68tW;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2EEF606A31D;
	Mon, 14 Dec 2026 08:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2EEF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q8gD68tW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797236195; x=1828772195;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:to:cc;
  bh=K3oeMewHqHzmhll+8st+uPK5D8Qgnoj22B51R4jO+wo=;
  b=Q8gD68tWENtVtp1U4vrKzMYMPBeVY1Yz2KfG3JNNwUrFuYzMpmi/br24
   9Adlnbug4aRKu2tAVkbAEnEgwBn5ktcRvd5nUlEADT5zASPVWbEmHChTo
   X/F81G5UEGA2b3fmnoE610zUH6uXJ4RJWkEp+7noSxY5prHdIk0UQa2cv
   HO/2OiPdbLmVnJvSelcGUI6Lz903qJIoo44VLrOXlb9ANI2bDL5t+UDBH
   yMV7LHi3rniKRNBwi3JbvXSnLMWLwYkXb3avHrdd3B/PMRuZ6s/futM0c
   qLH4OTyGYvvHIfNS3aXwJYFTD1Eg7vf7GpI3kFC2raCl3Eg2B4/2RgNeI
   Q==;
X-CSE-ConnectionGUID: Uql0LyueTzKXiE16HNftpw==
X-CSE-MsgGUID: 7rGFzElxQ8aWFGg6Cm4H0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6282250"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6282250"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 00:16:30 -0800
X-CSE-ConnectionGUID: M2ENkYzoTBuYPzyQEhakow==
X-CSE-MsgGUID: t6e4VaDPRzOXbKTVJHMmfg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16575214"
Received: from sannilnx-dsk.jer.intel.com (HELO [127.0.1.1]) ([10.12.231.107])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 00:16:26 -0800
From: Alexander Usyskin <alexander.usyskin@intel.com>
Date: Mon, 14 Dec 2026 10:16:07 +0200
Subject: [PATCH char-misc] issei: kobject_del() firmware client dirs
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-issei_kobj_del-v1-1-00c87495935d@intel.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MSwqAMAwA0atI1hZsLC68iohom2r804AI0rtbX
 b7FzANCgUmgzh4IdLHwsSfoPAM79ftIil0yYIGVRm0UixB3yzHMnaNVkS1K59GgNwZSdAbyfP/
 D5jsEtbFYaGN8AYDZ4xBrAAAA
X-Change-ID: 20261214-issei_kobj_del-ec03df242f44
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Vitaly Lubart <lubvital@gmail.com>, 
 Karol Wachowski <karol.wachowski@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, Baoli Zhang <baoli.zhang@linux.intel.com>, 
 stable@vger.kernel.org, Alexander Usyskin <alexander.usyskin@intel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797236186; l=1922;
 i=alexander.usyskin@intel.com; s=20260315; h=from:subject:message-id;
 bh=NMmfm6qNkAwSwDVjZTGLdL09U1eS7w4Ef91qUuJsOKo=;
 b=Ayn1raO7AYgf7Hsh/RgiA7UM396hcz9clhE6Tmo69wjvxHpu+Ks1av6+fvuLTk0x+0YkDNVpG
 hfgSAGajE39CEET/ZiCzHaIl2869zSngDQVma4kgK/1Ge7JxWJv8NPV
X-Developer-Key: i=alexander.usyskin@intel.com; a=ed25519;
 pk=X+qoF/nFCdDOV04IForWSxnkyoCAbUE10egZi6PSfcU=

From: Baoli Zhang <baoli.zhang@linux.intel.com>

On a kernel with CONFIG_DEBUG_KOBJECT_RELEASE enabled, we hit scenarios
in testing where the fw_clients/<id> directories failed to be created
when the firmware clients were enumerated again after a link reset.

The cause is that __issei_fw_cl_remove() drops the client with
kobject_put() only, so its directory is removed only when the kobject is
released. CONFIG_DEBUG_KOBJECT_RELEASE delays the release by a few
seconds, the old directory stays around, and the new client with the
same id clashes with it: kobject_init_and_add() fails with -EEXIST.
Without the debug option the put drops the last reference, since all
host clients are disconnected before the firmware clients are removed.

Fix this by adding the missing kobject_del() call before kobject_put().

Cc: stable@vger.kernel.org
Fixes: 2207e8d48088 ("issei: add firmware and host clients implementation, finish character device")
Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
Signed-off-by: Alexander Usyskin <alexander.usyskin@intel.com>
---
 drivers/misc/issei/fw_client.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/misc/issei/fw_client.c b/drivers/misc/issei/fw_client.c
index b8e48dbf1c9c..75eb75ed8887 100644
--- a/drivers/misc/issei/fw_client.c
+++ b/drivers/misc/issei/fw_client.c
@@ -165,6 +165,11 @@ static void __issei_fw_cl_remove(struct issei_device *idev, struct issei_fw_clie
 	dev_dbg(&idev->dev, "FW client %pUb will be removed\n", &fw_cl->uuid);
 
 	list_del(&fw_cl->list);
+	/*
+	 * Remove the sysfs entry now: the next client enumeration may create
+	 * an entry with the same id before the last reference is dropped.
+	 */
+	kobject_del(&fw_cl->kobj);
 	kobject_put(&fw_cl->kobj);
 }
 

---
base-commit: fda08e0e718d446ff637878cf3d32d46e6cf35e6
change-id: 20261214-issei_kobj_del-ec03df242f44

Best regards,
-- 
Alexander Usyskin <alexander.usyskin@intel.com>

