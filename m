Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991312;
	b=yQNy8XdwN/Z/C8t5dC+j2nQb5NH0IzvnwEBgQQ9QqEdGTnyFEOfJK0WXAWVleWTZV1Kv
	 SwD4H0D024N0vjezeIqA39uIb8tCG8i7O4URclIpTrSNo91J/21fYBaGzhfd1/vjrHxpo
	 DJWXY3fE8UsRtji0mQAfxyXkRXZowC0ya5UaLwQ5XixEhMHcGTlEnIEr5Ryy1cMs6W7yb
	 ElnUuH+E9WyPnRoWAt93sHCCJOa21KbftOwaX3l2f89Le4NLRvC8VzIT/xlXrtIkokQV4
	 dIZ+imHfwUMEjnWe65OeuJC+47KnZNeWtmdRuE/WpitxOz5QoF1p4uT1oZOw+3MlSxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991312;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MDJHHtvP64YN+Aosmbnq9vfnaCzf15xYaXlFE6sX0u4=;
	b=ZzsdRZNmDrqx6Q+ohtYLdFirzIq5H/YQyqwForKEic73TEgU41JxNSrLMBJ6rGnoIw2G
	 oKH1YiBWNpNRUr67Go3GiA9LeqbX6b4YEuQ8LpbmzkrxgJlct2pAJ4izo5QKylGnonW/T
	 hiiQXmSgRBIvz59rZnBjeb18w7kU39m1RKgs018ehID33hIWM7svZttiI+RAr/IzzQV+s
	 rAZaaHtZHZfN8OHwgJQjTgvrlpyW27KLev57Qh7ZlCXhptc+oXebn3jb7n2Gh7uNKAOKT
	 /XHTOfSrGti9cmR6cNEI0w2WGVv+qCurDlLyvNm0hFHvVOBzP1COvHQ87qEZ6L3NpAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGobpXss;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6A7606A31A;
	Fri, 11 Dec 2026 12:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGobpXss
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B31401F00A04;
	Fri, 11 Dec 2026 12:15:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991312;
	bh=MDJHHtvP64YN+Aosmbnq9vfnaCzf15xYaXlFE6sX0u4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TGobpXssKM316w2+CU9WhMWoTSZQjN3MwRSTQEok/0qJsyBwz3DkF66jbS+LL3Ja5
	 sU20Uur22+v/4uwxBFFYv7l0G2yni9bi0d6ci6h5S3viaw8fXG8olqMHqee/jZE+O8
	 0r+O1FfH5lBNhfBMSlZrYR3BWUvm+ubA1cdt3fV+ipQ5pYAAto53eRB9KqzRR/oDvo
	 CtSndCBVJ1GrGvKRKFuozCVdztAPsEz0YsN0qcEtgOsLXlWFSbDcmXm7/mb34/cInD
	 KcJmsjLJuV/JgHQCaENYQmyNnejGMoP2WuXU2jmHcs3QXmi4Qn2yIlxDua5J1FyqTc
	 gRxx7d312jo9g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	David Heidelberg <david@ixit.cz>,
	Shikha Singh <shikha.singh@st.com>,
	Samuel Ortiz <sameo@linux.intel.com>,
	oe-linux-nfc@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 03/10] nfc: st95hf: Bounds-check response buffer in st95hf_spi_recv_response()
Date: Fri, 11 Dec 2026 12:13:26 +0000
Message-ID: <20261211121434.3632213-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211121434.3632213-1-lee@kernel.org>
References: <20261211121434.3632213-1-lee@kernel.org>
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

st95hf_spi_recv_response() computes the response length from the first
two header bytes returned by the device (up to 1025 bytes) and reads
the remaining bytes into receivebuff without checking the buffer size.
Callers pass either a 2-byte stack buffer or a 280-byte skb, allowing a
stack or heap buffer overflow on malformed or unexpected responses.

Pass the buffer length to st95hf_spi_recv_response(), reject buffers
smaller than the 2-byte response header with -EINVAL, and reject
responses that exceed buf_len with -EMSGSIZE after releasing chip
select.

Fixes: cab47333f0f7 ("NFC: Add STMicroelectronics ST95HF driver")
Closes: https://sashiko.dev/#/bug/linux-9a3f65d8-6c32-4ef3-8dda-8dded4126185
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nfc/st95hf/core.c |  6 ++++--
 drivers/nfc/st95hf/spi.c  | 18 ++++++++++++++++--
 drivers/nfc/st95hf/spi.h  |  2 +-
 3 files changed, 21 insertions(+), 5 deletions(-)

diff --git a/drivers/nfc/st95hf/core.c b/drivers/nfc/st95hf/core.c
index dcc9e53815ca..95201fa876c9 100644
--- a/drivers/nfc/st95hf/core.c
+++ b/drivers/nfc/st95hf/core.c
@@ -283,7 +283,8 @@ static int st95hf_send_recv_cmd(struct st95hf_context *st95context,
 		unsigned char st95hf_response_arr[2];
 
 		ret = st95hf_spi_recv_response(&st95context->spicontext,
-					       st95hf_response_arr);
+					       st95hf_response_arr,
+					       sizeof(st95hf_response_arr));
 		if (ret < 0) {
 			dev_err(dev, "spi error from st95hf_spi_recv_response(), err = 0x%x\n",
 				ret);
@@ -800,7 +801,8 @@ static irqreturn_t st95hf_irq_thread_handler(int irq, void  *st95hfcontext)
 
 	mutex_lock(&stcontext->rm_lock);
 	res_len = st95hf_spi_recv_response(&stcontext->spicontext,
-					   skb_resp->data);
+					   skb_resp->data,
+					   skb_tailroom(skb_resp));
 	if (res_len < 0) {
 		dev_err(spidevice, "TISR spi response err = 0x%x\n", res_len);
 		result = res_len;
diff --git a/drivers/nfc/st95hf/spi.c b/drivers/nfc/st95hf/spi.c
index ffaf2789c406..c997e09036a6 100644
--- a/drivers/nfc/st95hf/spi.c
+++ b/drivers/nfc/st95hf/spi.c
@@ -66,7 +66,7 @@ EXPORT_SYMBOL_GPL(st95hf_spi_send);
 
 /* Function to Receive command Response */
 int st95hf_spi_recv_response(struct st95hf_spi_context *spicontext,
-			     unsigned char *receivebuff)
+			     unsigned char *receivebuff, size_t buf_len)
 {
 	int len = 0;
 	struct spi_transfer tx_takedata;
@@ -77,9 +77,11 @@ int st95hf_spi_recv_response(struct st95hf_spi_context *spicontext,
 		{.tx_buf = &readdata_cmd, .len = 1,},
 		{.rx_buf = receivebuff, .len = 2, .cs_change = 1,},
 	};
-
 	int ret = 0;
 
+	if (buf_len < 2)
+		return -EINVAL;
+
 	memset(&tx_takedata, 0x0, sizeof(struct spi_transfer));
 
 	mutex_lock(&spicontext->spi_lock);
@@ -106,6 +108,18 @@ int st95hf_spi_recv_response(struct st95hf_spi_context *spicontext,
 	else
 		len += receivebuff[1];
 
+	if (len > buf_len) {
+		dev_err(&spidev->dev,
+			"spi_recv_resp, data length %d exceeds buffer %zu\n",
+			len, buf_len);
+		/* De-assert CS left active by the header transfer */
+		spi_message_init(&m);
+		spi_message_add_tail(&tx_takedata, &m);
+		spi_sync(spidev, &m);
+		mutex_unlock(&spicontext->spi_lock);
+		return -EMSGSIZE;
+	}
+
 	/* Now make a transfer to read only relevant bytes */
 	tx_takedata.rx_buf = &receivebuff[2];
 	tx_takedata.len = len - 2;
diff --git a/drivers/nfc/st95hf/spi.h b/drivers/nfc/st95hf/spi.h
index 3ab678734c17..32e939a6ea4c 100644
--- a/drivers/nfc/st95hf/spi.h
+++ b/drivers/nfc/st95hf/spi.h
@@ -45,7 +45,7 @@ int st95hf_spi_send(struct st95hf_spi_context *spicontext,
 		    enum req_type reqtype);
 
 int st95hf_spi_recv_response(struct st95hf_spi_context *spicontext,
-			     unsigned char *receivebuff);
+			     unsigned char *receivebuff, size_t buf_len);
 
 int st95hf_spi_recv_echo_res(struct st95hf_spi_context *spicontext,
 			     unsigned char *receivebuff);
-- 
2.56.1.987.g2ec0ab4260-goog

