Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663751;
	b=dLPPIHUKp8PjisOHKrHlQqvcHtdgrzT+lt60nn3LH7mUAZzan/bt8Jvjzfy5GozCY5+4
	 DF0+W/rlXCTukzOn7QZKNzuKXBgJUMVlM6PBz4nfzJeLq7MsZH9pQCwfn+j7sMySvZxYd
	 sPi/41ravj5ck0ocArVYAfwMySoTgM5W2XCbSs6o1kuupv/h2NmuxbtezsYIbGyItirht
	 vv+bKDbOQan1j7ApA9sy3IKEuC/2Ch+Eo+JPWZj+1dx65ib+Napnmg4scx37HJhKTEHaT
	 enITpv70QLMCPaFBYnPGXjl3qU08nhmDQR78zmIcZuHQ0+Mu9gMo/Ma8gJGgLQ2WoUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fIc7WodUzBYtNxhHspJn3xYcv0dfIOLVIPI4zoBGNh0=;
	b=GJKLZhfgoSuZvHbjwWjXDMN8M7GuiBwyqLFj6ljyp048T5chZCRLR9+9KtTRMXXBG6Wm
	 q99ND0KIqpEpcfII2eAG1Ei2+JlJ6FBH3pmpVpPsar/Hu0Mv5rXo+9uUBjrDuBfeuc91q
	 geUodOOwOlF+jh2uQOlKCGq87S7WXeRIOjY0h1dlRXl3OpOXpYqVI6z63XADPxI0MICD1
	 ffGMx86d5DCAzZ4wSFXqCuSXDKXS/H/2Jj9RfV1f0qUvI+Gx0NwY/DBAmrNyKSZU+M6DM
	 u878wNMNO17XDXqSZ/814HpgekPIASVaGHxTCoXzD6+JCaPUTW/ftlqkKTvWgpptvrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=edera.dev;
	spf=pass smtp.mailfrom=edera.dev;
	dkim=pass header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=kxxYx+EI;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22D3606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 20:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B22D3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=edera.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=edera.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=kxxYx+EI
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9265cc57429so55009296d6.2
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 12:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edera.dev; s=google; t=1798663750; x=1799268550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fIc7WodUzBYtNxhHspJn3xYcv0dfIOLVIPI4zoBGNh0=;
        b=kxxYx+EItStU0OnqB1kxvhFoAqKBzNHWwa+WOF+yKeSR+9xIGstoKiTSYVy5OBEpcR
         +G2KwBHBSNDBxVHO8OlLTudWNo8aXQbnxnWvujTL3UAm9MVd4nnOkN3h9BbzmtjxQSNe
         3lhFmKh7cpOz+cjV1+lIH/nX1EhOF4d8KmnIptu9BllQ0p0FhenIDcByHhe0VZyfmh4Y
         TcmMWCzk9yUJg8vdmV/VG1dWEhHIaxRnVZ03HMwMPmHss7ZBIxLR7cTRtmDo/O3ZqF9k
         f0cb12KdAXFAZlBCzxadDlpOI80w2ZGQfQYBL8S9bpCEWO+KP//IFRGxDduCckrLrhkm
         tqCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798663750; x=1799268550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fIc7WodUzBYtNxhHspJn3xYcv0dfIOLVIPI4zoBGNh0=;
        b=pO7X/NZpfBSkmncZ071JxVUMtRHaFr6uH9Flqg9jX7cq8mrHWXD+T26E1NXoB5Eb8R
         dqUqddAL5wxj7TmGciT8ZeltS4z2bqMIYgX9JqYgGYq3k5RUtsa2Oqy0GOhAwRN9Jv9k
         nm+u5hjW1snLYDIrTa2xPxkvsBfhG6qNR8j7EEBbScXPk/M4AL7YLpY36kdc+zYX5Aza
         lyi88tWtgji4O27kQgCJP3abUA/bfjSOzVYkAlJqFJfkeMZ41BGbdgkkrTc4f/CZsQyi
         NdLAtKqS4AQAFeE/Ume4HMrARxeFpLQ5/myp90AELMEDfdgnMOgIQ48vSlvxllrcE8DZ
         7Qew==
X-Forwarded-Encrypted: i=1; AL+hErEep53tZY3WHOf6BjfIEgf06S6HI0SuCB9hBWFiHMwQojQGI9nmsC3llQ1uofGM6Cx40QcAW8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHN2FiRSQfrPQxBqP+/SH5iBIXsT2pu/oa+aiiO5tYhGpddKraw
	1YDgRPj4usvO3cduqr8/Qek+RYt2yriWICsYPkePspznaHjyn5ElDPsg671mQ/qcEPU=
X-Gm-Gg: AZFdTZdV5gxFAgSW7MPZ3o3plXZXTyGZaoZ04rALVWmxmlVhqIn4/ybLU3HpQa+Uyq4
	gXlWQaX+g6z4gkfUE9KSFTp3QFnE4GDuukqBbKk+Td9akthugbkyPoVIsVXNmYxHYF1l50dPlkQ
	kP77jJoP3Cnd45LVdWeTcZPGgz6xcgGfUugbBcAfwcxTihooR/pK0UDBHWP7/z59w1yTApA7iuW
	+YJkfC/TUEgG/1RtwzIQGDkNVuYgVzp7oSEe5J/BeZSGgVoot/6+8Mm0DAIczQWOuHUAUxVSpg9
	MDN+z6EIJzGEmrfGxTuN7Ui/yFtySLx3GvEcoIirwlZK8zJX5gS05xEPTwar8YtLNKjjdMuUmPb
	ntI3srz7XZa4izq8TJbx9tX8zl9/cqsAFFLSuIAhTxJQLD6QTJh7y8pCYzwLGTpddHy4gswrYA0
	rJvRB5Cyzbc1Foz8NyR1EcxN2jYt+CocjINsfFhjalXJ99rfee3WvlQyb0dD4c0cIRf49Dpb7N3
	o8TNT9sq/EbS8oAe1ezOostX4nggptHJ2CopGunpSqAn27uwQHxgQyV1pGJbkOfzhebzW2Cbe5g
	O37feOYND+E2QhcOF9m9EPYHRtb7uL2wNkNVjirJrjYHuv+MSOXsvttzvZg1gfJsWW4Axqid3I4
	4f2H1s0yPUhJY
X-Received: by 2002:a0c:f40f:0:b0:926:550e:7ce8 with SMTP id 6a1803df08f44-926550e7de1mr425191266d6.38.1798663749469;
        Wed, 30 Dec 2026 12:49:09 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4040:2e8e:1200:1186:5e5a:69b5:2d93])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm270394986d6.21.2026.12.30.12.49.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 12:49:09 -0800 (PST)
From: Kavitha Daula <kavi@edera.dev>
To: Juergen Gross <jgross@suse.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>
Cc: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Kavitha Daula <kavi@edera.dev>,
	stable@vger.kernel.org
Subject: [PATCH] x86/xen: clear the user pgd pointer when freeing it
Date: Wed, 30 Dec 2026 15:49:03 -0500
Message-ID: <20261230204903.50697-1-kavi@edera.dev>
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

For a 64-bit PV guest, xen_pgd_alloc() stores the address of the user pgd
in page->private of the kernel pgd's page. xen_pgd_free() frees the user
pgd, but leaves the pointer in place.

page->private shares its slot with ptdesc->ptl. Since the commit below,
pagetable_dtor() is also called for the pgd, and it frees ptdesc->ptl if
the page table locks are allocated separately. This is the case when
spinlock_t is larger than a long, e.g. with DEBUG_SPINLOCK or PREEMPT_RT.
The user pgd, which was already freed, is then passed to
kmem_cache_free(). With PROVE_LOCKING enabled, a PV dom0 crashes during
boot:

  BUG: kernel NULL pointer dereference, address: 0000000000000000
  RIP: e030:kmem_cache_free+0x9f/0x430
  Call Trace:
   <TASK>
   pgd_free+0x111/0x170
   __mmdrop+0x57/0x160
   dma_resv_lockdep+0x2b9/0x390
   do_one_initcall+0x41/0x220
   kernel_init_freeable+0x22d/0x440

Clear page->private after freeing the user pgd.

Fixes: d95936a2267c ("mm: introduce ctor/dtor at PGD level")
Cc: stable@vger.kernel.org
Signed-off-by: Kavitha Daula <kavi@edera.dev>
---

Notes:
    Tested on f69035c81d74 with PROVE_LOCKING, as a PV dom0 under Edera's Xen
    4.22 tree (in QEMU). Without this patch, dom0 crashes during boot. When
    booted with slab_debug=F, it warns that the object is not in a slab page
    instead. With this patch, dom0 boots and runs 2000 short-lived processes
    without warnings, with and without slab_debug=F. PREEMPT_RT was not
    tested.

 arch/x86/xen/mmu_pv.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/xen/mmu_pv.c b/arch/x86/xen/mmu_pv.c
index 377c3c0d9..6263af162 100644
--- a/arch/x86/xen/mmu_pv.c
+++ b/arch/x86/xen/mmu_pv.c
@@ -1493,8 +1493,14 @@ static void xen_pgd_free(struct mm_struct *mm, pgd_t *pgd)
 {
 	pgd_t *user_pgd = xen_get_user_pgd(pgd);
 
-	if (user_pgd)
+	if (user_pgd) {
 		free_page((unsigned long)user_pgd);
+		/*
+		 * page->private shares its slot with ptdesc->ptl, which
+		 * pagetable_dtor() frees if it is set.
+		 */
+		set_page_private(virt_to_page(pgd), 0);
+	}
 }
 
 /*

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.50.1 (Apple Git-155)

