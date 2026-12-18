Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596757;
	b=SYY1fmMeWYtSF5w7I52kN30dIvKK60OObByoU5rswbC3oi3T9SsvfHKngg4/dq+/UtCV
	 I6bVSxxN4xMheM4GYFQ70BF17v8UvqYX9gncHXPsSfCr06NImUWEnJ+Dy4BqMJxzQ5OIX
	 YfEhYclHgsgbjx55jNVyUNgVeWCxZLvDHdWhehMOJ0eZjcqKwl39RzWGMDsTSZnNv3ARn
	 k+R9hSsMpSdLQozwjAFYsyoA/yf5Aq2WsL2Yagnbync9C8yDDz3hSeKqyNW3PSzgUxpC8
	 1TXCZWPTEiCXnTagOVYjjf0Jz5+gdW1duk1Fr3U7RzR/WR67+LnaRlgUJ7Vif2reZCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pwIcOg9HEWkCPrV9j7SMHHjp9q9FnmryOAixRL/YGXo=;
	b=XE1QuKjgbwvJ1dsFure28n7k/iCXAaqm3POgDTkeS9oDSdfpCQc0ej9VYE6KKFSC7P5A
	 x89fzH+NP6SanIlcLWJlzm74RGInDOMqzipC6eoo78JITE/mvz6lJbZP0j5HG+ng1UdEY
	 kp/GqzsBCkjYM6fhnTgjzzkmV8izgr+uXVdYiza/ek2Qg/ba+nhI8roDTRcKzBx/gXDiJ
	 SrwXAb43llSv/9r+OlNsDpR9Hr/FAHKWI65BTZUZ7vfyN8igFWJ/TPhfkvB1+aty/bOis
	 XQz4mtV3tumvzNSSc7fEG667DzTt1JlQ9DBL8a3qy6LfZhPOIspWSbvTaNi+WMPcRtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YaYps5D0;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2C7606EF10
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E2C7606EF10
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YaYps5D0
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1487096f8f.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596756; x=1798201556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pwIcOg9HEWkCPrV9j7SMHHjp9q9FnmryOAixRL/YGXo=;
        b=YaYps5D0lLEmSs35rOsaxOejfeTstKdxp03fExnYF11zaLrIwQIfFKLynB31+edx0Y
         43p2KORzplsgXW9dh+XV6M5/pUNN7RkDUX+Som6CnDTErohgE5is8KUj3CcS3+aaXryz
         J7hMdZm7/NyiNGB/tXIPSTibFKYrmRzrXLz9Yc7ZQBWQ840GVTBeCdaVY2znNX5uCRbB
         20TejAiZNY9XtotdVsid+B4uQVNFwEQrScIesKNzIiPQ+iNNAY7Qd2ubvzyaR/Z4VCyH
         ghbL+tmayAv89yNBP9mKV5RDTLZjsXE0tGIOny0OaoUpmKr9k8uWahNgFKa8bVJ1dsfI
         WVGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596756; x=1798201556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pwIcOg9HEWkCPrV9j7SMHHjp9q9FnmryOAixRL/YGXo=;
        b=0fsu+Ey57BqPuO2864H64ZwQ7Ah/BfImnv5w95MQO+WtNyRXMpW2f76EETW+CKHGTw
         KKrYfDwtiraFHRrFIFm/Fnof5YmXdYMQkiuBVc6fH02h0TjLgvoQJq22LiB8EQtQKahg
         Et4VL5cCr+g2QB1M0fSgtOqeIHxBmG4ejFkW2nOP5ON6AT6vCcSmIB6I69MVKO4amJsF
         eTX2PN8sSwbJ4mmSgudCiy7Skm7dfkMDY/skx7r8Y5/3C0jEIrgg1s1Dfwb8cYKKXWDk
         ef0oHP2Zud/2cFpxspPeDNStTcU7QmmxUCFSVP1p8P5eSYRWwvP9Pc3zVFhbNt1kn1qC
         mE+A==
X-Forwarded-Encrypted: i=1; AL+hErFFNBqcGoK7p+OhawkOwj0NDxeM2iBU/ipjLhwGPdM+vnBwJhthWp3jFVgkoSKeNmKnjUw7gnw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvHbQ4+Cdj0n7tb/BBV3ilPkH5C5A/2Hq5ODRgnN3y7ljlyhkU
	9lPJRQuMjOtoDlqRFy5uxZYreTaLK25H0ur5lhNk5SW0EUyQc2T8sMcJaG99hZK1QLY=
X-Gm-Gg: AZFdTZeNmVKBhDO1ZOVfMvuXKDLp4bFpPQ5BcYP/5PEVaC5r8yXyXvRzmLt1yZYQYff
	84FucUYoxSYBuG6lOuEFSMllT3OqDymFvWLRgHAB3WD7vamf3g+PXyUJbWYgSWds3D5kvh3CIyx
	UnKpAX2/oKuj8yyOOhVoeP6kkhanx/UlqcZ/3Aq2jzf8vIJGdayPjewELyHqIWXyFTzrKvsGpYs
	DBoQLqxOzLLkGySBKpPNsNGwfg4Ef9cSbvC1NuepB9QdHHhJZt4YshCdbB7yAnQpuhUFMosOd8P
	WXQzF5nva0ME7488+1WrOUdOtFN4cXcNFxAlL6Hj4fDm5JG69dtEFjKeGvSfaiO+ntLP4rTM3rf
	bmLc9lxAY6guQd8CXrZFc4slqOT93PbocspZwY9q/FwBXD3slRC0EaxwMNkYH9lMauj7bp+6fAE
	WD7l9b+FcZ1JhUU2dOsDLwTr8EN2Yex4ZccVhTFUSQkaZM5tyjJzX6ScQlO6g3QUAs1Z17On1lC
	7uIzM72noEXfyxgCtqMOJRA3xIsFWetOetwULrTXS/JtS95TfDjXUy3xRsCSnrEFf70jgI9xuhp
	ZriS+PM2y8f4zt9UhHf4oCkxSFaeVYTiJjWr/T9DD2sY2B1kMPMdAsPoXJZaZU4h8eljpx0vD8Q
	3IvWA+iNf/+p9fv2znMrnpdHl3daTZAI01VaaLIXX4iBb/HMe/lFG
X-Received: by 2002:a05:600d:1c:b0:4bd:7f34:689d with SMTP id 5b1f17b1804b1-4bd9e0c085cmr73178345e9.25.1797596755704;
        Fri, 18 Dec 2026 04:25:55 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:55 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 31/51] ceph: take a reference to the session of an async create
Date: Fri, 18 Dec 2026 13:25:05 +0100
Message-ID: <20261218122526.3429257-32-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

ceph_finish_async_create() passes req->r_session to ceph_fill_inode()
without holding mdsc->mutex.  If the request is forwarded meanwhile,
handle_forward() puts that session and __do_request() replaces it, so
the new cap may be added to NULL or to a session that is gone.

Take a reference to the session under mdsc->mutex.  If the request has
none, it failed already; fail the creation then.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 4212d625ef7b..f98350741059 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -687,6 +687,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	struct ceph_string *pool_ns;
 	struct ceph_mds_client *mdsc = ceph_sb_to_mdsc(dir->i_sb);
 	struct ceph_client *cl = mdsc->fsc->client;
+	struct ceph_mds_session *session;
 	struct ceph_vino vino = { .ino = req->r_deleg_ino,
 				  .snap = CEPH_NOSNAP };
 
@@ -744,10 +745,22 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		iinfo.pool_ns_data = pool_ns->str;
 	}
 
-	down_read(&mdsc->snap_rwsem);
-	ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, req->r_session,
-			      req->r_fmode, NULL);
-	up_read(&mdsc->snap_rwsem);
+	/* handle_forward() may replace it */
+	mutex_lock(&mdsc->mutex);
+	session = req->r_session;
+	if (session)
+		ceph_get_mds_session(session);
+	mutex_unlock(&mdsc->mutex);
+
+	if (!session) {
+		/* the request failed meanwhile */
+		ret = -EIO;
+	} else {
+		down_read(&mdsc->snap_rwsem);
+		ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, session,
+				      req->r_fmode, NULL);
+		up_read(&mdsc->snap_rwsem);
+	}
 	if (ret) {
 		doutc(cl, "failed to fill inode: %d\n", ret);
 		ceph_dir_clear_complete(dir);
@@ -783,6 +796,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 
 	/* forwarded meanwhile? */
 	ceph_mdsc_resend_async_create(mdsc, req);
+	ceph_put_mds_session(session);
 
 	if (!ret)
 		ret = finish_open(file, dentry, ceph_open);
-- 
2.53.0

