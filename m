Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048135;
	b=anVUXH9xbDYAOhi9MkgI6UkxdyD8hGUEEPFZBq325dmYeVLVzbicaAWeXtgSzNpSGK1M
	 rr4q5tYi+zY/bAGEQTcYW2OWhhzQVSGhseoUR2SfSDryV34s8WTTGwhHy5Zf/LyvZYLsw
	 gs2JwsXbNmsRSqokfJd2qhKIDD9rCnv5/67cLyXN8KU1eVhoQtY5XgK9iPPB3BXXQLHzs
	 0HMWsXr7e2UH+2+rGkaNOEr7XtI7064hcDLDnQfd0V9oT6Gdartm08+cN+YMDeaJ0ZzZk
	 cK7u5yXKIT5YbMUgWscpjgXlfb5vHVWMtN914e51eM5IfU7svmopAQoLO5XfHas8h9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048135;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=yeQDbfYG1PtDpRwO23sVHgRy4icHR1xtUivYLMmNCxs=;
	b=SW3whX4oqS6A+sFwD1L4voQyHgOl6s4mgm74WujEcJ6LhFsr3HaYsoo2fybrL3fyP0OC
	 S+RnLhoq+u+2DTQec3sSpYBU6CXqBPiQebra+uNfV7TY/qj0a4p5651mzuF9j84gVpgoy
	 J5wHTTZsu4IAcFbWZlZRdwRNrIkZVLM9+Ox2Y7YulWu3uh5U3Un/uvdM4DPJ970251HoT
	 0SR/RJOuES//cJ5VEf3qI6Kc73HQzDIxGoMjhvGvncnUM/RlA9rEe1g+6Cz2uC0hkIJiS
	 ZxNLM26Oyc1j0BryGrsgt7zhN25QhuEK/zdz5OIZT21W0S9D2BV0lMhHYGgkF2GPfpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=enhVFw63;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE953606A31A;
	Sat, 12 Dec 2026 04:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE953606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=enhVFw63
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ye
	QDbfYG1PtDpRwO23sVHgRy4icHR1xtUivYLMmNCxs=; b=enhVFw63Y6eZi/NOb5
	7V7Tg8RqWMBLsnXMHq1VQ/G4TMV2UUAa8gWUpV+JSCOkRHqTSce77EuizsN6MUrs
	om7kbqL7Gp3bHeLRHWCCYeuypW+BZhlQ0zlWKOYTXkEoXXgzJ2icvu9seqvmfXlF
	R8zNx+o4oVk6miwPk4+kTDnuk=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgD3n345xxxr8KajKA--.19285S2;
	Sat, 12 Dec 2026 12:02:01 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] HSI: hsi_char: separate reader mutual exclusion from RX completion flag
Date: Sat, 12 Dec 2026 12:02:01 +0800
Message-ID: <20261212040201.44333-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:PCgvCgD3n345xxxr8KajKA--.19285S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWF45Ww1ftr4xtFW5GF43GFg_yoWrXFWfpr
	WUGay5ZF45JFZayFW8Wr45ur18trWxXwsrXrWkKwnxZ3W3ArsYyFyrCa4rKF4DArZ3Ar4U
	KF15Kr4Yga1jqrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j6GQDUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hnhMmscxznDlQAA37

hsc_read() uses HSC_CH_READ both to exclude concurrent readers and to
indicate an active RX request.  When a hardware break arrives,
hsc_break_received() clears HSC_CH_READ before hsc_read() has finished
dequeuing and copying the message, allowing a second reader to enter
concurrently and later having its HSC_CH_READ bit cleared by the first
reader.

Introduce HSC_CH_RX_PENDING to coordinate RX completion and HWBREAK
flushing while keeping HSC_CH_READ strictly owned by hsc_read().

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 4e69fc22753f ("HSI: hsi_char: Add HSI char device driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/hsi/clients/hsi_char.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/hsi/clients/hsi_char.c b/drivers/hsi/clients/hsi_char.c
index a31cc1466..f6afab263 100644
--- a/drivers/hsi/clients/hsi_char.c
+++ b/drivers/hsi/clients/hsi_char.c
@@ -52,6 +52,7 @@
 enum {
 	HSC_CH_OPEN,
 	HSC_CH_READ,
+	HSC_CH_RX_PENDING,
 	HSC_CH_WRITE,
 	HSC_CH_WLINE,
 };
@@ -227,7 +228,7 @@ static void hsc_rx_completed(struct hsi_msg *msg)
 	struct hsc_client_data *cl_data = hsi_client_drvdata(msg->cl);
 	struct hsc_channel *channel = cl_data->channels + msg->channel;
 
-	if (test_bit(HSC_CH_READ, &channel->flags)) {
+	if (test_and_clear_bit(HSC_CH_RX_PENDING, &channel->flags)) {
 		hsc_add_tail(channel, msg, &channel->rx_msgs_queue);
 		wake_up(&channel->rx_wait);
 	} else {
@@ -280,12 +281,15 @@ static void hsc_break_received(struct hsi_msg *msg)
 	for (i = 0; i < HSC_DEVS; i++, channel++) {
 		struct hsi_msg *msg2;
 
-		if (!test_bit(HSC_CH_READ, &channel->flags))
+		if (!test_bit(HSC_CH_RX_PENDING, &channel->flags))
 			continue;
 		msg2 = hsc_get_first_msg(channel, &channel->free_msgs_list);
 		if (!msg2)
 			continue;
-		clear_bit(HSC_CH_READ, &channel->flags);
+		if (!test_and_clear_bit(HSC_CH_RX_PENDING, &channel->flags)) {
+			hsc_add_tail(channel, msg2, &channel->free_msgs_list);
+			continue;
+		}
 		hsc_msg_len_set(msg2, 0);
 		msg2->status = HSI_STATUS_COMPLETED;
 		hsc_add_tail(channel, msg2, &channel->rx_msgs_queue);
@@ -434,8 +438,10 @@ static ssize_t hsc_read(struct file *file, char __user *buf, size_t len,
 	hsc_msg_len_set(msg, len);
 	msg->complete = hsc_rx_completed;
 	msg->destructor = hsc_rx_msg_destructor;
+	set_bit(HSC_CH_RX_PENDING, &channel->flags);
 	ret = hsi_async_read(channel->cl, msg);
 	if (ret < 0) {
+		clear_bit(HSC_CH_RX_PENDING, &channel->flags);
 		hsc_add_tail(channel, msg, &channel->free_msgs_list);
 		goto out;
 	}
@@ -443,8 +449,9 @@ static ssize_t hsc_read(struct file *file, char __user *buf, size_t len,
 	ret = wait_event_interruptible(channel->rx_wait,
 					!list_empty(&channel->rx_msgs_queue));
 	if (ret < 0) {
-		clear_bit(HSC_CH_READ, &channel->flags);
+		clear_bit(HSC_CH_RX_PENDING, &channel->flags);
 		hsi_flush(channel->cl);
+		clear_bit(HSC_CH_READ, &channel->flags);
 		return -EINTR;
 	}
 
@@ -463,6 +470,7 @@ static ssize_t hsc_read(struct file *file, char __user *buf, size_t len,
 		hsc_add_tail(channel, msg, &channel->free_msgs_list);
 	}
 out:
+	clear_bit(HSC_CH_RX_PENDING, &channel->flags);
 	clear_bit(HSC_CH_READ, &channel->flags);
 
 	return ret;
@@ -643,6 +651,7 @@ static int hsc_release(struct inode *inode __maybe_unused, struct file *file)
 	hsc_reset_list(channel, &channel->rx_msgs_queue);
 	hsc_reset_list(channel, &channel->tx_msgs_queue);
 	hsc_reset_list(channel, &channel->free_msgs_list);
+	clear_bit(HSC_CH_RX_PENDING, &channel->flags);
 	clear_bit(HSC_CH_READ, &channel->flags);
 	clear_bit(HSC_CH_WRITE, &channel->flags);
 	clear_bit(HSC_CH_OPEN, &channel->flags);

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

