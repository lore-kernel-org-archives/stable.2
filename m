Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604595;
	b=Ueu3+4GJH1Pmlv8Xo47k53KonnvQWvWJSiaRFV4lyORAH8wsfKb8YNmTXTK5s4qgfXzO
	 ibo8Wv/FEHOVFOXsiG5YVJO/mtg/Lk9sbSlG7u4pZCX/U2r7Zh5GAsKLS30NjN8O0GLId
	 HYUYBRyfFhxmhFcn7qEtOO3IgFYOLLGCQun310H5RSKVVEinsaz4+pBXNzHAcLoeG2yZK
	 bxAvB8+g/lUFGvHVhdPstwdFT19iy/55hpd9f+YMZHQmofM1cQKpE4ghUKvOwNrm6RhwS
	 BOkE4M0wB4mTMUvDMK3OUW4URJ/l7aTqAJ4CkhuV61EWehpY37m7+3QWDF5/WoYvw2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xeCdzZWf8oFNnFs8o8l6cyhu2LptNrm/tzZ2BsJgv/s=;
	b=Ub3VOwJX7bxjTdMznC2VcUqp/DvClqUt/MvDYmHkZRi2n1M8U09Akj9VBALfA32hZpYT
	 qecItK7fCaPRVJVyULrFbEhK3l6k5+VPGNyr7QQZXkz1B2lWea3YFpq7K1jbG52L0SxMS
	 r/47YJtjQvArg7EslGYi2jK4v958XdzKLXtbBu3h4RskQhmYnpoG2wmtD02MeN5iyDIP6
	 CPiV6clUrImk51Fg7FQ3PyJ/pi/w39DtkTAR//jP/x0lME5y7KpFMa/jvsNBGttv+7YP9
	 5Hb26NCU0q3S0xzlbCi4D49OEOjQFT8paJdulBjo1j85RdjV/195jDWOjDu0H663d4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prHZphVT;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3BA606A32E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 14:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A3BA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prHZphVT
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so3051769c88.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 06:36:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604594; x=1798209394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xeCdzZWf8oFNnFs8o8l6cyhu2LptNrm/tzZ2BsJgv/s=;
        b=prHZphVT0ng2NYPVrJPmc/IUHP8T1/uW6ARZkAy7Blw+wbSgMVzhalHtqSqYMBBYKO
         NBdQ42ALYOYecPSPJQYLJW1BVMGdJgTDWDd6zwFRXfWYs0o4b0/2+egVa1XV4cgBvjrU
         oM4jw0MQkTTJG4SzccWc2X/jxn9LSwPRnDPxJk+42dz5WoyTYiBBXtMh9g2p+NrdJyp5
         +6XBMYnz+adelMW7Q84oEPnlKx2Yu9lvcq60J54ziJVv6ahURts87sMNWoRuSjPT14Hn
         kxBSqO3h45vJ28VfjZcAj/zn9TS658zipmrORcs+BFinGZFkOtinMS9CKDDn4c0YJjgi
         jjvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604594; x=1798209394;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xeCdzZWf8oFNnFs8o8l6cyhu2LptNrm/tzZ2BsJgv/s=;
        b=X1bZc/DyUDOHlopOBQJTdd0JfATwcGY/QB68lXymTtWmovIPveBMgedtsSexCRjHyt
         QvNcCxr+8JMRjl/AgxucRXhMkUoMy3rK7ZZKvTZRz+c04s2TPs2D43TU7n4CBe7F6Sbu
         Si1YSS0zgiq+g3H9wchICVbgjKLTBrbij9SzwQTaK5VBENo3AfNGpLKoLfRVfep2CuLh
         S01/kwxLI+hSmEdRP/FdXq7172NF4ePOdc5BTP+MtNkGTEChty1D2FoezcoB6/ElNssd
         k6AitgAYdqZrNDCd8FHF71s6nREDRB9s0LERpD/c2JasFQOPvIsB672Q8ianSgpyN86H
         lFuQ==
X-Forwarded-Encrypted: i=1; AL+hErGBII/MiTovx+X4UOQGeJVvX3Qf25jMlDp4cYO0JHGA/5ELRbloemZ1UToMWQlhVI2WzWQwNnc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0O8eXFpov4kLMxSUe6+DhlyJehgeRu3AQRNFq+oT1+XsDhW2w
	3kMNHyVwKa5wGKkabU3tn1z6HFyuWPrV7fCrbr8XUgX1OneQ/XsC580S
X-Gm-Gg: AZFdTZfdiX1HQwJRFA0BFvqwikbCM2BWwcvSKO0sVaM8WX+3U/Clx5P/OQx5eYpC4bQ
	eEe+ZVZSeY8SzfKkPk+DwCEign/qerIy8w0Q0tzNj90SUyG9/KJb4/f6zJzcb1l9nRAdeBZuSBl
	oLDMCjiZwL9lrgmNV99jJflJpdGfJzIq7T2hr6EBlNx1bHcRDO8miA7tRTwCLzsZQ9qMuqEx6zL
	BfbNZTX1HkwZt8RdahoShGyNGHu8milX0A0vXVy99nEp4j5h+i+RGK/lQhnOmGutSUwYmmoGYb4
	UsxHQD0t+08ZCNNXYmIlxG6TB7KUwo7LgByu5jgGZjmLGDCM+6ZP6yIsQeQkLeAY3+chEBAyW6J
	S/AFngvV/cvN4Yb5jsgclDb/rVxBVqw8egI6XzKZKwMWgMUoP2jK06ry1/4dCpLd04d3l7vBdUy
	g89vvx/QEdNF4HhN/jcnrdpHpxmbN15aoakYrzqWRfYWSkA34NMkWkmCXmYWb9hIP2Odzg868iU
	GdfpaXYsguTA9du3YY2B7Rue+AQHH2s1tL6yFqI2Qw4ujvDvWWDuDBDMe8fKz60n04R2jFJsUxS
	8Cx/F8PR5x0fM09fkTfrrrSz2lUkEfKGi8cGZOnFSJ2/JwVsArz/sZ2FFYhhuJ6rGJmN8K2E
X-Received: by 2002:a05:701a:cc5c:10b0:1b6:aa23:a352 with SMTP id a92af1059eb24-1be94258208mr2165351c88.3.1797604594237;
        Fri, 18 Dec 2026 06:36:34 -0800 (PST)
Received: from LAPTOP-D7M84332.localdomain ([104.28.223.141])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841dd718sm27251171c88.14.2026.12.18.06.36.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:36:33 -0800 (PST)
From: Prapti Patra <prpatra1782@gmail.com>
To: mchehab@kernel.org,
	linux-media@vger.kernel.org
Cc: obi@linuxtv.org,
	rwarwatkar@gmail.com,
	Prapti Patra <prpatra1782@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] media: dvb-core: dmxdev: release started TS feeds when PES filter start fails
Date: Fri, 18 Dec 2026 14:36:03 +0000
Message-ID: <20261218143603.95763-1-prpatra1782@gmail.com>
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

dvb_dmxdev_filter_start() starts one TS feed per PID of a PES filter.
If starting one of them fails, it calls dvb_dmxdev_filter_stop() to undo
the feeds that were already started. That call does nothing, because
dvb_dmxdev_filter_stop() returns early unless the filter is in
DMXDEV_STATE_GO, and the filter is only moved to that state after all
feeds have started.

The feeds started before the failing one are therefore left allocated
and filtering in the demux. Closing the file does not release them
either, as dvb_demux_release() also goes through
dvb_dmxdev_filter_stop() while the filter is still in
DMXDEV_STATE_SET. dvb_dmxdev_filter_reset() then frees the dmxdev_feed
entries, so the demux feeds are lost until the driver is unloaded.

If the leaked feed is a decoder feed, it also keeps its
demux->pesfilter[] slot. Every later attempt to start a filter with that
pes_type on the adapter then fails with -EINVAL. This can be triggered
from userspace with a single PES filter: set output DMX_OUT_TSDEMUX_TAP
and pes_type DMX_PES_VIDEO0, add a second PID with DMX_ADD_PID, and call
DMX_START. The second feed fails because the first one already holds
pesfilter[DMX_PES_VIDEO0], and the first one is leaked.

On failure, stop and release only the feeds that were started before the
failing one, walking back from it with
list_for_each_entry_continue_reverse(). dvb_dmxdev_start_feed() has
already released the demux feed of the failing entry itself.

Tested in QEMU (virtme-ng) with the vidtv test driver, using a small
program that does the sequence above and then tries to start a fresh
single-PID DMX_PES_VIDEO0 filter. Without this patch the fresh filter
fails with -EINVAL every time; with it, it starts normally.

Fixes: 1cb662a31449 ("V4L/DVB (12275): Add two new ioctls: DMX_ADD_PID and DMX_REMOVE_PID")
Cc: stable@vger.kernel.org
Signed-off-by: Prapti Patra <prpatra1782@gmail.com>
---
 drivers/media/dvb-core/dmxdev.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/media/dvb-core/dmxdev.c b/drivers/media/dvb-core/dmxdev.c
index 6a825d9bae43..bc2406b7c979 100644
--- a/drivers/media/dvb-core/dmxdev.c
+++ b/drivers/media/dvb-core/dmxdev.c
@@ -767,10 +767,8 @@ static int dvb_dmxdev_filter_start(struct dmxdev_filter *filter)
 	case DMXDEV_TYPE_PES:
 		list_for_each_entry(feed, &filter->feed.ts, next) {
 			ret = dvb_dmxdev_start_feed(dmxdev, filter, feed);
-			if (ret < 0) {
-				dvb_dmxdev_filter_stop(filter);
-				return ret;
-			}
+			if (ret < 0)
+				goto err_unwind_ts;
 		}
 		break;
 	default:
@@ -779,6 +777,20 @@ static int dvb_dmxdev_filter_start(struct dmxdev_filter *filter)
 
 	dvb_dmxdev_filter_state_set(filter, DMXDEV_STATE_GO);
 	return 0;
+
+err_unwind_ts:
+	/*
+	 * dvb_dmxdev_filter_stop() can't be used here: the filter is not in
+	 * DMXDEV_STATE_GO yet, so it would return without doing anything.
+	 * Stop and release the feeds that were started before the failing
+	 * one; dvb_dmxdev_start_feed() has already released that one.
+	 */
+	list_for_each_entry_continue_reverse(feed, &filter->feed.ts, next) {
+		feed->ts->stop_filtering(feed->ts);
+		dmxdev->demux->release_ts_feed(dmxdev->demux, feed->ts);
+		feed->ts = NULL;
+	}
+	return ret;
 }
 
 static int dvb_demux_open(struct inode *inode, struct file *file)
-- 
2.43.0

