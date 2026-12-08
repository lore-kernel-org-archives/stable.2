Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732686;
	b=lFM5eYRbgPnRtUg7/L5R6gHG2LrJs/oTMjZ8IWlhauuBPN9V3SkpcgOlgvq2/YGUdWCZ
	 hH9dCHaf34HNK/7V1H5Y0v43jouBYC9SYxGgphkPjAYMfXR+C404oGIVaE7McGkSxFZp3
	 us0w+plC7X+eVRyFW6MuTFX9/VsIZ9q9MIsMM6TMtu/eDq77M3/5mFXEJeNaR5p1VhG9T
	 7r2zKMLZFlGMZPXhlybKXZgo9tLKfsKq0gTnGwsh6+ixf4dEOpwvSh3l3lCzJ5AEL5SgK
	 VCISQ2jQY24irbyTkFZKS+hN7QgjaykZ4AaWfahkvGsPcDXbrTU4w7u8horUXcGzbKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732686;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=l6qvfFDY4Ah4ZVI8RU7mjn08qAMpB0uO9cF6AIXIqYU=;
	b=g0Tbp541JXyrVVJh7NETInU9+USWwHwjD9sLSJkb7YsMR9mEvkAS+G6HjDaNuTXhC6Ds
	 PXq797zgSNg9azpF3+fqmxgVu5mtCwdqMoOBtw5LVQbQw/gQZ5MtuKWP1xjJHSvyu0x26
	 pNOmHzOIBxQqqWdpgy9NHhemhUv7weujdNZwYV12OlVy4Nd5SYtt3YilTx3eG2Ksaj04A
	 9WPUbLEzRzA0CgiW6TCcfRfkkZluAVbSa7RutY/MTThSwm7wUmIX5oKqE9gFj6142MAt9
	 iF+iN2xNBETBOxXAyLDGRkbY/EhLtVStWgi1urM3f8A3CI/zbQpLKk31pjTCrFlSMmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Hu8WOLR3;
	arc=none smtp.remote-ip=43.163.128.54
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.54])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8619606A32F;
	Tue,  8 Dec 2026 12:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8619606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Hu8WOLR3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796732676; bh=l6qvfFDY4Ah4ZVI8RU7mjn08qAMpB0uO9cF6AIXIqYU=;
	h=From:To:Cc:Subject:Date;
	b=Hu8WOLR3pkL60uuHtSfEJaQXrESkVgicPG1hDD0kjj4rnjEo0kqbSsknUImN7tlAa
	 KxelpzaFkActZKD/t+vkYA1iuNizpb4pTa7QLg49f0NCdsBe7Chg8vlVdRysZn4oiX
	 pWNnpgoDBwGxgAWjsGFrvEJzUtBBljzVtQx9CKiY=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 61D1A441; Tue, 08 Dec 2026 20:24:29 +0800
X-QQ-mid: xmsmtpt1796732669tnp8e69lw
Message-ID: <tencent_B1141E0B2DBEA5E034DE9D4E77A7C2518805@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9XVGkyX4rN4H4LoEYhpZUyufh5bSmlJcnFqzXjt4fp3xzaWmWxTb
	 IbVrFVCDVLb8HxjKjHtjlmCnE58h6div4Ag+76HPvTVBoTpKL0yJJUM1a7PDTeLhkj/ZqcGrj0qz
	 yeBlAW8Gd47cksf8hO1if/UTj0KivxN5if0fsxES9wwZaIfE+L0rVSTQIAEjXoVrW1es0Tvyc/BU
	 lRpI0Ft/L6UMqP5z5zNxeYHeKxDrDcKSfQmWWLdIPL/s+EDswIBLcKpsHnUyR/h4onfy5hbOzyYp
	 vZAgIopI2dVvlQWgZCW/v5uNHN7M/bp9NXaAp1+kg0WykW/7neeemZPocaHipgb3NpU064WT/UAQ
	 EB8jSLn2LvN6CwBZ5IWYNeo78nkyAcAxCevJL0EtO6OYHYsZ8W7K4nYuItn9ZPvGmc31O73QQApf
	 Z1xMuKSqBeuaqiwZDph1xhMv2/h1BP5lLtzlyjhKbuANHS+SgiNvs4RnZjlAN9WQRY/hWTaSqIO8
	 c284zaJvobKZyk5BxzpbV16vmKYXm2yhTq2ZCc2x3/qOKNAVxLZdCNijJ25JwD9iBzBP1Tb5Kegx
	 u6nAtWkuLEeLyRL0QybxVcQk/sCrfjOitEOljhkrC2Tm9/MWezLQJ7ZKrKylKdXDq9KeDJuS85Wp
	 PPQUba1WDq5vOadV4FcvPjcZUBHFGt4tl+7J3nPB4oqCRdGYRY2to/Y1wbqo+xuM8b0SHM/uzP5Q
	 j5e5DSiqalZ8tApfg3RGQqzbYo0UDcSo8UYRX5BsMD0jODXxcaR+3eXVAPM4WloaVK0/4ZR/5KUs
	 T3x4EmI0E9AwiMxXUz4q/VQbhTfaxu3R9SCKFyGulYvwByfeWWddFIFVAxNT9TBJ6DzOwTfwCm8q
	 7wuf1iiOlL0Khiie/mEAyQxDcepFukXua/rKowyM1jBt6+F8Hk30fv6sRSTun/8VsTqWMpIw+gpJ
	 4YmjN3XJgwQ4UGnOhu5smTMTHfGYJbZVXHDACaZI9FiPIODuh8pTKm9ZAOqj23FL/zLTbxBUzgMl
	 LC5O3nNagxsttQJoFvlSPHq3pa47ATDLRXhIeMSsJg3e1ndP+f
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Jingyi Sun <1045704958@qq.com>
To: Kees Cook <kees@kernel.org>
Cc: Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] pstore/ftrace: avoid 32-bit truncation of timestamp in TS_CPU_MASK
Date: Tue,  8 Dec 2026 20:24:22 +0800
X-OQ-MSGID: <20261208122422.39985-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

When PSTORE_CPU_IN_IP is not defined (all 32-bit architectures except
ARM with NR_CPUS <= 4 or ARM Thumb with NR_CPUS <= 2, including ARM
multi_v7_defconfig with NR_CPUS=16), pstore_ftrace_encode_cpu() clears
the low 8 CPU bits of the u64 field rec->ts via:

    rec->ts &= ~(TS_CPU_MASK);

Because TS_CPU_MASK is defined as (BIT(TS_CPU_SHIFT) - 1) and BIT()
produces an unsigned long, on 32-bit kernels ~(TS_CPU_MASK) evaluates to
0xffffff00UL and zero-extends to 0x00000000ffffff00ULL when promoted to
u64. Since pstore_ftrace_call() calls pstore_ftrace_write_timestamp()
(writing val << 8 into rec->ts) immediately before
pstore_ftrace_encode_cpu(), bits 32..63 of rec->ts are cleared on every
record. This truncates the 56-bit timestamp counter to 24 bits (wrapping
after 16,777,216 calls), breaking chronological merging in
pstore_ftrace_combine_log() and corrupting the reported timestamp.

Observed on QEMU ARM32 (multi_v7, NR_CPUS=16): encoding timestamp
0x01000001 followed by pstore_ftrace_encode_cpu() returned 0x1 (breaking
monotonicity against 0x00ffffff), and 0x123456789 was truncated to
0x456789.

Use BIT_ULL() in TS_CPU_MASK so ~(TS_CPU_MASK) keeps bits 32..63 intact
on 32-bit kernels.

Fixes: fbccdeb8d77d ("pstore: Add ftrace timestamp counter")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 include/linux/pstore.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/pstore.h b/include/linux/pstore.h
index fed601053c51..4cffd2f26d2e 100644
--- a/include/linux/pstore.h
+++ b/include/linux/pstore.h
@@ -228,7 +228,7 @@ struct pstore_ftrace_record {
 #endif
 
 #define TS_CPU_SHIFT 8
-#define TS_CPU_MASK (BIT(TS_CPU_SHIFT) - 1)
+#define TS_CPU_MASK (BIT_ULL(TS_CPU_SHIFT) - 1)
 
 /*
  * If CPU number can be stored in IP, store it there, otherwise store it in
-- 
2.43.0

