Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987536;
	b=2ML2CgeOfQ2qAdchnMOpzpY2Bh5oMofRHSSdQKvWPExrR5e+JWcQsp3NwIxrqXzJKNa3
	 9Ik7TUcQoU2vV3//eZYGatqpgPIl8OJWvez9Xw61H0700nzBuXO7q0U9LYaBSjj0391KP
	 RQpVhqYjVeJ+ESm+F2BmtngtXEo/1WZWV5yjEP+feEObIjBKadSdlb21viv8ZnaZ7PIPy
	 kaXve4pkVhlk8HI13lOIDY7vzrlsoSv52dtBxeitIxjXo3S7lAaIY8sYezRdyPdVq1xH3
	 bSNeSgUILj3OGrcgQCeVn9hbbNcEjPMpt6A0ci1mN/ymTyOyJOEv9bdXJul51jJkvPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xOGZCClDy49xfunZQ3NFK4J60kKNCm+8jNnlR7N/ONQ=;
	b=00I2Y8JvsuQ1DPSQ1jq23lt64oAw3ZVBmNI4MGMNaDCgpjBD6HfUJPYT3P/96c84bDO/
	 /FCVtVJDP7heeeE4l+JAomeMmzTkMg2aUmhHMiv2IUtC5kDjGpUVyIFdFbnTZOaUwWorY
	 dM455cc3WugNziRIy4c29IZqKJijw0W8KRgzhYu13FqXyLUJr4nbziHF3d+xQ2shiifm4
	 VSuX3xvrbcEly5nQKDwJZg+P+jjnwK69k4Q4uq9d3wl42HLkEu0SZ1w9VxTg9MGmxAPru
	 DwgLj6y+m9DxX9sHEb5tZCS58giWQF+Rlda7f3SsVkbpp1L2565txQVGcBB6U58oGHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=lBCKivAM;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B195606A334
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 00:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B195606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=lBCKivAM
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1883570c88.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 16:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797987534; x=1798592334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xOGZCClDy49xfunZQ3NFK4J60kKNCm+8jNnlR7N/ONQ=;
        b=lBCKivAMsSJI2wE+g0aOMAnD2YK66tWSZ9u8ZIfehzFQKktWnbSQm/LFgj6/8UX1tv
         zMXmT6grQxuIEo+KbPddUUSUOptcxBm4izupe/QgFXmr1RpMxbBK0mrPO/wn+ov31hie
         2DUhTHlDfMflLWY0jX0NQ9UhsaSBxqqG7eUtFjp37O0Whv+gd0vxGzJfacK7GQ1ivQLG
         hkGtRQ9PHbgq4KRU8yVRaB1ZU3SQVEClkHgShoymKYst14xthdYlU3KsFLb81CGc1Q7u
         yMw4ClGQKUfhIECqAP/2TZndEpLfWcWKAWZjNENoQLZarzt/KXm90d7DboovFf4GFU8C
         7S5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797987534; x=1798592334;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xOGZCClDy49xfunZQ3NFK4J60kKNCm+8jNnlR7N/ONQ=;
        b=nyE3+gz0XyOMFigZMEKoAjlKuHzqpxjg2qErV5i952G8GDOqsH3XIDqWZ7Ic1XjrBT
         M+lvE3IQRz02lD7E+opnRJ8pBkCDfk19CGrnhuCLUgIhBHz6twIUTKHhtHL1ZolSW/1D
         CdGNv5ZjkMH7C6atKl6ooPha+Cy/bIdPR0mXjUIYbGM3yolJ7KDbRnOxa8jVR8xgnGaL
         YwoaY+xnbE5gD6HwVctX+WmFXN5ogsK4GRIaYCQDuVMtSaqta33SXM2XSyvKEE9kNUnZ
         TnFvC91Ins6N6RSsJOGfCH0T4WGVJEcgAtLEPEboAImWUpudW6k/PxtWx9aKR3wZYGko
         I6Tw==
X-Forwarded-Encrypted: i=1; AL+hErEQuk9PVcKZ4cXndj1VdLkEqKUlXFcn98XAG3P8j/VV/Xsto+a354V+sXgxlQ2lwyNFoU8dyog=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtAhaEfoaSbHpTWpPhDg6hxIBH5o5zBZClt82hAx9XJ1rG06w0
	cjXAlcxWdiATsmZ0FBPRnw641EawwaI7IeS5ZhYXFf6rjCRYsTN2Cc7Di+F9IqX2vQ==
X-Gm-Gg: AZFdTZeZNlY2Xav2HDfqJuITU5YL4R/KQjfuP0E08+wIFQDm3eR/1Djr6iFUnF1xLn8
	fj8+yjMbxsBdXFKiDoiG1UHMOTcRv1uqEZFiV0cumY0nTmcGdImJOHVTK9845g8MCiddNeqMWoO
	iNWJIGGQimnjkB6KUpcCtHdU4UgUAKYM78u6VPOGyp1xWvQ4FJT6b4clBj5mKNyZ/4EIzj7ypA9
	PHwlpBOh0vbI+k6HVNKeUlYpi6GX/KBynA5NXueNVVUYGCb52zOROZdrumW3G3W3E6NWKj6YD+E
	Fm1bWtFAp8+kathfyqKXixRD7UDicevrsrd9GpRFICuijxa1ULegP9LKxxRvZc2c8BvOCwvbZ4z
	yVHrIOKMUnkqEzQPZfg6iRw73ClPaHLGPNNgFY8twiJ6jUAPE4s2/PoRPHttTN2d7CUPwZo/FGU
	NqjkDdEAmAfjB/XlafQ18uliJI+QpgBbKb7G9tAn7HpSAPvyO5uz501bciXOcyfDEpMdfC7c+Kp
	0r91PxleU1UHww5iMw3Wa3Hh3QRgW+g4POW+N8mav92Rl8FagY2EPpPtd4+om1QyQkPxzFjkGoK
	Mkn7uxf6s2Zu1gmmgCJASteExh9cHTqsC3KctF71x0X4LuZukWHl7LirArE2oBm5Wc4G/sEgy79
	ZqaTH+fWpVZA=
X-Received: by 2002:a05:7300:f692:b0:38a:ac63:84a with SMTP id 5a478bee46e88-38b27881c71mr5300228eec.30.1797987534407;
        Tue, 22 Dec 2026 16:58:54 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm5279590eec.0.2026.12.22.16.58.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:58:54 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	co+a87f9952fe94a8d8@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH] ocfs2: bound namelen in dlm_master_requery_handler
Date: Tue, 22 Dec 2026 17:58:51 -0700
Message-ID: <20261223005851.2879646-1-xmei5@asu.edu>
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

dlm_master_requery_handler() reads req->namelen, a u8 that comes straight
off the wire, and uses it as a length over req->name[], which is
O2NM_MAX_NAME_LEN (64) bytes:

	hash = dlm_lockid_hash(req->name, req->namelen);
	res = __dlm_lookup_lockres(dlm, req->name, req->namelen, hash);

Nothing bounds it first, so a node in the domain can set namelen to 255 and
make the receiver read 191 bytes past the end of the array.  req->name sits
at offset 32 of the o2net receive page, a whole alloc_page(), so the read
stays inside the allocation and trips neither a fault nor KASAN.

The protocol maximum is DLM_LOCKID_NAME_MAX, and dlm_do_master_requery()
only ever sends res->lockname.len, which cannot exceed it, so conforming
requery traffic is unaffected.  Reject an oversized name, as the other
o2dlm receive handlers already do; this one is the exception.

Return DLM_LOCK_RES_OWNER_UNKNOWN rather than an error: it is the reply
the handler already gives for a name it does not know, and
dlm_do_master_requery() does BUG_ON(status < 0) on anything other than
-ENOMEM, so returning an error would panic the sender.

Cc: stable@vger.kernel.org
Fixes: 6714d8e86bf4 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Reported-by: co+a87f9952fe94a8d8@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 fs/ocfs2/dlm/dlmrecovery.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ocfs2/dlm/dlmrecovery.c b/fs/ocfs2/dlm/dlmrecovery.c
index 7d519e31fcf1..62537172206c 100644
--- a/fs/ocfs2/dlm/dlmrecovery.c
+++ b/fs/ocfs2/dlm/dlmrecovery.c
@@ -1718,6 +1718,13 @@ int dlm_master_requery_handler(struct o2net_msg *msg, u32 len, void *data,
 		return master;
 	}
 
+	if (req->namelen > DLM_LOCKID_NAME_MAX) {
+		mlog(ML_ERROR, "%s: invalid name length %u in master requery\n",
+		     dlm->name, req->namelen);
+		dlm_put(dlm);
+		return master;
+	}
+
 	hash = dlm_lockid_hash(req->name, req->namelen);
 
 	spin_lock(&dlm->spinlock);
-- 
2.43.0

