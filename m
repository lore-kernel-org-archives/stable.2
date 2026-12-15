Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375986;
	b=LBi12WnD5lq49xKii9t8oMm007NsrVW28YvcsxQFUP04M91JSJEx4v71K+KTT/Vcr3Oc
	 wLMYw/g7VrpQV+sre/ptTI+1ZyuZlUs0p5hVvj0f2E9hfkUR43cdFoV/+efZwBWfalM+h
	 /Q+1G/glMQBybRQYIcjam2O4XlvfNBTwOTYcL5c5dk2xjBGrcLy49HNdrpURoXWj/6hyz
	 OCEG6sNNl+0XrP06hAFgo8YRNv5RIxyloeCIyo5u36F1VEKwSgJvX2pNZfwMYel+5DNmt
	 y/1NNTaXAAPsHyCcRFySgy404X7wxsjB4XB3ptSc8HRpgJukYbljTIVM9Awk62bWIUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375986;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wpGfLHndHdMLpcM1LbqfAyJCq4yyg/UvVd471J6ufvE=;
	b=Efdz9wWdbAQsLb73UPqF3DPGn2ZvQ5LI1nDTHaDxMVwKgVzrDq5Ia8YFqxEGPFFwV0Z3
	 LoMzN5gEVLtJIjf56moki+CVn1sq9GAigWJuVmNTwQsFaChZupGkM4D0kp+poPqCbWGy1
	 4RaB7fmzzUzo+KzkdsaMREtCeZt9CzqwZxQ7PLiR1NwldLLgU+uNf8BE98cJfalw1dh2r
	 VHksgbzQ1P9e7cthKNWAAuxR3clpuBNDXoIcCv/PEN6iLoZgK6EL/g828TboE0spMLdZy
	 ucOT6KMz56tuqnarD+YdFs786F2+u/3ofpP4AjA3bw4PlM1+Zz34qA3/Aeg/uKXegTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlKR7ml6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54845606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlKR7ml6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94A5E1F00936;
	Tue, 15 Dec 2026 23:06:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375986;
	bh=wpGfLHndHdMLpcM1LbqfAyJCq4yyg/UvVd471J6ufvE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AlKR7ml6KwWl9/XtOSXqGiW83I7Mg/nAa7y3fDbwOBeIRjws2bFi4q3bjll8XSKMw
	 tunqv4XoySRdKsb95xMO/0OMzuX6bHpR7lp3bDqaO4MEhC323od21VmtcLykNDhawP
	 fGr61kDWdeh4aMx8u96kJ/Qu4IgTd294JXR46EC93naCyYvAgCtsyUofNbWGNLkOp/
	 vhjYnR06Eg8Tt1myfS48vTNuxlmlpta4CYsZ0Xa1iYjoRWK6V4Qk2rDVw1/H3SRJXG
	 4ht4M+4ktOJ5LSy7zLEblGIn2SLa6TVwDmGd21tfeJ4Omwt/4dpjtTPpqYL5xPU6oP
	 U8CwB2fht2oqw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jesse Zhang <Jesse.Zhang@amd.com>,
	Jonathan Kim <jonathan.kim@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] drm/amdkfd: return the memory violation data to the debugger
Date: Tue, 15 Dec 2026 18:06:24 -0500
Message-ID: <20261215230536.4064289-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121509-passover-grout-2eb2@gregkh>
References: <2026121509-passover-grout-2eb2@gregkh>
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

From: Jesse Zhang <Jesse.Zhang@amd.com>

[ Upstream commit 57737b8f4dd23ead54a09f68c079d8ea0eed79f3 ]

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
[ sashal: Adjusted the context around kfree(pdd) to match the existing teardown sequence. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_debug.c   | 4 +++-
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 1 +
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_debug.c b/drivers/gpu/drm/amd/amdkfd/kfd_debug.c
index bc92d88caea2d..80ad4f882fb2b 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_debug.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_debug.c
@@ -142,7 +142,9 @@ bool kfd_dbg_ev_raise(uint64_t event_mask,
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
index b860598d86f22..c54acf892b9df 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1062,6 +1062,7 @@ static void kfd_process_destroy_pdds(struct kfd_process *p)
 		}
 
 		mutex_destroy(&pdd->doorbell_mutex);
+		kfree(pdd->vm_fault_exc_data);
 		kfree(pdd);
 		p->pdds[i] = NULL;
 	}
-- 
2.53.0

