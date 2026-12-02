Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221241;
	b=xwSghPAK0K/W+L/IzSlv3dglkDEgQKMI8XjPFh1ZkXuwQXAgGC3ObmcQa4BDyaHjcU3q
	 50GqnbWgpxyeHuLn57ufaXsB+eTFEc6Pu9Lg6w0XpG8WR1O/PwM1trggA2MWj9J2MMa9X
	 2agFdbdHwqcyFFT69K7sqhdeNY8/uP/7Gf4dugvxEqWLmT1SPf04uNZwncpnrAjSKRVGl
	 Eqc+7TPiiBzyM0cPF8N3pWHsipkrj/7mUbmjVCg65/WuX5IeBeq9LCLkgUErJFvdacLBz
	 WBQslMgXFJiBrRBA9C3nwrzOAjHswD9RISUuMeO2fKiKW1PcBMG3LyfTR+qqjl63hmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221241;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eRyZQn48GVwNK9yCV8d7rAJunHOta08TEg5YNALE3go=;
	b=I4u4D2Xpv2vs1VwFNKeSMuPnP/4uGZe/brpmsi2T2oIfCeRme7ECo4P5XuMTY4yrcqnN
	 utrq115ub6gPnEuZcNeQwxvTT37doQtDkRhtoexxtvnJjPiLpjILKvirI05HCOm1FgkNk
	 bu6HWjkNZedpfwCspp9hTuAJGTV9gYYscH5XMhxo0UNXfUwpgq3Ct4t8YkQSjU5aC+EcF
	 1BCQqDEy8DtTH1M6/zaGE9DbjuGZQ5j3d+g5xXU4peVUXCzOKH55O6HQtWa/YQJkefkvC
	 Tr0UH4ShBZbFotuyl/rMFcVKC0tgsEX2TXmxKWCaaPIKLpVFG5iEXKXsshA+fR5Dpgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t9eUWvB5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 690CF606A323
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t9eUWvB5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C98E1F0089A;
	Wed,  2 Dec 2026 14:20:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796221241;
	bh=eRyZQn48GVwNK9yCV8d7rAJunHOta08TEg5YNALE3go=;
	h=Subject:To:Cc:From:Date;
	b=t9eUWvB59riiX05nBPi/v3Lu+3Pmdhfr4bGEzL/8DkTlEHHL3s+XsJ2loKwxhDJuL
	 EfE07+9XIsjrsA3hQR74D0U5ctDgP8v0S5VGR2+YlM5iGETLE9zCx01UbUIpYEPGVZ
	 ispFUZ4yBLIXK5NDnu1SCEfylE9+Qgp1YTEtEUak=
Subject: FAILED: patch "[PATCH] mm/memfd: handle GUP pins more reliably when write-sealing" failed to apply to 6.6-stable tree
To: david@kernel.org,lance.yang@linux.dev,ljs@kernel.org,mason@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 14:35:39 +0100
Message-ID: <2026120239-shortcut-jalapeno-b4fb@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x d369ba5a46c65c54b94c94713ca1fb4ad6a87ebf
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120239-shortcut-jalapeno-b4fb@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From d369ba5a46c65c54b94c94713ca1fb4ad6a87ebf Mon Sep 17 00:00:00 2001
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 3 Nov 2026 19:31:44 +0100
Subject: [PATCH] mm/memfd: handle GUP pins more reliably when write-sealing

memfd_wait_for_pins() detects GUP references by comparing a folio's
actual refcount with its expected refcount. As spelled out by
folio_expected_ref_count(), obtaining the expected refcount when there
can be concurrent folio (un)mapping is racy.

So it is possible that a changing folio mapcount can race with our
check for GUP references, and F_SEAL_WRITE might succeed even if there
are some, allowing file contents to be modified after sealing.

For folios with a reliable pincount, detect FOLL_PIN references using
folio_maybe_dma_pinned() before falling back to the refcount comparison.
For small folios without that, the 1024 pinning BIAS makes it very hard
(although not impossible) to misguide the refcount comparison.

This improves FOLL_PIN detection for folios with a pincount. Handling
FOLL_GET and small folios requires a more fundamental change.

Fortunately, most interfaces that allow for GUP'ing such pages use
FOLL_PIN, in particular interfaces using FOLL_LONGTERM. However, we
still have some FOLL_GET leftovers ...

Fixes: 05f65b5c7090 ("shm: wait for pins to be released when sealing")
Cc: stable@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Link: https://patch.msgid.link/20261103-fixes_core_2-v1-1-f332954f1df4@kernel.org
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

diff --git a/mm/memfd.c b/mm/memfd.c
index 0e3ff3eebfa8..05088ab210ba 100644
--- a/mm/memfd.c
+++ b/mm/memfd.c
@@ -32,6 +32,13 @@
 
 static bool memfd_folio_has_extra_refs(struct folio *folio)
 {
+	/*
+	 * Use the precise pincount where available to avoid racy refcount
+	 * comparisons.
+	 */
+	if (folio_has_pincount(folio) && folio_maybe_dma_pinned(folio))
+		return true;
+
 	return folio_ref_count(folio) != folio_expected_ref_count(folio);
 }
 

