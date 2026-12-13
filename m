Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797132857;
	b=zZ6XiDHxf2S8ABngXFyBxb+9t3STbBsN6Aaq0vcfUVgrskdmJLkka1dp/kd64i0NMExi
	 pcpJQe+9lpVnknn6eZW5o+UajBiu++xaNyYWR+HuUDAShBqomGLQbE6SX3C4Q0DRZrMqU
	 cX6Js6dSSBOU61G2cytwm+aFpE0Xii+sASwtwkcgg7EQ79HlEPlRGWaGovsN0unodrbrb
	 LPq92SO20XLjrzKSvra+Rr6EjRKx9PSMZHHRkmGzBtX08VgT/K0VxFyuGT1CpaiqY8sIi
	 O+lyNxIg0hGc+3TGO0xuK6n9PdK8a64+2nji8dSXuhPuQ7zGXzjAUt6BPMwgonNU1rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797132857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7RLSRfcFKu6bei6NcbOyelgvjXPjPhJcEGW2n+io4z8=;
	b=zHGdZuXPZLY2q3X5733uteIiWTVRDdLXuNt8ZuYiu80R+YqNEGMcH3qccbD0IXWI9DEF
	 LvL7/KPvOcpRX4SeoMHEuFhO3CGtYhDwPeCDlhankNaICOge9EpoytLGJvFiHM5SA0Qw4
	 ghBX1qSEFYWS/iHiGvTw59bBxUPkIKXOTkpKYf0rw6Ok04TLFV3gkS6IOT0BE7qaMzPNX
	 /kt/nMVTCG21E6nlEjVLCSS3DA10GLhsGlHVMOyF+VtL0I1FPIeMqVW0dhwGMShxTZWYj
	 bNAeGb1igH0mb8EeqgUzOTZwg2ILZTmJlHjRa/GAoChXotQC2e/pnBQc5pbNMighhaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=HdJb0+qi;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E67B606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 03:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E67B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=HdJb0+qi
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd69954c755so1691871a12.3
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 19:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797132855; x=1797737655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7RLSRfcFKu6bei6NcbOyelgvjXPjPhJcEGW2n+io4z8=;
        b=HdJb0+qiCtDC2A6bfQ8kXijopVfrneYoz0a3ouq5ZYDy7+itrNYrBSgGlziuQcPzNO
         5jQovqfrli6BMSZSqJvK3FCmWtrF9a3UnfZ6qu54sUd4Noc9Gk3LbZtpRerriDf1qiz7
         heUg0R0jOKS5cy2/oO3zohXNBUm5io1zWvuEmfo9LMhnqg1VzH6Tz4kW8fvA8z4F+WWG
         7WvZMouNwWmAsEGIr9bkfliKxyYcXQCzCDZfZeh5q8YyRzE381wmA+7zE1dIDPYFMFbc
         nZ5OBb7nYy72NTeYvjfz3fNNxXes4rWKy5QUYaYhLvo7/CgNgGdBD+drTCPJjpdjezTX
         UOvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797132855; x=1797737655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7RLSRfcFKu6bei6NcbOyelgvjXPjPhJcEGW2n+io4z8=;
        b=H+VvWrOK1QgWFvMXVgmRpZAlClaidzP7gl+nV4jSKRhJaj3wSPgmt70SZkOpiHQLxr
         zttzP3FGrhUO+mpAPQhUXnmpG3IfU3u4rbTNSVkfiYOp72MfXQvMHIc/2YQOzCaR1AxU
         JcfYLbbj7edbXBZ7o7pHQmUkOcZvO06YPnsnydD0MbY1nWw5QqOD3MGnLzpsjmRnPkhW
         +zlXMgr9LBOWJ+xbkaznGa6Yr2bFvqaaJnxYApji4Ukc68Y8OpKtEU4jYqN/c6m/rWI5
         GkK6XHofGIzReu/QLV8iKkAsv8NJrZV7ECOX5pDFNsnllJT7xBa0jV4LBusqQi4SUB2X
         nk4A==
X-Forwarded-Encrypted: i=1; AL+hErEtY2dQW/ydR7yNhe+yl1B5MDmMUfBc1rGgOPJdyUTJGct/+M1wVlP51BHxMULEVvXRulIODHs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tzz1Cs7Tam4Eq0xxUyd319n1J9ez3H0dUnvxVyeLY4nrqzpMU
	YqJx3+AHh3pd+kmlChiwHrxADQkNr0YCi/wBGfcIF4hdxfkXfb2fkW4N6L9LD+ELuFo=
X-Gm-Gg: AZFdTZeddMPfcNQpRV3nF1A+pbdIHnJnye0aYow5tBZIo6cIykYhg9rWzN6VfGlNkza
	bGQRuMbJBP/+GgUp6t5fnFcvzVSU9qHIMIZKWcau5O+ySndKLjeEd4h2nmH55rPWJfFxmygGhLE
	LKjHKXl035tPut0nHTzXS7dU0P+A+F0PWOVNeoEYVNUgnYsSO2QH9gG/+wesAegA5hHB0XkLzWw
	4tFOdBs8jW19uND0CuAtuBJA2tkdQO692ihRHu8T+93sI+cuy7wNpHF1/80qn7WKAAdS78HIVah
	IFsRqtmAmMZ86fqE3PJOzG97GrvXDNyQwbdDjQ0xWWBEQFny2NgOx5DNlk08wXZI1oBXeWKRCas
	IJHwawwNhtmMC5J5F/Qiw/Qmx3aTPLWK81qCVrRNmO4w2fLssCpH7UIVJ9+b76qoYK6NdagB13I
	VaOsubXSlaTQTkfj974xWtA0iBXSDpNEXrOZgE2uThry71wuqm4nZRsvaEbXChG31KeeBePMJTl
	9ZWXC0ZVAtwk35nfx2oquwsHpVoVGIOnxCSL+uGkaZJfF8wUVC9AlLFME16pT8ZbCeihLZaAF/X
	ycDU3VbPeuARXGl/+GHgN8abhIA0m1pKACghgPlrBUM1nO2Ppg==
X-Received: by 2002:a05:6300:218f:b0:41c:d3a2:4d9f with SMTP id adf61e73a8af0-4234131c020mr2286578637.32.1797132855327;
        Sat, 12 Dec 2026 19:34:15 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.97])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd9dasm311370a12.5.2026.12.12.19.34.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 19:34:14 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>
Cc: linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Luiz Capitulino <luiz.capitulino@linux.dev>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Muchun Song <songmuchun@bytedance.com>,
	stable@vger.kernel.org,
	muchun.song@linux.dev
Subject: [PATCH] s390/mm: fix vmemmap for memory above ident_map_size
Date: Sun, 13 Dec 2026 11:34:05 +0800
Message-ID: <20261213033405.3936029-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210115613.2684136-1-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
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

The identity mapping and the vmemmap only cover ident_map_size.  Since
s390 does not define DIRECT_MAP_PHYSMEM_END, the generic fallback of
(1ULL << MAX_PHYSMEM_BITS) - 1 is used instead.  That limit can exceed
ident_map_size, so mhp_range_allowed() may accept and
request_free_mem_region() may allocate physical ranges above it.
vmemmap_populate() and vmemmap_free() then operate on vmemmap addresses
outside the vmemmap area.

Define DIRECT_MAP_PHYSMEM_END as ident_map_size - 1, the highest
physical address for which the kernel can create struct pages, so that
the pluggable range stays within the area covered by the vmemmap.

Fixes: 4ef589dc9b10 ("mm/hmm/devmem: device memory hotplug using ZONE_DEVICE")
Cc: <stable@vger.kernel.org> # afe789b7367a: kaslr: rename physmem_end and PHYSMEM_END to direct_map_physmem_end
Tested-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 arch/s390/include/asm/page.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/s390/include/asm/page.h b/arch/s390/include/asm/page.h
index 56da819a79e6..32a13d6d4358 100644
--- a/arch/s390/include/asm/page.h
+++ b/arch/s390/include/asm/page.h
@@ -203,6 +203,12 @@ extern struct vm_layout vm_layout;
 #endif
 #define ident_map_size		vm_layout.identity_size
 
+/*
+ * The identity mapping and the vmemmap only cover ident_map_size.  This is
+ * the maximum physical address for which the kernel can create struct pages.
+ */
+#define DIRECT_MAP_PHYSMEM_END (ident_map_size - 1)
+
 static inline unsigned long kaslr_offset(void)
 {
 	return __kaslr_offset;
-- 
2.54.0

