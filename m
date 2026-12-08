Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747651;
	b=fR5TVXpfrQom6A8vBPwp0LFCyLhKGKHsbQ89usZTsPrqm3uwHyRnA0ejhV9QD6qo238/
	 4/YFiEV8lVu6Iw4sYUmtl2ERcE0CIEi/xPilncbmq0ex9tGCdr/6eL4A4g7ewiN1oOB/d
	 vVE2nb47/TNHWaR5ssLXv8GOI+ovNUPdLaNA0CUqIwf7EX7cz1lM0pwsDFm4dVhq4CPWM
	 MYGOCXihXu6Cu/FnpOeqLlqhUM0vF6mdNxw/UNiMM80ofM5GtmdNhZCYsCaY1ycjVLjY/
	 30TO/Hs/7jXvZ2qSfrkzM8P2pM5HTqFm9Eu0cBe1vYBXmegdtM/E8DyavE5w46nWJeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747651;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=F0FS98SAUaLT8/Ug7vAPq5smZp44qHtyx53kI/b8vy8=;
	b=11BOokLprwkex3XHFJWkgMPVVvNMFBavODSN464QPQCL74w6TbLEaiFMGJFnr3LbPB+y
	 Rm/JHA6+nyoVj1ZfluW6v2vWckvz7v4Rh9Jc0Z1iOvnlSjdM2aLcrCTbZPdSkJLGu1VE/
	 qqn9lAcg+2Htxvha7WmN3QyEZQXheW02mwTgNdq5cvL6aDs2YJ9BtBJdkyX7PTt731X/K
	 MJyOZ5NIA7rQi9DK+cVuRqcSIZ/J0LLacbX3jBMVqZhxRwzv15GQd7r0Zt9SpU/Gc8fyd
	 XsJph5CUV17hDSLY5uhSrPVPk2lh9B//Owepoem4hj2aiAvZYP4S2IvF283i0boKXog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MD3qn5xA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA12606A32D;
	Tue,  8 Dec 2026 16:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MD3qn5xA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25D121F00A04;
	Tue,  8 Dec 2026 16:34:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747650;
	bh=F0FS98SAUaLT8/Ug7vAPq5smZp44qHtyx53kI/b8vy8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MD3qn5xAp3xwJOWORtuThkBZRVP5gDQuZbdapFUojel8v4ySEoUnsyhnGPmcg950x
	 3zqjZFaICU+hXCEtSrmLCnSGjVI+R9OMcz2AlGK0yd1pvsrAf9SmmO/dsUxrpS4rV2
	 dg1Gd2k9VZ32Cn5BIY8/HqdOFdKLkFw3h9jMWMzsdHlEE5OSJvGl9trPdNF7SkVrzD
	 CNiL5AuR55WyWd5K/pXJ84AMIBMAzWDhbcxzysIU+P1Mpkh8UHcVzhj+pFMwzg5xdo
	 CR1PaxUOvbQLBuHTUPa6IK6/kmg4exbhO9BIZxlUiKLMHQave+Bs2r3lpSvwdunfHR
	 m8dZ1xuMhNzeg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Khalil Blaiech <kblaiech@nvidia.com>,
	Asmaa Mnebhi <asmaa@nvidia.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Vadim Pasternak <vadimp@mellanox.com>,
	linux-i2c@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 8/9] i2c: mlxbf: Reject zero-length SMBus reads to prevent stack overflow
Date: Tue,  8 Dec 2026 16:31:51 +0000
Message-ID: <20261208163248.1658285-9-lee@kernel.org>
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

For I2C_SMBUS_QUICK with read set, mlxbf_i2c_smbus_quick_command()
sets operation->length to 0 and leaves operation->buffer NULL while
setting MLXBF_I2C_F_READ.  In mlxbf_i2c_smbus_start_transaction(),
subtracting 1 from the 8-bit length underflows read_len to 255,
overflowing the 128-byte data_desc stack buffer and dereferencing NULL
in memcpy().

Reject I2C_SMBUS_QUICK reads with -EOPNOTSUPP in mlxbf_i2c_smbus_xfer()
and validate operation->length and operation->buffer in
mlxbf_i2c_smbus_start_transaction() before computing read_len.

Fixes: b5b5b32081cd ("i2c: mlxbf: I2C SMBus driver for Mellanox BlueField SoC")
Closes: https://sashiko.dev/#/bug/linux-9d901144-2e2e-4106-9c52-4e02d97fca08
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto next-20261207 (no functional change)

 drivers/i2c/busses/i2c-mlxbf.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/i2c/busses/i2c-mlxbf.c b/drivers/i2c/busses/i2c-mlxbf.c
index 432d9588f32d..e85345906c76 100644
--- a/drivers/i2c/busses/i2c-mlxbf.c
+++ b/drivers/i2c/busses/i2c-mlxbf.c
@@ -772,6 +772,12 @@ mlxbf_i2c_smbus_start_transaction(struct mlxbf_i2c_priv *priv,
 		 * than once?
 		 */
 		if (flags & MLXBF_I2C_F_READ) {
+			if (!operation->length ||
+			    operation->length > MLXBF_I2C_MASTER_DATA_DESC_SIZE ||
+			    !operation->buffer) {
+				ret = -EINVAL;
+				goto out_unlock;
+			}
 			read_en = 1;
 			/* Subtract 1 as required by HW. */
 			read_len = operation->length - 1;
@@ -2038,6 +2044,8 @@ static s32 mlxbf_i2c_smbus_xfer(struct i2c_adapter *adap, u16 addr,
 
 	switch (size) {
 	case I2C_SMBUS_QUICK:
+		if (read)
+			return -EOPNOTSUPP;
 		mlxbf_i2c_smbus_quick_command(&request, read);
 		dev_dbg(&adap->dev, "smbus quick, slave 0x%02x\n", addr);
 		break;
-- 
2.56.1.987.g2ec0ab4260-goog

