Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798837502;
	b=EPCkEWxsB6BXxEnCq3dF74HG8c8a/RnLHbFw9PG+hC5Q+bm5Obm21M7G2bgQkAVhUkbj
	 sO9Ymla/OHP0TXwLiXgWYtuvwgRBsd/4ibtDaX/+IKCdgVrQJSxwbHT8Ek2ZFsFuAOlUx
	 j7k8dW46Gr//DDMCHrdVkWtPkoCrCuaYwn7Vx0SFqznqxCcQQaod1konCQtjb0+BIInjT
	 A+ixqMASRJioUqvgWnbvMruPb1Bg2DNIKxBraELtlw8VDnJBuRgmH7N7roXeqqfN6O2li
	 50RI1RJIDzOfr9HHaTNGKgqOhslmmCLtE3Vhz8tPhztjn8t9AZsq6qCgNRo6Xi4jyOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798837502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4ge0gOck7XnMy9eRacN1KIgQ2mG0usH9K7ic2mqcKWw=;
	b=Z6XFYD4jcOngZq52+f4Dmm6bkh1n5Z56xyc9g+Atzge9kC5/cDZnOd9xSJfceNDlwuzC
	 3kHA95ZAxoqF7xpdRZcfZQMHOvMJtHHa7atKn7k2qud8+daeIKKyYd6IswiYUtWR2liCW
	 Fq8eFUE4T1Cq2itH6cMXy6d2gusH1tIi9QHSF2RKt3jIVquodH5Q3UfwJXQl8Xaog8cA4
	 7aAJU706c2uvZTNa1hA5LzYTeOpQD1skWSdApEeGflM++pjfbKidfhLxOQR5PLfg/Xeug
	 MUPCqqkXylWA8Jd2j2STHWBmsPPsNnMdshP7b+6Rx0890PrmRWZru+0VZztVh/z/WdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxxhI5LK;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6950A606A686
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 21:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6950A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxxhI5LK
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so73790575e9.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 13:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798837501; x=1799442301; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4ge0gOck7XnMy9eRacN1KIgQ2mG0usH9K7ic2mqcKWw=;
        b=FxxhI5LKYiGSS9lqwrDAifDElQUooHAla+2GWjjejPZKCrQ/HobZWZXmALWfCrvcEH
         y/Hwnfj9tTlEyVIfek9tmO1ZgXlRtUjqQsiugqCP4n6uB9yFRbEIdN4R4QgBu2LYVW/k
         maw/9Be8mR+z9jb56gFJoJdDUZLA/dOdnqQXWXBKuHpa/Ofx2UGRWrxDe3W4QrCugkPm
         aE35u+6tibn6XyxxAbvZ0NsR7RLrnjIT+tiD9iOgyUwsFepd698/37a1OPUgMVrXkDrb
         3c+wW2EvKg6NrqCcNDvOmkWipuQAVb8MvwNvQH7hNcMboqgUAxA1M5jHpGjAvwhc9H4m
         oGcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798837501; x=1799442301;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4ge0gOck7XnMy9eRacN1KIgQ2mG0usH9K7ic2mqcKWw=;
        b=EgYp1YWMb665QBIThPPMAPFA1uA7pFbc5AaD2jR9ChI5/AXInrpipOFr0yHwYzqdj9
         Z38yvs5raVHCKM3iJQ9+EZ5J82av3iUEfmRo16W1b70qrKgu27zJySXeb+kxtxBE315L
         /HX7TU8ADi1XeE0kDOipkjAyAESJ6uov51fqqWvaAWCYW7FS1/oMNntSC4Jf7wCGRtdx
         Sjj9QOe+ERYEJZ6QeVoDXe41/MpZBBq811gdXA1uJMuSB0OnCAmfbz70u1bSBhhC/IOu
         GA+M8WUGgHjIShk/TykyGBTLlzFiFqE8oB+VHHxLRtLCr7EF1ujR/LomcdAI0cIiF91I
         00QQ==
X-Forwarded-Encrypted: i=1; AL+hErE8BNPAVmvS2E38ChdAEKibqh74tb9r6NsXdyG/bZSIJiPcYCceQwtsaCZcvbaMq2Cp9q/Jfmg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUY3YqHw5ukB7gDjlg5gryGwjBqXAEf2VoXXEO8N39T42++jHP
	Hk+Bf7bpnuVBGtRWX5sTBQ//RbS+ViLTVASIH8OhBQpyGnqNZtN2uf8=
X-Gm-Gg: AZFdTZfIXN6pCOVKy4LH247fJQIL98FVk9snVfd+q9dkwzHr4vKHvjkltx29Y8ommhw
	J4PY8sk1NPP9ML2p8G6sZYJMDNXiBHm4yCJL9G+WG2k1IiWkNMpXQYQZDAOS2aQvt4/Lfv7En0O
	B/WITGNLIH84yCzpYtR7lBZzMsaDb/6CI0H+PKag1chw8cS3hE2YEHG47Ir5P6EQ5gdz4ch95gX
	bbXifygUgEZKb06JeNYLBoryaWiiOwUor7NdIzXex8vF8q+98ZSdvbFLa677Yd5m6sa4mQKqYWE
	gz51RhI/Z+LS2lPJdGgRZhVbK4dBq/osFXeL+xVV83SDLURJq+DnaryO1VIJDKcP0w7fyq7mLTl
	wmruAZ4Q8hLozoXtlQb0fl+qwr6jorgwsIqdxZ5SD7UE5dxqdeMoSUb73HVY8qSoAaDbI6/JrRy
	4lRMKjghM2vnlT+LmaqnF7M6FRbt4+PikovfTblJKkD6jRJ5aq3BB8iK5AiEC0xTDkfU+YNu3s7
	8qVz8aVofuI7FNxkH3IgBhlN6nonUf0wplR44FJrxd2LMUZCaScioSwv/M/cpDW1aX/7IBpMxuJ
	1CkBW2c5Oi2fgCbSh/IYlsbSNDz8rtre/0ak
X-Received: by 2002:a05:600c:3ba8:b0:4bd:d10f:ff01 with SMTP id 5b1f17b1804b1-4bdd110009emr539243465e9.31.1798837500808;
        Fri, 01 Jan 2027 13:05:00 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm673083765e9.3.2027.01.01.13.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 13:05:00 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Allen Pais <apais@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Markus Elfring <Markus.Elfring@web.de>,
	linux-hyperv@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v4 1/2] Drivers: hv: hv_balloon: validate the length of unballoon requests
Date: Fri,  1 Jan 2027 21:04:50 +0000
Message-ID: <20270101210451.2817335-2-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270101210451.2817335-1-tristmd@gmail.com>
References: <20270101210451.2817335-1-tristmd@gmail.com>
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

From: Tristan Madani <tristan@talencesecurity.com>

balloon_down() walks req->range_array for range_count entries, but
range_count is taken from the message and is never compared with the
number of bytes that were received. Entries past the end of a short
message read as zero because recv_buffer is cleared before each
receive, but once range_count exceeds the 510 ranges that fit in
recv_buffer the loop reads past the buffer and hands whatever it finds
there to free_balloon_pages() as page ranges.

Pass the received length to balloon_down() and ignore the ranges of a
request that is shorter than its fixed part, or whose range_count does
not fit in the bytes that were received.

The unballoon response has no status field, so do not send it when a
request was rejected. An unballoon transaction can span several
messages and only the last one is answered. Remember a failure until
then, so that the last message does not confirm the transaction. A
message that is too short to tell whether more will follow ends the
transaction, so that the failure does not affect the next one.

Fixes: 9aa8b50b2b3d ("Drivers: hv: Add Hyper-V balloon driver")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v4:
- Let a request that is too short end the transaction, so that the next
  one is confirmed again.

Changes in v3:
- Do not confirm an unballoon transaction when any of its messages was
  rejected, and not only the last one.

Changes in v2:
- Split out of the v1 patch.
- Bound range_count by the received length and not by
  sizeof(recv_buffer), and reject a packet that is shorter than the
  fixed part of the request.
- Keep range_count unsigned and ratelimit the warnings.

 drivers/hv/hv_balloon.c | 48 ++++++++++++++++++++++++++++++++++++-----
 1 file changed, 43 insertions(+), 5 deletions(-)

diff --git a/drivers/hv/hv_balloon.c b/drivers/hv/hv_balloon.c
index 39c1b793a8934..5856def2d6b7d 100644
--- a/drivers/hv/hv_balloon.c
+++ b/drivers/hv/hv_balloon.c
@@ -518,6 +518,12 @@ struct hv_dynmem_device {
 	 */
 	struct balloon_state balloon_wrk;
 
+	/*
+	 * Part of the current unballoon transaction was rejected. Only
+	 * used by the channel callback.
+	 */
+	bool unballoon_failed;
+
 	/*
 	 * State to execute the "hot-add" operation.
 	 */
@@ -1340,14 +1346,34 @@ static void balloon_up(struct work_struct *dummy)
 }
 
 static void balloon_down(struct hv_dynmem_device *dm,
-			 struct dm_unballoon_request *req)
+			 struct dm_unballoon_request *req, u32 recvlen)
 {
 	union dm_mem_page_range *range_array = req->range_array;
-	int range_count = req->range_count;
 	struct dm_unballoon_response resp;
-	int i;
+	u32 range_count;
+	u32 i;
 	unsigned int prev_pages_ballooned = dm->num_pages_ballooned;
 
+	dm->state = DM_BALLOON_DOWN;
+
+	/*
+	 * The range array ends where the received packet ends. Fields that
+	 * were not received read as zero, so a request that is cut off before
+	 * more_pages ends the transaction.
+	 */
+	range_count = req->range_count;
+	if (recvlen < sizeof(*req)) {
+		pr_warn_ratelimited("Unballoon request too short: %u bytes\n",
+				    recvlen);
+		dm->unballoon_failed = true;
+		range_count = 0;
+	} else if (range_count > (recvlen - sizeof(*req)) / sizeof(*range_array)) {
+		pr_warn_ratelimited("Unballoon request with %u ranges in %u bytes\n",
+				    range_count, recvlen);
+		dm->unballoon_failed = true;
+		range_count = 0;
+	}
+
 	for (i = 0; i < range_count; i++) {
 		free_balloon_pages(dm, &range_array[i]);
 		complete(&dm_device.config_event);
@@ -1359,6 +1385,16 @@ static void balloon_down(struct hv_dynmem_device *dm,
 	if (req->more_pages == 1)
 		return;
 
+	/*
+	 * The response has no status field. Do not confirm a transaction
+	 * that was not carried out in full.
+	 */
+	if (dm->unballoon_failed) {
+		dm->unballoon_failed = false;
+		dm->state = DM_INITIALIZED;
+		return;
+	}
+
 	memset(&resp, 0, sizeof(struct dm_unballoon_response));
 	resp.hdr.type = DM_UNBALLOON_RESPONSE;
 	resp.hdr.trans_id = atomic_inc_return(&trans_id);
@@ -1517,9 +1553,9 @@ static void balloon_onchannelcallback(void *context)
 				break;
 			}
 
-			dm->state = DM_BALLOON_DOWN;
 			balloon_down(dm,
-				     (struct dm_unballoon_request *)recv_buffer);
+				     (struct dm_unballoon_request *)recv_buffer,
+				     recvlen);
 			break;
 
 		case DM_MEM_HOT_ADD_REQUEST:
@@ -1720,6 +1756,8 @@ static int balloon_connect_vsp(struct hv_device *dev)
 	 */
 	dev->channel->max_pkt_size = HV_HYP_PAGE_SIZE * 2;
 
+	dm_device.unballoon_failed = false;
+
 	ret = vmbus_open(dev->channel, dm_ring_size, dm_ring_size, NULL, 0,
 			 balloon_onchannelcallback, dev);
 	if (ret)
-- 
2.47.3

