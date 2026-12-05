Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434305;
	b=EaAmW8MpSxEmUFrPqgAPS1g/GPA3YypsuugNYsGg6kJUY5dnmNyEDfv3ljwkLyJoGCUm
	 s4+5X1HSgVirl81Rlecj9UoAfszNTOKRSU+Ck9pgCjhjHRToRDOqceDjt5KwwmaNhg8/O
	 agmkigfYjhIxAgHKsfzvnN5V+/WsD/XbdWlur8eHkF6rt5ocdcZl2SrHzxNxzxXR/jHbF
	 9IUqdg2iVb+3Phw4ONbmWyYVX5ldmD8S/y+ZLNg7M5lHDLZ+aDwXcWJ6qbnFI1ZVVQBKr
	 mNp+lzdwrQ4QB/oTYcxwy5uz320/PxK5Wnf/GQmktWLgjZzEe047LZirO3Kfh7K+jjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=du0K4kYzjtqroTkOrO9BewjhDxCLIvCss9e85JIa1XA=;
	b=zguL4zhbTCqpoFHLBP02pKmjPgyJFQBNjsESmddtBPKct5BhLpVOSSwS7QGPoPP1oefN
	 qFxeSmcqYwM3pg3MEHTkpL00XtHFmp0WY0k6S8gggqnXzFHBmb00AdQQ87iqFE44e200T
	 D7QAfFY3sFRlOSrtKFuihukhmZ66akAfgYc3crU9VeeO8Y1hp76bfvzKI/lUktvNE4jOJ
	 SrsHieisSNesD+KWPVGQnBfPKddq4V9U1ca9hDsmvp98Bo2EfONfWl0datSEJTHtvb0Sf
	 JCntg3rcqQXXz35tqCg3cTuzZcOui25AMHvqTEbnz26CYBo4sktS6fserrUPraZ8Ang==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GVCAIq8A;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C384C606A69D
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 01:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C384C606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GVCAIq8A
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b502b9b702so14748027b3.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 17:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796434304; x=1797039104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=du0K4kYzjtqroTkOrO9BewjhDxCLIvCss9e85JIa1XA=;
        b=GVCAIq8ALbQWVAyZyemwX/03l877+9staAg9q9+hMnWMzIx/AuemVkyWo1N7wgfmyX
         5urVueUImd4wNfcu4AFyco+UJX1/OivdhJnC1JvdGwxBQoX2j1IClVNayRuKFOJFZO5K
         M5ct9b5zgJvO7asow7ODUuWtsKKETOPXT3I955h1bEQZexW5iYd08Bhou8wMSIV+pK/S
         fKYqhnLOlXR2obs3Kkh6VkRZ/Bx3II0t9jwKs6x37WfVwpcSCVTq2//+kPWFqNvEiLr5
         4AXAwLBVZVs22ssI2ubZNXplZaqmaxq6sxY5LbqqleyQT4IqraWyNDEON6KCr9qmf+vb
         aOJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434304; x=1797039104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=du0K4kYzjtqroTkOrO9BewjhDxCLIvCss9e85JIa1XA=;
        b=BXWc8iD2m/FsObKFn9Y3MgDW0CVYM9cRaMOBzNFOVo3Jsiq/GY/vhYp54NWujHw+7s
         umOfpO6c1xWBCD/yddnLUc+d3oBMIPGHdJ7haHjbE5v55dcpA1OuLr3cvO/WvnG9tWPg
         h4iKebdrAhSHTUKJNIm+9nV5EzXQYhnjTUAgh1HrPG+ZoKHK5ZNhi4R021h3fISp5Xf4
         nDvhoLr5TdCnK2n4Rpu8sCIOPKPmz490AbqHnpaL563x+HdWkjSPSVNksUKxixKN3GV7
         ti0yJ1sIO5K2BpONfHDmXmarYbdfMNfZFy4tLOPUl/DQq7KboPRuzo1tyj4e8byrMouW
         MdhA==
X-Forwarded-Encrypted: i=1; AL+hErF9M/mtNGxi8K/wVf6NG+Hj8HwBbn+xQaNTt4RdfoxcyBPjXsqh0bIJmiKqgg8r52tpNomgXXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0OVyWAFXwD8DfX2RgjTcrrsSaollfU7i2tadwxtKTvP7QiBVA
	c54G1QoHqMHWrucuZmz3INFaE/X6N3nVR1w14/eyOpnVCL4+wk0RCBNTUgaP905sfFA=
X-Gm-Gg: AZFdTZcG6PIVcCYApbn3bJzI/N2faUE+XICPjksbFr5TsaDWTOhBP31kqg8PPk/A4H6
	jrYT7R+k+PfEtA9YavyAiz03Wwp7gHx92deC4TOPLue84PzyrebS7g334+Ac0s6cdvALteixCv5
	VTmEuSADPEyNaS+IpCf3MTZN3QlR5TUzPmriGcftehlhfYf2UwUNgwdHd41WEc1iahqkvCBTaoc
	WYkepV/JFaYm2UQAuQ8XDayDRpz333BEh9GI46t5MVsd1oDqhubyULoIkBQOZKOu7ePfCtncugg
	n4hj80YEPH03rX2Zvh/JSoLyig0ZWjD3exBOjZ67lz39cEVatBOjSi3OuE7zeYgWJRn6mL/c+oO
	MNlP8Aq4pFS8/K4HVnKnpHvf5vXRhqI+NtLs/h9LENhTAES9l8ftg+BN8WmKc7kcIa+My52tjTF
	G4hu4kcUeITqVdStVXXaofsf3LoPWEEihI8psSOhf0N56eFlzt4IzVEjFW5akTbo+ZY5YpWilVW
	BFpbUcfNXh8tCQyJUJs7mM88BpiEOh75olywIg3TLEM5hxZWR1TyRihABiqiRElSzymuwTrtYvN
	lhqpA9Ce9wfUzZ+95Tbl417vBm+Js6dYhzpNaQBoEDgw5l6cMgtqQwmXrCmk3EF87aWQh0QkGgZ
	xZ8Z0l8x7w9aJf/K58oqr15yL5aoztAd0F/wa85ICevf8QNP60ruQlYwm0Fsp8WTmU5wB00Q7
X-Received: by 2002:a05:690c:6806:b0:8b2:ff8c:63b5 with SMTP id 00721157ae682-8b660d78611mr15773097b3.46.1796434303728;
        Fri, 04 Dec 2026 17:31:43 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:d9f4:eaa9:479c:5d66])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e183acsm17228137b3.45.2026.12.04.17.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:31:42 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	stable@vger.kernel.org
Subject: [PATCH 6/6] hfs: stop at the first matching entry of the old partition map
Date: Fri,  4 Dec 2026 17:31:27 -0800
Message-ID: <20261205013127.1533652-7-slava@dubeyko.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205013127.1533652-1-slava@dubeyko.com>
References: <20261205013127.1533652-1-slava@dubeyko.com>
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

When hfs_part_find() finds a matching "TFS1" entry in the old partition
map, it adds the start of the partition to *part_start and sets
*part_size, but it doesn't leave the loop. It goes on checking the rest
of the 42 entries, so without the part= mount option every following
"TFS1" entry adds its start to *part_start again. As a result, the MDB is
looked for at the sum of the partition starts, which is not the start of
any partition, and the size of the last entry is used with it. Also,
hfs_part_valid() checks the following entries against the already
shifted *part_start.

The new partition map branch of hfs_part_find() and the hfsplus code
stop at the first matching entry. Do the same for the old partition map.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: stable@vger.kernel.org
cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-fsdevel@vger.kernel.org
---
 fs/hfs/part_tbl.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/hfs/part_tbl.c b/fs/hfs/part_tbl.c
index 05c4c360bd68..5764e282b779 100644
--- a/fs/hfs/part_tbl.c
+++ b/fs/hfs/part_tbl.c
@@ -117,6 +117,7 @@ int hfs_part_find(struct super_block *sb,
 				*part_start += entry_start;
 				*part_size = entry_count;
 				res = 0;
+				break;
 			}
 		}
 		break;
-- 
2.53.0

