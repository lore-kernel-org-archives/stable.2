Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423226;
	b=HCA6/fBn7Rn5V92pidXf+RmvGl8IBemvVpd7pgaDm8vpHo59iw9cFXE/VXgdTKtzO6/0
	 9OWp1f3u/iJmke3Wvu80K7ZKUyBGp2UnTqCp5E7H7ZsPOR1WRLdHjE0Kv/0IVwlDQSA/M
	 emfUHafMOiRr9J8q5hKN22c0IDli1d9Kdqeqz4yQbus+VD/tntg1xILHaTBoPp3v0JEdn
	 KhVAB4u0549UeuX2zgB4wmZHrW/JueLYSLf9f7xsVSINmJR0qs2kVt0IpYRNo67J+lHVS
	 wpsCQyv/MfLU6qalsMWgtkLxbY8C8qh2fRYYO3GEjt7ztg/k1Ur75fGxeQV3MF0m1Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=GqomdsyHsCGVHH/3Fy7vWmtZLMQxUVRhXYQFqsTUomw=;
	b=SCXKmUAr9ykQ8FGW6axO/eIgjMJGeMdP7ClKuRnK4xM106DnUz0jPfBNPmHPKGISuQIS
	 FwmsmEHrilgjlBQxUXXdbOoo19dy5yYH/CR0I3R6Bok5kectGilKZn7C0s204NNEio//D
	 b0qd81dd3xsHMcZS+ITTlrZgqAquGS5QqDVcPXifbhEO7+99hvbBlxecta9o0EXXtSIxy
	 gVuL/ICJ5sBSohw4F00Y+h5on2PzqWThUqsHCo6MD+Z+VnXb/ubtgszJqzXWqlL0yTa6S
	 y4UOMO2gl1OL50lJPd2q03zRwkAZmwQ7maPCMV1sClNTfe0zOddlvou9BkoEGcJ8sjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIlN3aq4;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F53C606A338
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 22:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F53C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIlN3aq4
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-57e45405af6so505325b6e.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 14:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423225; x=1797028025; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GqomdsyHsCGVHH/3Fy7vWmtZLMQxUVRhXYQFqsTUomw=;
        b=rIlN3aq4ivK4HCfgr1fvn4abI97mD6kgOq48tncUBbqB70S51n6S0mkskmXT/Xo7pF
         M+Z+skRftkG3xkrztrSbcg3PCRBk0p6dRQlvbhk7deAsVNj4AqfA27EtqcmwdjiHVsKW
         cn0J1qb2/076Ds8xUMwpFqcew+Tfq1x4Nhis3hXq9chMwT4hLqGEcZWicQ9o6UpcBBN+
         eMgyOYOBVEWXjUlnHpmstCycvAHgzVKyUmn7ahhHiAsfvtYsbcgVlr0hjlTlK3HZVZZQ
         eVI8kY533ImVv6IcGWQ0IatOJO1zQQqJ5WFA8h2N6O5nxhprR0sjirJAPh3FuX6/q7UQ
         DLYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423225; x=1797028025;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GqomdsyHsCGVHH/3Fy7vWmtZLMQxUVRhXYQFqsTUomw=;
        b=NoIVQHY/UnrTR9ob4JbgO8D6/v8ay9USAKbd/v3dNfkohh7YwPjBstllW8Sc2pc2h0
         GbJh24Joes9xchQ7qRG5VeQEVPiYKHwvezwe8sf8p5/kY+KXeh7PmXMXHX0FQ6yyzZ0h
         RxusNnAhQ+tEUqCZ3GmfvFOJPXGFI38stxlu66URUJOMUOoAuH86Svt+LRzeA4nbcW9R
         h2I8wkX82JJtfCrIeGdEAEbf2Y3RSnhBdHlLlCV4UqKv2UFUi+dM79UIhCbunEums1q5
         aNGnVzf9FzZjlX1l1ztCCZoudUDMQVNq9jpR1WuBa4jVD54uFqnC7SeEv/RZGhUhozfH
         pWjQ==
X-Forwarded-Encrypted: i=1; AL+hErEYMk7lSm+YiDoZU8K9k4yTGBrJKPfrz+S3ssS7prO20YV72us9xUn8Jr94547yiDW+Tr8YSGQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6QO1O/Rjyfv+DzqoBQTO7Z7/ZlKOVnGGtUfF5HGhxXP1GqjCv
	9qZNKCbsn46QuG951fC/oWZwLtOIQFutGFBVxnwWGMjxnn3k0tstvXjv
X-Gm-Gg: AZFdTZd5G5Jk9QlSIVwTlT/1nwG0K5QSqINUrd/G5X2sDwuv4fbRbz6VWlK90XeCTZa
	FFVxUWzPj+rNuCJZcjG1aXYfFz70B8n1n/d5cbZ5VN46Jid5ztULDDlaV0V01+XpmtnTHFusBl6
	XvJO3NKXG7u1rkm/Lr8ytJMXKQJng32ClASWVwYE2ELzjTxNwYNLE3IijnWMScY40xB4KDWh8sz
	vrSPR7TVW4SMyO/QYadc6/FGm6Pkr4wszZFp420HeSqaE6l1wbCnAme/NxWv0K5In1aZAY/FyxQ
	NCvidbEuQ4jk7ZyG0HWeZz7+wbAgP1SjGt1o/loomxnb2xTCnpMaBAUREv7W+kjFnMDnhBibLIy
	4ZjX7BC1roCtxkQxHLuc7I9PyX3TmorjB+MOBuhWzK3olalOWtucDkVZMNcWCQaMYmvXP6TxRqX
	Ay2J08n3BW6kvJA/aXLcw8jpbrJjy9ZpNANENIdnJE+z0X6LRple1eopSeKh8FjJ/z3N6DPNQBp
	9lCgrgIC55+aTW2VMuqMocMlwak8ghKZbfX+PvyoVjxzmPSEegvHxQajs0FC+l+PM57eXhgHx6A
	/lT1VYJCTqhqZEPVX5tHrqaUtLDdDoXRJ7T3OlK0L/R/NOxzbBoK1WnTB79ovnbtyr5ER+vxvEX
	xAIK8o1NkNma2bNy5CgcvAsRJUT67KVaSmT4RqCzDMjqwu9AOuzrlsuVNta7ZDg+NWSZecOBBR7
	N8euaHrDn9IEJAI3qegPpMmpq8xQjgsLnqokCFdLtCzLQgukKDdOg9gvQ=
X-Received: by 2002:a05:6808:1383:b0:571:3ee4:9a89 with SMTP id 5614622812f47-57f207adab8mr4107581b6e.26.1796423225280;
        Fri, 04 Dec 2026 14:27:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f65fed6sm2407306b6e.4.2026.12.04.14.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:27:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 15:26:58 -0700
Subject: [PATCH v2] mtd: rawnand: r852: disable the engine when card
 registration fails
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-r852-registration-unwind-v1-v2-1-dd0e9ccfe31d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WOTQ6CMBCFr0K6dpQ2FIgr72FYtGWAMVJMWxBDu
 LstnsBkMsmbn++9jXl0hJ5ds405XMjTZKMQp4yZQdkegdqomchFyXleg5/1SAFcLQU47MkHp0J
 8gtm+ybawcJCmMtgVWqoqZxH0ctjRepjcm5+OlAeakMjpQiuPoJ2yZkijMbQXq2xsuIa0H6LN5
 D5HyoUnzl+BYnFAWWgUppTCiFs/KnqezTSyZt/3L+Lzb0sGAQAA
X-Change-ID: 20261108-submit-r852-registration-unwind-v1-5c7cef4b5a70
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Maxim Levitsky <maximlevitsky@gmail.com>, 
 David Woodhouse <David.Woodhouse@intel.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

r852_register_nand_device() enables the NAND engine before scanning and
registering the card. If sm_register_device() or device_create_file()
fails, the error path leaves the engine enabled while card_registered
remains clear.

A subsequent removal work item sees no registered card and skips
unregistration. The device removal path also returns immediately from
r852_unregister_nand_device() in this state, so neither path disables
the engine.

Disable the engine in the common registration-failure path after any
required NAND cleanup.

Fixes: 67e054e91924 ("mtd: nand: Add driver for Ricoh xD/SmartMedia reader")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/sashiko-outbox-204169@kernel.org/
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Rebase the registration error path on the accepted card-detection fix.
- Link to v1: https://patch.msgid.link/20261108-submit-r852-registration-unwind-v1-v1-1-e54be2c652c2@gmail.com
---
 drivers/mtd/nand/raw/r852.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mtd/nand/raw/r852.c b/drivers/mtd/nand/raw/r852.c
index 4d95795e1c3a..84d9c60d7909 100644
--- a/drivers/mtd/nand/raw/r852.c
+++ b/drivers/mtd/nand/raw/r852.c
@@ -655,6 +655,7 @@ static int r852_register_nand_device(struct r852_device *dev)
 	WARN_ON(mtd_device_unregister(nand_to_mtd(dev->chip)));
 	nand_cleanup(dev->chip);
 error1:
+	r852_engine_disable(dev);
 	/* Force card redetect */
 	spin_lock_irqsave(&dev->irqlock, flags);
 	if (!dev->card_unstable)

---
base-commit: dab547f4666f6649360053a95104b8c4480f46a8
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git nand/next
change-id: 20261108-submit-r852-registration-unwind-v1-5c7cef4b5a70

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

