Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270558;
	b=TLSG7LL/yKl6tpbAKE6mCAFr1oM5DmuxeRx2CfzbSqYuee603imxVq8tf1+E0xcKYGtI
	 0FqzwsMVP9yYOcQo0Ws3lppyKJUrf8O9m4pGWkAWGQ/bUrY5w+ZKYcb+O/oqakSkPZcr6
	 3L+b5Ml8+rFrpQ76qtEjYYnYvTIH7uTYZniUUih2ErdsdQM+yR8Vb6WrPBwd6ESsevM7H
	 A9DfPSUk/V+5LpUKofAFOHu1rUPXc6+1/4X5UT9wrUBDh/ql3Pfm3mKxHoZzviHNjRdUh
	 bdwpD40f2yx4PttuUtdUyIZqNE7VTXSsQkLq4zuzGH4M7Nqg0HNyobxrrzps7ZJJwyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270558;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=L8VUiSQurpj03ngasxI+wfVqH1NEwe8XyWsvY7bwA9o=;
	b=AQMn+Fv8j60W+YKRgUyxI/+0uk/XYom4hhCUVDKUejYY5PTWP619+2lETq8YZHK3ulmi
	 wxQSVjoscJCPoLvuJBObooNbBQFupsnrkNIVg9XLqQrv7/X2u83K5ro+Od0HbG+Gq0V3k
	 sPnqcOL18RsHcNVWp9rsatxuY0G5aGu6h5IhtEO9tSFifN9mFUGcFrcm916c2EJdkv84y
	 RFm1Qto44jrJ/zzhjH+PgSIx5SiGUhsbIZafEbgisFVrGs3lTjbGmFS0FJOuqlAD/32ai
	 kzlY+bzaprXPlszIvSAzxp3AXInrqlKPelpHwUayh8n36WDE7WCjincQSMRYBsyPcOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VwTgJvWF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D67606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 04:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VwTgJvWF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 630011F00899;
	Thu,  3 Dec 2026 04:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796270557;
	bh=L8VUiSQurpj03ngasxI+wfVqH1NEwe8XyWsvY7bwA9o=;
	h=Subject:To:Cc:From:Date;
	b=VwTgJvWFOCURmnRisAl+Kk35nyd96hGlALi1Od8dJ5ppVC+W1Z7thsV21ReDoR/Ek
	 uK+j8QgrBez8HiUl7/vWuDotp7s6RIj/sGZtZMd+9sD28H0xAevdSn0AobZx+qQbQ8
	 hPvcr3K+pbfP6tw6fixreTmkIamU6EUjm7HV72no=
Subject: FAILED: patch "[PATCH] drm/vmwgfx: Erase the detached resource entry on resource" failed to apply to 6.6-stable tree
To: finpiler@protonmail.com,zack.rusin@broadcom.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 03 Dec 2026 04:37:50 +0100
Message-ID: <2026120350-sincerity-litmus-0727@gregkh>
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
git cherry-pick -x c4b134969ce350cdd4e726b5102b85b8a2d6fad5
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120350-sincerity-litmus-0727@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From c4b134969ce350cdd4e726b5102b85b8a2d6fad5 Mon Sep 17 00:00:00 2001
From: Jaeyeong Lee <finpiler@protonmail.com>
Date: Sun, 26 Jul 2026 13:08:56 -0400
Subject: [PATCH] drm/vmwgfx: Erase the detached resource entry on resource
 release

vmw_bo_add_detached_resource() stores a raw struct vmw_resource pointer in
bo->detached_resources without taking a reference on the resource, and the
only place that erases the entry again is vmw_resource_mob_attach(). A
resource that is never validated, and therefore never attached to its
backing mob, keeps its entry until the buffer object itself is destroyed.

vmw_resource_release() detaches the resource from the mob RB tree and drops
its reference on the backing buffer object, but leaves the
detached_resources entry in place. Userspace can hold an independent GEM
handle on that buffer object, either because DRM_VMW_GB_SURFACE_CREATE
returned one in rep.buffer_handle, or because DRM_VMW_GB_SURFACE_REF minted
one with drm_gem_handle_create(). The buffer object then outlives the
surface while still holding a pointer to freed memory.

Any later surface lookup for that buffer object dereferences it:

  vmw_prime_handle_to_fd()
    vmw_lookup_surface_handle_for_buffer()
      vmw_lookup_user_surface_for_buffer()
        vmw_bo_surface()
          res->func->res_type		<-- use-after-free read

vmw_bo_surface() walks detached_resources before the mob RB tree, so the
stale entry is matched first. The kref_get_unless_zero() in
vmw_lookup_user_surface_for_buffer() does not help here: it runs after
the dereference, and struct vmw_user_surface is freed with kfree_rcu()
on a slab that is not SLAB_TYPESAFE_BY_RCU, so the memory is handed out
to unrelated allocations once the grace period elapses.

A sequence that reaches this from userspace is to create a guest-backed
surface with drm_vmw_surface_flag_create_buffer, never validate it,
release it with DRM_VMW_UNREF_SURFACE, and then call
DRM_IOCTL_PRIME_HANDLE_TO_FD on the buffer handle returned by the create
ioctl. All of the ioctls involved are DRM_RENDER_ALLOW.

Erase the entry next to the existing vmw_resource_mob_detach() call, so
that a released resource is removed from both containers, mirroring what
vmw_resource_mob_attach() does. The dumb buffer teardown path in
vmw_bo_free() clears res->guest_memory_bo before dropping its surface
reference, so it does not reach this code and is unaffected.

Fixes: d6667f0ddf46 ("drm/vmwgfx: Fix handling of dumb buffers")
Cc: stable@vger.kernel.org
Signed-off-by: Jaeyeong Lee <finpiler@protonmail.com>
Reviewed-by: Zack Rusin <zack.rusin@broadcom.com>
[zack: rebased; dropped the v7.2-rc4 analysis note from the commit message]
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
Link: https://patch.msgid.link/20260725143859.797134-1-finpiler@protonmail.com

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_resource.c b/drivers/gpu/drm/vmwgfx/vmwgfx_resource.c
index e3a187a2c7a1..ad13688bd7da 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_resource.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_resource.c
@@ -138,6 +138,7 @@ static void vmw_resource_release(struct kref *kref)
 		}
 		res->guest_memory_dirty = false;
 		vmw_resource_mob_detach(res);
+		vmw_bo_del_detached_resource(res->guest_memory_bo, res);
 		if (res->dirty)
 			res->func->dirty_free(res);
 		if (res->coherent)

