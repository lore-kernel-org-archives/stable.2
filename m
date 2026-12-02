Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204317;
	b=33BKoGnQ/r61YUMzp6isk9WaWSpmBc3YWOi7yojCUZUF+yDOMpy5AWdK03pOZ7iCNAVG
	 naIKVJWZagPLSRa1lqaD7Ng3uIWMnTNN8+2bkLA2jzzpqln3NNONZ9wsLOBKDJ2PHfdTN
	 FWlTuH/U/Q/843IBI0Ml7PDeJFpWYjKfM+6kZ/hMkUS5kEhLOH/OeGtKDhsq1rNgcjoQ+
	 zET1HMyV4iz/p0n5031th3lDjS8dfIGLavbA0VYAdLnfJswvI6RCfCTORKV6efKOCcugr
	 OXDjytATYkP1+e8EMlHXHIpnHH7C64Hgt9ufD2jdbQzM2JcezhmOiNeA1Hf4UeFKbiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204317;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=10/8ex7FAkg75wvElQYW8LtGCVvFIBAxkdJwSHe9KcM=;
	b=xU05O87A91PC2UMiCDEgVZS1jHigkqUQ5Efa2XYZx25cx/Pp0MzSP2DEdwp0nHW7lQGp
	 sfkFuXUqCpQ2qAkpQ9U3ZgVuLgXxHwmlFLqSQLDjpx5Lci7CjG+VA6VfnIwy1WEmkiyTN
	 1CItS3cru8B19MdooNViBXi89CMZpuSgXwd/GwGzGdizVL/z9JuOaBM8e9kK7+L/rNcoY
	 nDg3wLvF1sEKRAk4bwtNQsxQQEtp/Ms6XZgWIZ+ZDEbM+9usXtOm+sgkwQgynSsUWUfQe
	 2sc6DUtwFuUqv44wcFskayebxT0KXQRFlNFgkhVB/Bd+oFxjbYJlao1vgRa/Axwxd7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1DuPMZT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5737B606A327;
	Wed,  2 Dec 2026 09:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1DuPMZT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69A431F00893;
	Wed,  2 Dec 2026 09:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204316;
	bh=10/8ex7FAkg75wvElQYW8LtGCVvFIBAxkdJwSHe9KcM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i1DuPMZTFv/AiOItoDSeyP3v6sp1H0nAWWdCCxNlHhrvwv1i4WntgtKLDYtphTpFL
	 Ol+NOf+qol0i37gCIh05eVHlu+eOAw4vDfGgXrjsUL2nY9+B6WVAtajOqkGHJhiAkj
	 uNVlgry5dNn1fYfuK9ETuxMRQV/3SF6pxe8EGsSnDJbz1wUr058lE96PIN+Y5hJcfQ
	 OgMWOf9HctTvBN8UgQ0PhfdNUiad8SPOlwj1W5/Wn4jWPfChmSv/CGxteQVn25fcW6
	 LF28BXGK/velB14WTppP4PKtgGrDndiEmlDthf3qXhvPjnfPi16p1pKguktQ1TfNtp
	 UkqUxdAC3MKZw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Markus Franke <franke.m@sebakmt.com>,
	franm@hrz.tu-chemnitz.de,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 5/6] w1: ds28e04: Always allocate family data to avoid NULL dereference
Date: Wed,  2 Dec 2026 09:36:47 +0000
Message-ID: <3e5017163c7ead0b39fb65a1245583bf62aa7c8a.1796204137.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796204137.git.lee@kernel.org>
References: <cover.1796204137.git.lee@kernel.org>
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

w1_f1C_add_slave() only allocates sl->family_data when
w1_enable_crccheck is enabled at attach time.  Because
w1_enable_crccheck can be toggled at runtime through the crccheck sysfs
attribute, enabling it after a slave has attached causes subsequent
EEPROM reads and writes to dereference a NULL sl->family_data pointer.
Conversely, writing while crccheck is disabled skips invalidating
f1C->validcrc, leaving stale cached pages if crccheck is later
re-enabled.

Unconditionally allocate sl->family_data in w1_f1C_add_slave() and
always invalidate the page CRC cache entry in w1_f1C_write().

Fixes: fbf7f7b4e2ae ("w1: Add 1-wire slave device driver for DS28E04-100")
Closes: https://sashiko.dev/#/bug/linux-2eaa9a0e-9abb-4060-9da4-7d85a0bb8f0a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/w1/slaves/w1_ds28e04.c | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/drivers/w1/slaves/w1_ds28e04.c b/drivers/w1/slaves/w1_ds28e04.c
index 30fb8415b659..dca64d608ea8 100644
--- a/drivers/w1/slaves/w1_ds28e04.c
+++ b/drivers/w1/slaves/w1_ds28e04.c
@@ -211,10 +211,8 @@ static int w1_f1C_write(struct w1_slave *sl, int addr, int len, const u8 *data)
 	if (!w1_strong_pullup)
 		msleep(tm);
 
-	if (w1_enable_crccheck) {
-		/* invalidate cached data */
-		f1C->validcrc &= ~(1 << (addr >> W1_PAGE_BITS));
-	}
+	/* invalidate cached data */
+	f1C->validcrc &= ~(1 << (addr >> W1_PAGE_BITS));
 
 	/* Reset the bus to wake up the EEPROM (this may not be needed) */
 	w1_reset_bus(sl->master);
@@ -381,14 +379,12 @@ static const struct attribute_group *w1_f1C_groups[] = {
 
 static int w1_f1C_add_slave(struct w1_slave *sl)
 {
-	struct w1_f1C_data *data = NULL;
+	struct w1_f1C_data *data;
 
-	if (w1_enable_crccheck) {
-		data = kzalloc_obj(struct w1_f1C_data);
-		if (!data)
-			return -ENOMEM;
-		sl->family_data = data;
-	}
+	data = kzalloc_obj(struct w1_f1C_data);
+	if (!data)
+		return -ENOMEM;
+	sl->family_data = data;
 
 	return 0;
 }
-- 
2.56.1.911.g883d8bcb20-goog

