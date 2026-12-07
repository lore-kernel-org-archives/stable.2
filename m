Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671174;
	b=C++4XHHyrgNhH8YbIOynW5C5a9C9pjvkQnUTdTy+IPRIzed7N1b4ItWGKJk8M52q3cJ6
	 FYiNJottAm7WW0/8swLdoKTy4MTkoyi2v5GNo7ZpGA1eEinNZJFI24Z1rbDx+nfsuQxyn
	 EzETOJuPjlTrnCZYG3pA52A2iG3K9dxiplyQo3jvGnznTTJuhjzQHKgdJlEJe+/Q9zl6d
	 y7GbqXG5RB7lwEZ+LF5sW7J68Vkkqd+JhVsVWQ0i4hd8uLRmQ+ag8VJvcbCOAUiUs5tjX
	 vGJJI+tqcjdbvB5Y/jp68Y6IrfwAJX3NUF6ModF355L91yg4T8ANP8E4+YcRIe6Ds9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671174;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Hj02MH66nozz4oqK7g9bcZ+sDjAuY6vCqGgrV713C2E=;
	b=vDoslO38b/RseEhsfqMvP/JwZpU9JZ5JV6TvRqx7WtQccqv12twGK43YfiwDT71zX/qe
	 QSDCxl9QMzcT1hlT9/RpiHa4zAOjMp9A3ZLakbcftfZCOHvvWEqnZDrTiC7voFTW6Aqsm
	 KOfUcQIP3vsWK8Wlr7GtchfAYYyG066sHqLXJo7er2he3XhTDbCqrAC6Uo5r626LEsLEn
	 ADDO1AE+75etydQt/Sknzbm7A4+2bnvaIa8U2vu0TLjeBLDBt+Saq8JcFT3ASUsvCJ0tf
	 ccI1Ue4cu4f9xzuDaBN+2pK/8jyz6qFVBxntW6NtooJ0he8E0K123fRhy4XYWT5GojA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNrjAVMN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE508606A33B;
	Mon,  7 Dec 2026 19:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNrjAVMN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40EA11F0093B;
	Mon,  7 Dec 2026 19:19:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671174;
	bh=Hj02MH66nozz4oqK7g9bcZ+sDjAuY6vCqGgrV713C2E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oNrjAVMNQDE3eQttEUpTtQ8tJCKEl2yFVvTPehR/rKgtlky8UuyrDKDLWvSpkwvpH
	 9P8KX1KVdOVscTdxyjjZc5o7DGA2n67Yt7myUV2J3D76ZLQe/oF/QuTGozaPNgdgfe
	 0/70ZN5e1YuSujMT9WQHYzutNQGO4ZcRAzVf6drll9dKlIYPunfxRRt2Zf5ecWrx4J
	 aSnRFJRBvrm949/8SQiLClpKt5xEvu7tUQAfc9qbcPXcNpJdTfVW+FlMYx5qFlI3vb
	 g3eOCr0ewoJJx0x2WpnuSCmIMRs7hY2gUXHAL0r4PwiB9OsBiDARcAyr/fJ1gdNxaQ
	 WUEM5hWd5+71w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>,
	Sergey Temerkhanov <s.temerkhanov@gmail.com>,
	linux-edac@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 04/14] EDAC/thunderx: Use scnprintf() in decode_register()
Date: Mon,  7 Dec 2026 19:17:16 +0000
Message-ID: <20261207191843.1919506-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207191843.1919506-1-lee@kernel.org>
References: <20261207191843.1919506-1-lee@kernel.org>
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

decode_register() updates str and size using the return value of
snprintf().  If the formatted descriptions exceed size, snprintf()
returns the untruncated length, wrapping size to a huge unsigned value
and causing subsequent iterations to write past the end of str.

Guard against zero size, NUL-terminate str up front, and switch
snprintf() to scnprintf().

Fixes: 41003396f932 ("EDAC, thunderx: Add Cavium ThunderX EDAC driver")
Closes: https://sashiko.dev/#/bug/linux-7afc20f7-1847-445c-a5c0-614022c62e0e
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/edac/thunderx_edac.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/edac/thunderx_edac.c b/drivers/edac/thunderx_edac.c
index 9c0a1e48f96f..dc08b2b7d2e6 100644
--- a/drivers/edac/thunderx_edac.c
+++ b/drivers/edac/thunderx_edac.c
@@ -42,17 +42,22 @@ struct error_descr {
 };
 
 static void decode_register(char *str, size_t size,
-			   const struct error_descr *descr,
-			   const uint64_t reg)
+			    const struct error_descr *descr,
+			    const uint64_t reg)
 {
-	int ret = 0;
+	int ret;
+
+	if (!size)
+		return;
+
+	*str = '\0';
 
 	while (descr->type && descr->mask && descr->descr) {
 		if (reg & descr->mask) {
-			ret = snprintf(str, size, "\n\t%s, %s",
-				       descr->type == ERR_CORRECTED ?
-					 "Corrected" : "Uncorrected",
-				       descr->descr);
+			ret = scnprintf(str, size, "\n\t%s, %s",
+					descr->type == ERR_CORRECTED ?
+					  "Corrected" : "Uncorrected",
+					descr->descr);
 			str += ret;
 			size -= ret;
 		}
-- 
2.56.1.915.g69d5ec7298-goog

