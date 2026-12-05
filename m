Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434296;
	b=rLBZDgiJ/8gE/PoMqPf0IpdzvWP11R9DvErV6WlWojAqbf5lcvN2jBK6UpcGCCbU766a
	 JgYRXBGkV1iYjWiNxbtRnjzc2IMNrd779MLs3yrkoLJpglBvTBKQREBSX8VGKNeNnAhS2
	 nL77lkKy/QQ9HnFVPMr2rOGHT1I4e0Bg311LDII7OZlI1yjdZ7Hf5r7tvrFA7KdO6UCjh
	 sH8T1U0maUJCxdyOUCOE/3Keajnd95E8bfPOTAkWUcLdlHAQOrfUzyNnJYymx0XUV1cdZ
	 8ekntWrBYIkl077Fmex+QplDQrerJ6ErUHV4+7hOtIskt9tkslhTxdy1leuQBgVccLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wS5T9zOZmDHRZw2VQyCFl0wiwMFVCAhksp98o99UMsg=;
	b=MSysK/yrSvVwf9NhAKOkB9dGXO5pGJUrhyPxafRcjNXxgGYoMC2yQgytISyyTc85w8kE
	 hNZSWV8AX83wk/I2ITL5U9Ph6WlnHBHglatvVuULXiFpI6Mz/63Z3Cs84dgf/HNgMeVRM
	 CR7vcMhxVIcijjA9Mv0BQLVj5tIzmo1XCoqxtJ6wEO2DZnR/9Mfm8Qs1oCjweIqhzeaz0
	 9UI/ndKTzNgz1X4Qklfo5M2ha9e5IombSZswsOsOuMaZrGP6mPtmu4+HqUcRklz1yJTBF
	 cB1/VJcQUNryjxOqMziqn7V82fUTY8Cg7Wgb9p00pJz+fCvmhsrcTyETacqxUfE8NZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KphP+ARQ;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D39BF606A335
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 01:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D39BF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KphP+ARQ
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4d26094beso13300507b3.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 17:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796434295; x=1797039095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wS5T9zOZmDHRZw2VQyCFl0wiwMFVCAhksp98o99UMsg=;
        b=KphP+ARQl0bbZPGRIjW6wUawgw7hi9p71iyr3zm4yjL83mEfdn/Kjky2em+ULSJ/Jo
         WeMuVFxOAmEzjX7A74jtheS95vwemDcDFK6NwBXmVZNfJD79VFAb1d8m44WI6s709Sjh
         xAfL4nIwc36C4cExAYgG97xae1klK0zQHd23Aq0hZLQ/UNnWU4r7brkl5ELSA/pXspMg
         oVnPdzMUDU10l7r6IY2lmBohUsYpqCy5NEk586p9S+xdM+D1a0Yreae3aYJiDTkouvm1
         jN7Aqm2IYF46rlR/4XDxT6Kh653J/ybiHnDl5my/4Pw6KXTrb6jSKCr+XNCzvw12wlc/
         KsTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434295; x=1797039095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wS5T9zOZmDHRZw2VQyCFl0wiwMFVCAhksp98o99UMsg=;
        b=Lx3IaCAoiyeDeoz10mzYM1l3ecZBV939K8sLWdh+gwp3SUsicsqTdvndhexAfh56aJ
         D35sWSlJAxXpIwzd0bBXm/ransCSX1OOT+f6Ja7+hmZvxh/AbtaWt7jciWTutU4GbEZW
         z+0duCqfkkDA7JDWeTI/Y9Ynkhmz3AL71RGSvIh3u/DXqC2Wi7C39LiFLO6BvLQb4xqE
         gO4nlY90FdW8NojVeP/L5wk6n7VrbbRBfOBqwCk8OcFKY/Du3Kgq291pghx2PSR0df+5
         8obWY3z+kKyxJsgzS8UtYOjQ/rD0B89W5fPknPmUVt4cfWc6pcH03q7diFz5NWDkEQbd
         TjHQ==
X-Forwarded-Encrypted: i=1; AL+hErFPSm3DC80HdD3LZ8/RoxzBT4QBRf+JPh6nJPSBI5E8Ycx/U3CKbAVqwQuabXaQTHGyja7tt5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHciSEFYMUM3JBBL4LyZhXByurWVe7v55KBTCig2/iYKeQh37G
	gxrbTsY4QAlOo4Hl/lPL01Duq5KKBWtU16B2PgkbM35YuxEy7HO0GjA4U5RiDvFM9XU=
X-Gm-Gg: AZFdTZdzQ+S/cIsOZAFKdWbN1Vwrm74VSi6JjAuXx5UjEXiDrlgqbvhp4G57IeSU/PX
	Ea3Flse8Fm43B7YAJTmQaKMUaVxzF4eBaAsy0jpDXsFWa/b4r+2N9IZh6P7N2prAMqnqegZpSbx
	PD54nVvicfuJLxnaDtlj1hEx/3co8ybQg7depcWltBPYyqkgg8KnLit8450r4SBXZ9kJDoCR9D6
	0aDJ1Ko1oxMu9MrDVtUBVsrRh7Mzchai1d38KiQlejVbhYC4bZDhcqfYte5K9n4cmNdTRum+xd9
	LOdi8BPwE0PplAOJpjj+FSAazsBlCacNRabHQnSNjWz0WeRhNdaZxnjKA1XQ9/zY+oHJ6cxTrv9
	igwzGW6D3kUdnVmrZr7NUF74ir195/8eITdepmOgkbE5ejC9DMFMrFyzO30RRCqp1TBcEFkpFO2
	MWw/iBsiu+lW+QHSe5yxzDkZwzHI6OGgPr1qUpvLs2gauXh8VxURvWZ1iHQ+Whu2bHjrkbct0Mc
	Lm/EEmXj0bz5IwG6dxq6FrrveyFQU5tzYvBlVp2PeVNYcgTfRDU3YpCiucpoQgbX5My5ukxunHM
	ygTaRNUrN3fln0kGuP2tREFUCnqZxGxE7uflRLwjhZeIkCiljKDm5i3UIuI0mFFX9ww/rd1VUBi
	JGWVGkBoVVXfoohm3VB50OFeHymziFw7VSmk0bEaO6CFUZHknB9rbcVYHKii68UgcoUvrAMU=
X-Received: by 2002:a05:690c:79b:b0:8b4:dc54:1d3a with SMTP id 00721157ae682-8b659db80b7mr18339457b3.8.1796434294803;
        Fri, 04 Dec 2026 17:31:34 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:d9f4:eaa9:479c:5d66])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e183acsm17228137b3.45.2026.12.04.17.31.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:31:33 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Aymen T <atijari00@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/6] hfsplus: look for the volume header in the order of the on-disk layout
Date: Fri,  4 Dec 2026 17:31:22 -0800
Message-ID: <20261205013127.1533652-2-slava@dubeyko.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205013127.1533652-1-slava@dubeyko.com>
References: <20261205013127.1533652-1-slava@dubeyko.com>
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

hfsplus_read_wrapper() looks for the volume header by rereading at
part_start until it finds an HFS+ signature. For an HFS wrapper, it
moves part_start to the embedded volume, and for anything else, it
looks for an Apple partition map and moves part_start to the found
partition. Both offsets come from disk.

If such an offset is zero, part_start does not move, the same wrapper
MDB or partition map is found again, and the mount loops forever. This
was reported for a wrapper with drAlBlSt = 0 and the embedded extent
start = 0, and a partition map entry with pmPyPartStart = 0 loops the
same way. There is no iteration limit and no signal check, so the
mount(2) caller cannot be killed.

The on-disk layout allows only one order: an optional Apple partition
map at the start of the device, whose partition contains the volume,
then an optional HFS wrapper, whose embedded volume is the HFS+ volume.
Follow this order step by step instead of rereading in a loop: look
for a partition map only if no volume is found at the start of the
device, require the found partition to contain an HFS+ volume or a
wrapper, and require the volume embedded in a wrapper to be the HFS+
volume. As there is no way back, the mount cannot loop, whatever the
metadata are.

Reported-by: Aymen T <atijari00@gmail.com>
Link: https://lore.kernel.org/linux-fsdevel/45bfa4d7-e9e2-45f2-9e12-a794defae64a@gmail.com/
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: stable@vger.kernel.org
cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-fsdevel@vger.kernel.org
---
 fs/hfsplus/wrapper.c | 80 +++++++++++++++++++++++++++++++++-----------
 1 file changed, 60 insertions(+), 20 deletions(-)

diff --git a/fs/hfsplus/wrapper.c b/fs/hfsplus/wrapper.c
index 30cf4fe78b3d..33dcdcbe5761 100644
--- a/fs/hfsplus/wrapper.c
+++ b/fs/hfsplus/wrapper.c
@@ -129,6 +129,22 @@ static int hfsplus_get_last_session(struct super_block *sb,
 	return 0;
 }
 
+static int hfsplus_read_vhdr(struct super_block *sb, sector_t part_start)
+{
+	struct hfsplus_sb_info *sbi = HFSPLUS_SB(sb);
+
+	return hfsplus_submit_bio(sb, part_start + HFSPLUS_VOLHEAD_SECTOR,
+				  sbi->s_vhdr_buf, (void **)&sbi->s_vhdr,
+				  REQ_OP_READ);
+}
+
+static bool is_hfsplus_volume(__be16 sig)
+{
+	return sig == cpu_to_be16(HFSPLUS_VOLHEAD_SIG) ||
+	       sig == cpu_to_be16(HFSPLUS_VOLHEAD_SIGX) ||
+	       sig == cpu_to_be16(HFSP_WRAP_MAGIC);
+}
+
 /* Find the volume header and fill in some minimum bits in superblock */
 /* Takes in super block, returns true if good data read */
 int hfsplus_read_wrapper(struct super_block *sb)
@@ -157,39 +173,63 @@ int hfsplus_read_wrapper(struct super_block *sb)
 	if (!sbi->s_backup_vhdr_buf)
 		goto out_free_vhdr;
 
-reread:
-	error = hfsplus_submit_bio(sb, part_start + HFSPLUS_VOLHEAD_SECTOR,
-				   sbi->s_vhdr_buf, (void **)&sbi->s_vhdr,
-				   REQ_OP_READ);
+	/*
+	 * The volume header is in sector HFSPLUS_VOLHEAD_SECTOR of the
+	 * volume. The volume can be in a partition of an Apple partition
+	 * map, and it can be embedded in an HFS wrapper, whose MDB is in the
+	 * same sector. So, the on-disk layout is:
+	 *
+	 *   [partition map] -> [HFS wrapper] -> HFS+ volume header
+	 *
+	 * Follow it in this order, each step at most once.
+	 */
+	error = hfsplus_read_vhdr(sb, part_start);
 	if (error)
 		goto out_free_backup_vhdr;
 
 	error = -EINVAL;
-	switch (sbi->s_vhdr->signature) {
-	case cpu_to_be16(HFSPLUS_VOLHEAD_SIGX):
-		set_bit(HFSPLUS_SB_HFSX, &sbi->flags);
-		fallthrough;
-	case cpu_to_be16(HFSPLUS_VOLHEAD_SIG):
-		break;
-	case cpu_to_be16(HFSP_WRAP_MAGIC):
+	if (!is_hfsplus_volume(sbi->s_vhdr->signature)) {
+		/*
+		 * Check for a partition block. The partition found must
+		 * contain the volume itself.
+		 *
+		 * (should do this only for cdrom/loop though)
+		 */
+		if (hfs_part_find(sb, &part_start, &part_size))
+			goto out_free_backup_vhdr;
+
+		error = hfsplus_read_vhdr(sb, part_start);
+		if (error)
+			goto out_free_backup_vhdr;
+
+		error = -EINVAL;
+		if (!is_hfsplus_volume(sbi->s_vhdr->signature))
+			goto out_free_backup_vhdr;
+	}
+
+	if (sbi->s_vhdr->signature == cpu_to_be16(HFSP_WRAP_MAGIC)) {
 		if (!hfsplus_read_mdb(sbi->s_vhdr, &wd))
 			goto out_free_backup_vhdr;
 		wd.ablk_size >>= HFSPLUS_SECTOR_SHIFT;
 		part_start += (sector_t)wd.ablk_start +
 			       (sector_t)wd.embed_start * wd.ablk_size;
 		part_size = (sector_t)wd.embed_count * wd.ablk_size;
-		goto reread;
-	default:
-		/*
-		 * Check for a partition block.
-		 *
-		 * (should do this only for cdrom/loop though)
-		 */
-		if (hfs_part_find(sb, &part_start, &part_size))
+
+		error = hfsplus_read_vhdr(sb, part_start);
+		if (error)
 			goto out_free_backup_vhdr;
-		goto reread;
+		error = -EINVAL;
 	}
 
+	/*
+	 * Here it must be the HFS+ volume. The volume embedded in a wrapper
+	 * cannot be a wrapper again.
+	 */
+	if (sbi->s_vhdr->signature == cpu_to_be16(HFSPLUS_VOLHEAD_SIGX))
+		set_bit(HFSPLUS_SB_HFSX, &sbi->flags);
+	else if (sbi->s_vhdr->signature != cpu_to_be16(HFSPLUS_VOLHEAD_SIG))
+		goto out_free_backup_vhdr;
+
 	error = hfsplus_submit_bio(sb, part_start + part_size - 2,
 				   sbi->s_backup_vhdr_buf,
 				   (void **)&sbi->s_backup_vhdr, REQ_OP_READ);
-- 
2.53.0

