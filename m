Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633870;
	b=GSqdsSApqvLtvEF7+8614ArelOZYf36Hi1YJJ0DzKkckNx0ECnPBGkpr/6jACEyBfcAt
	 5WZsqER5NQBpodrqwPLwPfOLrAb/qlKY5VHHMWIjdRtI0vC9z/rfvLLQi5FWvAS0tzC7W
	 kfHgfKK33p6/ozHc11/v+ebvrhVZYmam8XRtRlTqIYb5NdmDlE32uoS07PdYF4n89/57Z
	 t+NkPGH0Okqw0emOGp+viyDINxjNb7UySSyCcXH+QsEjx8l5a0/FUrKLu0R8dTH/q7HO9
	 LFnyZxEJAQ/RsiLmhiRkbnRHiXSLGVXFcv9drUGkNIPwFcZOrd3XquBz1dlICsNC/BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=INlLCdyixkBSxsqPS75gMAGVzpEqbGbxcI1TH4g0/MA=;
	b=aupAlQLzLhKMKd28gAjceZW6cdl5cyJOaZ6KwGpBhTuqhfRyd+jxnYcOU+PIlPU11fEG
	 E8G9A4YH8RWAB6OU3puDZzcTznl7QeUUgaZ6NRpwIedNzfpTOe5kF16s0r4MAcgQdLfvg
	 ZqKA90ESpKaYGtvNEbOsScAGyRAmbTcF+ON7/VMnIULPGk03Bpx/1cZOWufkyqIL9KFhj
	 +Wiup/Gp3ZPt9XbUBQquVrJLOC2NMlxqS2q1v/dcIvyDR1cZ7lWzArrJV+29llXJfT41p
	 dxVLbXNCz3RhhnvTEShvbKAxkKt6ucv41Sz7fBIHVKM1UQJoMG8f5irbqiWawREmTTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f4O+65v9;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDFE7606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 08:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDFE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f4O+65v9
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso5344962eec.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 00:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633869; x=1797238669; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=INlLCdyixkBSxsqPS75gMAGVzpEqbGbxcI1TH4g0/MA=;
        b=f4O+65v9NFQ3+ZuCIYf1QTYqPu9wbCbXkVv0nc3/1GUHFu+zTuU5wOP2cGc1J94wkw
         W1tWiqO9zt8MooLVc/dPXxkV2SVJ8GQ0YxdQ5eMN6q0yl0uqLZG3VD3z5HXipQAoBqfs
         5cGrxS33HQrepXt52IS4XhwCrrt3Sc8hFkw12D11uVTtZI3DcwlJOPvZOkc+KV8LJ3UU
         9tnXAwrINydXYj7CJp1a1hdvlGWmw2k6DpaklG5Mtlvf1xd0DH5OdB3QOHb8vZPP4d8p
         P/wNoe79K1DjrDTqTK1awbwSIsYYc9gkLbRd5WmPHH2keOvGkerHhwyyrVOhW017/UqR
         6vww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633869; x=1797238669;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=INlLCdyixkBSxsqPS75gMAGVzpEqbGbxcI1TH4g0/MA=;
        b=jtGe33cbf2WRsqVegCD9Zm+IKAt1cm3jlgctRBJxepuiawPtTrE7+D9IA907Fb1d+k
         6M9qkhGvzsMwgXLd8/Wi3oVlDVxb14YkIqv8tuCCNzIocqwu1TN8iNivYLHXgZOz8394
         o3wAzrXuuLIoNRUuV229EDqGKzHQ61jtnJeWQ1axx62LeZofplFde92qD0UTBS0TPgf9
         oA5FpQNCylo+plQ/bvimSOHuS8JrrE6aLXK4r6CEFcIzS2f7bEiI27pO18rOK+fevSG2
         /hZDJq7CAlMGkmgFtfyED4KWFcilpQFx27zKrx/7JcvvFs9IbhQyZxMzyGFOKLq1aT6k
         sRVA==
X-Gm-Message-State: AB4q+uF6v3XFEqp6dYKE2TLxEMc6I0RGQP6rmXRyz6gnw4xh7DtxtxG/
	Om0emZPpSs7A2oOWZa5Ktuuf97nze+9JJ66F1EyePO0LoLo6UWOxzTcC
X-Gm-Gg: AZFdTZfFbgQYjTmDe8mna2PJqyfO7wgizUSd0CaqwsHTMdBG+kvY3Ko0V2uw5GjBOBe
	Bm88PeiDxrog2CMLoYX3TpaudF1c/2sMuiAoJXaayUiwGCF7w/lkqBRGSrY7AsM0Neqwbrg5zB/
	6wyjxn9zxDGMqGi5TDuyEb9nhJTQFzQafIOf+KKEVbumPAJFJtxQXmxopJbYm0sLy/KAWJHWxOa
	V50WFz3dzXvQvaat6t6u2L6o3KUeQPCzbnhrO2Sx3RB4NFDkc24mqRYO6i4JZxEjpetOUrlhgor
	NSsP2n9RNRqm5zKgoRHSk59h9wl4G7N/SpcjS6H630wntJ4ZUj2wzePUF+UwpZW0O05uw3i8KlF
	OwV07Lwa6bfH8B+ydJhYgvtLiZSfZZjvNxoeyQyNU0CFpKXQguYTLsSYcz8v0Db8X86GkAQdqdh
	84ymCox0wDHfJ7hWVdC8m51MORWl1C+l7Wf+qfSuFDDllxvWPIqVAksgw4O/2XlnVG40SslDjEe
	kzvXfJTWzTvd/ZQhqrL7N9hV3Ho2FavFVfmp/v73JOByjIFLn+ag7VKspCUG0f6/tpJ6g6qYl/x
	YhzIEfy1hpmNkO4EAf9opaqi8vngXP4OkWQNAf7HaUHgSDP2I7wuUDcG+vh913KqLGpVByl2mEI
	dMkzau8l1o9oE7Z/JBuwYDZLq
X-Received: by 2002:a05:7300:f281:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38751fe26f1mr9216019eec.1.1796633868680;
        Mon, 07 Dec 2026 00:57:48 -0800 (PST)
Received: from 135vml.. ([121.152.194.236])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm44352520eec.14.2026.12.07.00.57.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:57:48 -0800 (PST)
From: james <james010kim@gmail.com>
To: james010kim@gmail.com
Cc: stable@vger.kernel.org
Subject: [PATCH] rapidio: mport_cdev: fix use-after-free on repeated RIO_FREE_DMA
Date: Mon,  7 Dec 2026 17:56:54 +0900
Message-Id: <20261207085654.618789-1-james010kim@gmail.com>
X-Mailer: git-send-email 2.34.1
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

From: James Kim <james010kim@gmail.com>

rio_mport_free_dma() drops the owner's reference on a DMA mapping but,
unlike rio_mport_obw_free() and rio_mport_inbound_free(), leaves
map->filp set.

The initial reference taken by kref_init() belongs to the file that
created the mapping, and map->filp is the only record that this
reference is still held.  When something else also holds a reference (a
vma set up by mmap(), or a DMA transfer that is still in flight), the
mapping survives the first RIO_FREE_DMA, stays on md->mappings and still
matches the caller's filp.  A second RIO_FREE_DMA on the same handle
then drops a reference the caller does not own:

  RIO_ALLOC_DMA    kref_init()                      ref = 1
  mmap()           mport_mm_open() -> kref_get()    ref = 2
  RIO_FREE_DMA     kref_put()                       ref = 1
  RIO_FREE_DMA     kref_put()                       ref = 0
                     mport_release_mapping()
                       dma_free_coherent()
                       kfree(map)
  munmap()         mport_mm_close()
                     map->md                        <-- use-after-free

The coherent buffer is released while it is still mapped into the
process, and mport_mm_close() later reads map->md and drops map->ref on
the freed object.  With a DMA transfer holding the extra reference, the
same happens in dma_req_free().

Fix this by clearing map->filp before dropping the owner's reference, as
the outbound and inbound free paths already do.  A repeated
RIO_FREE_DMA then no longer matches and returns -EFAULT, and
mport_cdev_release() skips mappings whose owner reference is already
gone.

The bug is reachable from userspace via the RapidIO mport character
device interface.

This was reported as a pre-existing issue by the Sashiko AI review of
the dma_req_free() fix [1].

Link: https://lore.kernel.org/20260723235220.588424-1-james010kim@gmail.com [1]
Fixes: e8de370188d0 ("rapidio: add mport char device driver")
Cc: stable@vger.kernel.org
Signed-off-by: James Kim <james010kim@gmail.com>
---
 drivers/rapidio/devices/rio_mport_cdev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/rapidio/devices/rio_mport_cdev.c b/drivers/rapidio/devices/rio_mport_cdev.c
index 40d2953a9..90f037060 100644
--- a/drivers/rapidio/devices/rio_mport_cdev.c
+++ b/drivers/rapidio/devices/rio_mport_cdev.c
@@ -1140,6 +1140,7 @@ static int rio_mport_free_dma(struct file *filp, void __user *arg)
 	list_for_each_entry_safe(map, _map, &md->mappings, node) {
 		if (map->dir == MAP_DMA && map->phys_addr == handle &&
 		    map->filp == filp) {
+			map->filp = NULL;
 			kref_put(&map->ref, mport_release_mapping);
 			ret = 0;
 			break;
-- 
2.34.1

