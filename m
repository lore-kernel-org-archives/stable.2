Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702291;
	b=penfd1lV2MQmbRa0GWag8ew4MjIbPNXKdtMUyXMgNMbaK3U5QDiTXAfpjGdKVmVYoek/
	 FKVmZCw1I3MVDQ0CPoaUD9eGcTMLUx8itYVUwnfKYUSiQ5QKJhDX7Ijeh10n88GQtZmHF
	 KVb6OfM8mCbRvhPxuQALLZgdCISpKWPVV5TbSvFhNBqfZpJUmyBI2v7UZkuwlMPeDFaMz
	 ylQCEatLtYNdFaX/THGeAD+2cYaUj/Pu+ltS68HtDDkN2YjaRF47Hq5ueS3kDCeNLMmcC
	 7Yeqwyh6ShYEp8jhOPt6S0zORqL1XR81FMY95kfCB9rTD6mF67FqPUblSPXoH3zmU6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hz4AaG5ZJXibaI4oTaJeK42bXabvUVRwDVY25NpYS10=;
	b=FLQl9OmvbjxbhEbht6PbdfJ0NUoTDPVc6Un1bPah1t922D7fuWpScgK6M8yabM4TaDf8
	 PfXqhj3Bs4l6kt677aObj98bPRDdPZAAStiCMLb50xMdtKEFNIuAVfYrMRq/sACyw2qPZ
	 rv0UTnrA3/Kqwws1wrhJriSYx7y0nSYN6DzV5dC8DokRWzN87uilpDVAsMS66Jyz58mL7
	 kQSbJdtnCdU1nzDBpbejAAr3eqVVtizAbplfVamppYeaeCOf7Kh1y9W7xZeiEapjzlKWk
	 kyfjluMbDBxm+WlrVlut16QPHZvw7J1cm4Ag6cFSuPz8AbtqUvbdmwYwxb4af4AtBeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DN28ZViS;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9659F606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 17:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9659F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DN28ZViS
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3beff02dd07so1731641fa.3
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 09:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702289; x=1798307089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hz4AaG5ZJXibaI4oTaJeK42bXabvUVRwDVY25NpYS10=;
        b=DN28ZViSP8QXJwKV9aF0sCH1EQ5vFcIY8yQulYrCgG7Mqkj+yqbDnPN42cOnXrn+l6
         lQZfLQwSK9debwGCtX+3APWY2Emzg/idB5/aDpjG5OlJPUQLk2/Bvc03PXXl8ajsz6sk
         e6cWotCOhNLoPb9SvFyPOTdzIPvmL6npcjlA2PBm8XS8UwVjMd1JJ7nBMhLNsJbekozx
         jS56kuZgDiT3+q8Y3gw0thJJ/LgG0IbPPceX7/b15hk3Z36Zw7hfDZT54NzGuHQjRHVI
         I4Eh3Y5/anlILDCVB7NsbookGHwUAKyVs+ppDo935/gm5RnifdLhnW50ttgWkg5CcWOo
         SwIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702289; x=1798307089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hz4AaG5ZJXibaI4oTaJeK42bXabvUVRwDVY25NpYS10=;
        b=EtdQNgxrS9nEyqTbnPw1CuvEP2LqicaiGlm5vk6pVlotyp1HTdSTq2XVio82Y34k7/
         z+oWOgqspxL61D9HMr72z9Cq5Hrm9uS6qw2CnBhKqTEEqPEq2SNeOQW/KE3YaK9fRbHN
         6Vw82vYX4TOQJM6iHOcY1L2V9YOTgzAZ3aEhqz/VaBvLsCSnsHwPFzRjD+wbhwPBHDyl
         bQMv/ZkgFFWV2s2zKMId4tJoAA6eSmim8V5T4IykoL0Yc+/Xtbi5MohPpTPV6ofuDGpP
         9fFPnZuv9Mgr+2hrkGcIbJhhiPuWdhgyA34c3cpNYZtQ6KsMFthJc/6/AyHbBcyGCrVy
         pEaQ==
X-Forwarded-Encrypted: i=1; AL+hErHmpcNh8NsDw2Uhg3EXq0y2TbmaReDCnURvVW7s3w2/kKvuXYAUgMFVmZSgpWuyG4uHKMFXqkw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH35rdjjvQj3ckIDq8FE3zru8ZmO6HPZ0LyrZNvL7uQvyn73Bkk
	/WluXAWb15wf/R85ivDiMJY83cJvqHZ/by5pHtjQs/Oz3FiMY0HfK9YI
X-Gm-Gg: AZFdTZd5SzrjG5WztpLICJUfgrBxreDrh01VZ03df0JHQy7Cz0+Xpt4t88T/4g/SizX
	wMC/01eNdDianNpaRp3AMoBr7ZorrdgInEHd39b71LqyF9OHcl/f33jwoZyV5p6jznXLnIUqc6r
	6U8aHRVRH+GrJ20RMmmLQ6IAbuMaZP11YSnHdsStLOhbhXR7pjrSHGUodlDcHWiaHO48y+6rFRK
	hPf5kUioIg52Cdekbctp0Jkyz1DCU2TiX4LfEWfCRfWoD0q1KLLcIOCMSwCuzEMu8CxmEvP+RjN
	25WlC1uy9v/rrXyWNFTFz8mxKZzlfAbQ7WgXH44+NXm6u8kjWwImHtJXiOnZmY+hBV0mHNGQCVN
	NhLW3q7Qx+taTGrAEO1FgKAVy5QmL207JdnL4vZ/eiH2sAe3L5ECcu2Jw95Opzw4/rRA8GiCP2l
	5OtoywF22n4Gd2IDeHOT2R+VllOXD6IZhbpJ2+cjaTdJdFwlzjq43+Cr4rKFF7JqA1rITwyt0yP
	wxiHT/3WVYG2kkptGoOJlWZPu8fR1qh7iMDHY8MCtp1CVL7Ip75hYSFfdUi6NfVrxBiUBxWFJWZ
	Lxat6kYXv8bWd3qZ6LFfcViAJPneT0GYwoj9/7P2w37x61Y=
X-Received: by 2002:a05:651c:a0c2:20b0:3b0:cab:5379 with SMTP id 38308e7fff4ca-3be733d1090mr2897071fa.17.1797702288449;
        Sat, 19 Dec 2026 09:44:48 -0800 (PST)
Received: from linux.. ([37.152.182.117])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b753c28sm6340071fa.28.2026.12.19.09.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:44:48 -0800 (PST)
From: Ali Doosti <01alidoosti@gmail.com>
To: idryomov@gmail.com,
	dongsheng.yang@linux.dev
Cc: ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	stable@vger.kernel.org,
	Ali Doosti <01alidoosti@gmail.com>
Subject: [PATCH 1/2] rbd: validate NotifyMessage before decoding notify_op and client id
Date: Sat, 19 Dec 2026 17:40:31 +0000
Message-Id: <20261219174032.61962-2-01alidoosti@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219174032.61962-1-01alidoosti@gmail.com>
References: <20261219174032.61962-1-01alidoosti@gmail.com>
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

rbd_watch_cb() starts decoding the notify payload with
ceph_start_decoding() and then reads the notify op, as well as the
16-byte client id for v2+ messages in rbd_handle_acquired_lock(),
rbd_handle_released_lock() and rbd_handle_request_lock(), without
consulting struct_len.

ceph_start_decoding() guarantees only that struct_len bytes are
available, so a truncated NotifyMessage -- say a 6-byte payload with
struct_len set to 0 -- makes rbd_watch_cb() read up to 4 bytes and
the lock notify handlers up to 16 bytes past the end of the validated
data.  When the payload happens to end at the end of the message
front, this is a read past the front allocation.

Check struct_len before decoding, as the other ceph_start_decoding()
users already do.

Fixes: ed95b21a4b0a ("rbd: support for exclusive-lock feature")
Cc: stable@vger.kernel.org
Signed-off-by: Ali Doosti <01alidoosti@gmail.com>
---
 drivers/block/rbd.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/block/rbd.c b/drivers/block/rbd.c
index 54892ea50548..5c0be4eb9e78 100644
--- a/drivers/block/rbd.c
+++ b/drivers/block/rbd.c
@@ -4440,6 +4440,18 @@ static void rbd_watch_cb(void *arg, u64 notify_id, u64 cookie,
 			return;
 		}
 
+		/*
+		 * struct_v 1 carries just the notify op, while struct_v 2+
+		 * also carries the client id.
+		 */
+		if (len < sizeof(notify_op) ||
+		    (struct_v >= 2 &&
+		     len < sizeof(notify_op) + 2 * sizeof(u64))) {
+			rbd_warn(rbd_dev, "malformed NotifyMessage: v%u len %u",
+				 struct_v, len);
+			return;
+		}
+
 		notify_op = ceph_decode_32(&p);
 	} else {
 		/* legacy notification for header updates */
-- 
2.34.1

