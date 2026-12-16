Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433076;
	b=q3/uAebccI27a2EMykfwNLa6EcI7JPxLmtJqbdU6VncaLTfRJn2JXbXa8prbYr9rou73
	 7l8AlvH090I3+RRVsj3jShb84BI2hAX5hFljCG1XO+aTj4ABk5CDVjCqAyszPRFMFKXgA
	 //ZGnJeE3KNSlR7eWcviCGn+9OlK3Xfj5zKFCqkjNd9AS3JtjomxS9uyJxe0B7vYBzSX+
	 silXEGgUctgyWBPkZVbiS9phEh1NUVbnyOX7L9YS1GbooDHHDzM+N0oqvV7OUWQknhY4l
	 x4HzgDeN8raEdzsDFt/jZg++NTNj/ahij2M/ZiWSn89lryJThXSqxsIKKJHiLkS23IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433076;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/z8BvgSzYaeU3Ax9tpduaAyfEYKadWtJbUqffORNdQw=;
	b=PbQMmPfZh83WWPirWE6aphN5/C/ni9qWj5mCs44wzzR/TI6NUijWi5J3LRSao41naBC9
	 I4/U28sXCSL9Htnj6lKAIkf+TcgMvYq2sB0BD/EIRHAxMrURW1nwruGI22wQByZXq2MOF
	 667cwhaS8J5i0OoMgZkUXnuMGLZq0Nn/Ni23PUaPg6homK9sTIEZaHpcoIIeF3tikC9hG
	 ajI+8nHnMSMP9TCz/5CNjdrYBBrWMMuAC5woKmbIH5Hl4aQS3LD0O6CWZ8dH4KHRAnhBK
	 eDpSXTY57iZbf1AsPGh3iDIP/k+HzvVBmjJLMtrE0ZgZZsHUUqq7FfDNhHA6+b2rA3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFzFNrxG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2E0606A31D;
	Wed, 16 Dec 2026 14:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFzFNrxG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFAB91F01568;
	Wed, 16 Dec 2026 14:57:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433076;
	bh=/z8BvgSzYaeU3Ax9tpduaAyfEYKadWtJbUqffORNdQw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cFzFNrxGtn57YIDUkOR/H6p9RwxXA8mA+5Q9cZYrz2jBw03uW33Y48bGCKYVLeE5y
	 saVYDyPmcDB9k56Kq7tkinrBGJGs2cSk6x0nYTQEdQeH2lPzIkHxArtMqqhMMOhQbD
	 nhmWcin9dIkJ562CDic9e16d7YiZMrHK1hp9+9Ov5V0hxECFMsllcufoqrS7+M4lkW
	 793GXyUsqiM4UUMRusBcZsBcy6AXTBv+N3PqXlK2bY/FjCHzYEj0nw0khe0s15evdu
	 RzwnPB57zEW+Hc6MSa2iENv1Khlk8OURUV+POKfUYuY0ixvlllxVCKQJrkwb19azLd
	 jtI2aDFX4Ch/A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jorge Lopez <jorge.lopez2@hp.com>,
	Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 06/10] platform/x86: hp-bioscfg: Account for alignment padding in hp_get_integer_from_buffer()
Date: Wed, 16 Dec 2026 14:55:48 +0000
Message-ID: <20261216145656.2305738-7-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216145656.2305738-1-lee@kernel.org>
References: <20261216145656.2305738-1-lee@kernel.org>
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

hp_get_integer_from_buffer() aligns *buffer up to 4 bytes with
PTR_ALIGN(), but checks and subtracts only sizeof(int) from
*buffer_size.  When *buffer is not 4-byte aligned, the skipped padding
bytes are not accounted for, allowing out-of-bounds reads past the end
of the ACPI buffer.

Include the alignment padding in both the remaining-size check and the
*buffer_size subtraction, and express the alignment and read width in
terms of *integer (u32).

Fixes: a34fc329b189 ("platform/x86: hp-bioscfg: bioscfg")
Closes: https://sashiko.dev/#/bug/linux-b411fc99-dc9e-4a5e-a19f-b8833f861cca
Cc: stable@vger.kernel.org
Suggested-by: Muhammad Bilal <meatuni001@gmail.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Express alignment and read width in terms of sizeof(*integer) and a u32 pointer per Muhammad Bilal
 - Drop prior v1/v2 Reviewed-by tags (Mario Limonciello, Rong Zhang, Muhammad Bilal) following rework and add Suggested-by from Muhammad Bilal

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
index e6b5489aa5ed..b945e14683b0 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
@@ -38,15 +38,17 @@ struct kobj_attribute common_display_langcode =
 
 int hp_get_integer_from_buffer(u8 **buffer, u32 *buffer_size, u32 *integer)
 {
-	int *ptr = PTR_ALIGN((int *)*buffer, sizeof(int));
+	u8 *aligned = PTR_ALIGN(*buffer, sizeof(*integer));
+	size_t pad = aligned - *buffer;
+	u32 *ptr = (u32 *)aligned;
 
 	/* Ensure there is enough space remaining to read the integer */
-	if (*buffer_size < sizeof(int))
+	if (*buffer_size < pad + sizeof(*integer))
 		return -EINVAL;
 
 	*integer = *(ptr++);
 	*buffer = (u8 *)ptr;
-	*buffer_size -= sizeof(int);
+	*buffer_size -= pad + sizeof(*integer);
 
 	return 0;
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

