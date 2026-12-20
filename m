Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776847;
	b=ppONbUXkoFqZz7T7baog2O+NjaqQnIahM49AM37vrn9kCetMowSp3xpBkIoEh30WDbmN
	 tMbqep+mkh+js+Qgnz38LgvxbRrxG2tTTOa7QfocU6K8RWYaDXiaGqj7bkAavzbJ3ORfs
	 GidPiRcVNs7ctbiXboysMvbE3s7K80IrbkP8pkbtVbBqxUPuMpDaj0hqNzxRmtDEmO8Zl
	 hEuuUHtStcnX9MGnlBq5FaWeKXB5aVjnWuB9zlyhnUxSgEQ8xh8UffmXOerB6iMNgu3oP
	 Xoo2OFBICytiIJR4TD8NgYgvfEiwNvqjqV1z1eZzz1lkhgjZAMZyKKhdS859UkdxIoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G1ao4WETT76BVWMj5vhYY/SuSTJQQwbAV99QAzW4yi8=;
	b=fYrJ3v/7CTzoY2zDZ6mbBd8ZA8j02ddFt6l5cULN6v2R/0MKsznLAM7zsdjsPVTXYYSb
	 +1ypXlV5udpnXiil6w+dVbd4IB3d+CbltdgeMuYkEQ7lKXQHtwP1QBGm/TS3BAJrD+tuW
	 2s0g3gCEaOBd8EucfnyP49qwqpV9Kdhq2kI79ipHGbbc3XXEcqmLLgSjXnJlcDFOpXsnf
	 l74AgLYUG8RjchsgaGk7rMhmKnJmuzkwBAHdhf8Vhb3B+GL73MvPXBa8NL7DpRPvsuifY
	 xYnBX4Q/9y6LV1QErbrI6voHCeOqUg0JC134KUcc7JPo9DnEjXhJz25pKhQhU5KUMXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TT8yvVR2;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F708606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 14:27:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F708606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TT8yvVR2
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f59f770a06so4362465ad.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 06:27:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797776846; x=1798381646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1ao4WETT76BVWMj5vhYY/SuSTJQQwbAV99QAzW4yi8=;
        b=TT8yvVR2Pxuc0Y3PMNnVmHb7DtdhzNEbVWILtgRQrUZvu3avYgyjDMrz/J1I65SZbd
         wEn8JvkydGsz6ihIHKW1V70ZNy9WGnPXMHiPfqRu+wMGjEEBF95tVNF1D4n1lGxyhC8o
         zNE0cNYF+K5aozEePJc9BdS+tkxyafQzuo0DQEQYuUdCwwEB48Bh2riOarqlOkyrHMYs
         EwqS4DKJqk+/Xfozpl269zNRjHjdaQIuz6NPDGqX78zqtUC/ezT5bkeB/dn2fSs3M7Fs
         YiBussi8rCvilEIIAzB2Y0spnoN0mSib/2BloEwQXoZX0YVLcca84VQIn53D5HdQnpxd
         H3kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797776846; x=1798381646;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G1ao4WETT76BVWMj5vhYY/SuSTJQQwbAV99QAzW4yi8=;
        b=D5IaQJCUpaq/swh07K92WRLXYc+7eaoUZALPRHQyRnKbxZqPoq5TgZaUP5JxU0Rs+F
         mLh+DRUhaYjPplX7WbC8L2UyHXzerrNtBlS6KrDhowGIYS/YUQiDzlYypPX8OcIFDwmU
         GZTSEVhRdH3uDZSmNYFwnbWs9+5f7NaU8xYSYayGBz2msxyiv0OECB+VdqoW/PZIIU6/
         DRitJY9Czw57wNEnAWfIJBK+BGuGKh9TIjrQkF35vNvJ7bYvcndCWN6CqHSnPejD7kkX
         Yr6Yqxo0UGeXjTVDP/EGaoPZgrrYZL/40rEEafMEUAqxTAknIkRYWRbBywwBNmWittDT
         9gGg==
X-Forwarded-Encrypted: i=1; AL+hErF1D7TyCO2fitfAbTddecP78FW/AMq5EGtBbfWJ6x6yhFDpWKtzNGkEUEmd7WVIa+gGHk4I9pU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE89Na/akyqwUj7bl9Y7AsdvfhIGDDxFs+fuf6x6Kvq3VtxnjeT
	xwetVbqzZzwG8lzvt0BRNBjxhQoQdasPY8HCdONFKWFU0UUkSNMBLXkG
X-Gm-Gg: AZFdTZcRbhPigChWzG13pbDpmdk9nEUa36yytwGYpHY2ilLyWvfCAQPxWbbjmvCfhZ1
	7kw4dux8L9/uEvXjG+Ij83qWdN6TPplp00J2jJr5TO0/4UBkG3U+xy0jPr6DA7b2nPcZsbbqVmb
	53I99UWNxUe3WRZEu+WHIsXzrdkxZEiZp1OkI7meX4wBjdDxucAQpdlbIvOwHDxX0GU1EbLUCvg
	lQoiayd3EzN3E1frogKfqQodCcHcoc9FAZrDB5xJg9aH+Tnn51Ot+mq/EX8w1Gr/9gMU/06cC2X
	cbIUYzf1b2De6oQ9K2g+5RcsEGQz5Ho+jdqUurGGt/lxssUdyiesAuPl5QYTEp+pamC5MNdLFsb
	1fpCnGhMRvzfSspBbKGp4WNqhphIaOQePbQA28qAEKIzr2PueBDhAt4Q27GhDxeYpKxA0NskDFS
	aFVhZ+2+Prp2C6+SmH8mfegiaOgwToa9uRI2Y0jKbGBMQhU4l1AEOjyZt+koCK/ooTy+0rV+d/m
	kA5WGvX/+Fs6XumieR4UKgdUVcTG3WfG7TsHqHBkfnyLvOyZVtJmAZtABABfNVWgGDT1pwuH31D
	jHQ5/t9SwIkafrMCiBG5C7Mu8zBZdn3TFgr1EYooVq1RPn2TUCGi8d8rDKnuoRl/MillxplPFjt
	kJkmThA==
X-Received: by 2002:a17:902:c94e:b0:2f7:202b:1da8 with SMTP id d9443c01a7336-2f7202b2519mr8822725ad.22.1797776845985;
        Sun, 20 Dec 2026 06:27:25 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59ff74681sm18474875ad.50.2026.12.20.06.27.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 06:27:25 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mm/swap: mask the off-list bit when checking whether swap is full
Date: Sun, 20 Dec 2026 22:26:52 +0800
Message-ID: <20261220142710.2727-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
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

If try_to_unuse() fails before freeing any slots on a full swap
device, swapoff calls reinsert_swap_info() while the device is
still full.

add_to_avail_list() clears SWAP_USAGE_OFFLIST_BIT with
atomic_long_fetch_and_relaxed(), which returns the old value with
the bit still set. Comparing that value directly with si->pages
puts the full device back on the available list, so subsequent
allocations can keep trying a device with no free slots.

Mask the state bit when comparing the page count. Keep the existing
cmpxchg so that a concurrent free can still make the device available.

Fixes: b228386cf237 ("mm, swap: clean up plist removal and adding")
Link: https://lore.kernel.org/all/f53b388e1bcf6840457fe5041e989a3c0d0cc4df@linux.dev/
Cc: stable@vger.kernel.org
Acked-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
This was patch 10/19 in the v5 swap queue series [1]. I'm sending it
separately because it also fixes the current plist allocator. The
one-line change is the same. The commit message now describes the
swapoff error path.

The xswap v8 series also includes this fix [2].

[1] https://lore.kernel.org/all/0d61898075921b05c626accfa34a60e16472b556.1795439990.git.lianux.mm@gmail.com/
[2] https://lore.kernel.org/all/20261203164336.864691-3-baoquan.he@linux.dev/

 mm/swapfile.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 29a53951b628..3c79ff7f53ff 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1326,7 +1326,7 @@ static void add_to_avail_list(struct swap_info_struct *si, bool swapon)
 	 * that updater happen to be here, just skip adding.
 	 */
 	pages = si->pages;
-	if (val == pages) {
+	if ((val & SWAP_USAGE_COUNTER_MASK) == pages) {
 		/* Just like the cmpxchg in del_from_avail_list */
 		if (atomic_long_try_cmpxchg(&si->inuse_pages, &pages,
 					    pages | SWAP_USAGE_OFFLIST_BIT))
