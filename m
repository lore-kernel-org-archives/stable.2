Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109956;
	b=l1+IgeP0Wc+Yi578Hq8hjLwYHDeqv9u5WqBcn0XPcUVimqFk2C2RBKgzT9w61lLR18YM
	 opEQjsK0894/ownanjv5al9X5t6IsIP1Ee47BpwXTu0YnSJHGqRv1FvGCsG5r+gOH/rW7
	 kfQhIfJWZj9YNl32QgXzmAfuOX7/o0TVcr4xEiHj5im2Lqe7ga5DaCSjOuwbgleX0JNOu
	 wXPTNHx3ETKrc3BoXurfvU2tXsyjP8AdqrH1lpyu8+PoFGNZTwBYSx4zE6b2FEEobbLi+
	 /hV4ROuQD8spufrpcuCd8OTekeHJ5oNudSGJlAblUcE+VEqJOkPQ/G+hN/otGoMPpyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L+S/DBzWkIPdvNaIrtLtLwAXsjmML9DluGg6hlXUelo=;
	b=vjOOnysjH0NG+cyNAjp9K9ZxKWsHj+FfKheU4/sPvrInvPa2DGp4SR69WTW/hfNapYqc
	 Tk4dVBBPlrLQy4mxCEMEts4Hgz76RLc+tkm/HizwJ4glGhmvM69MfaXdJ2AGzOSJVLOlo
	 vbfmH7F2+eSNlwmsRf51qm8Se8yLL0XtKLkgZ4f0gNXTIzgl36MLpCl0FpQnonaYg/5+A
	 g8UNQmCHMy4Avqv5AuRcGvHTSl2aYN44uw5sdq9YnvoXTJkVMqwRtGJA2iZ3etN87bafA
	 I9ikwVrsclUpIzHpThon4p6eKf97F6Q26oILG3TAGzuawOA2rwWEvsP8imSbPlzgHMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nq++FgyK;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0AE5606A68D
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 07:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0AE5606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nq++FgyK
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdab938dc83so4523783a12.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 23:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109953; x=1796714753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L+S/DBzWkIPdvNaIrtLtLwAXsjmML9DluGg6hlXUelo=;
        b=nq++FgyKJwmJrscE9QZnmKXk5ls+cKRIRA3ZrgxkN4mwQZKlLT7QZc3Rw0saeS26g1
         FhnrgWi8tyrPrTKeeU/I8yuxsSdNbMhHXLi252mBRWi1zpnKMfnP/sMe0l4xPmrukBua
         TqSheYWUivEh1XKiG8trG+UinA7VmnfYbaycB8pFKMw1W7N/XZKOkqOkoJqGY9I5fqug
         8riE2s4XlKZmshKLsJcGxr1PpPN++OkKGanVtkf5ffgOMGWwkMJQaY3h0pxlZUsXO6AL
         tSlUtybn6iEnGAuRETBAM8/YX7GmGJOKhE/VWMBIt3t8agy7JE2AEo/bmLulYsScb/nf
         pCtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109953; x=1796714753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L+S/DBzWkIPdvNaIrtLtLwAXsjmML9DluGg6hlXUelo=;
        b=Bl/7Ae3pfnBUyQcYEfNT1fotsDyyk4FqFsLHc+fP7KHy+sCy8reBja6cjnlJuNqz5I
         Vtre4d19MBKtVBlQHDpP3FwDdNrDSdO1qX957bQ0Zq+Ac9fZYRuXs7axtYGRyrbEBLEo
         JEKP+Kg5ypd/KRfiWrOaL8HNpBIq6Gkw47CxNRJ+aSIlSSfuUuU6QzwIBP1mQ7qBVEkG
         jDuEWwWh0Fu8brNtR6woCFNqolAAGcRakqMuVQRTQM2pNrJlDURfW+HBk9LNG6ED+Csd
         q9tbvJB/ii6iUzehdR65696r9NbovJSNBrsOa9WXqAXgh2sjhsVQYUcUUi+d38nZvG8t
         llFQ==
X-Forwarded-Encrypted: i=1; AL+hErENvavGPI7LYGwTJVM4VWOhzuvQYMPXHhNkzuxOtPYSaqm/OZnp4OqU35YyWZzONoif4MVz4KM=@vger.kernel.org
X-Gm-Message-State: APuU4Z80MpAGIx/Be47uvSIEyDuse9v12DWMXtr9hyJcUBALra/3Q7Th
	9nIa/yQdYhWS6KqGWwWDSWlJOBXxHK23KTAC+jYEA615NHTYj/ApR16o
X-Gm-Gg: AZFdTZdw14NC1TPmLTyfpbnWq7yMrpYFEi6hRLRnFcGR2zMMw5baJCW8b3tgXKuqtrC
	IN9a8CQ8p3BptBcqpMYdasPhYfEnGo7kUmB4Z7JIOa2q57zzskFolrDlH+4RiCxsCQxM9PvkUeY
	96oQaBWlgnvjY/VJjbWHiat4kmuCw0XK1MT6AdtX4fWJrQku2aVvb5b9Fs3N8O+zG3zrX4M0aDm
	SqULXzfHw201m8fHSyT5OXT2oEj+GD4Pw9EXJzQ791rkERV6JSODQSm6JwgnOyqYn+8QmakPS42
	lre/NolHns+rCGta7ZBUSALPB3XssOWXGgTJdouYvt2H7L7/yV348BDbF0NHu85hrINuxg1Ej0A
	/ko7JN6aTNBkZS+wzUHo+4VF/6yDaHdcn/uYc1HUInLiz8SeFpSmCzx/hgqbIZ6K1o0UFreex0+
	wYIGOydqaV8Nf0N/Uh24/D6810Wj8gqm/Rl8/PFvHU22uN9zNLh4MZnz52BLcMTdOz5hdEB7YYm
	w3KufpdUQjunJSe28fxNWCgIlePwS6zmznqbOv/gr9JAncx85Fi5ilFpTkCMJc2PVbq0nq3guQZ
	syPfrAJr/HdjSRgCeK7QNCCIEhonDKb9Qy8k0f45ag2iEOdqbwEYCZejUihzX9FcVrZgnNRcDV4
	dC3EFdJm9ahJpMQ5dA1n7SFfJVGZc+tRqfrjyfT8foLYhayYR+j4KqM+HRV9bdVeSTfX9qVZq9q
	elp8WSBDcginr8MVgnuHcUcJG/bzK6tIYZnc3hqhOjrJg0P8nDfuhNTt69toHecXoEdYQYU5jhY
	9FaASmuYeLLLelAGlMmh9DTRidxhxHfMw==
X-Received: by 2002:a17:90b:4c4f:b0:3a8:a1f6:3b32 with SMTP id 98e67ed59e1d1-3b41c9541b1mr37407885a91.38.1796109953102;
        Mon, 30 Nov 2026 23:25:53 -0800 (PST)
Received: from yupeng-Desktop-AMD-Ryzen-AI-Max-300-Series.. (c-73-169-192-12.hsd1.wa.comcast.net. [73.169.192.12])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b53479b149sm22660472a91.6.2026.11.30.23.25.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:25:52 -0800 (PST)
From: Peng Yu <yupeng0921@gmail.com>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: Joe Thornber <ejt@redhat.com>,
	dm-devel@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Peng Yu <yupeng0921@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] dm thin metadata: keep the changed flags until the commit succeeds
Date: Mon, 30 Nov 2026 23:25:31 -0800
Message-ID: <20261201072532.68398-2-yupeng0921@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201072532.68398-1-yupeng0921@gmail.com>
References: <20261201072532.68398-1-yupeng0921@gmail.com>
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

The code clears td->changed before a commit succeeds. So we may get the
issue below:
When a commit fails, dm-thin aborts the transaction, and
__set_abort_with_changes_flags() copies td->changed to
td->aborted_with_changes. td->changed is already false, so the abort
records that no thin device lost changes. A later FLUSH or FUA write
then succeeds: bio_triggers_commit() sees no changes, and issue() and
complete_overwrite_bio() do not get to the dm_thin_aborted_changes()
check. The changes of the aborted transaction are lost and nothing
reports an error.

Clear td->changed, and free the closed devices, only after
dm_tm_commit() has succeeded.

Reproducer. The metadata device fails writes but not reads, so the pool
becomes read-only and does not go to the fail mode:

  dmsetup create meta --table "0 16384 linear $META 0"
  dd if=/dev/zero of=/dev/mapper/meta bs=4k count=1 oflag=direct
  dmsetup create pool --table \
    "0 2097152 thin-pool /dev/mapper/meta $DATA 128 0"
  dmsetup message pool 0 "create_thin 0"
  dmsetup create thin --table "0 2097152 thin /dev/mapper/pool 0"
  # map block 0 and commit
  dd if=/dev/zero of=/dev/mapper/thin bs=4k count=1 oflag=direct \
    conv=fsync
  # from now on writes to the metadata device fail
  dmsetup suspend meta
  dmsetup load meta --table "0 16384 flakey $META 0 0 1 1 error_writes"
  dmsetup resume meta
  # provision block 8; the commit one second later fails
  dd if=/dev/urandom of=/dev/mapper/thin bs=4k seek=128 count=1 \
    oflag=direct
  sleep 3
  dmsetup status pool   # ro, needs_check
  # FUA write to block 0
  dd if=/dev/zero of=/dev/mapper/thin bs=4k count=1 oflag=direct,dsync

Without this patch the last dd succeeds although block 8 was lost. With
this patch it fails with an I/O error.

Fixes: da105ed5fd7e ("dm thin metadata: introduce dm_pool_abort_metadata")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-232598@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Peng Yu <yupeng0921@gmail.com>
Assisted-by: Claude:claude-fable-5-2 [Claude Code]
---
New in v2. Sashiko's review of v1 patch 1 asked if the clearing of
td->changed could wait until dm_tm_commit() has succeeded. v1 had a
commit_failed flag instead, which covered only the plain writes of the
new feature. This patch fixes the cause for the FLUSH and FUA writes of
every pool, and patch 2 no longer needs the flag.

Tested with the reproducer above. A second thin device of the same pool
that had no uncommitted changes still completes FLUSH and FUA writes
after the failed commit.

Sashiko's review of v1 patch 1: https://lore.kernel.org/all/sashiko-outbox-232598@kernel.org/
v1: https://lore.kernel.org/all/20261125043325.138351-1-yupeng0921@gmail.com/

 drivers/md/dm-thin-metadata.c | 31 ++++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/drivers/md/dm-thin-metadata.c b/drivers/md/dm-thin-metadata.c
index 8fca13dcb..ecea21dd1 100644
--- a/drivers/md/dm-thin-metadata.c
+++ b/drivers/md/dm-thin-metadata.c
@@ -852,11 +852,11 @@ static int __begin_transaction(struct dm_pool_metadata *pmd)
 static int __write_changed_details(struct dm_pool_metadata *pmd)
 {
 	int r;
-	struct dm_thin_device *td, *tmp;
+	struct dm_thin_device *td;
 	struct disk_device_details details;
 	uint64_t key;
 
-	list_for_each_entry_safe(td, tmp, &pmd->thin_devices, list) {
+	list_for_each_entry(td, &pmd->thin_devices, list) {
 		if (!td->changed)
 			continue;
 
@@ -872,6 +872,23 @@ static int __write_changed_details(struct dm_pool_metadata *pmd)
 				    &key, &details, &pmd->details_root);
 		if (r)
 			return r;
+	}
+
+	return 0;
+}
+
+/*
+ * The commit has succeeded, so the details of the changed devices are on
+ * disk.  The changed flags must stay set until now: if the commit fails,
+ * dm_pool_abort_metadata() uses them to tell which devices lost changes.
+ */
+static void __clear_changed_details(struct dm_pool_metadata *pmd)
+{
+	struct dm_thin_device *td, *tmp;
+
+	list_for_each_entry_safe(td, tmp, &pmd->thin_devices, list) {
+		if (!td->changed)
+			continue;
 
 		if (td->open_count)
 			td->changed = false;
@@ -880,8 +897,6 @@ static int __write_changed_details(struct dm_pool_metadata *pmd)
 			kfree(td);
 		}
 	}
-
-	return 0;
 }
 
 static int __commit_transaction(struct dm_pool_metadata *pmd)
@@ -937,7 +952,13 @@ static int __commit_transaction(struct dm_pool_metadata *pmd)
 
 	copy_sm_roots(pmd, disk_super);
 
-	return dm_tm_commit(pmd->tm, sblock);
+	r = dm_tm_commit(pmd->tm, sblock);
+	if (r < 0)
+		return r;
+
+	__clear_changed_details(pmd);
+
+	return 0;
 }
 
 static void __set_metadata_reserve(struct dm_pool_metadata *pmd)
-- 
2.43.0

