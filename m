Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346079;
	b=YG7bA6xmrm9jJ30v3WyD77jFlNAf+WJT+TFLJ1T/BjLFSGDx9qtYcsJHEsSTXf3xRf0u
	 mkSAjME0d50Gnn3aknmBGOKEVmxF3AKpVDqj7EyYcmE+p2z59SxLOuvLwA5wP3VYpD0pP
	 i4Jat9EQBpXgcVJQiTEvSMkIRCGGt6zXAFArTuxksakSLR/tC12NvcA2qplrmH447+tLK
	 +EJWkVOY2b3qWjYH5bhRRUFiFEzchI96wuwh0LUGAtCUvPymg5EhsHiVm5NjctjOBGU53
	 YI+VSVC2u08VxnSj1GhjPIUT1fdvAAAaHRrOvuxQfsDHAX5IHkdVpiez0yZshgbq7wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346079;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=K/gP5d2yF+IorkQyDjbBThjxRQ+EYvjcWSB+yqpK8n8=;
	b=P5AcnAsQPYPK+bk/k7lm5pMDFMs/1vN1M7iFN9drV3dCDy4i7fMhOr+VI9Eibp4E0p1s
	 wEmEBNPHmQZ/LzYI+e1+5ibuzeVCs+5/WRDvCQH6oPfpd6iSCR81e60xAYowkyc8gDnne
	 Jd8gJVZXkVALa8gQMrvXf/ElH7N2rv7uZtqYyfRdPXGpVl3us9gtoT2U7HY5ScZF589JT
	 yDnfMNpcZx9WEm/ZX74hwQLjvZ5gL8yZ5tUM1R+8RtSAqEV8qdE8RTHKZzR86rzBO3AIX
	 ixeyiOIRKOQaqC418jmWvJkY/ttC3XBKk+ERwp1JjFvlrUttmY+60I78A+654+dCkeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ow93KWeu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3C6606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ow93KWeu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0F821F01564;
	Tue, 15 Dec 2026 14:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797346079;
	bh=K/gP5d2yF+IorkQyDjbBThjxRQ+EYvjcWSB+yqpK8n8=;
	h=Subject:To:Cc:From:Date;
	b=ow93KWeuXtUmk+48alGv/yJJ03aq6ClTY3LC45WQ5JI7WvoFrws0iFAcqnMfEXFmM
	 nxzBm2wyaVtpp67Xgn8knm6N/MYpnZHXOYOHB6EL01RM38mjpeYPhu0gLNB/X/xC9B
	 A7CMCxzodLjx+czj7mSlOjmuOj5ip1Qk0Q3CD2jU=
Subject: FAILED: patch "[PATCH] drm/amdkfd: return the memory violation data to the debugger" failed to apply to 6.6-stable tree
To: Jesse.Zhang@amd.com,alexander.deucher@amd.com,jonathan.kim@amd.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:45:09 +0100
Message-ID: <2026121509-passover-grout-2eb2@gregkh>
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
git cherry-pick -x 57737b8f4dd23ead54a09f68c079d8ea0eed79f3
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121509-passover-grout-2eb2@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 57737b8f4dd23ead54a09f68c079d8ea0eed79f3 Mon Sep 17 00:00:00 2001
From: Jesse Zhang <Jesse.Zhang@amd.com>
Date: Sat, 31 Oct 2026 23:45:30 +0800
Subject: [PATCH] drm/amdkfd: return the memory violation data to the debugger

kfd_dbg_ev_raise() saves the memory exception data of a GPU VM fault for a
debugger subscribed to EC_DEVICE_MEMORY_VIOLATION, but never sets
vm_fault_exc_data_size. QUERY_EXCEPTION_INFO copies that many bytes, so the
debugger always gets 0 bytes and no fault address.

With a process debugging itself and a KFD SDMA queue writing to an
unmapped VA:

  amdgpu 0000:03:00.0: [gfxhub] page fault (src_id:0 ring:40 vmid:8 pasid:63)
  amdgpu 0000:03:00.0:   in page starting at address 0x0000000060200000 from client 10
  amdgpu 0000:03:00.0: 	 Faulty UTCL2 client ID: SDMA0 (0xd)
  memory violation info: 0 bytes, va 0x0 gpu_id 0, fault at 0x60200000

With the size set:

  memory violation info: 32 bytes, va 0x60200000 gpu_id 51573, fault at 0x60200000

The data is also only freed by a query clearing the exception, free it with
the process device as well.

Fixes: 2b36de971d25 ("drm/amdkfd: add debug query exception info operation")
Reviewed-by: Jonathan Kim <jonathan.kim@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 3b700b69373af4ee79179c4035e22030951e3d13)
Cc: stable@vger.kernel.org

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_debug.c b/drivers/gpu/drm/amd/amdkfd/kfd_debug.c
index 0dd1fd448059..2296ad1a532e 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_debug.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_debug.c
@@ -143,7 +143,9 @@ bool kfd_dbg_ev_raise(uint64_t event_mask,
 							exception_data,
 							exception_data_size,
 							GFP_KERNEL);
-					if (!pdd->vm_fault_exc_data)
+					if (pdd->vm_fault_exc_data)
+						pdd->vm_fault_exc_data_size = exception_data_size;
+					else
 						pr_debug("Failed to allocate exception data memory");
 				} else {
 					pr_debug("Debugger exception data not saved\n");
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 48f9eab1209d..336c66d9c5a7 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1236,6 +1236,7 @@ static void kfd_process_destroy_pdds(struct kfd_process *p)
 		atomic_dec(&pdd->dev->kfd->kfd_processes_count);
 		mutex_destroy(&pdd->doorbell_mutex);
 
+		kfree(pdd->vm_fault_exc_data);
 		kfree(pdd);
 		p->pdds[i] = NULL;
 	}

