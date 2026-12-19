Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697462;
	b=Y9MI3vkVmkORlNQzXz6Uuqk6eSKQvnI/Rir1e/4+rySXGhoKJWtMa58q4RkeCBWs1Gfl
	 aaz2M8o/XiOgJ4oV6ND43yQbfTt1wOaUG6SquaymyxyJhmYOH4IuZl5J+tktEg0dLFxjl
	 F1jbyLck+SbCSS8Bk361E1TDmTpVvZN5ZPuxWsJTM/EzmiHuAArkU0OsBW2WtKhdQfOGY
	 E0rtmYtmFFcMwLtqe9NEy5b3eoZz0/mdgqC4/n+MwVbhiBUJjCtnn7DX9VFkCjVUuFTt4
	 LQAM04HIIydunt/3jCLW3fr58Abz8uGSUukyA7+HPwyEJVsAi0o+iG1SnziQcATnd+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697462;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=loV2eiC1s8ZZ8NnDFZi6bgNbzyAedDzTf6MaKZ7LMFU=;
	b=byo+xLiOY24wOKJuBjJB7xAgzhD0Zl7rKDgmgHRFHWXO1CVfmiLJqjKmTQDA8wK/2sVX
	 eARTcm6/7qjc2Ctc7/rgf0uUxXP6PiQ34MliaDvikf5703UVbmoum7MV6rPRbgWEU89KO
	 eYGOnJpd3M14hZhMcA8T7oJuZct34pY3GnYF+xkxhkW8L7KTiRNXyeWHTglVyvCnnfzpJ
	 yhxbbUMoUX30lK0WBJhQ6/D+VpJWe2vrHvFfYf3T9+8tL5ygGeWuNTaLT8dCjFAui0GBb
	 Cg+4gAxGTLV5IQlC1hYB/GNPa7sECll2Q3p6H5/MyZUiKjfS0FKU+7Y5atjqZ25veow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g+0xTQ5U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E635C606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 16:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g+0xTQ5U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A7E91F000D9;
	Sat, 19 Dec 2026 16:24:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797697461;
	bh=loV2eiC1s8ZZ8NnDFZi6bgNbzyAedDzTf6MaKZ7LMFU=;
	h=Subject:To:Cc:From:Date;
	b=g+0xTQ5UoywgJFpnZGGLQ+tTF+9ctMiHPyW1hmjaqGN3ZJqEj0PuLs4LQlWtLHE9F
	 1sLsp7hlEYbBZOP53xTfWBqsUP+SBnbyj/1nEYm/Ig+ZfuKBuoOQuoP89u3yKwAfDg
	 aOFPTGLCRj0s7A8fOsxDqjPVvxB1TXoqP2RBQjxo=
Subject: FAILED: patch "[PATCH] vduse: don't set VM_IO on the domain file mapping" failed to apply to 6.1-stable tree
To: longpareto@gmail.com,ljs@kernel.org,mst@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:50:47 +0100
Message-ID: <2026121947-gore-component-9792@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x f3e12529c8f662d5b29e82615b66fc86ed73997d
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121947-gore-component-9792@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From f3e12529c8f662d5b29e82615b66fc86ed73997d Mon Sep 17 00:00:00 2001
From: chenglong ma <longpareto@gmail.com>
Date: Wed, 2 Dec 2026 09:15:18 +0800
Subject: [PATCH] vduse: don't set VM_IO on the domain file mapping

Commit bb2e6f166547 ("vduse: fix VA/PA confusion in the coherent page
fault path") set VM_IO on the domain file mapping so that
vhost_vdpa_va_map() would skip it.

Commit 99fd6bf43d5d ("mm/vma: enforce that mm-managed mappings may not
set VMA_IO_BIT") disallows VM_IO on mappings managed by the MM. On
v7.4-rc2, mmap() on the VDUSE domain file triggers WARN_ON_ONCE() and
returns -EINVAL, so VDUSE userspace cannot access the mapping.

Drop VM_IO to restore mmap(). This relies on "vduse: reject imports
backed by VDUSE domain files" to keep VDUSE domain files out of imported
mappings. The coherent page fault handler checks that each entry is
backed by the faulting domain's own file.

Fixes: bb2e6f166547 ("vduse: fix VA/PA confusion in the coherent page fault path")
Cc: stable@vger.kernel.org # requires "vduse: reject imports backed by VDUSE domain files"
Reported-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Closes: https://lore.kernel.org/r/awWOpS3HR_2FTN3I@gremlin
Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: chenglong ma <longpareto@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <388b521bc7ce839edcabc01c0998fee0711e6e17.1796141756.git.longpareto@gmail.com>

diff --git a/drivers/vdpa/vdpa_user/iova_domain.c b/drivers/vdpa/vdpa_user/iova_domain.c
index 9955d66d9e83..8acd0672fd30 100644
--- a/drivers/vdpa/vdpa_user/iova_domain.c
+++ b/drivers/vdpa/vdpa_user/iova_domain.c
@@ -588,7 +588,7 @@ static int vduse_domain_mmap(struct file *file, struct vm_area_struct *vma)
 {
 	struct vduse_iova_domain *domain = file->private_data;
 
-	vm_flags_set(vma, VM_IO | VM_DONTDUMP | VM_DONTEXPAND);
+	vm_flags_set(vma, VM_DONTDUMP | VM_DONTEXPAND);
 	vma->vm_private_data = domain;
 	vma->vm_ops = &vduse_domain_mmap_ops;
 

