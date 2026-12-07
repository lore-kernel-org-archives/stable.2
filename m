Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614012;
	b=F4UX6gxu/ZeXB37WVeQIUY00DocilLKTXsXjTfIsoNvEi4s3n/jyhu264jAb/8tvQSym
	 7jLP/I9MnRlodkhf46SY6af1bh83wCfvv8LjZygErG0eeTjsQB5pAWqhF+wvafrP5o14l
	 p9ExPHYi6vul5igi1nh26ip3dXoiCPKpVzSNGzV9X0egmOy96Hlfc4s25KkNYW4ezxN1H
	 NytPjRiwNi4plQp/O0n2olaUEAukpWXa65TEA651/3d6QvlJP7dMGNgFpktrwbQk+OJ2U
	 dBEbL438RzVZP+qmm348tB3usQCBqzchQu9Y6j6YWtAH158i7CYyV9pFTl8lUdbHuvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MqL6yoJgdaT1b9vJ6TN2eo19tLbpXZRM46e5g1M2gUI=;
	b=zoyxSkdWHI0PFbGfeHz4cTAxJBqOuZ41HVSCxMUGhzCCWhoXcpUtKOvPRaVastPWMg/h
	 POrApVpFI2yoQa7f1fsxLZk6zK/z1xVQzx+JloCsQczbobhQEJZT47+PyEYxvES3pq9zA
	 tfLLh40Q4jwESBm3KeqhRSOFqV2XJEjQf7RtkOtO+6DB0Yi0PuGFvY57Bsh3qQIMZvYSW
	 /WtWY/YJvxa5EKGgmFPhBJhEWOEhi4NoJ2CNVx5BDbNita1CEKjvKaQkuDFnc3Ulj3T6w
	 zWowR4C54kk7a9ZWfOBFZJRLd/KqWhoGoFAJmSwbrzhwxU66TenfSpddV0D8RbjPf3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=X0zzGDpd;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C5C606A322
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 03:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C5C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=X0zzGDpd
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1821638f8f.2
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 19:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796614011; x=1797218811; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MqL6yoJgdaT1b9vJ6TN2eo19tLbpXZRM46e5g1M2gUI=;
        b=X0zzGDpd459zwHNsQwhponKvFOs7Puhm79gyLxnNO3IOeXAol0iv4WD2ycxJvNQ6jJ
         VCF0uBiw94UK5nC0McGvg5ZDL1EyvrB4+g67PtlDwdc4Au+Qe0qGYF5v5t3P12uNLNfi
         R/QB+GwCdH+z2lyVbnDJ+c6gLbfYWIvIDcJYsC87zpwI51RHRwESknOwIFoTCPXIfWHp
         fJbbO9SN6wAnEK0uFEW8SXRmorwb9iGZgl6YIZVAsVqhk8Tm5ADy1LZMEV/mIxbbfJRO
         YUrbRkFNiaUsX5hfnRYasCz/bTzKp3WLdR+mc7aMRsu6i54+uNSci2Fto/Cr49xc4EiK
         T4NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614011; x=1797218811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MqL6yoJgdaT1b9vJ6TN2eo19tLbpXZRM46e5g1M2gUI=;
        b=oE032OBmMrsWI4qmUTfkKPjO4+LaoB7MfYnoOHiFiAp9MCpsDmd+I/KvKQJ7dFZJRU
         onU5r/9dY4+f+obsy03IS22A6/+dgFEFok7bEJCWcDYE1/tvkkrbx8SfVFsE041ifdAq
         902cTUPEl6nbLttYDwJv6IddEsKLoj10Up/eSeZzPabumLv1zqoglPSu2AfkaSBarrIt
         Y2qmXk/anmdiDwbOufw7JCe+66C+wSb22gD/PB4ykpoGGFc8NBudE1+eiTB+JPpMy9ge
         Eq6w5qkVRzEHIN+dSoH/dv00slW0SsDD714kFG9UyemVHGnfT/obcyZawhUZ4OaMefFF
         6azQ==
X-Forwarded-Encrypted: i=1; AL+hErERZiFFts5wlIEGZfOfH6Y/Xa3Tihwfd9t2IRvKRyz9s+fAvSD58nq3XUbOrIPWEBU6qLm/yBs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtYUdlMFjA9ye4Wn3mR1MAJbnaE2akbQl0zNuUlne1sCuqSh3t
	ZqacTBW57neDnOefomGAOrOQwwVEcEUQ0rV5EiLpoqFOv4U+1I2VSGISgLhpPWbkraE=
X-Gm-Gg: AZFdTZemiaWvhejEoW8oPvp/moWrCcRcQnKj+l56QErCAaZZ5r21/wXakxh1z9/5YMJ
	bMIrTH1nKgniPqUK4kSrX4bDT4PDfeQUy/TqCKEA5YgbyAuEgS/k5BhgfkJGNId7AqX6pZ9zl69
	oU18zJ1s++88mzykIdDkJnGbxQsvrf4/PQNlDkAvxtVSZW9GqNjGxs2KR3rZeKPGqftwgwDhOqv
	KX+mqRMvlqaBrKP8LrxV+WMPY90oj2I1ZGxaKmP8a9okM+2vno1D+2u47wAtTkBf4q4d1oCA1gB
	Nj8Cv/MQyzXOyPo/beH5PPj5BG0q/gNIivSAnvJ9pUZeH6eBLwxbORSFZnBGKGFRO0CIpdcpG7/
	j0HvRStMAtGELUidZZByhCtZY3KTFEzN2zI2ISs8agaaksNTSxIQ9ITjVvSznw3LQubzdAa2q5F
	sHHq9+T9bQD5QSsKKAXBqf18a2D4TO+przUah9b23OVorBh3KFVOQr7ofmWWEC0duXyk84BystI
	+ybAPqPQhLhf3Yvp4M4Xd+I70bNEFyHaG7iv6r0zygCTqtAYooHr2lwfPfTEm/KLKZH8YIQ6JCE
	3kv38t0sY8ZzhXJ+NwrW0CVd
X-Received: by 2002:a05:6000:184f:b0:48d:f470:6b3e with SMTP id ffacd0b85a97d-4d1e8dbd2efmr17399708f8f.13.1796614011117;
        Sun, 06 Dec 2026 19:26:51 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm22184819f8f.10.2026.12.06.19.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:26:50 -0800 (PST)
From: Andrey Misiurov <amisiurov@cloudlinux.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	ZhengYuan Huang <gality369@gmail.com>,
	linux-kernel@vger.kernel.org,
	Andrey Misiurov <amisiurov@cloudlinux.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] fs/ntfs3: check the next index entry header in check_index_header()
Date: Mon,  7 Dec 2026 04:26:24 +0100
Message-ID: <20261207032624.2697939-3-amisiurov@cloudlinux.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261207032624.2697939-1-amisiurov@cloudlinux.com>
References: <20261207032624.2697939-1-amisiurov@cloudlinux.com>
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

check_index_header() walks the index entries and checks that the
current entry ends inside hdr->used. After moving to the next entry it
reads that header without checking that it fits. If a non-last entry
ends exactly at hdr->used and hdr->used equals bytes, the next
iteration reads past the end of the buffer.

Check that the next entry header fits inside hdr->used before reading
it.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <amisiurov@cloudlinux.com>
---
Found by code inspection next to patch 1. Not reproduced: this path
runs only during journal replay. Build-tested only.

 fs/ntfs3/fslog.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index bb8d40b..80af6e3 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -2692,6 +2692,8 @@ bool check_index_header(const struct INDEX_HDR *hdr, size_t bytes)
 			return false;
 
 		de_off += esize;
+		if (size_add(de_off, min_de) > used)
+			return false;
 	}
 
 	return true;
-- 
2.43.7

