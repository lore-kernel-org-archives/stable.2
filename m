Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839582;
	b=pBnlMoacM0hp+Z7eLzELRRbH+amwu7/g30SGKTIp2Q+JVEhD8E4HK5WS5LwthxHg+c+j
	 7Dezn06R4DdaTEgzhJn58+ESB5tVhOqPFfRy+N9mwRXEn5TZdNjdbHXR4mR5/ISU1anlT
	 TxtgZgBPeOkqWxCx5Qe75j9Li8vp3aUOjRA27vywKuD8y2w+hLnY1BVJfXBtLV+J5zzl+
	 SgwMfRPYl24rl5Fu4OICKgyrjAslxhuuZG1CYwPd/Y69TMZg+N9KpzGYaYOpwY3LTmRBe
	 Ee5XKyZcJmTsKXzpUO5wcmZ0oubvhyOYi2Mq1Q8feGmVXIvO92IMaNtVaON9dytuBxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=etahQtGTY5ofFnHpl4DeD4+lHaeArOBBj90K3EsZ9yA=;
	b=lGBUZsfZBnYLNaglIkgZz/eFSQ/UBrtTEgyAaO5CGbZCTVAIS9RLr5arv1DRQX4ZZMWn
	 hz8rVLlwVWcdrwhTFLEqZ6le0ENIYtav+AArFVOjMW1JyaAQLAt7ciZs0jL7pF4/ep/8V
	 OWizSX2+XVCyPjTCaOzNRvH/mzAUyYem7HH26eaEGbqGB8ZRiICkIJFLNiI09owgZiDb3
	 +LNuUX4pK6hYK6eiJ/O0DKXfrrpbO9kwHXm76iD+37obAhDUSaCZCFGx+lhIXBLXpZ0k9
	 GG4gCeIKQ+mgWCPyW1em2xUSMgU06irco2NyY2RWHoyOjiteUYzBIhrcm4wa1bcIYQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QJz7HBSb;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06979607331C
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06979607331C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QJz7HBSb
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so21988175e9.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839580; x=1798444380; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=etahQtGTY5ofFnHpl4DeD4+lHaeArOBBj90K3EsZ9yA=;
        b=QJz7HBSbmxL4UQT+5xBRHd7gc554a2H1BVK0mjcW/JFsUm3phqqKmfk2D7+W8kBgiD
         UGh/MdoPvx66S0Ti7M38ns2eea6PiEw5q1zfVu+l+CNyHGFgnkB8rS9nJ4PnZn5xpqeZ
         hkNRqg+4I9PvsvwX8R32Wt5u0zDe3gSO6DY2ucWC3IcaLAfjJE6BPf5J9w4gvgcyo8MA
         yDUAYBSNlwGgCDIGqGNgQ8UpAhEycaVqBxvpy2NHbBGWuF1sdBnqwaCIve7b/ayX7hYO
         PMz+R5chp/Rhfv9XAzySlJAdLWwRhIj1nniPoNaWrR2HrmKzk1YeWusYjfkPlWHteHWP
         jqsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839580; x=1798444380;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=etahQtGTY5ofFnHpl4DeD4+lHaeArOBBj90K3EsZ9yA=;
        b=Kka5+LxeNllztl4tv0gqquvKNtFnnTpvaQzlqqEENzC0CvEhh7W6OXdbcXtpBTdfE/
         VGZTLCYSszvh0KdJsAoSSIWIapeyM+3mOeAhDi37C0an7vOrNzdANxNpXyVu/5GfSltH
         tGtnJPkewijofeYN4+9IKNx5G41UIZKWR63i4PcCuaR5bsDq5EakcGnI29V2YlL4Sjvv
         6GzIXUl5zuUJ3D2/eNGFH2v4QcjI9jhD0GytCUg9uCWvtfy7KwDd35nxoWXEBi3JHbFr
         lxeChn8LDhU4qAjtFe/GyBjAj/Yf2/FC/HlGjcffubz9QVN6wJA19evv35ycipTZE6Bu
         HxJA==
X-Forwarded-Encrypted: i=1; AL+hErEXQ4Gl5Fa1d3dn8mqd4PXByPDXZIhv6ImiTznCrG0VIsAbOPmoBzNfjrf4ZDNCCLPk6ZsY3rc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAK5Mxp7qL31E6zmOoGBZOSZ7pjegc74tJM7bnqfXzQyte6Opw
	TUpX/+BUl6yxwtP4x+i/d+iz9HOOciEUkExbmD2M/qY4z9scfGi8Wh/7FlqQPf6434U=
X-Gm-Gg: AZFdTZeWmCr7NzB9qYoRgUi15DwTs5ddH/td8IlrKSWkeNv5S0NcpQV2IXe+rSVTptf
	O7HQHmhPZTlT+McXQzeD1SriQJRm/XN0nzgOhcMYbPjBEEBveMIT/z5/BeZBGD927cw76x0BPj2
	WXdTNRqNAzPxjICD3x4vv3Dwj1EQlN2QtbSAlZczM4R40TUObcxyNPS4Djfvs8txUqiMj5D/4Wd
	StdxLpe58yr+lGDrQluBFbNiBhmuAN2b4f+XYN5DV6TH3zCOo+1dkofN4Vmr1hmYO7hD4wpQ5M9
	vWrIv8We45pwzCdq9dlaxptR2hlfGc/4Rtvka9GES8eJEM0SpqTyPmysPh97L83kDxHijSR9Al3
	q1Qn2wTTRlRcL7h/4hDRkZgXlbifXe3D1wUyrxg8UQ1YwM8Yvvo3EEgVzqHSLxnzN/4AevmJrh4
	6W8HFTYmbFkEXxDw8scKpcN5KhvT9WdrkHXrOA4lix7pIAGsa/tRxbrIq69pyC9DfUjJTbDz6VT
	yFEdrhBMdvpbQ25Bpfc9jcKi7b45mtrtRb6SwXkT+oE51iWOPmEkx7+8y+N0ANBxl5eOufiu8Ij
	0fu4ScnOeJySJDHDiizx0UTeRtMRPAnq4nuXgcRqB7RVHEWBiGz3Ks6COlT+FlW9j8bBzWxb+3S
	WZu6h95CiE895T4qmfRKGeBkrRiS3xI0ykcE0TX7FSv89ErdhxQ==
X-Received: by 2002:a05:600c:34d5:b0:4bd:9564:39cc with SMTP id 5b1f17b1804b1-4bdb28a73b4mr106307825e9.20.1797839580443;
        Sun, 20 Dec 2026 23:53:00 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:00 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 49/64] ceph: fail the requests of sessions that are torn down
Date: Mon, 21 Dec 2026 08:51:54 +0100
Message-ID: <20261221075220.308494-50-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

handle_reply() must then drop a reply if the session is gone when it
looks up the request, before an unsafe reply links the request on the
unsafe list of the session: if cleanup_session_requests() has already
been through that list, the request would stay registered forever.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- drop a reply if the session is gone when the request is looked up,
  so that an unsafe reply can't keep its request registered forever
---
 fs/ceph/mds_client.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 4ea5982ccb2b..19dc0cb1941a 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4330,6 +4330,12 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		goto out;
 	}
 
+	/* torn down?  The teardown resends or fails the request. */
+	if (__verify_registered_session(mdsc, session) < 0) {
+		mutex_unlock(&mdsc->mutex);
+		goto out;
+	}
+
 	/* dup? */
 	if ((test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags) && !head->safe) ||
 	    (test_bit(CEPH_MDS_R_GOT_SAFE, &req->r_req_flags) && head->safe)) {
@@ -7168,12 +7174,18 @@ void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc)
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

