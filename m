Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814554;
	b=e3wUEUi0npevr6pJ0u8IfV3Q67JTysSbwFzprB85kgNVZiHlA+y0IngXmtqVWIWwepU6
	 c/cJBvchW6VjrxolpVSdZfMf3TNiCKxDgD/SmnIG++3b9f+0WrANQXMZkboAo8Qt89avC
	 j1YFNV183PqGm/h9ZtdxFiBxCOJFRi1/MhWAW4OYLcjYa7gv+v8lnt9Uq88xKz+loMQxK
	 Q/olviHSdJDMcDEQxT8wyqfH4nixwB77QUeeBjl8ntt9xQusho8tbGquGiYGBtJc2r8bR
	 2CyWExzLB/q3NOWy+5Cz07vDbOHWavV2v7lQFcC+hMC2w+QTQq/gvDUjaTm9CBDhTDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0t9gFlOU2YRhDImdU+9+Megn0FhH5F8j8Vnuzkbqzd8=;
	b=CVgqvlAmSRDKMNpJqmvz8DZb0lO9iMYLAOb76yNxhRoes00KUY0zJH7O2KcZ2w9BOkJk
	 SsK6s8Oy5bE7LN5JumKgVDHJw7LnCxaBovQnZ9DzMkwonERGzAMJwp0DxXZFBOdA6Lpz2
	 QRBusbsZ+44E21gXfILFtS0Zj62Gc0Xix84xPETn5raSXo6MKYqwWkOLdJDpI1ltKW9Q+
	 VUrjWpXBegbPY1Npqxr+8ZjizsefXcPMDAP1zqq2B2J6ho2PAEdn8URMvTfRUao+6bcQO
	 QSAp0YVZcXY3+3GooG0VhzDjnrGEDb0C+DawjuebwLffv81PR4yLv+ccPNKPl1VutxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7SZ0f+3;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21CFD606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 14:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21CFD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7SZ0f+3
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so75253795e9.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 06:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798814552; x=1799419352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0t9gFlOU2YRhDImdU+9+Megn0FhH5F8j8Vnuzkbqzd8=;
        b=N7SZ0f+3T79k5/wTavxV0Y3hcDsD20EEHHeQO+7HvpF9SxFNWdPHnEFwG3qGdWKMwH
         QTv1kbUh1rWQus6CLKyWeu9mQMSaqrHPz+hgz4QYV2OPBvs8j0N0SmRyqOgE6LmPoim+
         BWSI29M0uQpQ5e86fjMbZA341yUwUJS3vvT04Cmfs48y3Nhdx/pWh0FmtmDya+SfwHTr
         nkemKTv7og2CueLfDb2WDFE+R66VxpAcXMOc+4+Xh8njOpHq3TTrFH9gOS1FjazS9x1q
         5RHFJqUl2s8BoDvlzJZM9ySnhm7br4E0JZDwG13kfzoEQ3fHEHdt2M17xnUOuOYs7P0K
         6pxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798814552; x=1799419352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0t9gFlOU2YRhDImdU+9+Megn0FhH5F8j8Vnuzkbqzd8=;
        b=zOjHMGxQyM+cEI3B9mZuqNY479UNgxH/xB+decUO3pMEBe/YYhMKfrycDmVszeXs5n
         B0xvL8KydTLfWWISlCuKK+EFlsl6W6Q4POs0C9N3syC5d89Ot1Kt4x0GjUm3v4qBLLX0
         a80R60VAnCrhLXZ3XrMqsEMR9IgmYkt721oL6EB6W3CxpG+xBzYhcxePQ9z4QahKRCQZ
         Ea5JQbmfEAcln//4cp6Vtph5olHTxtYkw2TpRwKbvSDVj//kiB7PuQkGqDgox5Zdjzub
         Ff0j3LfKMnktbJxkvpZSORR/z6eMnOErgWVhtnRqeWBOCwZtlrVsd9I/3Tj5ep7QWvTl
         DGug==
X-Forwarded-Encrypted: i=1; AL+hErGuC3f/r3NAKEmAF/N1gxTjAYNl2U0N90FWLKp5ls1RNCaTkM4HXFkXTkH5XI3M2H7La2GynLk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBqoEHA1SaFEkg3jW1JZPDFRZEEqUMb632mur0HBeFQH5VgzjF
	DlNQztZsx3wyt5GzCvDnW1vVbEfx1xkwAbvhClk2d56Ml+qGesMT/EM=
X-Gm-Gg: AZFdTZfaP7TJy86ra7LieJAkIqzhQ8+i446ybFgparWofNRAhUncW4fKdYiB6e32VXM
	Gj35T+rUV8Oa3lfWsjic9zJ5PftQVztwee54wH3HCkCTY2d6FK/BvAtGnkAhxIAodaMRDYHfrg2
	JwKKL/43X/DtgePSwjqoTrADP9W5yZqwCe/YiebdxVFHG5eJvNf8f4fri/AHsIRzkM8F4kqL8rY
	MR4XqffoAmEoUra3KggBz587H5LMzKnv9ai+wmtyXdXP4BG06DEca9DQtimxOe3XDfzISBKwr1c
	IVfqD0fAu81jc7NwWwd+0dBw0gkLe6+IOxq3lWmpcMI/G/DPYcE3H8KaPHSI105eFvgrkkmscr9
	IOk0AHs1sdq/WfRsIqjNOvnMokXiEgFO61HzCDyScn7rSMA4PmAKkQUXQZRrXrRydQrAgKGN5gy
	i/T2La9UbyGCfm+cvfeqpszJMrIkIfyn2dtxUnhNSGtKLPfYbsrEorzxguLyiGqxAgJseuHfV1U
	v50XrzFhjI+u7VKKo3KMZR9d9f80S9t1xPH9iEmy5WjSyLoWIl/rSWH+lpuD7uMBXchw8ntm9K2
	0PQUIafwL+ubrShsQHo7wBRhbOtVmwusx2nW
X-Received: by 2002:a05:600d:8:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bdcf8ab6b1mr366339925e9.18.1798814552472;
        Fri, 01 Jan 2027 06:42:32 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm1056935045e9.9.2027.01.01.06.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:42:32 -0800 (PST)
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
Subject: [PATCH v3 1/2] Drivers: hv: hv_balloon: validate the length of unballoon requests
Date: Fri,  1 Jan 2027 14:42:21 +0000
Message-ID: <20270101144222.2342427-2-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270101144222.2342427-1-tristmd@gmail.com>
References: <20270101144222.2342427-1-tristmd@gmail.com>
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
then, so that the last message does not confirm the transaction.

Fixes: 9aa8b50b2b3d ("Drivers: hv: Add Hyper-V balloon driver")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v3:
- Do not confirm an unballoon transaction when any of its messages was
  rejected, and not only the last one.

Changes in v2:
- Split out of the v1 patch.
- Bound range_count by the received length and not by
  sizeof(recv_buffer), and reject a packet that is shorter than the
  fixed part of the request.
- Keep range_count unsigned and ratelimit the warnings.

 drivers/hv/hv_balloon.c | 46 ++++++++++++++++++++++++++++++++++++-----
 1 file changed, 41 insertions(+), 5 deletions(-)

diff --git a/drivers/hv/hv_balloon.c b/drivers/hv/hv_balloon.c
index 39c1b793a8934..4caf456f45c42 100644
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
@@ -1340,14 +1346,32 @@ static void balloon_up(struct work_struct *dummy)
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
 
+	if (recvlen < sizeof(*req)) {
+		pr_warn_ratelimited("Unballoon request too short: %u bytes\n",
+				    recvlen);
+		dm->unballoon_failed = true;
+		return;
+	}
+
+	dm->state = DM_BALLOON_DOWN;
+
+	/* The range array ends where the received packet ends. */
+	range_count = req->range_count;
+	if (range_count > (recvlen - sizeof(*req)) / sizeof(*range_array)) {
+		pr_warn_ratelimited("Unballoon request with %u ranges in %u bytes\n",
+				    range_count, recvlen);
+		dm->unballoon_failed = true;
+		range_count = 0;
+	}
+
 	for (i = 0; i < range_count; i++) {
 		free_balloon_pages(dm, &range_array[i]);
 		complete(&dm_device.config_event);
@@ -1359,6 +1383,16 @@ static void balloon_down(struct hv_dynmem_device *dm,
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
@@ -1517,9 +1551,9 @@ static void balloon_onchannelcallback(void *context)
 				break;
 			}
 
-			dm->state = DM_BALLOON_DOWN;
 			balloon_down(dm,
-				     (struct dm_unballoon_request *)recv_buffer);
+				     (struct dm_unballoon_request *)recv_buffer,
+				     recvlen);
 			break;
 
 		case DM_MEM_HOT_ADD_REQUEST:
@@ -1720,6 +1754,8 @@ static int balloon_connect_vsp(struct hv_device *dev)
 	 */
 	dev->channel->max_pkt_size = HV_HYP_PAGE_SIZE * 2;
 
+	dm_device.unballoon_failed = false;
+
 	ret = vmbus_open(dev->channel, dm_ring_size, dm_ring_size, NULL, 0,
 			 balloon_onchannelcallback, dev);
 	if (ret)
-- 
2.47.3

