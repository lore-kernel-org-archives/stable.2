Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825613;
	b=RkXMLrlTfzIqGSfb906BTfDwgonetrzl6sK7NkQjOnYBoPMM0Uqhv4WsfwfXzzh2EyTq
	 pdkCiUl6RH9jCZiwq1IqNjIbji05qBLg8X3Gx6DL4qMZ5N5scq3SGO6wQ7BeM+1rXsCEH
	 Be2vxlbnT+WXySA8DjnLWLGr6IBWS5v5ggF+l1GY+xpqb+yKlfzknJU1w6MOC7DC48ySe
	 MzsZFEwusKhGWWh/9DtiolVy1LahsZFlamjnH+mcEYfzwxFhiRg0otLAGWrqPcY5sY4nY
	 +viIKjsVqhppgqcy2sKMYTlb5gon0uKhGzlb1yRZVFS8bQcRxLknsQn2Wtceg5dVeEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825613;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=A/2mooYLIcsZvKsFbg4abPzSU2P9LkgzPmz2yM9M2zs=;
	b=PDT7rCxpGIMGk0bCLxnB2VmJOcg3LxxtBIIBO3K+SeoRIHpI321n+cFQEGE0GJU1n08E
	 wZR7rPj4jSwVb00mP+moHcqb3PbkgWjC/TbHz5coyzIbiF9xLk5TBw/rX7UkwAHqKat4Z
	 VohWwRUZIZioYuPCcUoBHE+03KUoKXgg6XRUZHYCz5bMnEKk3yHWkQWneKQa3ugiQPShQ
	 piSZPFpOk7L8BmOlZAMbGuW/8FSBiwlBqu7aAPXy6EIT78xrgLdZiYb7bPzT2dGXLC2Em
	 uubQEnsXR6IP7w5h2grnLQGZ8YhjlxD94gv8LGQ2TIyL75SfGO0Q14i/tRchPlKNaKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=invisiblethingslab.com;
	spf=pass smtp.mailfrom=invisiblethingslab.com;
	dkim=pass header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=jIZzYdaG;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XSsyyXgw;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18852606A68E
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 17:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18852606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=invisiblethingslab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=invisiblethingslab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=jIZzYdaG;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XSsyyXgw
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 56538EC0509
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 12:46:52 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Fri, 01 Jan 2027 12:46:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	invisiblethingslab.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to; s=fm1; t=1798825612; x=1798912012; bh=A/2mooYLIcsZvKsFbg4ab
	PzSU2P9LkgzPmz2yM9M2zs=; b=jIZzYdaGS27pFoiiUQ/qXq+roDVmdNm7chFk4
	xJbFlbUYmzZQQj3a2i2bcPv8TpTDrwRJFvmNJiJhMLUXNZyUBDWUVP65sccckIPJ
	J4LHtqlAiLgCLcyZdwKzVe+41lPN/kYgP+DQaE2qtNY4sf7KvDH0yMABCiHAiE2Y
	yxwcDH0s2UZhYQ/GQf6nPKQnCzW1UsbdsblqZfr7QRPNw/J5LTIoimBB1gJiWYww
	jQTID1AwLb+tzZ0cEWLWCEDjZ3bd/UrtgUeeJgygY9AqLAzOy1cFlHO6E5Hae4Rf
	lgMkT1D22FVIasW2oRyBM3YPb+pyTT2xZIhp+65e2uWPXlqaw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798825612; x=1798912012; bh=A
	/2mooYLIcsZvKsFbg4abPzSU2P9LkgzPmz2yM9M2zs=; b=XSsyyXgwS7ro/5Gbp
	B5Etsb1O2rBZVUQsxOBNmuUCsjBD+NX5Iag/jvEwALwQ3riIZuuVshArMatKvA+2
	UZ9sHYqdDAqhcbdSrYQojVqK90U1GAUu1W47auoJ/StQfL1DPDvOXbO68mk/xFcX
	v8Xw/2gPr4eqIaThi6hyUkcAdj5RjKxCiKiPx3+jXgOOZDqZeT1vqfN57h7Ba6HN
	OJEu7JVcCv/ryz2Tn3IcC/Mq//9+HBxk7AUVYM3z0nyC0WlFRKvbzxhrKMhKbvV2
	zRubCvNqqb4m4RsmhfI+IX9/vjeWGZ29FQbZ0EWfmqAOkSwZfXwIFKGeemf57ZZ1
	IYCNw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=invisiblethingslab.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798825612; d=invisiblethingslab.com;
	mf=PHZhbEBpbnZpc2libGV0aGluZ3NsYWIuY29tPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Ny99yBINiYTkmuMTpaMptTvqThrkP065vM0NW7fjkkxfZL0
	bVRJUYf/ZOXUZbrLM3BGUC9XLQ/nS/+YykCV576yNT4uacxqGGV++1A8g3RO0kC0
	DHKezxE/jcelGvKSB1lNaxabOIGitdBEMxmpbiA3MsJK+MuKB0GyQirNVR6HCXA9
	H2F17phAtrO2/TFgtVn0axUgxoM06iK5yw2pz4j/8GdrP1xaNOYpI8Mu5QVuTd72
	YzUfU3oFy9o2ohVc+nmA1i74sCpidZF7eOeDJqxiGDcWMc2GTlyugHFqn45x1n2p
	j628iiN/7vzR1+W07lJw4FcquVAQrfjgGFHgz5g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:cqxekX7tcUxSL0fLZkUoIkp6h5LjLQHm5HQV32rKj9A=:a9zFcz2zMB3PaxdQGmDnKK/88S4VOFH0uuHIXuYeFmA=;
X-ME-Sender: <xms:jOY3a1sN1SCgegEGRw4nb8KDJekDhgsRMJy-S2SWf490MQQYJp0a6Q>
    <xme:jOY3a7K9RKyplQcMs82I574izdHDNCmAbsmaZvUnAXG5zMDdDPt8CZAToHVl_dI-n
    jz-IOw2iY7J-HVEvSgmWIFGE_XkUIiebpLqenPFMZMWLllckg>
X-ME-Received: <xmr:jOY3a8qTuNGlUsi7eQ-qpj21CJiYkNXKp5D1WYygk56sLJV0V8MhfTa3JCkf9JZiNyBp1NsQH0KF-Zzzf_B-3AAAeYFsLQ>
X-ME-Proxy-Cause: dmFkZTGD24/jYJ3DGBRGSJTwaMbk+uoSjabn+F/OZxaTFQtIqvu/UOxLC2mKFJwRSR1WB7
    kJ83bTBsKJ1u1xjtWzehKrQ/DKxZoHxG9ccBXqSWM6B9/BJ+6brylDUO7xIY6ASCQ7PLrw
    9zib6egeUNf43xMlUo8IQGYHpAZlEJi4XfUWNp9Iqnr3te+H6zZakOWoWOtuYgaE+riNbM
    SqYW3Wl8dwDEAAVx7dEQwW5Y6/16YVsWBIDThP9aoJ3XpmRXXCUljZduLx2gBcuQrKvxhl
    l0BrdcQQjZDvpMKR155I/r5/m3hzYp7BBu+sLiXuWOdrjj+Qciiy0o69d1mQTzGZtWuiAa
    N5638A9WhdgJ4ahbHKK2w/ORWJEGQtYo9Uuy0wxIy/9gJwz6AOHSzk3wqOCkvbIgsiAGW4
    IjSw6dyAwr2ndktdKjHfAop1emAbWJadM3LRMfJS26VbaRee/BrmC4xiVAEoIu1542DTw7
    WLYjosZRlIUkVTanDzwvCFmI4O8m7M0nTxIMuKVXYAkABZ8EOHm6ZNZoPpAWws/SeNgdtF
    0OrYaukDDazACsVmCcmtU2jNJQgW95rMHfU4oCGiJMt1cS8jcvoEIYPCrRdbkicIgUmTql
    HHN4z/zcfhvsvRQVg4e0gSXCEQOlKTHRpZcA4miJGF1FqLBxbhP6N1gUkHlw
X-ME-Proxy: <xmx:jOY3a2VcXChISainComcQqcEU1Z2R9eknzYkp5oA_JBiuKvG4TpiDg>
    <xmx:jOY3a51i6bQmacTErNFtnFnriCkuqdPxOdnzU1ahZ1Bq2OrPmc314A>
    <xmx:jOY3a1RSNPXAGvym9q-TM7-qS3eW3rmizqoflR9gyBRIUkX-mIf8GQ>
    <xmx:jOY3a9QNGUYRNVX6O0yhjqjNk9EX3_WoFU7rFVQpmYrBJw01DS1aeg>
    <xmx:jOY3a7HJruiPfzVH_dyJHNwHt_FFnz8TfTMWr4W11pJ9_31Gn2Hvu1fc>
Feedback-ID: i001e48d0:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 1 Jan 2027 12:46:49 -0500 (EST)
From: Val Packett <val@invisiblethingslab.com>
To: 
Cc: Val Packett <val@invisiblethingslab.com>,
	=?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Oleksandr Andrushchenko <oleksandr_andrushchenko@epam.com>,
	Jiqian Chen <Jiqian.Chen@amd.com>,
	Huang Rui <ray.huang@amd.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/5] xen/grant-table: fix tail run corruption
Date: Fri,  1 Jan 2027 14:45:49 -0300
Message-ID: <20270101174635.42972-3-val@invisiblethingslab.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101174635.42972-1-val@invisiblethingslab.com>
References: <20270101174635.42972-1-val@invisiblethingslab.com>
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

When importing udmabufs into virtio-gpu in a Xen guest to share them
with the host, a NULL pointer dereference would sometimes happen in:

  (inlined: get_free_entries_seq)
  gnttab_alloc_grant_reference_seq+0x2e0/0x350
  xen_grant_dma_map_phys+0xbc/0x1d0
  xen_grant_dma_map_sg+0x7d/0x130
  dma_map_sgtable+0x1d/0x30
  dma_buf_map_attachment+0x7e/0x240
  virtgpu_dma_buf_import_sgt+0x4b/0x130 [virtio_gpu]

The issue was that when get_free_entries_seq's fast path consumed the
tail run exactly to the end, last_free would point at a ref that's now
been allocated (while *tail_ptr correctly became LIST_END). As a result,
the next fast-path get_free_entries_seq call would get an overcount from
get_seq_entry_count and index past gnttab_size.

Track the owner of the slot tail_ptr points to (the predecessor) in a
separate variable, and use it in the fast path to recover last_free.

Fixes: 02a9e681a3f7 ("xen/grants: support allocating consecutive grants")
Cc: stable@vger.kernel.org
Signed-off-by: Val Packett <val@invisiblethingslab.com>
---
 drivers/xen/grant-table.c | 35 +++++++++++++++++++++++++++++------
 1 file changed, 29 insertions(+), 6 deletions(-)

diff --git a/drivers/xen/grant-table.c b/drivers/xen/grant-table.c
index ea950a46ea0d..fc35a852572d 100644
--- a/drivers/xen/grant-table.c
+++ b/drivers/xen/grant-table.c
@@ -89,6 +89,11 @@ static unsigned int nr_grant_frames;
  * of consecutive free grants ending with gnttab_last_free. This pointer is
  * updated in a rather defensive way, in order to avoid performance hits in
  * hot paths.
+ * gnttab_tail_pred is the grant ref owning the slot gnttab_free_tail_ptr
+ * points to, or GNTTAB_LIST_END if it points at gnttab_free_head (or is
+ * NULL). It is needed to retreat gnttab_last_free when the consecutive
+ * tail run is consumed in full; the slot owner cannot be recovered from
+ * the pointer without scanning gnttab_list.
  * All those variables are protected by gnttab_list_lock.
  */
 static int gnttab_free_count;
@@ -96,6 +101,7 @@ static unsigned int gnttab_size;
 static grant_ref_t gnttab_free_head = GNTTAB_LIST_END;
 static grant_ref_t gnttab_last_free = GNTTAB_LIST_END;
 static grant_ref_t *gnttab_free_tail_ptr;
+static grant_ref_t gnttab_tail_pred = GNTTAB_LIST_END;
 static unsigned long *gnttab_free_bitmap;
 static DEFINE_SPINLOCK(gnttab_list_lock);
 
@@ -196,8 +202,10 @@ static int get_free_entries(unsigned count)
 	gnttab_free_count -= count;
 	while (count--) {
 		bitmap_clear(gnttab_free_bitmap, head, 1);
-		if (gnttab_free_tail_ptr == __gnttab_entry(head))
+		if (gnttab_free_tail_ptr == __gnttab_entry(head)) {
 			gnttab_free_tail_ptr = &gnttab_free_head;
+			gnttab_tail_pred = GNTTAB_LIST_END;
+		}
 		if (count)
 			head = gnttab_entry(head);
 	}
@@ -207,6 +215,7 @@ static int get_free_entries(unsigned count)
 	if (!gnttab_free_count) {
 		gnttab_last_free = GNTTAB_LIST_END;
 		gnttab_free_tail_ptr = NULL;
+		gnttab_tail_pred = GNTTAB_LIST_END;
 	}
 
 	spin_unlock_irqrestore(&gnttab_list_lock, flags);
@@ -231,6 +240,7 @@ static int get_free_seq(unsigned int count)
 	grant_ref_t *last;
 
 	gnttab_free_tail_ptr = &gnttab_free_head;
+	gnttab_tail_pred = GNTTAB_LIST_END;
 	last = &gnttab_free_head;
 
 	for (from = find_first_bit(gnttab_free_bitmap, gnttab_size);
@@ -258,13 +268,17 @@ static int get_free_seq(unsigned int count)
 			gnttab_last_free = from;
 			from++;
 		}
-		if (to < gnttab_size)
+		if (to < gnttab_size) {
 			gnttab_free_tail_ptr = __gnttab_entry(to - 1);
+			gnttab_tail_pred = to - 1;
+		}
 	}
 
 	*last = GNTTAB_LIST_END;
-	if (gnttab_last_free != gnttab_size - 1)
+	if (gnttab_last_free != gnttab_size - 1) {
 		gnttab_free_tail_ptr = NULL;
+		gnttab_tail_pred = GNTTAB_LIST_END;
+	}
 
 	return ret;
 }
@@ -296,9 +310,13 @@ static int get_free_entries_seq(unsigned int count)
 
 	ret = *gnttab_free_tail_ptr;
 	*gnttab_free_tail_ptr = gnttab_entry(ret + count - 1);
+	if (count == gnttab_last_free - ret + 1)
+		gnttab_last_free = gnttab_tail_pred;
 	gnttab_free_count -= count;
-	if (!gnttab_free_count)
+	if (!gnttab_free_count) {
 		gnttab_free_tail_ptr = NULL;
+		gnttab_tail_pred = GNTTAB_LIST_END;
+	}
 	bitmap_clear(gnttab_free_bitmap, ret, count);
 
  out:
@@ -342,8 +360,10 @@ static void put_free_entry_locked(grant_ref_t ref)
 	gnttab_free_head = ref;
 	if (!gnttab_free_count)
 		gnttab_last_free = ref;
-	if (gnttab_free_tail_ptr == &gnttab_free_head)
+	if (gnttab_free_tail_ptr == &gnttab_free_head) {
 		gnttab_free_tail_ptr = __gnttab_entry(ref);
+		gnttab_tail_pred = ref;
+	}
 	gnttab_free_count++;
 	bitmap_set(gnttab_free_bitmap, ref, 1);
 }
@@ -369,6 +389,7 @@ static void gnttab_set_free(unsigned int start, unsigned int n)
 	if (!gnttab_free_count) {
 		gnttab_free_head = start;
 		gnttab_free_tail_ptr = &gnttab_free_head;
+		gnttab_tail_pred = GNTTAB_LIST_END;
 	} else {
 		gnttab_entry(gnttab_last_free) = start;
 	}
@@ -776,8 +797,10 @@ static int grow_gnttab_list(unsigned int more_frames)
 
 	gnttab_set_free(gnttab_size, extra_entries);
 
-	if (!gnttab_free_tail_ptr)
+	if (!gnttab_free_tail_ptr) {
 		gnttab_free_tail_ptr = __gnttab_entry(last_free);
+		gnttab_tail_pred = last_free;
+	}
 
 	nr_grant_frames = new_nr_grant_frames;
 	gnttab_size += extra_entries;
-- 
2.56.1

