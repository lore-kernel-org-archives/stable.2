Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.226.244.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713646;
	b=q9OEF/eAe6TyWowPi3/801zJEY0wGA6Ro47grhyhcn345bl2nvasiAUvXep904BoU7Al
	 Rz2Y3IbWwCkoffwwLf3LRe9yZ3gv4LZztBba2b7O6AwHL+88g57kljooZ6twuS2qY2kYH
	 guEalT2urJOHbAxs5EjRpERNkMs2RGOP8+k7VKAG+FqyyEI24lb6HVoxWMWv9xRp16uxo
	 wfOIjnI6SQ0aRldVoVgkmUqXthvzXwwQr/H/04Lsfv+Mw5AO+/5SKX5096hocGfT4i/SD
	 odlfSjtguIPY/gTFYc+yNJDRYV+IjsAfq4olvHm6+CS7vGgBA+935BkdvdZGwiHV5XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713646;
	h=DMARC-Filter:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=pUhWShF9jIihmjgYeTmLjmUfKVBRhvGi4eHHiGFOBbw=;
	b=OdHRrNcT/sdfm33wF7MlXDhgg3z+3nWFOUPeGDeaz6RpxSo2vV6+1NuSZN0i2tLOQzBS
	 xCzFKL0Vqfn93CLTcOvTcB+i09sZIwCX9xtdAI4PPtsGSAwW55v6F49525U7G1MnWBr7U
	 qklshS5ZAnvSam2bTjpLjLCX+ZX1FnSAbyAaTw6lxAL4Ffsd7yj0pDgZzbNoYnS4b5HlM
	 0PJN1ZBPNBD5h107JfmQbbdBcfim2ltL5tWu2KPdE/URTzehZIB7VhQ1p3gxNcOZ4GQHA
	 +cZsKxg6q9U9C4UV2+kHpnvbf/02ey4egJZhPoDCUelfo5EEOvL6qj98wc2CqnZJ+xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xiaomi.com;
	spf=pass smtp.mailfrom=xiaomi.com;
	arc=none smtp.remote-ip=207.226.244.123
Received: from outboundhk.mxmail.xiaomi.com (outboundhk.mxmail.xiaomi.com [207.226.244.123])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3FAFA606A31F;
	Thu, 31 Dec 2026 10:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FAFA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=xiaomi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaomi.com
X-CSE-ConnectionGUID: DdknvnFATRqH1S97KVgpjg==
X-CSE-MsgGUID: sgzkanLJQkeWm++7OxX75w==
X-IronPort-AV: E=Sophos;i="6.29,138,1794844800"; 
   d="scan'208";a="201096034"
From: zhaochunyang <zhaochunyang1@xiaomi.com>
To: <baohua@kernel.org>, <stable@vger.kernel.org>
CC: <akpm@linux-foundation.org>, <david@kernel.org>,
	<lorenzo.stoakes@oracle.com>, <Liam.Howlett@oracle.com>, <vbabka@suse.cz>,
	<rppt@kernel.org>, <surenb@google.com>, <mhocko@suse.com>,
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>, zhaochunyang
	<zhaochunyang1@xiaomi.com>
Subject: [PATCH 6.18.y] mm: recheck swap zeromap after swapcache claim
Date: Thu, 31 Dec 2026 18:40:22 +0800
Message-ID: <20261231104022.165067-1-zhaochunyang1@xiaomi.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: BJ-MBX15.mioffice.cn (10.237.8.135) To YZ-MBX06.mioffice.cn
 (10.237.88.126)

During swap in, one folio can cover several swap slots, but the read
path cannot mix zeromap and non-zeromap slots:
swap_read_folio_zeromap() evaluates the whole folio at once, so when
the slots disagree swap_zeromap_batch() trips WARN_ON_ONCE() and the
swap-in fails with an I/O error.

do_swap_page() validates the slots only once, in alloc_swap_folio()
under the PTE lock.  vma_alloc_folio() may then sleep after the lock
is dropped, and a concurrent swap-in can drive the original slots to
refcount 0, free them and let another process reuse them, flipping
their zeromap state before swap_read_folio() runs.

Fix this by rechecking swap_zeromap_batch() after swapcache_prepare()
succeeds and before swap_read_folio().  Once the entries are claimed
they cannot be freed or reused, so the zeromap state is stable until
the folio is read.  On a mismatch, goto out_page: the folio is
dropped, the swapcache claim is released, waiters on swapcache_wq are
woken, and the fault retries with a smaller order or the regular
swap cache path.

The issue manifests as:

  WARNING: CPU: 2 PID: 13449 at mm/page_io.c:535 swap_read_folio+0x814/0xc8=
4
  Call trace:
   swap_read_folio+0x814/0xc84 (P)
   do_swap_page+0xec8/0x1a08
   handle_mm_fault+0x4a4/0x784
   do_page_fault+0x2e4/0x6a4
   do_translation_fault+0x40/0x114
   do_mem_abort+0x54/0xa8
   el0_da+0x4c/0xa4
   el0t_64_sync_handler+0x90/0x12c
   el0t_64_sync+0x1c4/0x1c8

Note that mainline does not have this issue: Kairui's swap table
refactoring merged zeromap into the swap table, so zeromap state is
managed atomically with the swap entry[1].

[1] https://lore.kernel.org/all/20260517-swap-table-p4-v5-0-88ae43e064c7@te=
ncent.com/

Fixes: 242d12c98174 ("mm: support large folios swap-in for sync io devices"=
)
Cc: <stable@vger.kernel.org> # 6.12.x
Suggested-by: Barry Song <baohua@kernel.org>
Signed-off-by: zhaochunyang <zhaochunyang1@xiaomi.com>
---
 mm/memory.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index a1c9fbbc1..5b0aabc57 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -4772,6 +4772,9 @@ vm_fault_t do_swap_page(struct vm_fault *vmf)
                                }
                                need_clear_cache =3D true;

+                               if (unlikely(swap_zeromap_batch(entry, nr_p=
ages, NULL) !=3D nr_pages))
+                                       goto out_page;
+
                                memcg1_swapin(entry, nr_pages);

                                shadow =3D swap_cache_get_shadow(entry);
--
2.43.0

#/******=B1=BE=D3=CA=BC=FE=BC=B0=C6=E4=B8=BD=BC=FE=BA=AC=D3=D0=D0=A1=C3=D7=
=B9=AB=CB=BE=B5=C4=B1=A3=C3=DC=D0=C5=CF=A2=A3=AC=BD=F6=CF=DE=D3=DA=B7=A2=CB=
=CD=B8=F8=C9=CF=C3=E6=B5=D8=D6=B7=D6=D0=C1=D0=B3=F6=B5=C4=B8=F6=C8=CB=BB=F2=
=C8=BA=D7=E9=A1=A3=BD=FB=D6=B9=C8=CE=BA=CE=C6=E4=CB=FB=C8=CB=D2=D4=C8=CE=BA=
=CE=D0=CE=CA=BD=CA=B9=D3=C3=A3=A8=B0=FC=C0=A8=B5=AB=B2=BB=CF=DE=D3=DA=C8=AB=
=B2=BF=BB=F2=B2=BF=B7=D6=B5=D8=D0=B9=C2=B6=A1=A2=B8=B4=D6=C6=A1=A2=BB=F2=C9=
=A2=B7=A2=A3=A9=B1=BE=D3=CA=BC=FE=D6=D0=B5=C4=D0=C5=CF=A2=A1=A3=C8=E7=B9=FB=
=C4=FA=B4=ED=CA=D5=C1=CB=B1=BE=D3=CA=BC=FE=A3=AC=C7=EB=C4=FA=C1=A2=BC=B4=B5=
=E7=BB=B0=BB=F2=D3=CA=BC=FE=CD=A8=D6=AA=B7=A2=BC=FE=C8=CB=B2=A2=C9=BE=B3=FD=
=B1=BE=D3=CA=BC=FE=A3=A1 This e-mail and its attachments contain confidenti=
al information from XIAOMI, which is intended only for the person or entity=
 whose address is listed above. Any use of the information contained herein=
 in any way (including, but not limited to, total or partial disclosure, re=
production, or dissemination) by persons other than the intended recipient(=
s) is prohibited. If you receive this e-mail in error, please notify the se=
nder by phone or email immediately and delete it!******/#
