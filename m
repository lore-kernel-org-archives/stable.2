Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757905;
	b=yXYKx1ZSvnvkYGknlN4n8XZdyf0RWTPJLBkaxQifV0ClFg6vorX/K0wSLpLs2eatPJfe
	 TNQvuWI5kci2RwVDhaDfOt5gQPGTqN9g58+cXaWiLbotlESFEtzz3DKywVWTSfxygj+A6
	 54tc4Jdf6eY2W+grw1dxtAQu7nVl3g1J0rUhhGewBcNja5f/oXiiEZMUcHGMBxCUxM3FD
	 RFikLb9A5J7TOgmcfu9f3gqHLQhgncBqPa2E31KFJKfNX0rAuNCI1+PG9janOHLkuzroO
	 12dweMo+5TdjttwMeRWipYF7X9h1VEbmAsW9ook+jPyX9Km8kaArzHUBsY/3h0oSw7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757905;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=S6j8+4/j/plzuhZBfKo1qH1y1VEqUBzXwZWA56g2dxM=;
	b=x+R/cJe6sN9toJceZa6DXkng13EmsPI0bq1Nr4a+yEjTJjiDcyF+MndKwFBEU/m8ic9X
	 qRYG/suSlf0v91i72lQpyE3qnEUY2DjdY00WeoecMB4NX3T1mN7Oe/5N7ex1JXHrjUbnd
	 8l+6o0x6IasGFCvc0Qu/ftkmijd3s9JMuX/YuwSwxzkDTrhfnWLZeZMCEUQ/A8RsF4/SM
	 T7TBqCYEES39tdX+gV3mifCCGo4zOblq719KQMSjzBbwEzCbzakkomq/xv0vHnYuUyyyW
	 1NfCbIVuGyJHMYssaJXhh/Qo+gKPADiHaDL+z23JHZj7427YyVgwRTNioVMmmAIEUBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=evN9qqdo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9174606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=evN9qqdo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 046331F00A04;
	Tue,  8 Dec 2026 19:25:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757904;
	bh=S6j8+4/j/plzuhZBfKo1qH1y1VEqUBzXwZWA56g2dxM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=evN9qqdors7BDqJnOzbn08LJIVQy8YdvAebqYh3pZ6SypqzzRivbEsVFD8EOOo3BW
	 685YfTWK2b/ZzIJdxvc10EHA3IcZn5myNLts1NyLZwdApXZc5kUbz2OEwTqsxsCBnb
	 K42MNOwtrVDEPzy94loWlK2pf0ayL57uxGQkMleVKA/nIBMASnQ4Ot/sblYyJnLmRt
	 nkdfYKt6Wx57nB0bLpvolGEHtoc5tLpsZe/rdu4mxOMh06yL6G0VUmek98E01yrPK/
	 iiQlXjw0m+maW0LnKOS2DPmOtHknUnbQ9920SAIQQQ3D2UzDu1VrBvK3whwM7EXJCa
	 2hMVjsup2RCUQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Kamalesh Babulal <kamalesh.babulal@oracle.com>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/2] kho: docs: fix scratch_phys debugfs cross-reference
Date: Tue,  8 Dec 2026 14:25:01 -0500
Message-ID: <20261208192446.3533744-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120804-crumpled-camisole-3fcd@gregkh>
References: <2026120804-crumpled-camisole-3fcd@gregkh>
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

From: Kamalesh Babulal <kamalesh.babulal@oracle.com>

[ Upstream commit dc645f2db7539352404525dd1b80236520fb39eb ]

The scratch_phys documentation incorrectly tells users to use it
together with scratch_phys. It should refer to scratch_len, which
provides the length of each scratch region.

Signed-off-by: Kamalesh Babulal <kamalesh.babulal@oracle.com>
Link: https://patch.msgid.link/20260909103001.2423403-1-kamalesh.babulal@oracle.com
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Stable-dep-of: 0e88c65680e2 ("kho: don't release incoming bootmem areas when kho_init() fails")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 Documentation/admin-guide/mm/kho.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
index 2f339cf152812..c2e7b8579b9cd 100644
--- a/Documentation/admin-guide/mm/kho.rst
+++ b/Documentation/admin-guide/mm/kho.rst
@@ -104,7 +104,7 @@ stabilized.
 
 ``/sys/kernel/debug/kho/out/scratch_phys``
     Physical locations of KHO scratch regions. Kexec user space tools
-    can use this file in conjunction to scratch_phys to determine where
+    can use this file in conjunction to scratch_len to determine where
     it should place its payload images.
 
 ``/sys/kernel/debug/kho/out/sub_fdts/``
-- 
2.53.0

