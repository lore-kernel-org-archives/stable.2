Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666307;
	b=SkT3PCc8x1YIXe4m8lSEHOs+38d9K7gSHxIXSeQWnjkiDH2ocQpJBSlruL7gLokt09In
	 TM89Yf2vbmvP5iLL6zqzql3IR8Riliaix9XJJYMcV15+XW3LTjnIgKNHfiGABn/33Fx6W
	 eLpTg/EKQPYDfR6PlcBuRWJ9FNMIY+JAjglS3e1RI0RBi06DUwWDKa9AKXrxt1HMktIcZ
	 qyCNHNHpfpL+nEp8AiH0XpA13A7f7NL57q2mhxHFqqrvo3LZyfWNF9ixyCy8u/5e7Yo32
	 0DuZblspbkU70n56xKJ1JUfe0Uzv7/yLoOn5VNqXkL8AvHODHIE51voE+gXwLOzZuHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666307;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LhZzOnRE8dAXEDkuQRCkPiZKKzsunHbaYUjWjWVexBo=;
	b=w1xoensZmlP/SokQUrunrczFP+cLWyaOKHdVCN1PGUgcyE5oQ13ZXHgWjO/8Aq+GzdqV
	 mtYR2bcplnVgfrY3wW1C3aIAr6GQ9Pb+LTJ+eslh29iEP693w131KKE+4bWNFJySgM4Bj
	 uLs1UVY/FztPqNshcgv+Cpa/XyfAyEawn5piqLSGrtcZArCdtnx2vN37T352X0e05Tn+6
	 t4K4xggLtYknA+QhBiiiC+2H5TGR8ebQcx/UYmWRi8r2ACBH5t7HPHOT5UmceuXdinqir
	 ZF/fXvdDIcaklN0KzZVKMvId13Ks2WbIAGHJwNUZ0GowQZOmfnQd3Hr+9IZlK1Y9fQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQj4v36b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A785E606A31D;
	Mon,  7 Dec 2026 17:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQj4v36b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 886B21F00936;
	Mon,  7 Dec 2026 17:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666307;
	bh=LhZzOnRE8dAXEDkuQRCkPiZKKzsunHbaYUjWjWVexBo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GQj4v36b1PFboNYzdG8+RYuBp17l6afEpMQQQMQwY30cbmVqksJINHCUeTwbW+Ui+
	 MJ6AKqvZF0ega73IK/GaIcKLwlcLb4532XD4YJi3IOA1VIEWKApoXQDsnuUb2mTm15
	 hntrKC+Y1e/QumY5A/m/r3o4qG1P1AN0eefYKZKyspRB0OTf6rI1tk07HIpLw4o9kq
	 8Lc0AvgpvFS599vvV4n188XPYbBN6dQWeGocnz6zdf6Dvow0k3S7yOJVVBezw2zPQ7
	 OlPJXL/qNjSXyWJeBbvChw0BY2CXs3ncnmZLRN2rf5vU9Q32pOTCnC7jHSeUpoEx12
	 DtghSTCtLcVEw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jorge Lopez <jorge.lopez2@hp.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Muhammad Bilal <meatuni001@gmail.com>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 04/10] platform/x86: hp-bioscfg: Avoid integer overflow in audit_log_entries_show()
Date: Mon,  7 Dec 2026 17:42:51 +0000
Message-ID: <20261207175250.1097664-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207175250.1097664-1-lee@kernel.org>
References: <20261207175250.1097664-1-lee@kernel.org>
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

In audit_log_entries_show(), count is a firmware-supplied u32 and
LOG_ENTRY_SIZE is 16.  The multiplication count * LOG_ENTRY_SIZE can
wrap around 32 bits and pass the > PAGE_SIZE check, causing the loop to
overflow the sysfs PAGE_SIZE output buffer.

Compare count against PAGE_SIZE / LOG_ENTRY_SIZE instead.

Fixes: 63e8f906e94e ("platform/x86: hp-bioscfg: surestart-attributes")
Closes: https://sashiko.dev/#/bug/linux-a739fa4a-df43-4a06-b179-67948c1f9581
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c
index d689ee844be2..856e836897f2 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c
@@ -67,7 +67,7 @@ static ssize_t audit_log_entries_show(struct kobject *kobj,
 	 * The show() api will not work if the audit logs ever go
 	 * beyond 4KB
 	 */
-	if (count * LOG_ENTRY_SIZE > PAGE_SIZE)
+	if (count > PAGE_SIZE / LOG_ENTRY_SIZE)
 		return -EIO;
 
 	/*
-- 
2.56.1.915.g69d5ec7298-goog

