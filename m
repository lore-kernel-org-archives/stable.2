Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742866;
	b=IDiJ1SI+vdmiCcViOKLWLmhTAXjxAOa1Q41Sk6b88LHmfVmv1X+NR3l0FQ+MIlrvm+mg
	 cfX6nxMOau35z4GvJ7MmdMokgEhoF/IK/bVEex3sJYsJyFQcqUKkXq0bPhvPR7VqR4fgl
	 cPYaaor6YQS1DO8mhz8hkrcPwPbn94VhWaFw/JfO9apNjCEfvnftWIAeeVlg2tSX0JEEv
	 XIMbJ+rYoG4ZGbAxEg4fQInItSIQhJueLQTuCAt+foGejEM52UqwrJEZ5NwclCQ0aYntI
	 SB0ylZXRp05WcC1GUUmG+MBmb6oM6MmgSvvzNN34NzMGdVkNe228fHCsksTnq2u7p0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742866;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7R9fWymOyuRXH96ug9xK6VGaoNMOd+NwjSUrLrYoq6k=;
	b=lSD0ExxPerUYiFRag1Ed4iefob116k5lh7YMCC7UB3ZtzfGxYM8w8Wxe/bnXZCcHf2St
	 Fj14aF89MaOXMa3UPLc7im8v5WiWp49Nm4oGYJPU2BJZzs7gmsHd1hj5Z2McaI0akfN7x
	 BHHuawvixF7YSc4Vm7i49W9R5LzIJS6Dc88SQdEEghhgdSbPuO2wWNshIkxqtCwebtait
	 YAq75nbmguWyfsccGtaBKF1hkhrvXNouV//HPVLGknpkmP86hs1Cywoqov9KC+PHO0WnS
	 F00mbCGKKI9+7JIO2LZuh9e/oUI0rQ0K/QT7GPCqWb5FOZdb1Cg0F3xaM6IQx8hfmrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XqUZXrZK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B16606A33A
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XqUZXrZK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51EE01F0092B;
	Tue,  8 Dec 2026 15:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742865;
	bh=7R9fWymOyuRXH96ug9xK6VGaoNMOd+NwjSUrLrYoq6k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XqUZXrZK69ySa6wzkVUR0/GclQoMGWPNiANgsNrlnSOT5Ug+pWpejxd1QduhWxMZp
	 mdefzEZ2IKSH1EcyghYhNL7klV1KcsQeTts5gcl8kIycozB0KYV4Y1Vw6UYfjo6FPL
	 BI2X0CWzRGbm/dl4CYXYMqLIBF/bOfv0VMYNy2zwV9/zbVWkjnuiOpbGBFOOzW7DEP
	 5+XHb9koP4x4d7w3u5PBZk4LMpjHvPIL3OZUOgD2LoLuRPoaIhgKm+DKxq0bsdZ4xU
	 Qfm4E20ofPxQy4vpd306Xywf1QSQE6/+goJu9KGTHcrYrFEFj+PDLZdzBdL1uaFlV7
	 EacFaNnqRB4mA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/2] tools/bootconfig: Consolidate xbc_init() to error message wrapper
Date: Tue,  8 Dec 2026 10:14:23 -0500
Message-ID: <20261208151418.2545970-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120722-lapel-smugness-459f@gregkh>
References: <2026120722-lapel-smugness-459f@gregkh>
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
index 8e0f92329ce25..c827a48125859 100644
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
 
 static int show_xbc_kernel_cmdline(void)
@@ -442,9 +431,8 @@ static int apply_xbc(const char *path, const char *xbc_path)
 	char *buf, *data;
 	size_t total_size;
 	struct stat stat;
-	const char *msg;
 	uint32_t size, csum;
-	int pos, pad;
+	int pad;
 	int ret, fd;
 
 	ret = load_xbc_file(xbc_path, &buf);
@@ -455,6 +443,13 @@ static int apply_xbc(const char *path, const char *xbc_path)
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
@@ -463,15 +458,6 @@ static int apply_xbc(const char *path, const char *xbc_path)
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

