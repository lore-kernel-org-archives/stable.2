Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747626;
	b=rPqnBiKJPQ4JgqNDmfYLVITvoGr0X14QtI14UDCl9HTqr2JLF0iLr/zOashAxlxcPCQH
	 utjvd4FRF4elN+Z72fofW6bmIZBvRdZfqiHf3udPlSbdadzPBnUW6v1d9lRGDx6MDqOJB
	 zfbtqQicUc37fAUA6Qi/LmAM/fbDZnaQS8NGTONhZM0T8kSyVnYpde7c3ecwXgt1u96U6
	 4de0AHBzA41jGCl6OCFZoNv76ZyrRLWTQZUuu3/NiFUIRn/RtlYMOagiGOqqCAl7eeqWw
	 Fu+D5xlPxlF6kLTCH+PPaKkmaNeTRY3NRJ7aVcpY4TJW8WgFopgPjnMTKFKwVT97SZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747626;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=y7aKvaI83O4wWW5CZryIn0MUCJGGL6M0EzYuSN75brE=;
	b=oRQ+nIFip7nuyhiv8QaYhvWCl10vN7E4g15ts2n1eHeUnO3trl+B8JKVELUNgZ5abF7x
	 1mHmOoiLnCLIdBUDUONGNh8PECsojMHdot70ftrZ13apxZ82g5GoCR291mM1jyJxYeRge
	 loidBAUFC46kw/zvN4JCq8TD3Xq+vU/28269wqOCQiTdUH6zKRosUNdy9HFgvBzvKkGHA
	 DQOhVD1BvbTOKjYjMwZYediFvn0HjgwKVwFw6LuMrhYujdBh1fV0xnsMyVUaRonMzyNuu
	 zcuNIbPoGAO8w9OmisEbhrbUzYv4EkpwAIsuPgmzM1325uSbqTTeVhu6GvvWbhXQUDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ShCVv+Eg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F6B6606A685;
	Tue,  8 Dec 2026 16:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ShCVv+Eg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C5D01F0092B;
	Tue,  8 Dec 2026 16:33:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747626;
	bh=y7aKvaI83O4wWW5CZryIn0MUCJGGL6M0EzYuSN75brE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ShCVv+Eg9w5WUY0dqlKOKzw9L7poO5puXZHCMBfE14LsKG6qr1oB6fwZ645n0V6rx
	 rDBYCsWiJwOF/0DrCol7KWhzEeMRSQCVkUje6Y2hsvivFGTtAR/MiXZ5iJGypDUQ6s
	 8qhbBFH9IkUPEq6gzscKVBph2xJQWo4Efd6At6+1BIbaj6n/pEkddkkrMqorYSEO6g
	 j2uUQq+j/jX1YDFuw/Fm925OfuI+QEFGHGxpHxaUM5sP9aVnrozlORveD7qDKJmCae
	 +QzOYcCXoelJab1ffgfIF9XyV6Qb1aHzaOZo2zOvBCpfQLEGn5stzgfXv4kpeEC8MV
	 hFbDhBQtnNUfQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Hans de Goede <hansg@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Antti Laakso <antti.laakso@linux.intel.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>,
	Israel Cepeda <israel.a.cepeda.lopez@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	linux-i2c@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 6/9] i2c: usbio: Validate full reply length in split-read loop
Date: Tue,  8 Dec 2026 16:31:49 +0000
Message-ID: <20261208163248.1658285-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208163248.1658285-1-lee@kernel.org>
References: <20261208163248.1658285-1-lee@kernel.org>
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

In usbio_i2c_read(), the split-read loop checks only whether
usbio_bulk_msg() returned a negative error code before copying rxchunk
bytes from rbuf->data into msg->buf.  On a short USB bulk reply, stale
bytes remaining in the reused i2c->rwbuf buffer are copied into
msg->buf and leaked to callers.

Validate that usbio_bulk_msg() returns exactly sizeof(*rbuf) + rxchunk,
matching the non-split path.

Fixes: daf161343a39 ("i2c: Add Intel USBIO I2C driver")
Closes: https://sashiko.dev/#/bug/linux-68c6624e-612b-4fc9-94f7-ecb3df8ff838
Cc: stable@vger.kernel.org
Tested-by: Antti Laakso <antti.laakso@linux.intel.com>
Acked-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Tested-by tag from Antti Laakso and Acked-by tag from Sakari Ailus

 drivers/i2c/busses/i2c-usbio.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-usbio.c b/drivers/i2c/busses/i2c-usbio.c
index 12a4154860a4..063577cc0ddf 100644
--- a/drivers/i2c/busses/i2c-usbio.c
+++ b/drivers/i2c/busses/i2c-usbio.c
@@ -103,8 +103,8 @@ static int usbio_i2c_read(struct i2c_adapter *adap, struct i2c_msg *msg)
 					     USBIO_I2CCMD_READ, true,
 					     rbuf, len == 0 ? sizeof(*rbuf) : 0,
 					     rbuf, sizeof(*rbuf) + rxchunk);
-			if (ret < 0)
-				return ret;
+			if (ret != sizeof(*rbuf) + rxchunk)
+				return (ret < 0) ? ret : -EIO;
 
 			memcpy(&msg->buf[len], rbuf->data, rxchunk);
 			len += rxchunk;
-- 
2.56.1.987.g2ec0ab4260-goog

