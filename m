Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029350;
	b=5EEetjIkSI9m+75tI/BhnbPccIFnkOO4T0XlKD1q9ntg7iLOzzYtRL+LEfQ6vfnbFpln
	 LF/kG8ebyVgNTb56A064cdKg0WPYHp6D1v6pHZYuQ8VrUmLT18lYI6MFtqtxydVJkqZqa
	 5dwE15Pz8uuT3f75fE+rgL4HBjr/y9zLteT630u7hcd+TZNKcmKbEys/af7+9j8qUGDLQ
	 AX8M4bmFTLs6xMjKH6jeAvPY5cHTD6++HFdDQka+V0bmcM5czcTWdxAwcviAWPbglmwo7
	 j6OH1YNmkr1LoBDmdoHXo8TUv0v4PbY9Fv/GZXUKAxdowtgzHyGUIJaIX+TYVD0SXFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029350;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c1zKXYVz7Nb6jY2Q7+07DCB8VWM2fPmA9oQc1Nz8kEs=;
	b=TtnPHKUJpoQCmVEI4upbdil/mIAMUaEXrS6+/D5mXQGqFf2cqDIg93WC6+61NMSQXSUM
	 a4xKqKYx4gOnLR8oJzOSFsbgn/DPh5JoonCieD63chgExpND69d++lNFWxRHNVuJzO5bf
	 9uyy3m2kaWxg3QUuwlo3ZT7k9XXQKB4vAk2XyVDboKB8fSIeuXrJ5mv75VPFvJKkw+FdN
	 wcEC7Zvmig93XKGpehzuHDSslMd/JGVDcuyPAhp3NSaahOxQ3QxmKfLaelwNGBYjHxWbh
	 7QaOAWb6vrpeQSuwoY5nObhwU0bvztdxWVX6jjm1hpe6YCstzKr0LRLFV0GvSry31AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UIEnu8fE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1813606A31A;
	Wed, 23 Dec 2026 12:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UIEnu8fE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B7801F000D9;
	Wed, 23 Dec 2026 12:35:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029350;
	bh=c1zKXYVz7Nb6jY2Q7+07DCB8VWM2fPmA9oQc1Nz8kEs=;
	h=From:To:Cc:Subject:Date;
	b=UIEnu8fEA88nUj0byBTN8YV0qtC128p+cjgA6tCKQSy5sdFyY8Cgnv+WVROO5tDmj
	 wtfPDO/tJ8Q5miBTuwW+fB9mu0uLXVK1KgWT5DT4th+pFwxAeDviXXnS2P+xDKP3Ae
	 ++amtznIxpy91khzX/8Kkc6zFxMNe8c5FE8zRhmngHLTgmCK2mRkaR4ZbJKrWaFkxc
	 X2xYL8PdltHIY97pA2muhT5NUUtMt9suUx0gQdF41aaxU0q3l/lvytc7X+iGoLuuR8
	 TUVUMlr7ARVjY2/RmmaRjAakfwSpuY4OYRkq+bXqWwK4f7Kiq1P9xVLhCc6El1bMxB
	 jca9Y5PROt+qQ==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org
Cc: Paul Burton <paulburton@kernel.org>,
	Paul Cercueil <paul@crapouillou.net>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] MIPS: generic: Try legacy board detection before a built-in DTB
Date: Wed, 23 Dec 2026 13:35:46 +0100
Message-ID: <20261223123546.22321-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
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

get_fdt() falls back to the first embedded DTB, which passes
fdt_check_header(). Since commit 323690d23be1 ("MIPS: generic: Support
booting with built-in or appended DTB") plat_get_fdt() never reaches the
legacy .detect path on a kernel that embeds a DTB. A BOARDS=ocelot
kernel boots the Jaguar2 tree, which it embeds first.

Run the legacy detection when get_fdt() returned the built-in tree, and
switch to the machine and tree of the board whose detect() succeeds.

Fixes: 323690d23be1 ("MIPS: generic: Support booting with built-in or appended DTB")
Cc: stable@vger.kernel.org # 5.12+
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/generic/init.c | 42 +++++++++++++++++++++++++++++++---------
 1 file changed, 33 insertions(+), 9 deletions(-)

diff --git a/arch/mips/generic/init.c b/arch/mips/generic/init.c
index 1d712eac1617..ea38b81e89c4 100644
--- a/arch/mips/generic/init.c
+++ b/arch/mips/generic/init.c
@@ -30,6 +30,23 @@ void __init prom_init(void)
 	BUG_ON(!fdt);
 }
 
+static const struct mips_machine * __init detect_legacy_machine(void)
+{
+	const struct mips_machine *check_mach, *found = NULL;
+
+	for_each_mips_machine(check_mach) {
+		if (!check_mach->detect)
+			continue;
+
+		if (!check_mach->detect())
+			continue;
+
+		found = check_mach;
+	}
+
+	return found;
+}
+
 void __init *plat_get_fdt(void)
 {
 	const struct mips_machine *check_mach;
@@ -40,6 +57,21 @@ void __init *plat_get_fdt(void)
 		return (void *)fdt;
 
 	fdt = (void *)get_fdt();
+
+	/*
+	 * get_fdt() falls back to the first built-in tree, which says nothing
+	 * about the board we are running on. Let the legacy boards detect
+	 * themselves before settling for it.
+	 */
+	if (IS_ENABLED(CONFIG_LEGACY_BOARDS) && fdt == (void *)&__dtb_start) {
+		check_mach = detect_legacy_machine();
+		if (check_mach) {
+			mach = check_mach;
+			fdt = mach->fdt;
+			return (void *)fdt;
+		}
+	}
+
 	if (fdt && !fdt_check_header(fdt)) {
 		/*
 		 * We have been provided with the appropriate device tree for
@@ -60,15 +92,7 @@ void __init *plat_get_fdt(void)
 		 * support some number of boards with legacy boot protocols.
 		 * Attempt to find the right one.
 		 */
-		for_each_mips_machine(check_mach) {
-			if (!check_mach->detect)
-				continue;
-
-			if (!check_mach->detect())
-				continue;
-
-			mach = check_mach;
-		}
+		mach = detect_legacy_machine();
 
 		/*
 		 * If we don't recognise the machine then we can't continue, so

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

