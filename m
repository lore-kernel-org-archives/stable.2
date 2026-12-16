Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441160;
	b=NH+q1vdbkWeqRqOvzJrTlkMAGIbEqFLEU3yLrKHIE88an6tPH6bSzzcscn8F7z6ajTd6
	 ranN3Sb4BWz5nrY5xkc+oqtZNllleUyiETs5Xm+HPat7ECZzaMjLibIWX2/N3y46VIItd
	 6YFiu/DJcJXkxyhX/ho6dmkGGhFmlud9cRFFeMrZhDIrDX8Tn9TSH0R9LHycQKoNgnIut
	 tojRMSuSsp8BmPxLN/Wh4qpDPKdVT4SZqp4MwJ7EqWeqbhVTAL1281ApmeMXFS1J8rLHl
	 UmgiLjhgZutlxzOUVzBhqBuLkBLea3ONNJ2Rsogc8Z1mi0MFhbW04QLiHcLubCKbaWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VoGjeDWdn8zMuhmW8GS71cZxUZCUi3pn4oosT2Lf8Qw=;
	b=Bm0enA0KQ7vU65/J/I5XRL2qz5VfHqumG26OlOf/Vn1a/IMEYFLpf0CjJzZjErsVGeW7
	 dsr0H5OXP7IQ0Kk1cWQZMZ6hj2uX5p+/jqhpqZVipVt75XsH6kxzunDXL0n+M+dp3FwZz
	 HZXc68yCP/wu9OvEZ+O0ppgj/puwd0WFM29UMXIBXYUR8+y+PlIwVoKkxKWBjgfg8mO9S
	 LttOHcXxXirh0XH5zsS+8VTKYOlvie2MDH6MKC1SGVhX0DzJVQTsghB4A4qrbdlNibpux
	 TboJ02+A9zxCD9ACu9Z0EWSpwGxgM/x//PoaBhnuw9dO1L8FtsaYRUXXG2CMC0Vlclg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Mn8zIIWM;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6D860A2628
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F6D860A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Mn8zIIWM
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso18504335e9.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441158; x=1798045958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VoGjeDWdn8zMuhmW8GS71cZxUZCUi3pn4oosT2Lf8Qw=;
        b=Mn8zIIWMsrhsZDtZqFkNqqz9MprRYADmT7p9NkraTAYsUyNhdZpYpfRCYNHEZ44fjz
         PKZ35hWkCFgeGxkEChEjxEJj07WK2zXHwSTspXRTeV0U6wAj3zhradbqiYjQrtxFw9yj
         9AvgTqeOIcfpADCE5uqZzXek6nw9LkMJKYVNBahe61xOwpFOni0QEBoB5Bm+bkuyhBat
         8yHGG82kwTnMRD/lh0OgXD2yo1TXOiZD3WCx+PfRW5ouZb9GX2HZxSnaKaxFNrXAlDR6
         c1WyzxcfVsRAT4biQ4rpawYhNGp2VWQW9TNaH4CMGdp/tWV0b6fyxc7KQdbhy7HVOhI8
         4jQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441158; x=1798045958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VoGjeDWdn8zMuhmW8GS71cZxUZCUi3pn4oosT2Lf8Qw=;
        b=ptAcNSvzUiphgVd1NEf0gK3g/vGAIg37LnwKSBia+au0WsbTRyVWT3qoOHkG/4qOE7
         EFPlV/C8CcVthzH5zrqmmGC62SR3PMnHeauL8hE+TbWgoz3e5v+haZ6Gd8g/iSllTK6F
         l37EGc1KqM3wBNgN/GfFMMUWK8yHzBdzbaqNF4Hy9K3xk1QXP90RogTF8Qz0iAYjR61l
         uYPS+ew84zzeSLkQnjz8o7jWINxfbqvCW1hcmJPcbt8a190Tz0u5Sgw9DEtyzB6l7GGK
         A6LcmpHCUPCnZmgLYNeHXi/YcARBXMio2KkHqFUaxTp+vKBuQB/rtBuIvCMfahUAlphi
         BDNw==
X-Forwarded-Encrypted: i=1; AL+hErEnaBeMAW3tMIedAdIx1GbCpVraJFw5y+U696Ori6DyZ5diPAH4iqHMDsxRWnT9KoqL27BJZQ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFbVboR7/W7SdbL4PcZV3LqKlvv2B2+MYpogF95ixoCOTqaMBJ
	VTovCGetbbF91WWg0qGa+l0ck9Nmfh5F5LRuYjP3HiVxCXSt4nuAAMAMD5cbpnkY+DI=
X-Gm-Gg: AZFdTZfkCY+Atv3PTadIoRPOVs0rJ0l3uqes5jghcyT8kF6xrrMME2vseZCYciEe48/
	U01RItxCeN5SDNsGnEkOP02F6vkKPxdb+1yL4CfbU8V0FzKZNXHhvOCJ87SPAhXpGhdHdccHQ7x
	xLdwF6poVO+M2S2FoDvJkLKSlPBBMHlPOPjqprtQDXLSExkFPc46vG70mEeWCrlW8i3n1YKVZBo
	29Gh8iUroFC5fzFOwua1MD+K3A61tX1HcUPjObyhepix7/XVNzivm0pA+doyTx254Yo4/jdJMni
	3O+QMio7/hZmZyMOvB6wfiBLLiiJLNAzlpr7pr89lk+on6of56EZedKHp7R0FfyMhqB/OLj0Hf/
	Fc1cLuHI0Lo9J7nZ7qI3G+r/3aWQ+ftPzGRLvlspitP6RdNxuewLNgVU2Yb1fQfJP1iqiP3oX72
	vlfFy2Rn0079anluLBdhCV9lzuxB78pEEfgmfLt71VHs3AptqD9g+66KaYmwEk88GMdrKWFiyRz
	MylDbViVQY7DxOsmj73aMwppOgs7LhUYELurY0ntfTjCTkKYKmNfNN13YUeFH3fpcL9xvbViNvS
	y4QrqBwgKdmJkgklU3veomlGpnT21+OD9Y2pE6unHm+MJ8FmB59OsqGEXlKcE+6SenoBBxC6OAA
	r5VZ08OP54/N8T3Pm6FZAA1+Upr+eGL/At08YYnN0qfgCjXwe+Q==
X-Received: by 2002:a05:600c:4f0e:b0:4bd:8835:d13e with SMTP id 5b1f17b1804b1-4bd92d19196mr65688765e9.15.1797441158450;
        Wed, 16 Dec 2026 09:12:38 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:38 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 06/16] ceph: drop a reply if its session was torn down meanwhile
Date: Wed, 16 Dec 2026 18:12:14 +0100
Message-ID: <20261216171224.1546604-7-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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

handle_reply() releases mdsc->mutex after looking up the request and
takes s_mutex only later, before applying the reply.  If
ceph_mdsc_close_sessions() tears the session down in between, it has
already unregistered it, failed its requests and removed its caps,
and ceph_fill_trace() then adds caps to the dead session.  This
becomes likely once a fenced client stops waiting for the close
replies before the teardown, as replies may still be handled on other
connections then.

Check the registration again under s_mutex, which the teardown takes
after unregistering the session to remove its caps, and drop the
reply if the session is gone; since commit f812377be58c ("ceph:
reject mismatched parent dir and unlock new reply dir inodes"),
out_err releases a target inode that is still I_NEW.  Publish the
target inode only there, under mdsc->mutex: the teardown reads
req->r_target_inode under that lock, but handle_reply() used to set it
without any lock held.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org # f812377be58c: ceph: reject mismatched parent dir and unlock new reply dir inodes
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 59ae0f4397e6..62be4288e109 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4182,6 +4182,7 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 	struct ceph_mds_request *req;
 	struct ceph_mds_reply_head *head = msg->front.iov_base;
 	struct ceph_mds_reply_info_parsed *rinfo;  /* parsed reply info */
+	struct inode *target = NULL;
 	struct ceph_snap_realm *realm;
 	unsigned int nofs_flags;
 	struct dentry *lookup_dn;
@@ -4296,7 +4297,7 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 			mutex_lock(&session->s_mutex);
 			goto out_err;
 		}
-		req->r_target_inode = in;
+		target = in;
 		ceph_inode_set_subvolume(in, rinfo->targeti.subvolume_id);
 	}
 
@@ -4308,6 +4309,16 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		goto out_err;
 	}
 
+	/* ceph_mdsc_close_sessions() may have torn the session down */
+	mutex_lock(&mdsc->mutex);
+	if (__verify_registered_session(mdsc, session) < 0)
+		err = -EIO;
+	/* the teardown reads it under mdsc->mutex */
+	req->r_target_inode = target;
+	mutex_unlock(&mdsc->mutex);
+	if (err < 0)
+		goto out_err;
+
 	/* snap trace */
 	realm = NULL;
 	if (rinfo->snapblob_len) {
-- 
2.53.0

