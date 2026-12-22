Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940068;
	b=vNrhjBg4r3Mn16g9/SMBclhLvkvAviPixl3lGkjqCs8yNN8VBJ/pdwD0X+9uzKeYcl6n
	 x8x9BjYrqLtYWyfRpkhTEJ+6as+5bkxlE8T2TDq5KngCuN3JaT6KYj03MpMPe141w1TOx
	 C+ZjEtUW25ISA11ahJ/8ZLu2Pkc3zHJ/LdP9DSa5wvUkBSm/HcnGFEbmJEBZNFOchmKze
	 MQQvMXdtzHTlitP89t5aSNQpbrGWU71Yi6CG61c9ujwyi+kP8CaiajSsroPFvGBaW9Sci
	 kc8ltMpSQLPjrHQRsizI5zfNFtlsl/XPSPYkDxU4H6FBYo8PQmWiyt1q9CXlJJuwsfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940068;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qkhKZPXT2wsBjV0N6SYr2ldnxVmEY5cDGTe76YuoWa0=;
	b=1BYLgZXXuW1Pd8XlMLw3PhEgsVgZJPx42P4y5QkawjIRRcVP+3FYP6Bv82wclO0mElld
	 RQn9BD+pjmziOCVpw5nrvIpkjD49zq2+uTBvcJZM22YQRPmUmN61yOlEKUvxjH4Ul9btm
	 Uyw36UX+B0htfUKcaU8QBK7+4RmolhyqzBergLfDyeAQLxu4giEptiF9m3Z65IPVst1KQ
	 FmwX3iNFQUlR+Z1/Lht22BSHYRF/3Gfu8fSuomrwi6o6a+/y07ZXYC1rqLQQMKzAWzH/i
	 6JZwUQ/IgAWAOpKB8+OUyz9xc4xIS/9LZVZB53PuqBmbmmpDE/5qYvl95pp4/c4yDNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=UtimMs+O;
	arc=none smtp.remote-ip=203.205.221.233
Received: from out203-205-221-233.mail.qq.com (out203-205-221-233.mail.qq.com [203.205.221.233])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42D1606A687;
	Tue, 22 Dec 2026 11:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E42D1606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=UtimMs+O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797940057; bh=qkhKZPXT2wsBjV0N6SYr2ldnxVmEY5cDGTe76YuoWa0=;
	h=From:To:Cc:Subject:Date;
	b=UtimMs+O3LlcrbQYKLMX4U6Tk7HylIUMgfYYznuHUxYpzvx1QT8/CYD+83sHVID6H
	 Tgu4GtE/T0s5nE+UbX58JHB7kMbsThwBBPpbPPoCR6+TvSGyXLesMFPAEBxGqOExbR
	 AlzrT+7rO0kHbTlwUKxqXl0iLA/E+EjP7YHwr2p0=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id BDF84648; Tue, 22 Dec 2026 19:47:31 +0800
X-QQ-mid: xmsmtpt1797940051ts5ajvqy7
Message-ID: <tencent_75A545EAF4CC5D4957A3E242A8161E068D05@qq.com>
X-QQ-XMAILINFO: OQTYjgjcrh4vH2YyKsEkxSlRvHT9EsfFwY/bx2Do8R3b/aRLAR1vdfCwpa0jPz
	 qG2VIKEv+BKgivw2dXCrjdUoVYeUwD20sVMvUSxeqZbEx8Wx7RafJSssrmZ3iUG3s/yJ2QakHmsp
	 4t+h1DuLBaZIiOMVxypui99SDaaaTjOtFFIH+yNAMcIXPObFJvxLrsCeciG+/DFoHWhlehgTGJmf
	 KJiEr9AUPlwBmPdls5VPG0iTCd4g34S3U+dzmuMK0ucLXGJhWfqq409OMf9xpBhAFffA5QwrIcUo
	 TwxiI9nExQLAjG1/d27Q5CpGVS8ewhMRk3cFK5szJMnX5/QILyR1+8jwgVvF0kqpEQLKwfUeXEkq
	 pTTxUfaCyDD1IgId9TbNerCSdmHh/ok3l093aA2APe3WKlfZB4ZgN8pDwtvfuOpQa08xo8928WKS
	 8iesPpYFWIyQdkGWYzJ4lQL1M/2OVtTbOnvkLvPDiuHEATio8b6rr7dA85FlXp+Hg+iJIrc7BF4+
	 ADS/ZK09k3W/fL2PBCFgKAmjTEAYcmkUHAv5xTOMpUgWh5UgAAUokp4EugAZrlyef92ytauofiPS
	 jrPRK67UTRMTVzusAz/jcAfh2nyhmDxSJw22dQGObqUabYvGXFOCbXCQyRSIHKEK+CXQXwpy3LvV
	 4ZSxBjy8FgR8ZD3IeLgDzwslP1XrH7yr9huBa39+tQFumUgJGkT6MeT37MQkXhgryDUaGwQoybWJ
	 kT+b3xvSJ84WyeU54C9E0Tg2/9McNU3EGFNcBg3T/GRzr6OLHZW6xs1xN93+gQaloNapGIqYtU9i
	 y7BSkFtYUSAaTGpd73MHBZqbYm0EyE15slePXlPQwblEyfqwH9p3gMovz1a5U1IeZfTc1B5wfi08
	 blrY5F5CMsZHtKibLnl6vmCGX/eipGy/vjdvIX81YkjNpYM+xPzbOKcmK0GUDe26/6GjQqSVaIDI
	 gXjlZ5UQfkHzaKaopay9bdgzYtbsX7WCIZRdHChH8T78rpY20img+ZaH0l+p53fVlKrCSrsA8q38
	 qX+bSRv138KCHNnpJcw0GGohRiyWNBo5uttabZJ4RNyLeIqp6NlDypztdPhf6U4qOTWiKOp0+Lga
	 x048pdBE6W1W40PR774yEp43f7wEQeOBnyqg2gyfj77FtUKuVaSCk7QeBskQ==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Jingyi Sun <1045704958@qq.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] fs/ntfs3: avoid integer overflow in is_sd_valid()
Date: Tue, 22 Dec 2026 19:47:30 +0800
X-OQ-MSGID: <20261222114730.47423-1-1045704958@qq.com>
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

In is_sd_valid(), the untrusted 32-bit offsets sd_owner, sd_group,
sd_sacl, and sd_dacl (loaded from on-disk $Secure entries or from
user space via setxattr("system.ntfs_security")) are validated by
adding offsetof(struct SID, SubAuthority), sid_length(), or
sizeof(struct ACL) and comparing against len.

On 32-bit architectures where size_t is 32 bits, an offset such as
0xfffffff8 wraps the addition modulo 2^32 to 0 <= len, bypassing the
bounds check.  This causes an out-of-bounds read before sd when
dereferencing owner/group/sacl/dacl and underflows the remaining length
len - sd_sacl / len - sd_dacl passed to is_acl_valid().  In addition,
sd_owner + sid_length(owner) and sd_group + sid_length(group) are
evaluated in 32-bit u32 arithmetic and can wrap on all architectures.

Check that each offset does not exceed len and compare the remaining
length len - offset against the required size before computing the
interior pointer.

Fixes: 82cae269cfa9 ("fs/ntfs3: Add initialization of super block")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 fs/ntfs3/fsntfs.c | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/fs/ntfs3/fsntfs.c b/fs/ntfs3/fsntfs.c
index b55311ccd229..e095a92f59a1 100644
--- a/fs/ntfs3/fsntfs.c
+++ b/fs/ntfs3/fsntfs.c
@@ -1812,50 +1812,56 @@ bool is_sd_valid(const struct SECURITY_DESCRIPTOR_RELATIVE *sd, u32 len)
 
 	sd_owner = le32_to_cpu(sd->Owner);
 	if (sd_owner) {
-		const struct SID *owner = Add2Ptr(sd, sd_owner);
+		const struct SID *owner;
 
-		if (sd_owner + offsetof(struct SID, SubAuthority) > len)
+		if (sd_owner > len ||
+		    len - sd_owner < offsetof(struct SID, SubAuthority))
 			return false;
 
+		owner = Add2Ptr(sd, sd_owner);
 		if (owner->Revision != 1)
 			return false;
 
-		if (sd_owner + sid_length(owner) > len)
+		if (len - sd_owner < sid_length(owner))
 			return false;
 	}
 
 	sd_group = le32_to_cpu(sd->Group);
 	if (sd_group) {
-		const struct SID *group = Add2Ptr(sd, sd_group);
+		const struct SID *group;
 
-		if (sd_group + offsetof(struct SID, SubAuthority) > len)
+		if (sd_group > len ||
+		    len - sd_group < offsetof(struct SID, SubAuthority))
 			return false;
 
+		group = Add2Ptr(sd, sd_group);
 		if (group->Revision != 1)
 			return false;
 
-		if (sd_group + sid_length(group) > len)
+		if (len - sd_group < sid_length(group))
 			return false;
 	}
 
 	sd_sacl = le32_to_cpu(sd->Sacl);
 	if (sd_sacl) {
-		const struct ACL *sacl = Add2Ptr(sd, sd_sacl);
+		const struct ACL *sacl;
 
-		if (sd_sacl + sizeof(struct ACL) > len)
+		if (sd_sacl > len || len - sd_sacl < sizeof(struct ACL))
 			return false;
 
+		sacl = Add2Ptr(sd, sd_sacl);
 		if (!is_acl_valid(sacl, len - sd_sacl))
 			return false;
 	}
 
 	sd_dacl = le32_to_cpu(sd->Dacl);
 	if (sd_dacl) {
-		const struct ACL *dacl = Add2Ptr(sd, sd_dacl);
+		const struct ACL *dacl;
 
-		if (sd_dacl + sizeof(struct ACL) > len)
+		if (sd_dacl > len || len - sd_dacl < sizeof(struct ACL))
 			return false;
 
+		dacl = Add2Ptr(sd, sd_dacl);
 		if (!is_acl_valid(dacl, len - sd_dacl))
 			return false;
 	}
-- 
2.43.0

