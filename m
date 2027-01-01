Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798799048;
	b=I3Qqj4JxdNeXkhPsXrVaY/ulwvzzid93zGnwPaefDl1EtAe6+ntiYESbLDF83NpAHt7Y
	 ErUPdaMLyChO77LMy3OPkIDaXnyS/RX6wZeP4wHvQKjWrKKyogH5mtr7I9y8k498PFCht
	 kpJkisYdR7K7RC83EK7Fltbu80mWngvj8UbIGNyeXxNukxCU9HMNaGPjdSBHz8sijHWsy
	 X9Cl/0YIew2w9L301bylHBN5iaYO4cnw/asArL+ZR2YnI+Uqh6qtSyhUw668OcV7bnl1h
	 hrX4ZYN0yiSvH1b2nDAD5pb6s+gaoYvnvI2VhTsJY/w/d129TWzb65J615+StG522pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TtNhanUPb+s/ZXfl+Km1HOAkJ1x+zz/YU8sKSTX5pBc=;
	b=bh9/zwhuie+0FP8M4alc8Gs2O3z4xgT5v8O1yXhUr1k/5KuJzXKSB08zLSyMexL44/UN
	 WSO1w/0NtVfbWUiNhkTBkjY4s9g2wONhbqB8T48ZsUp5NK32iLQyGH7lpiNgZKaa+ugOo
	 bu3XSznrJsyYreR+W3S6739l1t5LF0Scf2yCSRoA2CcBIDDAX825PYEQifPYleqKlhazN
	 Umzg0DR0dndeN3RdwqamqliTdtb0EmoCKeXm7FUAWF1Zj1Bk9nxrUrk6KBy3DRiHjamDD
	 5t/p4yrgffVFV04vITPX1RMQdZvxNFue5gqdeii7kwsn++lfAa7iTs6R2J1XtUsLxng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcTAFd95;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF27606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 10:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACF27606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcTAFd95
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so78700175e9.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 02:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798799046; x=1799403846; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TtNhanUPb+s/ZXfl+Km1HOAkJ1x+zz/YU8sKSTX5pBc=;
        b=hcTAFd95URPC0wnsatj30v/4qHrnADaCJeVfZQdFiHK4suCDoM4IuC3dY45MhGKaHt
         5T+iVN3+szEb7532bMVO0YfPemjM7sEF1rTUjE/9c2jsAaA+Xh0AEpsnGdZZRja1UqGB
         hxdMOAAJxoK9ZIhUTU/nXJeDtqz/Q9kmlAm/tHTqK9BJl1uKvVnutQECDXYeeDLInrKC
         yc4jy+vtB/oJe/88XrfBMsQQ2cm/MkBq9Pgm1bo3rqvJVIVG5gKoIjF6pqencaEmdtBq
         F3e2nm33PIavcRByDfAmKsoMUTGwm/ZpDqHwXlVlBxU6Dhz04i8B630NnVvWNwVq+3yl
         GCOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798799046; x=1799403846;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TtNhanUPb+s/ZXfl+Km1HOAkJ1x+zz/YU8sKSTX5pBc=;
        b=zd3Sfwq1AbBtCkOcUr5xyxJMiGEKtX5Mnz2awEJp0YlbEqhbUiAHwNFBpy6MNULEpV
         wdzRwELW3uYZLuQ4+EiPp5/dsT9AlHrUWDvksk/ewc2HrmA1CPIE9pfWLG5Nh4lonMq8
         v/LBr5qi1TP1FwDFD18MeEt3ULngvTiJ2PPsktLYs5aEMwYFXKoK7+IZW91X415su9Kn
         uuNk04Llx+4hYZeUS+eHZRHDKRzUYtpGsi2ek68yzKWQjHl3TNf4oCC2IMj1MepYSFPg
         XoEyqxUMUIybahAQP29dlU436vNoo0KaDn34IvG9GrWGsvDIQBMRNuJOIbc4kak2e8BE
         qBrA==
X-Forwarded-Encrypted: i=1; AL+hErH+QTEjN+vBHuaPBRKspz/DlAbA20KUauxNpmEclv+Ic16BPGi2oxZY8VxB1r/8Ynr7y1bsRrQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKVyQ6yE0hIJFA1WmkezMpAjt1GjHtuE/grvPfLy5lp66V78m7
	/L5Dw9fhNqUNzLHNOCFYjwKMbV6XiSb5MF83Dovc8AKSVTXCPRWx2n0=
X-Gm-Gg: AZFdTZc0SVFEVIW/LPxTYoO30GDV/86e641RnbM3qCaczpvIXGJRKk7FKrqhZ3/zY42
	X2V5c+yByTDCic7Th8oPAG3ueO69wLIwu/B9otOOapfB9KDghPfW2c2RXlHVTcMS83RSLiB5mP6
	jqmIyk5OMdDcKoh+XqZ7epuBlFFts0mLXdk+IUgicI8loIzURnd+ZemlqbNmIM9P77UlXsAJBDh
	aCbTLoDZatD8gEILBjy7meCps3WmvkYsKBTJOhvxejSgTcE+R1D3GTyyOr+iieDvRqV4ee7dgVS
	sX3wPPo/zsFV0DGwiOYvaA1aYjJX3XzCr2TzF2ECnU1lET3tK5CfjzrOY59BYKq6Lc7xDdz2tFG
	rIxr6XbazQ184zHJblKwqdQ8Xo6pE73YPJCRX8AocvYPlIx0o3VgCRrzlhH4L2y4BurMgjVjTlX
	0eK6oQzqsbqyNn/AsYwmPYQOmhi2nM6Kk3Ux66zwhvxb41iFQQjKkdX5p+D7Yk4b/bBtAAla/ae
	OfUs55iXooh+QdVd0gLz9aW0yPqtYbt3OM+ceNVBgPjH1uXYVa6rgqcW2Nz5mu2EP/tHRjVVvfp
	SqiUWTYHlZoNsg8Ml+mZSWvXFMYAvNwdw18D
X-Received: by 2002:a05:600c:3f0d:b0:4bd:c97a:7e96 with SMTP id 5b1f17b1804b1-4bdcf8ba039mr439058455e9.30.1798799045905;
        Fri, 01 Jan 2027 02:24:05 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm1033035045e9.6.2027.01.01.02.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:24:05 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Allen Pais <apais@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-hyperv@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v2 2/2] Drivers: hv: hv_balloon: only free ballooned pages on unballoon
Date: Fri,  1 Jan 2027 10:23:55 +0000
Message-ID: <20270101102355.1971008-3-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270101102355.1971008-1-tristmd@gmail.com>
References: <20270101102355.1971008-1-tristmd@gmail.com>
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

From: Tristan Madani <tristan@talencesecurity.com>

free_balloon_pages() converts every PFN of an unballoon request with
pfn_to_page(), clears PageOffline and frees the page. Nothing checks
that the PFN refers to a page that the driver ballooned earlier. A
request that names any other PFN frees a page that is still in use or
touches a struct page that does not exist, and a range with a large
page count keeps the channel tasklet busy for all of it.

Mark the pages in alloc_balloon_pages() with a tag in page->private,
next to PageOffline. In free_balloon_pages(), look the page up with
pfn_to_online_page(), so that a PFN without an online memmap is
rejected, and free the page only if it is PageOffline and carries the
tag. PageOffline alone is not enough, because hv_page_online_one() also
sets it on hot-added pages that are not backed yet.

Test and clear the tag under ha_lock, which hv_page_online_one()
already runs under, and set it under the same lock. This also
serializes the updates of num_pages_ballooned, which were done from the
channel tasklet and from the balloon work without a common lock.

Stop at the first page that fails the test and abandon the request
without sending the response, as the protocol has no way to report a
failure. The work done for one request is then bounded by the number of
pages that are ballooned. Also reject a PFN that does not fit in an
unsigned long, which is possible on 32-bit as start_page is 40 bits
wide.

Fixes: 9aa8b50b2b3d ("Drivers: hv: Add Hyper-V balloon driver")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v2:
- Split out of the v1 patch.
- Identify ballooned pages by a tag set in page->private when they
  are ballooned; pfn_valid() and PageOffline() alone also matched
  pages that were never ballooned.
- Use pfn_to_online_page() and not pfn_valid().
- Test and update the page state under ha_lock.
- Stop at the first page that is rejected, and abandon the request,
  instead of skipping the page and continuing.
- Reject a PFN that does not fit in an unsigned long.
- Ratelimit the warning.

 drivers/hv/hv_balloon.c | 79 +++++++++++++++++++++++++++++++++++------
 1 file changed, 68 insertions(+), 11 deletions(-)

diff --git a/drivers/hv/hv_balloon.c b/drivers/hv/hv_balloon.c
index 0ae00e784bab6..3edc5a697fb51 100644
--- a/drivers/hv/hv_balloon.c
+++ b/drivers/hv/hv_balloon.c
@@ -500,6 +500,15 @@ static unsigned long ha_pages_in_chunk;
 
 #define PAGES_IN_2M (2 * 1024 * 1024 / PAGE_SIZE)
 
+/*
+ * Stored in page->private of each page handed to the host by
+ * alloc_balloon_pages(). Together with PageOffline it tells the pages that
+ * an unballoon request may return to the page allocator from every other
+ * page. A constant is used so that pages left ballooned when the driver is
+ * unbound are still recognized after it is bound again.
+ */
+#define HV_BALLOON_PAGE_TAG	0x4856424cUL
+
 struct hv_dynmem_device {
 	struct hv_device *dev;
 	enum hv_dm_state state;
@@ -543,7 +552,9 @@ struct hv_dynmem_device {
 
 	/*
 	 * Protects ha_region_list, num_pages_onlined counter and individual
-	 * regions from ha_region_list.
+	 * regions from ha_region_list. Also protects num_pages_ballooned
+	 * and the marking of ballooned pages (PageOffline and the tag in
+	 * page->private).
 	 */
 	spinlock_t ha_lock;
 
@@ -1181,22 +1192,55 @@ static void post_status(struct hv_dynmem_device *dm)
 				VM_PKT_DATA_INBAND, 0);
 }
 
-static void free_balloon_pages(struct hv_dynmem_device *dm,
+/*
+ * Return the pages of one range to the page allocator. Stops at the first
+ * page that is not a ballooned page and returns false in that case.
+ */
+static bool free_balloon_pages(struct hv_dynmem_device *dm,
 			       union dm_mem_page_range *range_array)
 {
-	int num_pages = range_array->finfo.page_cnt;
+	unsigned int num_pages = range_array->finfo.page_cnt;
 	__u64 start_frame = range_array->finfo.start_page;
+	unsigned long flags;
+	unsigned long pfn;
 	struct page *pg;
-	int i;
+	unsigned int i;
+	bool ballooned;
 
 	for (i = 0; i < num_pages; i++) {
-		pg = pfn_to_page(i + start_frame);
-		__ClearPageOffline(pg);
+		/* start_page is 40 bits wide and may not fit in a pfn */
+		pfn = start_frame + i;
+		if (pfn != start_frame + i)
+			goto not_ballooned;
+
+		pg = pfn_to_online_page(pfn);
+		if (!pg)
+			goto not_ballooned;
+
+		spin_lock_irqsave(&dm->ha_lock, flags);
+		ballooned = PageOffline(pg) &&
+			    page_private(pg) == HV_BALLOON_PAGE_TAG;
+		if (ballooned) {
+			set_page_private(pg, 0);
+			__ClearPageOffline(pg);
+			dm->num_pages_ballooned--;
+		}
+		spin_unlock_irqrestore(&dm->ha_lock, flags);
+
+		if (!ballooned)
+			goto not_ballooned;
+
 		__free_page(pg);
-		dm->num_pages_ballooned--;
 		mod_node_page_state(page_pgdat(pg), NR_BALLOON_PAGES, -1);
 		adjust_managed_page_count(pg, 1);
 	}
+
+	return true;
+
+not_ballooned:
+	pr_warn_ratelimited("PFN %llu is not a ballooned page\n",
+			    start_frame + i);
+	return false;
 }
 
 static unsigned int alloc_balloon_pages(struct hv_dynmem_device *dm,
@@ -1205,6 +1249,7 @@ static unsigned int alloc_balloon_pages(struct hv_dynmem_device *dm,
 					int alloc_unit)
 {
 	unsigned int i, j;
+	unsigned long flags;
 	struct page *pg;
 
 	for (i = 0; i < num_pages / alloc_unit; i++) {
@@ -1223,7 +1268,6 @@ static unsigned int alloc_balloon_pages(struct hv_dynmem_device *dm,
 		if (!pg)
 			return i * alloc_unit;
 
-		dm->num_pages_ballooned += alloc_unit;
 		mod_node_page_state(page_pgdat(pg), NR_BALLOON_PAGES, alloc_unit);
 
 		/*
@@ -1234,11 +1278,17 @@ static unsigned int alloc_balloon_pages(struct hv_dynmem_device *dm,
 		if (alloc_unit != 1)
 			split_page(pg, get_order(alloc_unit << PAGE_SHIFT));
 
-		/* mark all pages offline */
+		/* mark all pages offline and ballooned */
+		spin_lock_irqsave(&dm->ha_lock, flags);
 		for (j = 0; j < alloc_unit; j++) {
 			__SetPageOffline(pg + j);
-			adjust_managed_page_count(pg + j, -1);
+			set_page_private(pg + j, HV_BALLOON_PAGE_TAG);
 		}
+		dm->num_pages_ballooned += alloc_unit;
+		spin_unlock_irqrestore(&dm->ha_lock, flags);
+
+		for (j = 0; j < alloc_unit; j++)
+			adjust_managed_page_count(pg + j, -1);
 
 		bl_resp->range_count++;
 		bl_resp->range_array[i].finfo.start_page =
@@ -1369,7 +1419,14 @@ static void balloon_down(struct hv_dynmem_device *dm,
 	dm->state = DM_BALLOON_DOWN;
 
 	for (i = 0; i < range_count; i++) {
-		free_balloon_pages(dm, &range_array[i]);
+		/*
+		 * There is no way to report a failure to the host. Give up
+		 * on the request without confirming it.
+		 */
+		if (!free_balloon_pages(dm, &range_array[i])) {
+			dm->state = DM_INITIALIZED;
+			return;
+		}
 		complete(&dm_device.config_event);
 	}
 
-- 
2.47.3

