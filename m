Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873840;
	b=pjrshYrQrI2cDUuomHsDL6BqoI9JL4SXDDxwzqD2rTYe0sLdBkDTLFwoLud26b12dsyA
	 qrKmyWjOZmtLOz8eJOjSHuOT8WSNS6zn0B93FBGZIFW49gDd9QCVtQZq6TIODBGivY0Ju
	 rGN8kLtEYB3zsyLdpWZak70s/8ZxU5oT9eN5il8wfGX3PhvtBMQtHtLB/pu9UZRGlg7L+
	 Dbb68cSl73RWIk093ibkzRPa1Q7bSOsqFdfXvvCqw29xDoKWw/TKMLnzAb9a/ZptKSOej
	 QWiaPbVBL/mQtWvx5YLxaTlPU2X+OlQ8VOQMob9IznfWxw+GKXBl9hPB+QOHoLi63CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873840;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OTivbJXSyDF4p88TmGHJoFzhKDQmi+R1lmnoP6EC6/Q=;
	b=EEAIkYpzNGZHnoiM4rqG7hWp4/E0oUATo8jXc2sI4HpMpIq+1huaDa9EEwUAgPAL+cYC
	 piQtWgVcdTMefgG+kdirYgW3Alq6ZVowYwXFifYOI0jqaH5QRyZv9uJdvj+YuamjVy36V
	 VwqG6LUzf4URZBAicnId2Cxzr+1eePmc/W3TEvvn8COpaTM6z1m0qcby+v42vsjICd+3u
	 FzB75a729oGTiodLUyjPvjt3FYEWq6qZu8oN61sz4PZtmng4hNgU1GgcsaYoVlhQl7gi4
	 6guVjr6YufNlvMTdbgyogLdoPK8uzaXQhdPQ1wMzE9r34ERLaSu/2YFgdRoyCkD43LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hh1BObFX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970606084F23
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hh1BObFX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBB3B1F000DA;
	Mon, 21 Dec 2026 17:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873840;
	bh=OTivbJXSyDF4p88TmGHJoFzhKDQmi+R1lmnoP6EC6/Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hh1BObFXRqyKsXzymO75HIIO6Ce/i5XgFuVyuCkoXC/C0gKVPM9xYz/6n2bKxl3oZ
	 5wjGgO1QCjR3rTDdN+NphA40NTldcoZl7O5v1M6+sT2Ld9RW2yGoIpnc6vIFMQ5H4t
	 fRy0WYauDOWkOkzVVSRQdrBtjr+juDblkwa7DOk7Pa5m0CvCj3RQMFjH/ejgMYRp7y
	 PTZrsUovMjL5KRvZiLC+xYJN4ITomqqqcpRRJODD2h6/9Pyz55zdMkcwFUhKfsa0Vo
	 T7U9oHROLX6KlUq6XTzGkbg2O4Rd29OyYIj1S833kGbS9mSHKZayrMXIl7eWHtA8Wk
	 6v+4OE7qDe7Pw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] KVM: s390: Do not unnecessarily drop the soft-dirty bit
Date: Mon, 21 Dec 2026 12:23:57 -0500
Message-ID: <20261221171740.1014817-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171740.1014817-1-sashal@kernel.org>
References: <2026122051-salvage-stifle-93d8@gregkh>
 <20261221171740.1014817-1-sashal@kernel.org>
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

From: Claudio Imbrenda <imbrenda@linux.ibm.com>

[ Upstream commit e1cf5defb934bf118bbf7b3241f4111bf64fb937 ]

Properly preserve the soft-dirty bit when performing unmaps or other
similar operations.

The soft-dirty bit is only cleared by gmap_sync_dirty_log(), which also
properly marks the dirty pages as such in the dirty bitmap.

The previous behaviour could lose the soft-dirty bit in some
circumstances.

Fixes: d71e7918b459 ("KVM: s390: Improve unmapping of large ranges")
Fixes: a2c17f9270cc ("KVM: s390: New gmap code")
Cc: stable@vger.kernel.org # depends on "KVM: s390: Fix soft-dirty handling in _gmap_link()"
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kvm/gmap/gmap.c | 36 +++++++++++++++++++++++++++---------
 1 file changed, 27 insertions(+), 9 deletions(-)

diff --git a/arch/s390/kvm/gmap/gmap.c b/arch/s390/kvm/gmap/gmap.c
index b867327ea2706..a16376cf50734 100644
--- a/arch/s390/kvm/gmap/gmap.c
+++ b/arch/s390/kvm/gmap/gmap.c
@@ -385,6 +385,7 @@ static long _gmap_unmap_pte(union pte *ptep, gfn_t gfn, gfn_t next, struct dat_w
 	struct folio *folio = NULL;
 	unsigned long vmaddr;
 	union pgste pgste;
+	union pte newpte;
 
 	pgste = pgste_get_lock(ptep);
 	if (ptep->s.pr && pgste.usage == PGSTE_GPS_USAGE_UNUSED) {
@@ -393,7 +394,9 @@ static long _gmap_unmap_pte(union pte *ptep, gfn_t gfn, gfn_t next, struct dat_w
 	}
 	if (ptep->s.pr && test_bit(GMAP_FLAG_EXPORT_ON_UNMAP, &priv->gmap->flags))
 		folio = pfn_folio(ptep->h.pfra);
-	pgste = gmap_ptep_xchg(priv->gmap, ptep, _PTE_EMPTY, pgste, gfn);
+	newpte = _PTE_EMPTY;
+	newpte.s.sd = ptep->s.sd;
+	pgste = gmap_ptep_xchg(priv->gmap, ptep, newpte, pgste, gfn);
 	pgste_set_unlock(ptep, pgste);
 	if (folio)
 		uv_convert_from_secure_folio(folio);
@@ -404,8 +407,8 @@ static long _gmap_unmap_pte(union pte *ptep, gfn_t gfn, gfn_t next, struct dat_w
 static long _gmap_unmap_crste(union crste *crstep, gfn_t gfn, gfn_t next, struct dat_walk *walk)
 {
 	struct gmap_unmap_priv *priv = walk->priv;
+	union crste newcrste, old = *crstep;
 	struct folio *folio = NULL;
-	union crste old = *crstep;
 	bool ok;
 
 	if (!old.h.fc)
@@ -413,6 +416,9 @@ static long _gmap_unmap_crste(union crste *crstep, gfn_t gfn, gfn_t next, struct
 
 	if (old.s.fc1.pr && test_bit(GMAP_FLAG_EXPORT_ON_UNMAP, &priv->gmap->flags))
 		folio = phys_to_folio(crste_origin_large(old));
+
+	newcrste = _CRSTE_EMPTY(old.h.tt);
+	newcrste.s.fc1.sd = old.s.fc1.sd;
 	/*
 	 * No races should happen because kvm->mmu_lock is held in write mode,
 	 * but the unmap operation could have triggered an unshadow, which
@@ -421,11 +427,11 @@ static long _gmap_unmap_crste(union crste *crstep, gfn_t gfn, gfn_t next, struct
 	 * had the vsie_notif bit set. A second failure is not allowed, for
 	 * the reasons above.
 	 */
-	ok = gmap_crstep_xchg_atomic(priv->gmap, crstep, old, _CRSTE_EMPTY(old.h.tt), gfn);
+	ok = gmap_crstep_xchg_atomic(priv->gmap, crstep, old, newcrste, gfn);
 	if (!ok) {
 		KVM_BUG_ON(!old.s.fc1.vsie_notif, priv->gmap->kvm);
 		old.s.fc1.vsie_notif = 0;
-		ok = gmap_crstep_xchg_atomic(priv->gmap, crstep, old, _CRSTE_EMPTY(old.h.tt), gfn);
+		ok = gmap_crstep_xchg_atomic(priv->gmap, crstep, old, newcrste, gfn);
 		KVM_BUG_ON(!ok, priv->gmap->kvm);
 	}
 	if (folio)
@@ -455,7 +461,7 @@ static bool gmap_unmap_gfn_range_slow(struct gmap *gmap, struct kvm_memory_slot
 
 static long _gmap_unmap_pud_fast(union crste *crstep, gfn_t gfn, gfn_t next, struct dat_walk *w)
 {
-	union crste old = *crstep;
+	union crste newcrste, old = *crstep;
 
 	/* We only care about large puds */
 	if (!old.h.fc)
@@ -476,14 +482,17 @@ static long _gmap_unmap_pud_fast(union crste *crstep, gfn_t gfn, gfn_t next, str
 		idte_crste(crstep, gfn, IDTE_GUEST_ASCE, w->asce, 0);
 	else
 		idte_crste(crstep, gfn, 0, w->asce, 0);
-	*crstep = _CRSTE_EMPTY(old.h.tt);
+
+	newcrste = _CRSTE_EMPTY(old.h.tt);
+	newcrste.s.fc1.sd = old.s.fc1.sd;
+	WRITE_ONCE(*crstep, newcrste);
 
 	return 0;
 }
 
 static long _gmap_unmap_pmd_fast(union crste *crstep, gfn_t gfn, gfn_t next, struct dat_walk *w)
 {
-	union crste old = *crstep;
+	union crste newcrste, old = *crstep;
 	struct page_table *pt;
 	gfn_t first, last;
 	unsigned int i;
@@ -496,7 +505,10 @@ static long _gmap_unmap_pmd_fast(union crste *crstep, gfn_t gfn, gfn_t next, str
 			idte_crste(crstep, gfn, IDTE_GUEST_ASCE, w->asce, 0);
 		else
 			idte_crste(crstep, gfn, 0, w->asce, 0);
-		WRITE_ONCE(*crstep, _CRSTE_EMPTY(old.h.tt));
+
+		newcrste = _CRSTE_EMPTY(old.h.tt);
+		newcrste.s.fc1.sd = old.s.fc1.sd;
+		WRITE_ONCE(*crstep, newcrste);
 
 		return 0;
 	}
@@ -519,11 +531,15 @@ static long _gmap_unmap_pmd_fast(union crste *crstep, gfn_t gfn, gfn_t next, str
 		idte_crste(crstep, gfn, 0, w->asce, 0);
 
 	for (i = first; i <= last; i++) {
+		union pte newpte;
+
 		if (pte_hole(pt->ptes[i]))
 			continue;
 		if (!pt->ptes[i].h.i && uses_skeys(w->priv))
 			pt->pgstes[i] = dat_save_storage_key_into_pgste(pt->ptes[i], pt->pgstes[i]);
-		pt->ptes[i] = _PTE_EMPTY;
+		newpte = _PTE_EMPTY;
+		newpte.s.sd = pt->ptes[i].s.sd;
+		pt->ptes[i] = newpte;
 		pt->pgstes[i].vsie_notif = 0;
 		pt->pgstes[i].vsie_gmem = 0;
 		pt->pgstes[i].zero = 0;
@@ -1116,6 +1132,7 @@ static long _gmap_split_crste(union crste *crstep, gfn_t gfn, gfn_t next, struct
 			gmap_unmap_prefix(gmap, gfn, next);
 		if (crste.s.fc1.vsie_notif)
 			gmap_handle_vsie_unshadow_event(gmap, gfn);
+		newcrste.s.fc1.sd = crste.s.fc1.sd;
 		if (dat_crstep_xchg_atomic(crstep, crste, newcrste, gfn, walk->asce))
 			break;
 		crste = READ_ONCE(*crstep);
@@ -1291,6 +1308,7 @@ int gmap_protect_rmap(struct kvm_s390_mmu_cache *mc, struct gmap *sg, gfn_t p_gf
 		return -EAGAIN;
 	pte = ptep->s.pr ? *ptep : _pte(pfn, wr, false, false);
 	pte.h.p = 1;
+	pte.s.sd |= ptep->s.sd;
 	pgste = _gmap_ptep_xchg(sg->parent, ptep, pte, pgste, p_gfn, false);
 	pgste.vsie_notif = 1;
 	pgste_set_unlock(ptep, pgste);
-- 
2.53.0

