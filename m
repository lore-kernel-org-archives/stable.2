Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526831;
	b=gdhv5PSOItKirxaY6mPQGIUKp+kyTxXWD88CLOgijyWwQCbVa+lChMbH4axKIRS0a+Fs
	 QqsLlQcNwG/GBiB7qAhNYsgDVI3j2vzjqrX2hCIai2BP6xIbs7iM8m+C+T8tSHoZGDdzD
	 ZuVky0QEYhgAj/v4xLDsvkrzqeWPOlY3X37ilawOIpLOQvlWH7CodDoyB/xnKT36Ysk5f
	 2IkKM1llOCR8x00lDAYIp1Zf5ifcCeic6vtfmIUdij1g40C6byJaMYSJj4pEKyDwg9N8d
	 t4Doa7nET3HVhXO1aHNtlK2PqFQsWinCrrIULA1QULwfZv/sMSeOzKvOQS/52rqCh0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UNaJvQTdTD7Uz6J463oe5+UfmoUnJhzoCz+SZGgPlvA=;
	b=JJAG/TracyJhPbKZrj8vJIJTFbFqUlAbY3Xbf0bWS8Yr9bSozPNy5GoofCEatxeon30i
	 FzM7vKJuCAY49GkFycLawkCVFBLkM7F9VhTCAS4vy4rwr8Ry4z6jaLklx1NmQJQVBx43S
	 CEftg++Uc5JUBDnDfedogWsquRsa6vpyi7uSkFGfy5mf5IQczquIATZ37KBxzM3EYSXz0
	 836n8Hj96QxTE7pvtJ+ED/R17kuh2gRtFKNqgq6DwFooAdWjkvlSQXlrPDrWdH8ForcUL
	 rdzUPi6WosOXKP0URrS53JW3twQxvbLE8H5QymQHqo8laNdaUHddr0tBu17bHE5Uctg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ifsiW2mU;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF02606EDF6
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CF02606EDF6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ifsiW2mU
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so930277f8f.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526829; x=1798131629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UNaJvQTdTD7Uz6J463oe5+UfmoUnJhzoCz+SZGgPlvA=;
        b=ifsiW2mUVfQjqS7LiFs4SuwuduMpzsZ6WOmOYlauBkwSCRG2q1DFYz8Akqs6JvR8MQ
         w3rAKVsEil9RWI0KEQfi5eoyX3td6u22jUoCzMRCPNzc0grigbohj7oRlMZtPXmFWkmQ
         nISZLfVpT1ZCwWUiEHONsG9hIHBdT6Rn6QxwtxBg4iRONE2Huysl+oZomBt9bu7JrPZk
         qSwGg4s/72vJxkdq2ykkBOpVkEFBADsA0ymaIHUnTqD4zdphhD9Tm2KHsOIFrr40tJyb
         rPceiSCYyl84UxhBR+UYMNpGTK0LPGdybNBtSaqNRlJ/BPz7LR7ZfWTkVcwcDuyzTlu/
         FwjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526829; x=1798131629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UNaJvQTdTD7Uz6J463oe5+UfmoUnJhzoCz+SZGgPlvA=;
        b=1OV57NpJuknV5E0U6j88PmDEWFcp1KVQrPyIAf5yotGptKGDQ8sEHw+85SMXu8X3D4
         gT3xSdOt+I7rGyatnxV98ImyNCwEV+ZxpCHRbNnuQ1GqinuOP6Qh/XQbSBILISwpyXuv
         l2p5z/cuwE8aN12nZfCknCMiTqyqfSVOvWDYpvwLpaAuY9jhNKj95VzI1MdFdnz3/wFo
         cB48+yNkZBz7aMHAlf/K4mhBXBTjENlJxrJ9M1tqZTAF78aAUUaVXuYgcHaGgERMea7q
         QUgl3scOamVZEG/KMdYo8df8C3bW5mXHvcJNXanuUG4Dhvp3Ei4S3VJNYfvf80Wyd4BE
         B/2g==
X-Forwarded-Encrypted: i=1; AL+hErF8+6BThq2n3Ox0+rfxW9zoirLooU2vB6hjMDfYKChn4Y5ceafDt2Y0IlMfuWnSjlMwvBBQ4io=@vger.kernel.org
X-Gm-Message-State: AB4q+uGggCxBJDc7zovoaMSYdgDKiwvf/u6W+k5F5AOxjkRWOy0lai2c
	ON+hbGP231pArxkVghWAJfuAw2oi5JzUAyiY4UDvGZS5oDw6s7NOR+2MKKnf3dKGG0k=
X-Gm-Gg: AZFdTZc0d7SOiK5v2ug8IrkjZUwpen1T6SJnpOmckxjUhHxT1FAPT1dEmKdbcbUJnXm
	8Jr2DbusE3UAznjyNsjvZ8oc4o+9bn4UutiHRpgZHuRjkFUQZFGjsvuccgIC91ZXm6I3vvP4sfC
	cXum+BPyEhzyYKDN47x2idp/s7ZWWNH02+ef8TUjPXP29QLcQc9UvRXxGujOWRDM4+amrQSrgP3
	vpJ8YXm3SkhzRwuYVgVLIUlJccea1Syfp86HEN4A7IxsTsf+GOJTt0VizHTnCKwOp/ZwLfegwk5
	AYw+SPVOTZJfonrKVFrpN2akywQ6+Xc1dPHNdXisWx+KKU3m1bUwpPlSuJl/ZJODBwo3clLqtrh
	DC809LgS5sWhsUFbNQ6ObD7GE5rXaipucUWefFZmxoxhrMkldInkwSHrEE5zOwP5AnabicGcIjt
	M87ZqKCeZTmU6NQHNhzAITQunHkoGiOnARWvXSwyGin1Qzl2kUxSeqDFXOkxKndQgvslTU8e9RH
	DCG7a7dEFgA9h9jSIZS0zUbuCEPjJCgZP9r034K8h/bpnnXUN3FIPtwWQPOJ5gEN09AyPSOJHG2
	P81viLImJOo+zbqV4p0kD9yR0ZwHHHgstKzJk6MLyeOXp3xIbvFfLC91jETsTasGljcOLBEerTE
	/l6KSbAcMtmIaUq5vqaS5+lhiGe0xvvk6ovI/1G+kJYEKumx6RkFIDCHU3GDIhfX1AkmWLiFs
X-Received: by 2002:a05:600c:4193:b0:4bd:8462:77e6 with SMTP id 5b1f17b1804b1-4bd98febcedmr56995845e9.6.1797526829577;
        Thu, 17 Dec 2026 09:00:29 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:29 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 31/43] ceph: fail the requests of sessions that are torn down
Date: Thu, 17 Dec 2026 17:59:43 +0100
Message-ID: <20261217165956.2732454-32-max.kellermann@ionos.com>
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

When ceph_mdsc_close_sessions() stops waiting and tears down the
remaining sessions, it removes their caps but leaves their requests
alone.  Unlike after a CLOSE reply, nothing resends or fails them, and
with the connection closed, no reply arrives, so the callers wait
forever unless the request has a timeout.  Since commit a68e564adcaa
("ceph: blocklist the kclient when receiving corrupted snap trace"),
this also happens while the filesystem is in use.

Do what handle_session() does for a CLOSE reply: clean up the
session's requests, then wake and kick them, so they are resent or,
with the client fenced, fail with -EIO.  Wake the requests waiting
for an MDS map as well, like ceph_mdsc_force_umount() does, as they
have no session.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index c9b368f3e3a2..84dc0bc8d6f4 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -7126,12 +7126,18 @@ void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc)
 			__unregister_session(mdsc, session);
 			mutex_unlock(&mdsc->mutex);
 			mutex_lock(&session->s_mutex);
+			cleanup_session_requests(mdsc, session);
 			remove_session_caps(session);
 			mutex_unlock(&session->s_mutex);
-			ceph_put_mds_session(session);
 			mutex_lock(&mdsc->mutex);
+			/* like for a CLOSE reply */
+			__wake_requests(mdsc, &session->s_waiting);
+			kick_requests(mdsc, i);
+			ceph_put_mds_session(session);
 		}
 	}
+	/* these have no session */
+	__wake_requests(mdsc, &mdsc->waiting_for_map);
 	WARN_ON(!list_empty(&mdsc->cap_delay_list));
 	WARN_ON(!list_empty(&mdsc->cap_idle_delay_list));
 	mutex_unlock(&mdsc->mutex);
-- 
2.53.0

