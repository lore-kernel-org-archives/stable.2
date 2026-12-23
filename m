Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029174;
	b=uV5yG/0q75/vPyGXQ3gR7UxbFAWbIoQkI5ktfJ4wS7GJXb/8+n19mJwL7jS0fG3eaaP0
	 xwamf1vgL2Tr6JG0hebYVWC/3BdPG954rc5M+3BwHlXb3lD1kXOcHnnfsLYnrFlSAnZTf
	 k1ujP/j2mjDWSRjBZ/8pTfPYHAx0goOms0mSC8TCVIARAV1l9IsQXVzdXx4S2h0x4A6Gn
	 7mQw5VLPEiWk3M2XL2Gkyb1nfWcp2X4DWjgG9hVI7qMB+tp0ak3ZcAtePZQB3SJ1u7Jld
	 78CfacW9jLk0TNN1IQ3cVGTG+ga1bgCnvV4otouoWa1yv0T1uomTURbRFoqo9se/z6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029174;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zDZIzkcashTHJaN6vjQxZMxEeMByW4V3PGI1H2iKTJo=;
	b=kTaK9ZMiHi4XAYCF7SADhK3azwdYXKkF99njg5Ie84gvfxaYjMe3ZHldg8WaIgyuWson
	 c2Wic+qDh9RI76wBT9aYCXic2kU/JEUVtRglq+PbEbCAluASdNQKbxurccmiiYm6b8yi3
	 0bihIbJ1UaHfHezlWmpgoR8u/jbkhwDm7j+KL5l26det2RYILh16q27+rUK2xw2jEgJFA
	 42kQ2zmwO3Z7Y1McK9jp+HHW+FLrCBg3SzDoWHbJoMJ9SdxQwbl2aliG2dk2xVcB0rLD2
	 KQrlUXryvHilRxLDHai4f5Nm6qi3ruX+5smSx6QxatvoHFtXsygR5f+vGoVAe7U/I9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GjDZNABF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB75D606A31A;
	Wed, 23 Dec 2026 12:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GjDZNABF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 916A61F000D9;
	Wed, 23 Dec 2026 12:32:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029174;
	bh=zDZIzkcashTHJaN6vjQxZMxEeMByW4V3PGI1H2iKTJo=;
	h=From:To:Cc:Subject:Date;
	b=GjDZNABFSkmd4yNjPInjuUuw+tbuDlestgwo55Gbb1gqf8JLIZDcj9pnA6Mk3vqqq
	 pQvBrw3ITl2RQTZ7t2w4zpEZzKgXxMNnQ85HIc7cSdxC71DUIGoPJsAgtf3byMAqlD
	 Oy9JblVsFTIJn/3vkUpTZgctQZoY+syQCvDuPdwRbk/fQyDjUzkchRY77S9qnGJSR1
	 Jdw5ZU8S97OnpmnZ2qqRIUJ71SKy9LkbY40Jhpc3G9qlvCgYud+Q+nEgH67GAcucO9
	 hFhP19Qp8mT5Uw0+9+hlobHPjPQUjME6Kx7UnUwIEFx5hyfGU0+igx/9YcyOmMwzd4
	 r25icEYwj7DPg==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org
Cc: Nick Terrell <terrelln@fb.com>,
	David Sterba <dsterba@suse.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] MIPS: boot: compressed: Pass the image size to __decompress()
Date: Wed, 23 Dec 2026 13:32:48 +0100
Message-ID: <20261223123248.3640-1-kaloz@kernel.org>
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

The decompressor passes an out_len of 0 to __decompress(), which zstd
takes as an unbounded output buffer. Since the import of zstd v1.5.2,
single-shot decompression with room to spare keeps each block's literals
in the output buffer, up to 256 KiB past the start of the block. vmlinuz
is linked within 64 KiB of the end of the image unless
CONFIG_ZBOOT_LOAD_ADDRESS is set, so the last blocks overwrite the
decompressor itself and it crashes.

Pass the image size from the size trailer the appended DTB code already
reads, as s390 does since commit 7ab41c2c08a3 ("s390/decompressor:
specify __decompress() buf len to avoid overflow").

Fixes: 2aa14b1ab2c4 ("zstd: import usptream v1.5.2")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/boot/compressed/decompress.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/arch/mips/boot/compressed/decompress.c b/arch/mips/boot/compressed/decompress.c
index 90021c6a8cab..12c31297b66f 100644
--- a/arch/mips/boot/compressed/decompress.c
+++ b/arch/mips/boot/compressed/decompress.c
@@ -79,11 +79,15 @@ void __stack_chk_fail(void)
 void decompress_kernel(unsigned long boot_heap_start)
 {
 	unsigned long zimage_start, zimage_size;
+	unsigned int image_size;
 
 	zimage_start = (unsigned long)(__image_begin);
 	zimage_size = (unsigned long)(__image_end) -
 	    (unsigned long)(__image_begin);
 
+	/* last four bytes is always image size in little endian */
+	image_size = get_unaligned_le32((void *)__image_end - 4);
+
 	puts("zimage at:     ");
 	puthex(zimage_start);
 	puts(" ");
@@ -99,19 +103,19 @@ void decompress_kernel(unsigned long boot_heap_start)
 	puthex(VMLINUX_LOAD_ADDRESS_ULL);
 	puts("\n");
 
-	/* Decompress the kernel with according algorithm */
+	/*
+	 * Decompress the kernel with according algorithm. Pass the image
+	 * size, as zstd otherwise uses the memory past it as scratch space.
+	 */
 	__decompress((char *)zimage_start, zimage_size, 0, 0,
-		   (void *)VMLINUX_LOAD_ADDRESS_ULL, 0, 0, error);
+		   (void *)VMLINUX_LOAD_ADDRESS_ULL, image_size, 0, error);
 
 	if (IS_ENABLED(CONFIG_MIPS_RAW_APPENDED_DTB) &&
 	    fdt_magic((void *)&__appended_dtb) == FDT_MAGIC) {
-		unsigned int image_size, dtb_size;
+		unsigned int dtb_size;
 
 		dtb_size = fdt_totalsize((void *)&__appended_dtb);
 
-		/* last four bytes is always image size in little endian */
-		image_size = get_unaligned_le32((void *)__image_end - 4);
-
 		/* The device tree's address must be properly aligned  */
 		image_size = ALIGN(image_size, STRUCT_ALIGNMENT);
 

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

