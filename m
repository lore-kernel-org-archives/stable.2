Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322797;
	b=F/C2Lpb8DMlkcIK6HKpU0+z+5Uhbg9vV0UDcYVQ+4ezAZNel850AIS8BBHMIfBXaSfA8
	 CGnQ1eDowUTooANsBpaAdC0Pn7jxSHinGsnoKFoPo3Ov0gGlULglYdqCMWrm3ylfuDB6F
	 5AJR5doXMOUa44mkRfqWvMUw0H57Z6uuteBnZfb/wHxvtMcJRqGFFx8yufDGdInI7Jf+G
	 BHIY4EorLxxAerSIjq/JnktEnASwILecgjwwz9yg4L2WsdKOWC/Aafvkj+XoeTKPE+LiY
	 RUHu4lXINmPe3HNYEphZ3YcDspJRRZW5cF4yFFzR3Qj64Byf6k+qUih/NrvicSlO2vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322797;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/vhdkRdrqhK25zjVXvgu0IDzHMGli8Ks23JNUL09Sxc=;
	b=wK6jyyk0BA0BXOcCNAandJ6sCzdQ8GrefaW6KrpSiSdfbDKi+XQYvwzWB9R3Hy+FMfJC
	 9QzSx24JuvlA1p53OHm3Xzcw4lk3h+HuASljIXlMqFbnnrkvtbXqfoDH+vUqyBfzGITQ+
	 LwvOhTfWywtZPUdkseRasGM7uyME8Yq/oEkUEKDbozB29TYuBq/JoqR8o5MWoLjR+R//F
	 iFIKOAXTXI7FbIPpmFH91m/WuZBbDl4J989C3SbTbIjSS4NmRhGsmIWcoxwyR/WomBGiF
	 ctTGySB1OFQ5OKho3jErVb6katJZTqINIwfvDQUbu981aGPPXG9R0TqlC86Lt9tluNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFdptkZI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB10606A33C;
	Thu,  3 Dec 2026 18:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFdptkZI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83F631F0089F;
	Thu,  3 Dec 2026 18:33:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796322797;
	bh=/vhdkRdrqhK25zjVXvgu0IDzHMGli8Ks23JNUL09Sxc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eFdptkZIbcmmrZDpmAXRB5biTlBTiM/IoOfBjbLEOzGhJH81JBgv0v+bvsw7+HVBw
	 ++tu1tIqyxpJmZsQG3tumpbeq2RORdYIVog5H3/NvS2qsE7Q3ViVT1s4LkSVArdkqg
	 nJSwC2kJPdFCLZ1En60KVgrt1GHWgKdn9I+0rnx2kv8HiMpYH8I/xQBsCpkYf+S25e
	 fCvBgcB8tqfHSHm0Rr1uTDU+9VYdVPkaNKOPrSpVthPjAnuwLMYpxs6zmHh87nbIO0
	 /a1bQrDje/cJs6hScl+HeI8x+mTa2TmVOCzpOOjDlXry+Fom2w4aEqRUjmJ3amKsCW
	 WvD0yl54LVy6Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Israel Cepeda <israel.a.cepeda.lopez@intel.com>,
	Hans de Goede <hansg@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	linux-i2c@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 07/10] i2c: usbio: Validate full reply length in split-read loop
Date: Thu,  3 Dec 2026 18:31:11 +0000
Message-ID: <20261203183214.1939736-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203183214.1939736-1-lee@kernel.org>
References: <20261203183214.1939736-1-lee@kernel.org>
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
Signed-off-by: Lee Jones <lee@kernel.org>
---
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
2.56.1.911.g883d8bcb20-goog

