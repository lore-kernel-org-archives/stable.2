Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742866;
	b=C74d4J9ubEI0i4790vR8H059bLlsIVqQAOs9x1j2J6QrWTfR04oV2zHAZ41dDZ+jDoP3
	 QxrFEByufn1fiQAdqGtYwJlECkHFkMi+75B8ThX/Rbi7zjFkf5N4nIjznMTUEnyEp81Vr
	 AC6xAd6fvxTXm0Qaa33MPYABmVklihSzEw5uAr1KoC86hcD3iFtPPdLNc+2WobCRnsHXr
	 qDuga8wNp8ooeJ9O0GORsBiMSfIkD9l4r0pNpAv5belBjN/jZ4JOfxd0kaJean6UegDaY
	 8+DNOHgSn+CSWYZzqZdoQm/mN8bhdl4+/DpuMzMjAiXrgc7XHBeSZaBQzzRZDIDIXng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742866;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nXoNm+UeXRktIAuaW/wnA85tJFnlOd+vUmExbXca5Ec=;
	b=ZuR6WICu1BkSOOgxYbLQecCfmzvcPlAQl7f4XASTHAMTytvJwpEudE21JT79OWXj3unY
	 0uoLcnO9CoExhFHUf4lfIklEZXYOIWUr2CFZcMSgRvT52S+MRSgWo8uK37rXfqGf3J0qH
	 qPdjVxtyjPrudhe8bQDxrDRLXaQodg5XknAlZCah55QRRkG+texv6lPXS98FwNT9XzTu0
	 nde0JGhjjfVPf3g2LVLsp2lfg0pqrYHXXhngSMJLYEV/eL3COpiJ2yr4ct+WUDLCrmcEU
	 FjL4UsNwok6Q6TgVJx3pBfRSVeRMCqSW2ZiL3/D6uZbWNR5XF4Uo3KTz+uT9MKsPblA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkZqnIJw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3261606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkZqnIJw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D0A31F00A06;
	Tue,  8 Dec 2026 15:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742866;
	bh=nXoNm+UeXRktIAuaW/wnA85tJFnlOd+vUmExbXca5Ec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FkZqnIJwnx2x+5XENmXsuSEI8Ccy7IHnQf4qvH9pU9GDvHfq6c3AlIFJjNUep0pXy
	 N2l6/IrRG8OGg5/jx22x9CJ+7ZWHm1EnJyvUoRdRCWAYEPwmrlZZI4JfkeGEA1Fquo
	 nG/3XCHhsFaYco749ZsKmguJk87kEP1SiZylgzETkRAq9VLLuyIVXNOZjmzewRJQ2/
	 EnCKclVtNLffAEyNsJz1hq50B0Ndc7y0MUBDRIy8h8dmiISClK2j4h47+CKgj1EcCc
	 x9YE39uH2i2/q3/bVIIG9swzgxbXo0J9cxJ7erlbMu5FsuqAjnDwqC0E/OpEbhikY5
	 dqU/b0qGyih4g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Breno Leitao <leitao@debian.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] bootconfig: Exclude alignment padding from bootconfig max size
Date: Tue,  8 Dec 2026 10:14:24 -0500
Message-ID: <20261208151418.2545970-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208151418.2545970-1-sashal@kernel.org>
References: <2026120722-lapel-smugness-459f@gregkh>
 <20261208151418.2545970-1-sashal@kernel.org>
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

From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>

[ Upstream commit a89ca0d6e5c03f1b9fcd076fa0cef2c2505b6aab ]

When attaching a bootconfig to an initrd image, apply_xbc() appends 0-3
null padding bytes to align the total image size to 4 bytes and includes
those padding bytes in the footer size field. As documented in
Documentation/admin-guide/bootconfig.rst, the maximum bootconfig size
(XBC_DATA_MAX, 32767 bytes including the terminal null) is not supposed
to include these padding null characters.

However, both load_xbc_from_initrd() in tools/bootconfig and
get_boot_config_from_initrd() / xbc_init() in the kernel check the raw
footer size directly against XBC_DATA_MAX. As a result, a valid
32766-byte config (size = 32767 with the terminal null) gets a footer
size of 32768..32770 when alignment padding is added, and is rejected
with "bootconfig size is too big" depending on the initrd size.

Define XBC_DATA_MAX_PADDED (XBC_DATA_MAX + BOOTCONFIG_ALIGN - 1) for the
raw trailer size check, and add xbc_exclude_padding() to strip up to
BOOTCONFIG_ALIGN - 1 trailing null padding bytes (keeping the terminal
null byte) before checking the unpadded bootconfig size against
XBC_DATA_MAX and passing it to xbc_init(). Keep using the raw footer
size when truncating or trimming the initrd so that both the bootconfig
and its alignment padding are removed.

Also expand test-bootconfig.sh to verify applying, reading back, and
deleting a maximum-size bootconfig across all 4 alignment paddings.

Link: https://lore.kernel.org/all/179495925054.237695.2777053796977822521.stgit@devnote2/

Fixes: e1cef2d4c379 ("tools/bootconfig: Align the bootconfig applied initrd image size to 4")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Reviewed-by: Breno Leitao <leitao@debian.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/bootconfig.h          | 24 ++++++++++++++++++++++++
 init/main.c                         | 23 +++++++++++++++--------
 tools/bootconfig/main.c             | 14 ++++++++++----
 tools/bootconfig/test-bootconfig.sh | 17 +++++++++++++++--
 4 files changed, 64 insertions(+), 14 deletions(-)

diff --git a/include/linux/bootconfig.h b/include/linux/bootconfig.h
index deda507500da2..3cb7386e6955d 100644
--- a/include/linux/bootconfig.h
+++ b/include/linux/bootconfig.h
@@ -59,6 +59,30 @@ struct xbc_node {
 #define XBC_VALUE	(1 << 15)
 /* Maximum size of boot config is 32KB - 1 */
 #define XBC_DATA_MAX	(XBC_VALUE - 1)
+/* Maximum size of padded boot config in initrd trailer */
+#define XBC_DATA_MAX_PADDED	(XBC_DATA_MAX + BOOTCONFIG_ALIGN - 1)
+
+/**
+ * xbc_exclude_padding() - Exclude trailing null padding bytes from size
+ * @data: Bootconfig data (including padding).
+ * @size: The size of @data from the bootconfig footer.
+ *
+ * Exclude up to BOOTCONFIG_ALIGN - 1 trailing null padding bytes while
+ * keeping the terminal null byte of the bootconfig data, and return the
+ * unpadded bootconfig size.
+ */
+static inline __init uint32_t xbc_exclude_padding(const char *data, uint32_t size)
+{
+	int i;
+
+	for (i = 0; i < BOOTCONFIG_ALIGN - 1; i++) {
+		if (size <= 1 || data[size - 1] != '\0' || data[size - 2] != '\0')
+			break;
+		size--;
+	}
+
+	return size;
+}
 
 #define XBC_NODE_MAX	8192
 #define XBC_KEYLEN_MAX	256
diff --git a/init/main.c b/init/main.c
index ed258c5257a7d..cd994b674fbbc 100644
--- a/init/main.c
+++ b/init/main.c
@@ -272,7 +272,7 @@ early_param("loglevel", loglevel);
 #ifdef CONFIG_BLK_DEV_INITRD
 static void * __init get_boot_config_from_initrd(size_t *_size)
 {
-	u32 size, csum;
+	u32 size, raw_size, csum;
 	char *data;
 	u8 *hdr;
 	int i;
@@ -298,24 +298,31 @@ static void * __init get_boot_config_from_initrd(size_t *_size)
 	if ((unsigned long)hdr < initrd_start)
 		return NULL;
 
-	size = get_unaligned_le32(hdr);
+	raw_size = get_unaligned_le32(hdr);
 	csum = get_unaligned_le32(hdr + 4);
 
-	if (size > XBC_DATA_MAX) {
+	if (raw_size > XBC_DATA_MAX_PADDED) {
 		pr_err("bootconfig size %u is greater than max size %d\n",
-			size, XBC_DATA_MAX);
+			raw_size, XBC_DATA_MAX);
 		return NULL;
 	}
 
-	if (size > ((unsigned long)hdr - initrd_start)) {
+	if (raw_size > ((unsigned long)hdr - initrd_start)) {
 		pr_err("bootconfig size %u is greater than initrd size %lu\n",
-			size, initrd_end - initrd_start);
+			raw_size, initrd_end - initrd_start);
 		return NULL;
 	}
 
-	data = ((void *)hdr) - size;
+	data = ((void *)hdr) - raw_size;
+
+	size = xbc_exclude_padding(data, raw_size);
+	if (size > XBC_DATA_MAX) {
+		pr_err("bootconfig size %u is greater than max size %d\n",
+			size, XBC_DATA_MAX);
+		return NULL;
+	}
 
-	if (xbc_calc_checksum(data, size) != csum) {
+	if (xbc_calc_checksum(data, raw_size) != csum) {
 		pr_err("bootconfig checksum failed\n");
 		return NULL;
 	}
diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
index c827a48125859..64fd49ab757c2 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -188,7 +188,7 @@ static int load_xbc_fd(int fd, char **buf, int size)
 {
 	int ret;
 
-	if (size < 0 || size > XBC_DATA_MAX)
+	if (size < 0 || size > XBC_DATA_MAX_PADDED)
 		return -EINVAL;
 
 	*buf = malloc(size + 1);
@@ -247,7 +247,7 @@ static int load_xbc_from_initrd(int fd, char **buf)
 {
 	struct stat stat;
 	int ret;
-	uint32_t size = 0, csum = 0, rcsum;
+	uint32_t size = 0, data_size, csum = 0, rcsum;
 	char magic[BOOTCONFIG_MAGIC_LEN];
 
 	ret = fstat(fd, &stat);
@@ -279,7 +279,7 @@ static int load_xbc_from_initrd(int fd, char **buf)
 	csum = le32toh(csum);
 
 	/* Wrong size error  */
-	if (size > XBC_DATA_MAX ||
+	if (size > XBC_DATA_MAX_PADDED ||
 	    size > stat.st_size - BOOTCONFIG_FOOTER_SIZE) {
 		pr_err("bootconfig size is too big\n");
 		return -E2BIG;
@@ -293,6 +293,12 @@ static int load_xbc_from_initrd(int fd, char **buf)
 	if (ret < 0)
 		return ret;
 
+	data_size = xbc_exclude_padding(*buf, size);
+	if (data_size > XBC_DATA_MAX) {
+		pr_err("bootconfig size is too big\n");
+		return -E2BIG;
+	}
+
 	/* Wrong Checksum */
 	rcsum = xbc_calc_checksum(*buf, size);
 	if (csum != rcsum) {
@@ -300,7 +306,7 @@ static int load_xbc_from_initrd(int fd, char **buf)
 		return -EINVAL;
 	}
 
-	ret = init_xbc_with_error(*buf, size);
+	ret = init_xbc_with_error(*buf, data_size);
 
 	return ret < 0 ? ret : size;
 }
diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
index 26cfef5d2b311..a1a03942f4138 100755
--- a/tools/bootconfig/test-bootconfig.sh
+++ b/tools/bootconfig/test-bootconfig.sh
@@ -108,10 +108,23 @@ dd if=/dev/urandom bs=768 count=32 | base64 -w0 >> $TEMPCONF
 printf "\"\n" >> $TEMPCONF
 xfail $BOOTCONF -a $TEMPCONF $INITRD
 
+dd if=$TEMPCONF of=$OUTFILE bs=1 count=32765
+cp $OUTFILE $TEMPCONF
+printf "\"\n" >> $TEMPCONF	# 32767 bytes + terminal ('\0') = 32768 (> max)
+xfail $BOOTCONF -a $TEMPCONF $INITRD
+
 dd if=$TEMPCONF of=$OUTFILE bs=1 count=32764
 cp $OUTFILE $TEMPCONF
-printf "\"\n" >> $TEMPCONF	# add 2 bytes + terminal ('\"\n\0')
-xpass $BOOTCONF -a $TEMPCONF $INITRD
+printf "\"\n" >> $TEMPCONF	# add 2 bytes + terminal ('\"\n\0') = 32767
+# Test max size across all 4 alignment paddings (0..3 bytes)
+for sz in 4096 4097 4098 4099; do
+  dd if=/dev/zero of=$INITRD bs=1 count=$sz 2>/dev/null
+  xpass $BOOTCONF -a $TEMPCONF $INITRD
+  $BOOTCONF -l $INITRD > $OUTFILE
+  xpass cmp $TEMPCONF $OUTFILE
+  xpass $BOOTCONF -d $INITRD
+  xpass test $(wc -c < $INITRD) -eq $sz
+done
 
 echo "Adding same-key values"
 cat > $TEMPCONF << EOF
-- 
2.53.0

