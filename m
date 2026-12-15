Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797308468;
	b=CQE1PbTRPxuyZSHLoK3iJO/IqTWpZhoNYiYG9UpOx/vhtNpxVr4eMTB8uRNPsjYb10Op
	 i5RtVkg81K37LJaG0OuBxprSUwJHwsFSUkuSEOntGVNREvFHiT/KLAM3yETPsGnEvmpQp
	 JNP3/1o8JDdra/uRTHmtBiqyRvk+QYky0uZitPKx+NR7SgVEh6vIDSyZo9n1wX0Jri+jH
	 amwktRuOLaqC9TNMmNdWoLNdfHMVuiwZKLWUR6Z0A/F27cBsbjcq49a5QLUVQEygcGgl1
	 b9sbhcWMajA3m0YKD3PgrtkizHoAD431uIFWISXsgadzb2bJcRe3cm15hMS/gZ0RxSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308468;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dF+1rkgQmB0unpWHbLTwXWKRR/jSvG5fBfdL8emC7HM=;
	b=lfb2cIW9eQR1uFWVE0/BLJnmiQNwU6D2b6EAkXCDkR9sFJOyQ9hmeR5ggZ8GRtqeWRay
	 Y3A8oHThAkq6ZiOSHtfvlx03/n9H5O0SyjBTyhTrokXb8yLTgdK71GMe66j08NNfW7PT4
	 D7FMRcuCB/csmyQsb4H63XaiKpLqRp6B22v5as4EoPAOBmBFRJREAm7QkHMxVn56dPind
	 ugRCjGJ+M9eRUe0GwOizi3L5nbxnhzNfQXOEK1hT9e+JIquBb4lN1O85YNKJXm3xfft/2
	 Sldk2DZ7nEP5yCq3WxRz0gwG7vUWHXXhiHPb1o3PXtcRmNClx0Cm7ageyvQCmIJNfSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjTUDxex;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B14606A31D;
	Tue, 15 Dec 2026 04:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjTUDxex
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797308468;
	b=TYsYlX97pTHjJWlJ7RSeCAyyBt3FpmShuGskRBr5fqgaHulyXnF/2Md5HGSOF61SRFY5
	 RXIiQEPmWGuF4sQiVVPY7VUxpBqqADUunmFnQaIBxm1V+1GtVLT831Yc51t9ybvuen4ec
	 XKYbVywj17x3bGhwrsIwIBiSU07qEqYEt0ubcTlLYL9J753VqNS2mZaU89MTfo/FlRAFw
	 y0f58N40rZCVo5Woio65Y2sH1ybdHlwSMHc21ZdyLvljk9yxbF0kD8eMxbwMUE92IDnO5
	 NOf0xPu3jy27lbfRTaDeTUzRpIIjR6dGHixjdeMKWftiw2pnw8zsZ7iX/0WOUUMNkdg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797308468;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dF+1rkgQmB0unpWHbLTwXWKRR/jSvG5fBfdL8emC7HM=;
	b=07TnqPzNwDAxmlqHj1BEJW7njlHJqg9odh8XFKTANaTbc4nl9h9vHni7dMtEm+bjQx1h
	 DuRR94zX748XaClbHeRBBzziM1Q4uhmEjk2mstwxNQkTa+/PVQjKuPloERVagfpnwbLY8
	 G8i5DQzfrhjwvpDj7cq49vCXVzLYSMhKsbFOrfbkPdApJe1ruu3EaqYx71v14k22pwlTc
	 W7RQy0ySJJNG9kpxYZ+SF92cF4IoRV9RpCup6auuXgo9pbXPvmQgPImmgo2jBp9hRAQ9j
	 O9lgB6PmQwS9v41DKeuUUYs6fsYlqpFYwKbvYxpHhlqlV+aVa9kimBU6lQPaNHI/orA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C2D2D1F00936;
	Tue, 15 Dec 2026 04:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308468;
	bh=dF+1rkgQmB0unpWHbLTwXWKRR/jSvG5fBfdL8emC7HM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=OjTUDxexfrwY/16UBNzKjoVXVFCFr8iOvmDq6JSd73FnghI4zRlY3TXEFAGQjkk75
	 gEP+g3b0UUQYbiIg19W4k3TCsIa1WmNqFigr6hgeBZsw+S0I0VMp1M4apS5wovM4Bw
	 v2Je2tSEWyBf0GQsZaWcqqgS4Ihdl7C1m9HSMJ8TDum5T3ulHI4Snqt2szFMD5AtUC
	 s0Iaw6tc48rLY2ET6WWzCK8cRKGcD88uZHxCa+MC6VTgWCztdrjgTTm2drSvP/++kw
	 aAxjUWPTtagQWaCTZs3UhwD04VqFfoZSxfm1Ecm7sQByhz9rI8lirHIrFY7VP2sqaQ
	 xvSoVvZS1emAA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2412853F73;
	Tue, 15 Dec 2026 04:21:07 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 11:21:07 +0700
Subject: [PATCH] drm/i915/userptr: Fix sg table size for objects of 4 GiB
 or more
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-kbug-l3171-v1-1-b76978276693@gmail.com>
X-B4-Tracking: v=1; b=H4sIADLAIGsC/yXMQQ5AMBBA0avIrDUxlWq4ilhUDQZBWkQi7q5Yv
 sX/F3hyTB6K6AJHB3te5gCMI7C9mTsS3ASDTGSGEpUY670TU4oaRZYr1NJYrYyBEKyOWj6/WVn
 99ns9kN3eA9z3A6mZlXFuAAAA
X-Change-ID: 20261215-kbug-l3171-695172ac75aa
To: Jani Nikula <jani.nikula@linux.intel.com>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Nirmoy Das <nirmoy.das@intel.com>, intel-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797308466; l=1975;
 i=anhnh.4work@gmail.com; s=20261210; h=from:subject:message-id;
 bh=PBUfCn3X/xIsjJDszctUb0wOEA/CFF1ju8cpH8SSjYg=;
 b=H4rXgJ9YNSSgf4Gh/1P34Hs4xPeIqD5dbVm/43UPwDCH1oCGgtaZ2fp9BMjDu5KOGNsfTqmmK
 CdPq69W4mFZApa/jWFcUvfESSK5Y0sQ0K6NMVONRgdzxXTBB5Hzo2dB
X-Developer-Key: i=anhnh.4work@gmail.com; a=ed25519;
 pk=qep3A1lIz9kbrRbJzMKJBUqwrN9O7QoQUSno6aVko3g=
X-Endpoint-Received: by B4 Relay for anhnh.4work@gmail.com/20261210 with
 auth_id=1820
X-Original-From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Reply-To: anhnh.4work@gmail.com
Content-Transfer-Encoding: 7bit

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

i915_gem_userptr_get_pages() computes the sg table size as
num_pages << PAGE_SHIFT in 32 bits, which wraps for userptr objects of
4 GiB or more. The sg table then covers less than the object: the GPU
mapping is wrong, and page lookups near the end of the object walk past
the end of the table. Widen num_pages before the shift.

Tested under KASAN on the i915 mock device in a KVM guest with userptr
objects from 2 GiB to 8 GiB: at 4 GiB and above the unpatched kernel
hits a slab-out-of-bounds read on the last page, while the patched
kernel matches every page and passes i915.mock_selftests=-1. Built
cleanly on x86_64 and i386 with GCC and Clang (W=1).

Found by a static analysis tool.

Fixes: c3bfba9a2225 ("drm/i915: Check for integer truncation on scatterlist creation")
Cc: stable@vger.kernel.org
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
This patch was drafted with AI assistance (Claude, claude-fable-5-2).

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/gpu/drm/i915/gem/i915_gem_userptr.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/gpu/drm/i915/gem/i915_gem_userptr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/gem/i915_gem_userptr.c b/drivers/gpu/drm/i915/gem/i915_gem_userptr.c
index 043095f93ac6..fa709b1030e0 100644
--- a/drivers/gpu/drm/i915/gem/i915_gem_userptr.c
+++ b/drivers/gpu/drm/i915/gem/i915_gem_userptr.c
@@ -123,7 +123,7 @@ static int i915_gem_userptr_get_pages(struct drm_i915_gem_object *obj)
 
 alloc_table:
 	ret = sg_alloc_table_from_pages_segment(st, pvec, num_pages, 0,
-						num_pages << PAGE_SHIFT,
+						(unsigned long)num_pages << PAGE_SHIFT,
 						max_segment, GFP_KERNEL);
 	if (ret)
 		goto err;

---
base-commit: 508ef3a1c389c1e24eb9a96d673bc09297527d2c
change-id: 20261215-kbug-l3171-695172ac75aa

Best regards,
--  
Anh Nguyen Hoang <anhnh.4work@gmail.com>


