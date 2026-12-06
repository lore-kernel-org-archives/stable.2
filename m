Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796537226;
	b=yHzHfMNY6l+pa+zPPfPKkDJN0up4Bnallk9OD+qdElC/4MXUYob/UYcxOK2Pr4yiSCdk
	 cDI/qMQVi9RvG1azZJ/uDjqXm62GA5sp/32XfJ8US96dnzfdg4Tvbl3OgrI5ssR1aWPDs
	 99QmEZdXa2iWLUrWhSKOjX1VeNAP4NblyFZl/wWLN8qWt6eeeXBZpS5/ZBhF3rO/vPl/d
	 xKj9nhAUZ4bCA4ziKYlnIoT70mbjBuhb8suE79yBYAGw0NmCD3I7RimEjqUDgL8N7rxQ7
	 6GhYRRGgxjRCoz8WatwPh52I00VCR6KFegvJiu0UgZmEUOlxv6RN9JHmrVybq2q3l8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796537226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WQqnJOhEr+x1eHrNwvo3raih9d+USRWMci+nU0Rv2Cs=;
	b=bISV3EOSxu7XHMR31fgCeqWP6VA0VbALJ4zpBU4iSs17rdlF0yVcOJqsYZMShU074ueB
	 81j0ujUxgctcjknyDwTDY+/qrzQ/zWH7Z+n3/yqMw6QhpGV7aQnxRnMuuFDfaTAUA17c1
	 CDkuOdYJpltV2MAIN3/UFhu3pAK9gLtMuJ0KRf47dPIYKujixOdMg5jIxrey7lr0uSedm
	 igqMSneepGgRwIGpKUW2ClDtr7SeD1UrT/pZDmB2AFal5lINclPI/aBJBgRGDgv/UN1eK
	 v2UwGdM+XAhVvGv+UT5grdS5JOmfYTK1QQJOVHXuOBnBMVVCO+JH9x34WDKBkOsrCUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaRB6IPY;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8504F606A321
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 06:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8504F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaRB6IPY
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3ae691283ecso1234072a91.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 22:07:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796537225; x=1797142025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WQqnJOhEr+x1eHrNwvo3raih9d+USRWMci+nU0Rv2Cs=;
        b=IaRB6IPYhcwhUTzbuLclA+s9febA2WTvhga0q8rhniFmkOBMiZvWINv5A1RhqBGYU3
         gTwDZ0qDcXlVVIh71xP1m8mmqTC698umZpAfz2rVLG0IBDI7fWfERqxklRSZPpKScU1Y
         gUoA3Voxw0RB0v9y20YfaN7GyIltIuk4HZ2qEVvpLVNxW4CoLJAoq0+fwDfbwrXOXlbE
         olVw4SXiEG677Kj2sioqFq+Vgow9L+iyqebwyYZPGl1hrltSrLvvu25oB8kpjSK1W1UF
         D1nGo/Wbj6zm6YJAfziM5b7LBSn6d62MLz8BuAvovoqncN7j+MJfda4ebIY6MTkQPsCj
         +rBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796537225; x=1797142025;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WQqnJOhEr+x1eHrNwvo3raih9d+USRWMci+nU0Rv2Cs=;
        b=NAXDh4LBWkSFGoDSOvcfno/ASK+ksUfMRdJtctYrw6tUt4O9+JOUIlrC5do2KCJdk2
         ks6bMBo10yvzRjtOXL3fjXfHBEoodCN7xRhqZkBpLAvUw0/9Iyx8R4uO4HGEHM0YMew9
         LYI1cOhdwzjg56zelKS8yPtKZRd9X9RtAuP/6k6VjpZkTsKFNeQ/xvVNygoZXBcGuWTI
         sa+1WPaF5Rc93HQrzwqlhWoSPWf2Y3uUVjOT34jpHYJA3AeH2MPXw0sRqK/S+SBbv98i
         ruvnsKWsu8iyRlGcztLiZQXVpE5cpxzlcuOuOVRby8Dj5fOHDShPNt9wIQCabb6JnIXe
         lUpw==
X-Forwarded-Encrypted: i=1; AL+hErGTgKyla7yG6IZeZG+9OIuU8UuijBY3b0hFX8xw1U4R3IF9w3lOy/XhdX+efnaHcTvxf4Ob2IY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOD0fTuCpfSPgEUuifxeVmpeqxk/JoyGPv9pMxS1qHUXzE3BCg
	CX1iwsWLR1+wWXbv1qW+njgRfqCCWHxiDi8gCYjZBbpVTHs3BiCpQVj6fb6F9Q==
X-Gm-Gg: AZFdTZdLNOENV/Jm/zFYgIPqriXYbSSMlq9wh+PkMyesKDDImrztkPV0R8MA9Dv5v1m
	+R/TWLm+R6VGB89YogYUb1YThfnRQ//Q4j6tbj/ymzKylWaip9BjOVC1c/HS2boTaRoVvNf0vaw
	hqsdsvAHdfx4UuMR0ZNrwFszSzEcsZOBOt7QmFnjn7Odzkib+sICCasfj/58D/vIrXnzsyRkdUU
	dfrAKZFJr40wOd3H+zGBNujQMJTHw9ewBvvyj/yKC2ewm53Iq0qolhOHIXTdnj1SD7PXUZYC1Uy
	XfDN+zjsBFGXrCbbhngadYL8QRDnoXmoC/L42mmGx0RMQGPQ9eGTiELbnyj+tURfiWgEjKKlGuE
	MQICipB2fhQKnUptljuAMyveMnVwCCLh/t8Y0oq6N3IQSV/H/QUywgYDsuaknPSZmaKR1/DTx1a
	ENPoude+BRyPdZY9FOtw4NgPATYV2FF1qUeVz/CpXjJ8Kb5s7wxSiDZvUxr270SJ8RFqqHNPw8d
	VsYRyvC4DMndxIFz2cf3utZllLLiEcj+h+uwoUCDP3H/ld7IeccjNkcj9KCnMrTn/U3Qcu5W/je
	3btR+Asi706c/BeLlWCYzWVxYR7VcaYfDhfHS4vfOlg=
X-Received: by 2002:a17:90b:4cd0:b0:3b1:d40:2c4e with SMTP id 98e67ed59e1d1-3b5e047a18amr4608106a91.0.1796537224746;
        Sat, 05 Dec 2026 22:07:04 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13397305sm4177700b3a.44.2026.12.05.22.06.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:07:03 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: David Sterba <dsterba@suse.com>,
	linux-btrfs@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	Daniel Vacek <neelx@suse.com>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] btrfs: free old device name after releasing device_list_mutex
Date: Sun,  6 Dec 2026 14:06:52 +0800
Message-ID: <20261206060652.4101624-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When a device scan updates a Btrfs device's path, device_list_add()
replaces device->name under RCU while holding device_list_mutex.  Since
commit e8d58aef119a ("btrfs: open code RCU for device name"), it frees
the replaced name string with kfree_rcu_mightsleep() before dropping
the mutex, assuming that sleeping there is safe:

	rcu_assign_pointer(device->name, name);
	kfree_rcu_mightsleep(old_name);

However, device_list_mutex cannot be held across GFP_KERNEL allocations
that may enter memory reclaim (fs_reclaim).  During reclaim, evicting an
unlinked Btrfs inode in evict_refill_and_join() joins a transaction and
takes the superblock freeze lock (sb_internal), while write_all_supers()
locks device_list_mutex under sb_internal to write superblocks.

Unlike two-argument kfree_rcu(), single-argument kfree_rcu_mightsleep()
passes a NULL rcu_head to kvfree_call_rcu(), allowing a tracking page to
be allocated in add_ptr_to_bulk_krc_lock().  When kfree_rcu_sheaf()
declines the pointer (e.g., KFENCE or remote-NUMA) and the bulk-page
cache is empty, it calls __get_free_page(GFP_KERNEL | ...).

This creates a deadlock cycle and triggers a lockdep circular locking
warning: a device scan holding device_list_mutex can enter direct
reclaim and block evicting an unlinked Btrfs inode on a filesystem
freeze or committing transaction, while an fsync() or transaction commit
blocks waiting for device_list_mutex.

Triggering this requires CAP_SYS_ADMIN to update a mounted device path
via BTRFS_IOC_SCAN_DEV or BTRFS_IOC_DEVICES_READY (for example, udev
renaming /dev/root after boot without an initramfs) alongside memory
reclaim evicting an unlinked Btrfs inode.

Move kfree_rcu_mightsleep(old_name) after releasing device_list_mutex in
device_list_add(), initializing old_name to NULL at function scope since
kfree_rcu_mightsleep() ignores NULL.  Because old_name is already detached
from device->name, deferring it needs no lock and also avoids holding
device_list_mutex across a fallback synchronize_rcu() wait.

Fixes: e8d58aef119a ("btrfs: open code RCU for device name")
Closes: https://lore.kernel.org/all/CANypQFYW2+Bph9unThdrYXsfHBF_-pQZjB4ry+_mNS8GGAX7Og@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/btrfs/volumes.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index d297acfcf2fa..a78001fdf273 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -791,6 +791,7 @@ static noinline struct btrfs_device *device_list_add(const char *path,
 	struct btrfs_device *device;
 	struct btrfs_fs_devices *fs_devices = NULL;
 	const char *name;
+	const char *old_name = NULL;
 	u64 found_transid = btrfs_super_generation(disk_super);
 	u64 devid = btrfs_stack_device_id(&disk_super->dev_item);
 	dev_t path_devt;
@@ -899,8 +900,6 @@ static noinline struct btrfs_device *device_list_add(const char *path,
 
 	} else if (!device->name || device->devt != path_devt ||
 		   should_rename_device(device)) {
-		const char *old_name;
-
 		/*
 		 * When FS is already mounted.
 		 * 1. If you are here and if the device->name is NULL that
@@ -982,7 +981,6 @@ static noinline struct btrfs_device *device_list_add(const char *path,
 		old_name = rcu_dereference(device->name);
 		rcu_read_unlock();
 		rcu_assign_pointer(device->name, name);
-		kfree_rcu_mightsleep(old_name);
 
 		if (test_bit(BTRFS_DEV_STATE_MISSING, &device->dev_state)) {
 			fs_devices->missing_devices--;
@@ -1006,6 +1004,7 @@ static noinline struct btrfs_device *device_list_add(const char *path,
 	fs_devices->total_devices = btrfs_super_num_devices(disk_super);
 
 	mutex_unlock(&fs_devices->device_list_mutex);
+	kfree_rcu_mightsleep(old_name);
 	return device;
 }
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

