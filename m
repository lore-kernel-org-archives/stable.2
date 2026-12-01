Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123331;
	b=htYips24WZpbuTUtAaWi1H4UxhOS2EmnA2m9gVsICtIerdHPBTj+HN3BtSqFZ7XqcRmY
	 EGysLV7raGITt6QGb45+qLx0x81/+0Dz7muDR32+ijWTsLAY2kOyt4bHVPt2uPZ5ncN42
	 a0s4K7KwqxNPUgfTd1nYOTw8fH3av1u3woFH5lMcGlJG+Mip73tUEr8MEF5RrT0FbTYzN
	 ji8yfRPfaaeQspfPvI0Kc7jiPdlvo5NHdtuuPqlSCKYdT3kj5ENrjECvOJPejX7vJ7r3z
	 TmHPJEEt0OEvvH9gFhCeqtKBu45e4RIb86L+Kva8ifKJjNj7aJrw+6Z9aHpqUe+ktRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123331;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GsZcNskpnDbZCiB4qmfHi5+z8jh03+qeWxVx4mF3tVM=;
	b=pPt2arM5E07k/cGM5dX9z2l4UaisUu3SX40B8hkkYqRL2cq+sCxwkhqyF/X7DxZ1ORCU
	 rCXIQ7KkZAlVWm2besuHhP/InbH1ChVqJPQ34rrSsgTjl8QNmjAakXeEbNpEVmR2BFHfl
	 /1gExeQelEmd154GVV+zwnyuo+SlGVgcJ/MbuF6ZJDdnHPChM6JqAGPZrU3Q/d2/VLRPW
	 MsdSBWJI+ZtOuc6fGvdBzcYoqHi3JsczOVjSrSh4e2XMnn3teM4LnF1NnP19JWMmW1Aig
	 +G3IBdIPsNfZA5WWPEqh8ZYqoMKse84ADnml9JlmVQljuZAU7e8Otk9fT1PqdMgAy5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNM3UYe2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140A0606A31A;
	Tue,  1 Dec 2026 11:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNM3UYe2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED5E21F000C1;
	Tue,  1 Dec 2026 11:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796123330;
	bh=GsZcNskpnDbZCiB4qmfHi5+z8jh03+qeWxVx4mF3tVM=;
	h=From:To:Cc:Subject:Date;
	b=hNM3UYe2ak4nSGR71eWfx0KaV7GGhH80TBIch66Fbq1HMWxOXkjgNR1LY8VMgjiaA
	 kGYIdcCLj43Ibunlc7CxSlyivRcGK0/rv1XKloxfORoXKOaB+ck3Gxhskvx1plGtJt
	 guYYhpk48FmblXlbeCRY/X78JuB9DKm4G+LFkn8JRhHINdmIrYqTTobHlEOui6YEa5
	 PO2wafWCK6cv8DptxMqhRByWvrUrpz9FOKVLepuKrnIU3yFA/wwxQU8ittxjMRdpCH
	 Y6bupdZzuTAgZdMOyFhHlkliRDggryuR2r9YZww1R3HFrx+xisFp02zChD4XAMqNC3
	 WO29mwtgTfubA==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 1/6] f2fs: fix to clear SBI_IS_CLOSE in __f2fs_remount()
Date: Tue,  1 Dec 2026 11:08:43 +0000
Message-ID: <20261201110842.1825797-7-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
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

From: Chao Yu <chao@kernel.org>

If f2fs_sync_fs() failed during remount ro, we need to clear SBI_IS_CLOSE,
even filesystem has already shut down.

Cc: stable@vger.kernel.org
Fixes: dafb84f092a6 ("f2fs: fix to propagate error from f2fs_sync_fs()")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/super.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 659b646284b9..c1233800f7ba 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -3032,9 +3032,9 @@ static int __f2fs_remount(struct fs_context *fc, struct super_block *sb)
 		set_sbi_flag(sbi, SBI_IS_DIRTY);
 		set_sbi_flag(sbi, SBI_IS_CLOSE);
 		err = f2fs_sync_fs(sb, 1);
+		clear_sbi_flag(sbi, SBI_IS_CLOSE);
 		if (err)
 			goto restore_wb;
-		clear_sbi_flag(sbi, SBI_IS_CLOSE);
 	}
 
 	/*
-- 
2.49.0

