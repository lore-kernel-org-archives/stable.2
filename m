Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526807;
	b=Hu3OQUABR2UMYxR9nTkrhdaVSg/+yYY3rwynxVq58LwcHJUieZmtC1MX05vilPloBGqf
	 E8DqTHSq82gJ4zOHLbC3gkaqFrVhi28YiJWO44fmvAP80UOKxdFdRLsgYYfipC0K/8Hpu
	 6mpBHZAgBJbs+UgYxd8Q0QAkSoOgrZgQJhf3UQcW68r/KQhU7SeTb/ZkTxcbR32IohUg9
	 X9ydca3H394uS7IkLzwBlymJWBXHoqJCEfOp8VEE0cDaFmqeTvgTWWzaf04imZbsNqC6G
	 2/snHhtxBbXMt8gfLuzmTeN27Ua1FhUBP1ppUHUINbSH1m6JSy6b2+aIexeWEXnGvkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CMnf8N5gyug4Jk19inX5mIh7AT0qarNEPJUAtPtmgYc=;
	b=1eNFtTjW4PFyFTLdHB1qtDcZ9avtZutkFL8pjYmLHPD5MUOiLjMCE6XkFYYxedQ/oHTp
	 G/Y5lZA2Fuu+R4Ba9EL1VDxUwI5oepnfBvQCUW85G2j5ESjv/uVOfZzrMUy20a5SCgFxS
	 XYsKSiZOy7zLct/fpwquBRhSxtDlJDCr8+Iha/F2bU72bhjsgPSbyiQQRCOw/3rQqe2Ay
	 zjxUByfUlQtslZcALfjPGSzeSXqAFrTHlZJ8o0UWFZ/xo64Tl1ZD6Xmp5l07TA6gy0c7p
	 8LqCQ3XQTjBoMi+DZTZUmyBoZFT7ASB+twsehqzPcf9dCeidKy1h9hb5lNpHYnuR5oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=R+7pposs;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B32606A33D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B32606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=R+7pposs
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so554687f8f.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526805; x=1798131605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CMnf8N5gyug4Jk19inX5mIh7AT0qarNEPJUAtPtmgYc=;
        b=R+7ppossfgcToJcbPXdhY8NoDJRYbh2aDC+uTABoDPiIFyvrQBIb9bqiH5BAXyTzJx
         1Vge51+EW9+tHQ348gOKNcB3UwXvVroFHz1DVUM63tdruO+TU6jdHojhXb3lfn9hGwsx
         QedxgKMlFIFTHbJJRDnBK/FSO+q7bwJ93I00d98I2swoHCXzn+hHXyEOlOU0YMc4oH50
         3wIbe0i11fpvtfxG5BV+XjvmjRnHvPlEI4XJYva+/hz0ymUX53xUOOyhpTwcbRuiUtX9
         uwC2SJxTWApnL3oX30AEbaimqi5gvEU6n613q0smU52pMbUP69jWb9yyOKx6eFjIdkhY
         jQEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526805; x=1798131605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CMnf8N5gyug4Jk19inX5mIh7AT0qarNEPJUAtPtmgYc=;
        b=FU7hr6g6rf0Z2qvSk0F9lwZg/cPvrouf6qE2khApZJzvf7mC7vEBks+xob2cVRNAul
         BMOj53RZPAoo6gwI3oaWENGybz3lYEBwKIqcQZzICHhoOw9SkzsQORNEUjYLr4PNX89D
         LiYiTJ1iaMBBGErbZ9FSlQUTHauH4PNfOFypCi5a5s+B+uCnu1yPswQkeMVU0USYya4l
         FTxUbhIo0u0fGXNjNjSgJN1QEzwq3R7rug994nfrLMFmIsj/141REdSgRp3YZrqabp4y
         8UujFTr2nNWkG0dZVPR84yxRbmqkuCcc3n80q3AQZ5wnkhitFgxXDhEvo81NhNvII7WQ
         21rg==
X-Forwarded-Encrypted: i=1; AL+hErH4T3IjT2dQXw8fUaO8K7YcD/ySWiCm1u+H4VyLHCo67sw4PvgwC8pH9jdzy42zfp7emX6tfw0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ1Ec6jRgs3FOJ9b8/Gqp9dpejwL4lSUagkFsKtGLr0L4vcjM8
	rTjfecs4X7Mb/GOoOPCD0ud4qLWVTQeAOIxkZ48yxqSmvrwFgEcGMl5fuE9M4edUglU=
X-Gm-Gg: AZFdTZe0JDE7MOLEdDwockRmWa8bWUBtGbOp8eFdrS4wPQbXdLnA7UKXJWgtRRTe30g
	QuOQgZwcSrEjVMm6AKTxwPA5zESLFGCt+gEY4Aq4Vc/BcOBht8j6yi5MJEH1d/l8TxhJF3bGQBh
	ijH9Wa8U08ou6BE1uHdPIf1gRnbatolO4zAioydmpUObcTpu2Bf/5k6WvemAoVOuDIqxlTTchCq
	cKAVq7Bk0i6Dr5CtJ0Zo8G/XHur+Jm2FAjYSuV9xvYpitIkWsyyf4GETnYGzYb9hA3NNVAdb3jh
	zvMg35jjszVxwNPGUSsrcT/RHk8n71Gkznu1RZzDMsRmksE44p2jOahhUNnLTnTQuppqmKXGTf+
	IQ9rwdjU8ABmjDpmiuTaDHb6BP4dLtJeMqxKpQ6vTOdtZgAUCxdFuWp/IjWAFhljfEid9R0V1cq
	iQ4IF8BJmBDDEg5FusVlLuQguQKtzZ2Ws5Yr12GiIuS8SM3/8BXwm5zLyd4GiVnX/q/Yf5fEWko
	ym87slcQkXRvoPZ7OG6rGcqHZ8cZGe1W51sSEnnNKSwnTUjSlM8bl40Pai/u0DdP4ZVakrAWa2j
	wKNdJQ6hATey3DTFW7JyXud1ijMImWugW9DzaPbzergFaZX1bLY2H26V1EShWUZpEnzK8i0xBKy
	NU+3wodZIuA2iHzTQdMCfqLPhAaOP6Sh5hB3wMZyy6Qsfz3K6IKU=
X-Received: by 2002:a05:600c:3492:b0:4bd:9727:14a3 with SMTP id 5b1f17b1804b1-4bd9e0bb97cmr40290685e9.15.1797526804517;
        Thu, 17 Dec 2026 09:00:04 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:04 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 02/43] ceph: don't unregister a closed session twice
Date: Thu, 17 Dec 2026 17:59:14 +0100
Message-ID: <20261217165956.2732454-3-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

mds_dispatch() checks that the session is registered before calling
handle_session(), but drops mdsc->mutex in between.  If
ceph_mdsc_close_sessions() tears the session down meanwhile, a CLOSE
reply unregisters it a second time and triggers the BUG_ON() in
__unregister_session().

Check the registration again under mdsc->mutex, and drop the CLOSE
reply if the session is gone: handling it would reset and kick the
requests of its MDS rank, which may belong to a new session by then.

Fixes: 2600d2dd5085 ("ceph: drop messages on unregistered mds sessions; cleanup")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 1e704151c675..63cfdc9a9846 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4689,6 +4689,11 @@ static void handle_session(struct ceph_mds_session *session,
 			ceph_metric_bind_session(mdsc, session);
 	}
 	if (op == CEPH_SESSION_CLOSE) {
+		/* ceph_mdsc_close_sessions() may have torn it down */
+		if (__verify_registered_session(mdsc, session) < 0) {
+			mutex_unlock(&mdsc->mutex);
+			return;
+		}
 		ceph_get_mds_session(session);
 		__unregister_session(mdsc, session);
 	}
-- 
2.53.0

