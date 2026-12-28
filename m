Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474644;
	b=tq6Hik4ehzp6ttE1qjCv5QYdF4j2e6uw6hv4x+UPL7WABzCLIu5wOeW+wLoVZTkA9qRx
	 6aaPK3dbsgBBdwRNC70sA3+WX0lQm28ESWbzl59u++HszzkhjPUvBbkKC0IpEQMjdygA2
	 S3+ZAMFmoR1BJuKgEqTVmo64A+H5bYzTley7/brKMNSd7cN+I8OV7eWAfQXfrkxlOihq+
	 f2T110cbL8RTCqpIThu6qKzSeJkuAysl1TtqmuMAPC2l2sxdo3kkna9b02IXzpMJqPSA2
	 kwj8j6/GJppEyxkJ22jWOAKWGNxlxAO1+ZE6ksb4aHg9RR7RS0EA4YBavxFUcXhlffw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=P0ExWtrHg/CjYFbfOxuh2soZzEiBzQTalWUwg/9D9qo=;
	b=DOOLPRlAEjk6171IS1IX8oNNFxP+ZBtGyqe8bg8DinWD3AGmUTgUF3QqCBs1AEfMMSwS
	 n68IvMk5EYOXaOC+5Exkt+pkT5Cn1GDAUlCAjFwQRvxbMjVLHadwHDBQSBEyhhtCoCidl
	 UNCFP3HdJpBFkw+7lqieOJsZ8j2lOslMGWhepuvXPx/xdWYQ+iBVXPhpD2n2KjqJmUtSP
	 KTjd6JW0vWGAv6RSdhvXB1F90iIRZbJ3gE8dk9tgklj85wLp6Cj0Vf+2iO+0RSpJtbhdd
	 1zSE6JJssZ++4kDt7RpURR5H3UZGex4/PpviL3oYKzr4krfL2W9dM4I52aZgaUSFkAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwMixCKS;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346DF606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 16:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 346DF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwMixCKS
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-72fdbc0d8d6so1888464eaf.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 08:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798474642; x=1799079442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P0ExWtrHg/CjYFbfOxuh2soZzEiBzQTalWUwg/9D9qo=;
        b=pwMixCKSo6N1VgY/HPrr2/RXIMKkhowwKPERXO0ULOx9ZJhHt2XdmP3tT/2yZ1WDLQ
         XGV4Uy2H/Ct5rgXZ7RVX2LVAIy3mNk+27Hh9nt90t+++tNOFUgWs1QktrfBQJyDRnemX
         4nyWZIEN6Bh+npqdm7dIaBa+n8GUQQHmWomwMwQYRgCBVALulUMqHhUg9Equq/wB8SPQ
         JgmKStAISLrss0DQVoI3DoEBa+27uNGg8tTEWQAupoIPcQKVVWt35BQvIcMH7kDfQBfj
         isZJR2FwJDh6iwelkSbsAOCBjjkNNFgMa2K0ulIF615lW6QwB8QrHKCuPuaFSnNpYmFN
         GH/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798474642; x=1799079442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P0ExWtrHg/CjYFbfOxuh2soZzEiBzQTalWUwg/9D9qo=;
        b=09xp6Sn638p2/jqzCtnZ3N7GkVLp/qZ5VDwTc23lEP0PipCVLPWh3UHlUTnmobbFC+
         PVYVC8ZC28hZszeY9H4LC7jnsHw5hSZAQf5dcr1GklTCzCI35YK+gH8VIckq4L+QMwg0
         UAo00pVhVh5mrdKEDumHA4vPT0Fb8Z5BMv4WtgAhuygZ4G6DqtgGyKLTMSL2YlmdrDPD
         foc6HxHRqBx4lFiShplydDcHTSi8ivwlYGNTUxSex2FAXMXjlNz6aM+htHyFa7k6q/QM
         XfhRTbjeBuoF7AzeyoQBh6qarjmt4UZoK/qd6hEuiM4yjfKpiBPOW0UbUSo9DRWDpLD3
         FqDA==
X-Forwarded-Encrypted: i=1; AL+hErHXtdUsosgA9JFDJzjeGX/5luYuGyXScVbOPW9Y8VjHYW5KEQHvgOXeqC4NycFi8iADf3ciUBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF81uott+I0WUo9+ktpP8UdWMG8hIRJMjZzfkirPDPKyQ6hLH9G
	+ySgPrDClfC+XI+J/d3ZxGdkVhZx1hg4lsbVRs0Mt6HW/xLII7bdD/Od
X-Gm-Gg: AZFdTZfow//U+Amj52vOlpRaIkHfbuSbWBhdPt25k4Sil3Y2rLFjxBX9PeO7akxzH9j
	pBk2gKo5bMQW/yAL0sjkdbzjDAznGG3fN4BWPWynCMecp7SoKS+J6GDn5tgwrMAS6lvhcUagsWn
	xXgddkHlbCswLqTznwTX0PlML19bsEaZZVyx9BgXoe+4ZEku3c+LcHzzNsg1WZUFxk8fWd45J50
	lc1chJUoSzKiLbTtMZFPNb2KsxfCaluQfUdLGXtXDpTvnrlBtRMCjs9k6rk4jJH9amFZY4+mWFT
	5AaQUdnI6jxYIxbd81oK4PuJfjqEsGADQWietHpwi2KqMVT4fUvaByWNvENuu/6Duo8UjMzrDub
	kgAXRvVz1pAq2ok0Vn8a9v/0PIHM62nQc2GlR5lJ/Jr86WLCjCf1ei6m36X6SY4g9AjIRIEFDGX
	95HuvIF2X0dgueCB7uLN98mSBghYUwSDmn3ldHpdv97kZQyK02eTMNCz6DnhoAKVbvNzVZLQfta
	Mq/5oHtmqya4JBYss/fV6+vP13Mg2lxP6h/GDbopwXbwmFDNU0WPp2DpT9RaaKnLeX5RWpD/kMG
	6QAYCI5a/nyzYViaki2MF7bNX9u1Ny08W4Q7ViiPXGaHp8A83lk/sOw7beM+LX6oUojkYWCqWl0
	QIwflqGH7AzIM7A==
X-Received: by 2002:a05:6820:a659:20b0:71b:e3e7:82c8 with SMTP id 006d021491bc7-73ac5fbd1f3mr10543748eaf.46.1798474642192;
        Mon, 28 Dec 2026 08:17:22 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5294c4dc7e2sm6040372fac.4.2026.12.28.08.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:17:21 -0800 (PST)
Sender: George Gaidarov <gdgaidarov@gmail.com>
From: George Gaidarov <gdgaidarov+lkml@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: dsterba@suse.com,
	mason@kernel.org,
	wqu@suse.com,
	johannes.thumshirn@wdc.com,
	fdmanana@suse.com,
	gality369@gmail.com,
	George Gaidarov <gdgaidarov+lkml@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] btrfs: clean up the reloc roots if the recovery of a relocation fails
Date: Mon, 28 Dec 2026 16:15:03 +0000
Message-ID: <20261228161503.3697222-2-gdgaidarov+lkml@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228161503.3697222-1-gdgaidarov+lkml@gmail.com>
References: <20261228161503.3697222-1-gdgaidarov+lkml@gmail.com>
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

If merge_reloc_roots() fails while a mount finishes an interrupted
relocation, btrfs_recover_relocation() skips clean_dirty_subvols(). The
roots on rc->dirty_subvol_roots are then never released, and each failed
mount leaks them and their extent buffers. With CONFIG_BTRFS_DEBUG and an
injected -ENOMEM:

  BTRFS: error (device copy0) in merge_reloc_roots:2037: errno=-12 Out of memory
  BTRFS warning (device copy0 state E): failed to recover relocation: -ENOMEM
  BTRFS error (device copy0 state EI): open_ctree failed: -ENOMEM
  BTRFS error (device copy0 state EI): leaked root TREE_RELOC offset=5 refcount 1

Without CONFIG_BTRFS_DEBUG the leak is silent and has no other effect.

Call clean_dirty_subvols() after an error, too, as relocate_block_group()
does. After a fatal error no transaction can be started, so it only drops
the references, and the relocation is left for the next mount. After
-EAGAIN in zoned mode, it also drops the reloc trees that
abort_reloc_roots() has put on the list.

Fixes: e549093c11a2 ("btrfs: zoned: don't force read-only on transient -EAGAIN from reloc merge")
CC: stable@vger.kernel.org
Signed-off-by: George Gaidarov <gdgaidarov+lkml@gmail.com>
---
v2:
- New patch in this series.
- Tested by injecting errors into the merge of the N-th reloc root, with
  KASAN and CONFIG_BTRFS_DEBUG: -ENOMEM and -ENOSPC on RAID1 leaked in 8 of
  8 cases before and in none after, -EAGAIN on a zoned device in 4 of 4
  before and in none after. With the patch, btrfs check is clean after the
  next mount in all cases.
- The -EAGAIN case needed injection. Since 86c76a3fcde5 ("btrfs: zoned:
  don't fail start_transaction() after a forced commit"),
  start_transaction() only passes it on from a failed commit, and then the
  filesystem is already aborted.

 fs/btrfs/relocation.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/relocation.c b/fs/btrfs/relocation.c
index 3f5dc3bac0a24..51282b1c20c72 100644
--- a/fs/btrfs/relocation.c
+++ b/fs/btrfs/relocation.c
@@ -5779,17 +5779,23 @@ int btrfs_recover_relocation(struct btrfs_fs_info *fs_info)
 	release_recovered_fs_roots(&recovered_roots, false);
 
 	ret = merge_reloc_roots(rc);
-	if (ret)
-		goto out_unset;
 
 	unset_reloc_control(rc);
 
+	/*
+	 * Even if the merge failed, some roots can be on rc->dirty_subvol_roots.
+	 * They hold references and must be cleaned up, as in
+	 * relocate_block_group().
+	 */
 	trans = btrfs_join_transaction(rc->extent_root);
 	if (IS_ERR(trans)) {
-		ret = PTR_ERR(trans);
+		if (!ret)
+			ret = PTR_ERR(trans);
 		goto out_clean;
 	}
-	ret = btrfs_commit_transaction(trans);
+	ret2 = btrfs_commit_transaction(trans);
+	if (ret2 && !ret)
+		ret = ret2;
 out_clean:
 	ret2 = clean_dirty_subvols(rc);
 	if (ret2 < 0 && !ret)
-- 
2.56.1

