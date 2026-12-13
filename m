Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199417;
	b=N99d8G8asGEeaqKZ5PODIr93yX93Vaiyjl0+aPkHc3gSlAwG8hgWACiK/IzzhxyQbUPI
	 liBwiDzfE5r1xvcxbsiHIr8DepmjF82HDh5eWwvHTW4KeSDx3M2SL6I9zrmv0aJocr2UH
	 WKZ546CF34kcb1jIGS+ThW1MdjTl80PyMwK1vIDPChBqm4PW6byXoCsDFraxvezlfr4YS
	 Z6vv+VKsZln5EoGyVJPp+fxzgOZuBmobSi6ffvKBSCPUNGrf+7kJE0dSIecRXZUxET3Ot
	 vf5BGkBFy3bbWnPSDPZQ3qCBMcxBXGENU4y9SAlnV8fxE+PSxmlRk6nxx7K6OXMDRhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ErGRyGmeiiTyLh1M78DA5G3fEVfK0lhAV35h7JoFzww=;
	b=hyQw1Fo26YoSSXcvC1JcZFrxYkF+H2BZtjUWiZhvUQ5NFQ6x+kzMuuDJ6K180/T63uIB
	 MbyP+YcHgWAGLdLu1V2urBZRUTtaqpBi+szouBBZrPtYCDzHvbwGVm9pVPe/R+nKit5C6
	 r17kZCbEPE8U/NzovKSidHoQfPc8A0ilx07WMavd39XXqgmK3hyKy+sEXzKnPQWOvjmfj
	 bBXdE6t34riRe5HUiSDXF74c0OG0wtEWg+Z26Hy8SPkWZfDyArnz8N9NyyKu6f8hvDrjB
	 7Xu3ISX7NneFtzbb6SbdExwvxSPzh/hZvMqCid6Tw1V+0DXMvwQqkX9jDcinJ+4SUVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=r2gkn01n;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22523606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 22:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22523606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=r2gkn01n
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71ac798b8bbso1690193eaf.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199416; x=1797804216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ErGRyGmeiiTyLh1M78DA5G3fEVfK0lhAV35h7JoFzww=;
        b=r2gkn01nDH5/TNRrhPB5GZZepMcTfbLngce+6Ca/ZSrQxeAbJ3qj2XeXqHWQlEDTp4
         R5giOxjWJlCViMCwld73yM7thePdsvCGKMSBstl+BjnTBMTXH6VnlRikMYhdJRfSncnT
         JfYUn4TCKwUGx9zHuF23jR2nTXQOUmu1JGcJy54KfgBIokICOKEsrX7JCua8pomVL+Uj
         ZkrVc6XZFTT0YuY9H61No5WtetxeFPkwmx7XRwfkAM2SCcoVPkxkZaQlyNsp+PaqzAka
         012BNQ/yXojCQBMuLn9VOIjDqGpTk74aLsaXqvlTFTMMbDi1OpCCIW/G6D4a7+avw4Ui
         AZpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199416; x=1797804216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ErGRyGmeiiTyLh1M78DA5G3fEVfK0lhAV35h7JoFzww=;
        b=UNmDKxH5gsRmtlOGHORR/Pp5eQt/+GDmMY1PUK0N3ow6VJSv86eg2RJTXCEFpLATW+
         Mn+8goa5a/5rIZAj9z1KBKTBVVxzdXWwUx1+++oEymkpZWTktBG+nZSJZFvMiwktO+B7
         bNdy8coLv3yDTdp9hPWqfLnVVEwQ1B56OJdqcMB1Un8G2JMprNCSThIMrE+1uLxGW68B
         zyb/1q5ktLlimlIT2pR3DbGGqWCRR0uGzzXhb7qChscAZPIQIl7Z5/iGMQupELsSxMnW
         /Uu+0TfC06m5QxzrbvmiBpeR6Bgp6yq4CpBdTBSl5GUDHMF/Mn+Fjum4GL603DMFwfq4
         FSDg==
X-Gm-Message-State: APuU4Z9m3KwTV7Ut9UZNV2ByQui5KGEs5rDmdarO1gM4diP8jA+66YWn
	vYFlFflRk6rb2Vi0t0GMllFjriOU35BFAv8EkiEfKFH0mFzPicnFiHxYyyBDPGTJqkcfB7vujVn
	6wcP6lFA=
X-Gm-Gg: AZFdTZfrrn8jQstcGEhxjWhOekU9mZXm0j1RrHWzjhHOrsb/upbXt9CjP6OGRvAPuAt
	+Mufy6QHkrBnw8sn1dSmKrDrEtW9B4ZefX2cHdkaleE8E1BSVn0VvSmlqSUsMDyOZXjm0voAjyP
	TzrWIq0XyL3Bo6e0pGXXHRLIdn6CednW/j1Y54KAr9dbJxkr/6G3RIrBCB9v17E+24FUued2YAE
	m0I4TU44GVi4KkM82Gz5cyZVqaUMFQS97lIK7tNPNOlw+oaHUUhoBVXcWyzJMG27tjS6hGOlESl
	n5r0ogQwlrgV7+K0CGZC9uoBrB8zLk5XorRUj0ryd1fGRd9f/GMcIJM6n0XnSpU/7ktArW0e169
	6OGsyQleIn5UEyuXNdsx6omrY/gk9WDpJ/CORFm5oSdQ3AbJW23hBhXL5lJGmZWbG8HADGKIgsi
	W0xsqC0sIK9oKU+d/yQI0u8DUlOka+Bhz5y/BpzJ9tEl/sqtG8hLrZDm+Ifg8pkxF49DI+clCNB
	dEC0/dbRyppy9U3mfCYWhjXHYx9lauWE4YsQAEVtP6/Xzq9uNraWNVD9oDQIe7wlOVRHwsv8HTj
	95Mw6Ect9lpUgoeRx4Tc3Yah5pGXaDdoBbwbT3KrybdTpFAgyLbCD8krT901rn4Z3toIAsmb6QV
	Mamucptfy5fZ2fVok0gU/gARfEj3elfNkwuXQ
X-Received: by 2002:a4a:ee07:0:b0:71b:c1a8:c5b8 with SMTP id 006d021491bc7-71c623d494amr4357626eaf.49.1797199416149;
        Sun, 13 Dec 2026 14:03:36 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd10225sm4220173a34.6.2026.12.13.14.03.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:35 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 3/5] io_uring/rsrc: export io_check_coalesce_buffer
Date: Sun, 13 Dec 2026 22:03:27 +0000
Message-ID: <20261213220329.2620146-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220329.2620146-1-axboe@kernel.dk>
References: <20261213220329.2620146-1-axboe@kernel.dk>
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

From: Pavel Begunkov <asml.silence@gmail.com>

Commit 7427b0b49ad51304c041ffb8c413f342e148cdea upstream.

io_try_coalesce_buffer() is a useful helper collecting useful info about
a set of pages, I want to reuse it for analysing ring/etc. mappings. I
don't need the entire thing and only interested if it can be coalesced
into a single page, but that's better than duplicating the parsing.

Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
Link: https://lore.kernel.org/r/353b447953cd5d34c454a7d909bb6024c391d6e2.1732886067.git.asml.silence@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/rsrc.c | 22 ++++++++++++----------
 io_uring/rsrc.h |  4 ++++
 2 files changed, 16 insertions(+), 10 deletions(-)

diff --git a/io_uring/rsrc.c b/io_uring/rsrc.c
index 5a3f3e4e3fa1..d9cddd162a8d 100644
--- a/io_uring/rsrc.c
+++ b/io_uring/rsrc.c
@@ -877,11 +877,12 @@ static int io_buffer_account_pin(struct io_ring_ctx *ctx, struct page **pages,
 	return ret;
 }
 
-static bool io_do_coalesce_buffer(struct page ***pages, int *nr_pages,
-				struct io_imu_folio_data *data, int nr_folios)
+static bool io_coalesce_buffer(struct page ***pages, int *nr_pages,
+				struct io_imu_folio_data *data)
 {
 	struct page **page_array = *pages, **new_array = NULL;
 	int nr_pages_left = *nr_pages, i, j;
+	int nr_folios = data->nr_folios;
 
 	/* Store head pages only*/
 	new_array = kvmalloc_array(nr_folios, sizeof(struct page *),
@@ -918,15 +919,14 @@ static bool io_do_coalesce_buffer(struct page ***pages, int *nr_pages,
 	return true;
 }
 
-static bool io_try_coalesce_buffer(struct page ***pages, int *nr_pages,
-					 struct io_imu_folio_data *data)
+bool io_check_coalesce_buffer(struct page **page_array, int nr_pages,
+			      struct io_imu_folio_data *data)
 {
-	struct page **page_array = *pages;
 	struct folio *folio = page_folio(page_array[0]);
 	unsigned int count = 1, nr_folios = 1;
 	int i;
 
-	if (*nr_pages <= 1)
+	if (nr_pages <= 1)
 		return false;
 
 	data->nr_pages_mid = folio_nr_pages(folio);
@@ -939,7 +939,7 @@ static bool io_try_coalesce_buffer(struct page ***pages, int *nr_pages,
 	 * Check if pages are contiguous inside a folio, and all folios have
 	 * the same page count except for the head and tail.
 	 */
-	for (i = 1; i < *nr_pages; i++) {
+	for (i = 1; i < nr_pages; i++) {
 		if (page_folio(page_array[i]) == folio &&
 			page_array[i] == page_array[i-1] + 1) {
 			count++;
@@ -967,7 +967,8 @@ static bool io_try_coalesce_buffer(struct page ***pages, int *nr_pages,
 	if (nr_folios == 1)
 		data->nr_pages_head = count;
 
-	return io_do_coalesce_buffer(pages, nr_pages, data, nr_folios);
+	data->nr_folios = nr_folios;
+	return true;
 }
 
 static int io_sqe_buffer_register(struct io_ring_ctx *ctx, struct iovec *iov,
@@ -980,7 +981,7 @@ static int io_sqe_buffer_register(struct io_ring_ctx *ctx, struct iovec *iov,
 	size_t size;
 	int ret, nr_pages, i;
 	struct io_imu_folio_data data;
-	bool coalesced;
+	bool coalesced = false;
 
 	*pimu = (struct io_mapped_ubuf *)&dummy_ubuf;
 	if (!iov->iov_base)
@@ -996,7 +997,8 @@ static int io_sqe_buffer_register(struct io_ring_ctx *ctx, struct iovec *iov,
 	}
 
 	/* If it's huge page(s), try to coalesce them into fewer bvec entries */
-	coalesced = io_try_coalesce_buffer(&pages, &nr_pages, &data);
+	if (io_check_coalesce_buffer(pages, nr_pages, &data))
+		coalesced = io_coalesce_buffer(&pages, &nr_pages, &data);
 
 	imu = kvmalloc(struct_size(imu, bvec, nr_pages), GFP_KERNEL_ACCOUNT);
 	if (!imu)
diff --git a/io_uring/rsrc.h b/io_uring/rsrc.h
index 459cf4c6e856..b1c33adb8f90 100644
--- a/io_uring/rsrc.h
+++ b/io_uring/rsrc.h
@@ -56,6 +56,7 @@ struct io_imu_folio_data {
 	/* For non-head/tail folios, has to be fully included */
 	unsigned int	nr_pages_mid;
 	unsigned int	folio_shift;
+	unsigned int	nr_folios;
 	unsigned long	first_folio_page_idx;
 };
 
@@ -85,6 +86,9 @@ int io_register_rsrc_update(struct io_ring_ctx *ctx, void __user *arg,
 int io_register_rsrc(struct io_ring_ctx *ctx, void __user *arg,
 			unsigned int size, unsigned int type);
 
+bool io_check_coalesce_buffer(struct page **page_array, int nr_pages,
+			      struct io_imu_folio_data *data);
+
 static inline void io_put_rsrc_node(struct io_ring_ctx *ctx, struct io_rsrc_node *node)
 {
 	lockdep_assert_held(&ctx->uring_lock);
-- 
2.55.0

