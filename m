Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743254;
	b=Zjo4/AhMMENbbsL3sNNklT/GubEiLztI7NhNxEy8brS2lhXlW96hj/NNpYQohGaep5Vv
	 01cRVzUoyjTs+oWvMfBpwQyDJaRf6uE+wzVFpPJUZTyHGOHD8mhIfsRM6P3+a8MLxG7qu
	 a/iSJz6kHFW/hJ4sPZ81a3uQ94I/M41i8BcZKPrx16EH7zIH/0h5RRkNF5ZrYZGYc1QIP
	 BNt2D129zP4W2ijgdX+koDHtnpxKIFuuZJ3htj3bitakE5/3gtWyErTAdISwsYiGkMmqB
	 IW3d6J54cvdJdNNOgwhds2V2yDYGxNWJEF+oEsbBC56G+q7xDshRHmDEgLre17sgUlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743254;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9fb24pIW5Mpem/3dRsuOC+atrSRA50VROk6cdOHQvE0=;
	b=Bg1vIJKXBmvBQoIAolsMreHqcH/CBRipVIq/0XxVQ+wUBqk4lh88cqcLoCCiUDE26Ddy
	 7Ogk4rF2QiCqGWAYCxH5OE7E64FbnitUz8/oYQGTyNidHdpZgvyP38+Xpz3oRZZEsKkQN
	 jBUrDLMrsjMDfGY5dNUWd9LCcBfaK+fQRQ8NKJqCxUV6VmdAqp2PEanejdmRHTM2+JYqS
	 gPGuky1Lh8JjcDVUrwF+ExSZVHuuFTlQlQ3O9cNkreT9A1C2W1ov7+rYtR/DirMj+62Rw
	 nVS8pL8L6V7QJ/ZEFUWVFqFPHJrIDFernUJjHCzXSbKnuZhNp6tq/6M/XcNdbzoroWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jUgE2JMi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894CA606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jUgE2JMi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 046131F00A07;
	Tue,  8 Dec 2026 15:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743254;
	bh=9fb24pIW5Mpem/3dRsuOC+atrSRA50VROk6cdOHQvE0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jUgE2JMiSAeVrNWPzFWWDcr+5NYU7p2Qn0KAWjnxRZI8cGG+9m8gZBr5kjt4MKaZX
	 ncSKJxdsiWifyCaVVQPeH89b/ehJAOE2YZQZtXztH2u9lcY6PYxAfslSbZikwrjDVk
	 hgY/OTU7Myj27ncMOOUx2fXNgxIVel/bBZiqo+8dWskhJNSd0DESaoHwwWZiABwoPI
	 n7kRk99/D4QerZC5qSQOVFjlVPGVY405TJeTpmDQ7a2Ai2c5nAbNULqtZ0J0fRrS+k
	 Mo0rieZXBZP/5eoDqnGtGIbQl85AsdOG/4TywsQnqG3E1igP+GpJWkByhPZ37J+8yp
	 3qugb1g4oueww==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] tools/bootconfig: Consolidate xbc_init() to error message wrapper
Date: Tue,  8 Dec 2026 10:20:51 -0500
Message-ID: <20261208152038.2622118-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120723-musket-unsliced-393e@gregkh>
References: <2026120723-musket-unsliced-393e@gregkh>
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

[ Upstream commit 78715511921cc8f331a2de79655f9850a71ae48c ]

Use init_xbc_with_error() for all bootconfig initialization in the
bootconfig tool instead of showing errors in different way.

This simplifies the code logic and make it easy to maintain.

Link: https://lore.kernel.org/all/178913599508.248794.10388592925402087434.stgit@devnote2/

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Stable-dep-of: a89ca0d6e5c0 ("bootconfig: Exclude alignment padding from bootconfig max size")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/bootconfig/main.c | 100 +++++++++++++++++-----------------------
 1 file changed, 43 insertions(+), 57 deletions(-)

diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
index 8516caddf2c1e..86bce277a968b 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -21,6 +21,39 @@
 #define BOOTCONFIG_FOOTER_SIZE	\
 	(sizeof(uint32_t) * 2 + BOOTCONFIG_MAGIC_LEN)
 
+static void show_xbc_error(const char *data, const char *msg, int pos)
+{
+	int lin = 1, col, i;
+
+	if (pos < 0) {
+		pr_err("Error: %s.\n", msg);
+		return;
+	}
+
+	/* Note that pos starts from 0 but lin and col should start from 1. */
+	col = pos + 1;
+	for (i = 0; i < pos; i++) {
+		if (data[i] == '\n') {
+			lin++;
+			col = pos - i;
+		}
+	}
+	pr_err("Parse Error: %s at %d:%d\n", msg, lin, col);
+
+}
+
+static int init_xbc_with_error(char *buf, int len)
+{
+	const char *msg;
+	int ret, pos;
+
+	ret = xbc_init(buf, len, &msg, &pos);
+	if (ret < 0)
+		show_xbc_error(buf, msg, pos);
+
+	return ret;
+}
+
 static int xbc_show_value(struct xbc_node *node, bool semicolon)
 {
 	const char *val, *eol;
@@ -216,7 +249,6 @@ static int load_xbc_from_initrd(int fd, char **buf)
 	int ret;
 	uint32_t size = 0, csum = 0, rcsum;
 	char magic[BOOTCONFIG_MAGIC_LEN];
-	const char *msg;
 
 	ret = fstat(fd, &stat);
 	if (ret < 0)
@@ -268,52 +300,9 @@ static int load_xbc_from_initrd(int fd, char **buf)
 		return -EINVAL;
 	}
 
-	ret = xbc_init(*buf, size, &msg, NULL);
-	/* Wrong data */
-	if (ret < 0) {
-		pr_err("parse error: %s.\n", msg);
-		return ret;
-	}
-
-	return size;
-}
-
-static void show_xbc_error(const char *data, const char *msg, int pos)
-{
-	int lin = 1, col, i;
-
-	if (pos < 0) {
-		pr_err("Error: %s.\n", msg);
-		return;
-	}
-
-	/* Note that pos starts from 0 but lin and col should start from 1. */
-	col = pos + 1;
-	for (i = 0; i < pos; i++) {
-		if (data[i] == '\n') {
-			lin++;
-			col = pos - i;
-		}
-	}
-	pr_err("Parse Error: %s at %d:%d\n", msg, lin, col);
+	ret = init_xbc_with_error(*buf, size);
 
-}
-
-static int init_xbc_with_error(char *buf, int len)
-{
-	char *copy = strdup(buf);
-	const char *msg;
-	int ret, pos;
-
-	if (!copy)
-		return -ENOMEM;
-
-	ret = xbc_init(buf, len, &msg, &pos);
-	if (ret < 0)
-		show_xbc_error(copy, msg, pos);
-	free(copy);
-
-	return ret;
+	return ret < 0 ? ret : size;
 }
 
 static int show_xbc(const char *path, bool list)
@@ -405,9 +394,8 @@ static int apply_xbc(const char *path, const char *xbc_path)
 	char *buf, *data;
 	size_t total_size;
 	struct stat stat;
-	const char *msg;
 	uint32_t size, csum;
-	int pos, pad;
+	int pad;
 	int ret, fd;
 
 	ret = load_xbc_file(xbc_path, &buf);
@@ -418,6 +406,13 @@ static int apply_xbc(const char *path, const char *xbc_path)
 	size = strlen(buf) + 1;
 	csum = xbc_calc_checksum(buf, size);
 
+	/* Verify the data format */
+	ret = init_xbc_with_error(buf, size);
+	if (ret < 0) {
+		free(buf);
+		return ret;
+	}
+
 	/* Backup the bootconfig data */
 	data = calloc(size + BOOTCONFIG_ALIGN + BOOTCONFIG_FOOTER_SIZE, 1);
 	if (!data) {
@@ -426,15 +421,6 @@ static int apply_xbc(const char *path, const char *xbc_path)
 	}
 	memcpy(data, buf, size);
 
-	/* Check the data format */
-	ret = xbc_init(buf, size, &msg, &pos);
-	if (ret < 0) {
-		show_xbc_error(data, msg, pos);
-		free(data);
-		free(buf);
-
-		return ret;
-	}
 	printf("Apply %s to %s\n", xbc_path, path);
 	xbc_get_info(&ret, NULL);
 	printf("\tNumber of nodes: %d\n", ret);
-- 
2.53.0

