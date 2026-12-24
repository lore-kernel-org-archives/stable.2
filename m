Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798153201;
	b=dG/TnH5a0ioc+hSPpZkXjaCb9Nfdb8T9FrkAudeWoB9k0HgTzY7Kp0pYc6gEgc92wZS4
	 C5LQOwH9HroPss4vCTCxKckZH0MIBqol6OX83RaeenOOf8oRTePRGLUBwk3MIeS80oK9y
	 hUlve64qUyyjkoj6EME+P9+r7sapaETPonI3pHbEydWTa5FONmNZ9bM59vrweTtY+CATc
	 M8oJHJbhtAqaMpzHrpdkPT+H+MNgv1GqUGOTfu2SDfT9cpk1CAIiD/c5QKSwJAUltkxAP
	 Zfz34MddQj308arLYs0oPLJaOZzo5dqcFWA59LfOEjSdNuQ+XPplblXFwE6qUNoGVow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798153201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uVHjVARfIeJMfZH+zYPyXZOMMTAGEmClz8huxwQj5ls=;
	b=bqQb3vFkD6xyt/QLrxpnlTbrVwY7nbL8EeqTTUcRFBHmNMfXwdowW9VXQGHLaL3e4XSy
	 eYxzlVkz5FElCjmzALQ7m02jL/es7t1xRRwREfInl0262BqivAIqJpANUDWnDcn5YK8YJ
	 EQ9NyrTl0RjcaGy4A8KAioPLgumdwTv0W5+p57nVBJVpLcHcb/Xl4egiOGmPxcRuJybMy
	 xJiwOab2FL/iH0+o15U/u3N89ciMLxcmvfbNtDNL0KxrNBSlDMbLr9dBPThKAFho+Ov7N
	 hmouFJ9ru+TlQJsajQpQmOWNw1Tty1ONYkL9Xla+om6Hl7nuiezmR7lTR6rKCHcWYdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HA+cV0WP;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDAAE606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 23:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDAAE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HA+cV0WP
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so1791068f8f.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 15:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798153199; x=1798757999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uVHjVARfIeJMfZH+zYPyXZOMMTAGEmClz8huxwQj5ls=;
        b=HA+cV0WPN8hQR/X+Dqclqs8T11dd4QhdIVmUaXa1+T6r9/eyZYsQ44M6hA6hMMyIph
         5iaLNQQTdh7Oe0IMLm+BYkOzxkgsDgk7ifx+kqRAcMdh0gRPpZvXL/K/B9Fm/YVPTzgQ
         OhCNj18kmq/kNKkmHJynoA9mKYgBnoi0xfYfgf1Y92plKE74XKucnncnZa5cbxsND8MI
         wKb4LKoKbNBaDI9O+u3huONtTlHuMKuCsmpWf7/tirzEpbuQON0WmnSHRJb1zKFQVLBS
         lFHQKLHy3rJkeW5nAiFpFmQfTG4YxFiscoiuhmAo3KTRBl9rylb70DXlmSte2arJoXv4
         Nv6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798153199; x=1798757999;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uVHjVARfIeJMfZH+zYPyXZOMMTAGEmClz8huxwQj5ls=;
        b=xojiP3tGkE/kMGVN+IX8uc8794I6WjcJywURwwt8y5xh7c59ZGaCc6kJBwt38bfJRr
         /EcTdSN1VdXdp1sKe94hjP+eYVdLiHXhnTW75dO7eVVW+YSE5hk+0J6nkQ+fqtnOgKmD
         19URAKzxnJft0R2L+5IPbHb5Yy0V/TNwusdLjtHBmZx0pE5c+qVBVc0S8URtBk+WPVJb
         ZZdaJLCQJlEygaGnaxqW871XFVxQ6duS0EEx3mZ1tIV8+QTOcFyQ8U/7zhyN2eZph19R
         qSfA/0exCkeDTJ/y952q80q0Nk7pfu4DLstURiivADCBuKDK5TLg3iGJ6WkrMrcKrA8g
         UIoA==
X-Forwarded-Encrypted: i=1; AL+hErGyIG/FdwWAIabVtsowKEyM0Nioe9o/JDduaKS86/tkvIZTa+bDzzonA8xujf7B4k8kf+iBAmk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMk/0giaf/EQ6UhOHENhG2BB3vk62ZMgjZclrfckAUQQjZc0Va
	O1l+UYw/FDREwQOoKj76fqtrZzoykzkl+7LMt9pKqGtbbfnH5h8xYWet
X-Gm-Gg: AZFdTZeKBiggkfMIPDFoFTHPrRoWSTUpMJfbKOsMxUWMmB3bMDaoMypg0yVEsM0A6y4
	/CRbQZZ+QEuONd87NkHjqEnjEoe4ttJlhb0pXIp5jiAgpuvqqQGteeFFih8aDlaQCj3Ysrj9dJZ
	F3ssOa0Q+rQkuZ4wfFTPCuux1qz+X9cbfDiYJqaE5lhgxFtga9ixJknq1mefhvuTw6n32Pvpkgo
	DOBJL3r35Hk0j+SdVU5Gm/gDga5ct3GYR3XVC80GYCVNyjYc/oY1plLNph4nq4xmtsqnCau7unb
	It5gy+QlH6b8HxSU9p/uzw+q9vG9DOUrMAo7kL9fx+l1zT/QHnBJGXkKbVs5/89HYD/SmxsP1nx
	Cd/3iHMhWIazEschfL2kAAMjFexe4+ThYpCiij5uhXvxUsNV35vuvqkAmvZ5enA6xl9JNTfNAZ7
	VGHzq/+eJOX9bp495KVB5hIac+x0/SlbqFV3LB3u2mBbTsqUtFKYxUoLC8G15htmUM9Rifg+lf9
	Qwk5R8FD8BGtFol/kxuoGkQiWaWlE2m7o8REgbu02LZQ6ulRIx//FtRaAXoYgXlrvLDGJ9Bgt3J
	37Lhz3y9JBqHzBascbBk7A3ta6OZ2pZbzIcn472KYQ8TG0k21ro6h7PeAD/3cJelE8c=
X-Received: by 2002:a05:600c:83c4:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bdcf8a0addmr158128685e9.18.1798153198885;
        Thu, 24 Dec 2026 14:59:58 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm482446615e9.13.2026.12.24.14.59.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 14:59:57 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	Jay Vadayath <jay@artiphishell.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: [PATCH] dm-raid: bound array_position by the device limit, not raid_disks
Date: Thu, 24 Dec 2026 23:59:36 +0100
Message-ID: <20261224225936.66668-1-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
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

Commit 11b5cd14c0ee ("dm-raid: bound array_position before indexing
failed_devices") made super_init_validation() skip any @role that is
negative or >= rs->raid_disks, to stop it from indexing past the
failed_devices bitmap. But @role is the superblock array_position, and
it can be a valid device number that is >= rs->raid_disks once the
array has shrunk. dm-raid accepts a
raid1 (or raid10-near) table with fewer legs than the superblock
records, so a leg that sat at a high position can come back after the
set shrinks.

When it does, the new bound skips the leg: test_bit(role,
failed_devices) is never reached, Faulty is not set, and
super_validate() leaves In_sync set and recovery_offset untouched. The
returning leg still carries a superblock that says it is in sync, so no
resync runs and raid1 can serve stale data from it. Fail leg 2 of a
3-leg raid1, write new data, then reload with 2 legs and old leg 2 at
index 1: the leg is accepted as in-sync and its stale data is read
back.

Reject only a @role that would index out of bounds, and let a valid
but out-of-range position fall through to the existing reposition and
Faulty handling. MAX_RAID_DEVICES is the md device limit and the real
upper bound for a device number.

Fixes: 11b5cd14c0ee ("dm-raid: bound array_position before indexing failed_devices")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
---
Found while reviewing 11b5cd14c0ee. Reproduced on 7.4.0 with dmsetup:
a 3-leg raid1, leg 2 failed and written, then reloaded as 2 legs with
old leg 2 at index 1. Before: "raid device #2 now at position #1" then
a resync; after 11b5cd14c0ee: status AA immediately, 65536 check
mismatches, leg 1 reads back stale data.

11b5cd14c0ee closed exactly the stack out-of-bounds read its fuzzer
reproduced (array_position == 256), but a valid array_position past a
shrunk raid_disks is a legitimate reorder case that was not exercised,
so the new bound turned a bounds bug into a silent-data regression.

 drivers/md/dm-raid.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/md/dm-raid.c b/drivers/md/dm-raid.c
--- a/drivers/md/dm-raid.c
+++ b/drivers/md/dm-raid.c
@@ -2420,9 +2420,12 @@ static int super_init_validation(struct raid_set *rs, struct md_rdev *rdev)
 		 */
 		if (!test_bit(FirstUse, &r->flags) && (r->raid_disk >= 0)) {
 			role = le32_to_cpu(sb2->array_position);
-			/* Bound @role before it indexes the failed_devices stack bitmap. */
-			if (role < 0 || role >= rs->raid_disks)
+			if (role < 0)
 				continue;
+			if (role >= MAX_RAID_DEVICES) {
+				rs->ti->error = "Invalid array_position in superblock";
+				return -EINVAL;
+			}
 
 			if (role != r->raid_disk) {
 				if (rs_is_raid10(rs) && __is_raid10_near(mddev->layout)) {
-- 
2.40.1
