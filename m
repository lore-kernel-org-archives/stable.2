Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342265;
	b=5Tjp/cPmSl5yc8I7kWW4IPgeA/LykoFP6r1dXD0HeagaAaTSCUY/DYLJ2LSwRDLF6fan
	 Dh1aDd8wUZO7qsYHsLnwYpi7K1jI9RLPZwS3UE4B8rqWAbY38WkJnEmorg53LoYYED+lX
	 tk9gHINWae0sJoahrGirxZhISlD0mnouy5U1qgjJOYJBBrAtd1tM09wOnGnhFc7AslKsu
	 nh1qE66sWF3AUUJf+YC9eFAb2+ABdjY4HR+y8WgdELjfWU2XaIuNOyjZMROJJrrXuzz04
	 SkuSJG2VG6yGF2XnaBPF+2Hmtl2U8HOsEpeiQr3oY4au1vlQDPpVLg7ql+5d8Ipkbcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342265;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uhsHD/WXO67XuhPUx/hlvUISe4rKItAgEGbRwwM8yqI=;
	b=b5NViZgTA6HN9sExJafGaHgyqURGKajAFUQLnK4ATQtLK63LvC7LwExuEO4Ls8uJ6Jd6
	 tK8Juko8yJ+oIRUC5pm9OuFMZK0spiePPw5t+y/c4C08QrYftXoMByj2ULJpKIOPOerlP
	 iyDiVbip3w55L/n1rh2UeHidCkiNtBzORn4E6ua/yMckd8g77jNRSUp4YxgslE6o6qhax
	 VY+6sTOCvSUZ3JPjNS1DJzqzNf+RMHLBdDMG+ZH4IqqX6Vr0kZbElpAwhH7tirL5RaEHh
	 OQ9aXVlVzks42yarhs4/IRnbCNiGo/waOw72UPV9dG9r0zbDy76DI26T0gaUt+4YC6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jw6esb+H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BBC606A326
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jw6esb+H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7747B1F01564;
	Tue, 15 Dec 2026 13:44:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797342265;
	bh=uhsHD/WXO67XuhPUx/hlvUISe4rKItAgEGbRwwM8yqI=;
	h=Subject:To:Cc:From:Date;
	b=Jw6esb+HE2CDRKREOJX3CGx+KGlPoSOofoFGmPS7YcqAcLVO8030e0PgBbDyoTeaY
	 AVV6s4/r3herkgj7XuiQ3tY3JEKfDl+4DtxVjz+Oa0SFG1OoIfgHjDmhjlwXJyUTsv
	 8JR+UAIuqtG6BB4AzRtkwiL3b77sAUpmh85H8hRk=
Subject: FAILED: patch "[PATCH] tee: shm: don't warn on an oversized page array in" failed to apply to 6.18-stable tree
To: g.osokin@auroraos.dev,jens.wiklander@oss.qualcomm.com,sumit.garg@oss.qualcomm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:40:19 +0100
Message-ID: <2026121519-scabby-celibacy-f904@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x e4284bb8eb05d78cd1d79f618bd4c931d9ad33d5
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121519-scabby-celibacy-f904@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From e4284bb8eb05d78cd1d79f618bd4c931d9ad33d5 Mon Sep 17 00:00:00 2001
From: Georgiy Osokin <g.osokin@auroraos.dev>
Date: Sat, 24 Oct 2026 00:02:38 +0300
Subject: [PATCH] tee: shm: don't warn on an oversized page array in
 register_shm_helper()

register_shm_helper() sizes shm->pages from the length passed to
TEE_IOC_SHM_REGISTER and allocates it with kzalloc_objs(). A length above
2 GiB makes the array larger than the page allocator can serve in one
block (MAX_PAGE_ORDER), so it trips its order warning; on a panic_on_warn
kernel that is a panic.

The size comes from userspace and the request fails with -ENOMEM anyway,
so pass __GFP_NOWARN. kvzalloc_objs() would not help since kvmalloc
warns above INT_MAX as well.

Fixes: 033ddf12bcf5 ("tee: add register user memory")
Cc: stable@vger.kernel.org
Cc: lvc-project@linuxtesting.org
Signed-off-by: Georgiy Osokin <g.osokin@auroraos.dev>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Jens Wiklander <jens.wiklander@oss.qualcomm.com>

diff --git a/drivers/tee/tee_shm.c b/drivers/tee/tee_shm.c
index daa4af1e089e..eecf9f6fdb3f 100644
--- a/drivers/tee/tee_shm.c
+++ b/drivers/tee/tee_shm.c
@@ -442,7 +442,8 @@ register_shm_helper(struct tee_context *ctx, struct iov_iter *iter, u32 flags,
 		goto err_free_shm;
 	}
 
-	shm->pages = kzalloc_objs(*shm->pages, num_pages);
+	shm->pages = kzalloc_objs(*shm->pages, num_pages,
+				  GFP_KERNEL | __GFP_NOWARN);
 	if (!shm->pages) {
 		ret = ERR_PTR(-ENOMEM);
 		goto err_free_shm;

