Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025632;
	b=oVKODiB0ywi+xKGy6cs9hZ2CbYC/IWd0F+okTFjfVQfC/cZyRBO0eFLMUNMWcMWwQjXj
	 ce1QhNVvyG/nDt0Rld2fOJNdhohyZrVZveDR5iu0j9dyB7OZPzidNnlCXQSqke6T5h6eB
	 rXg1PkiQr0kREDR9tn7a+6EIqsI6H5bh9zvTKjjEJCnillLehjnPRw/DqajOjPcwfXkVK
	 FXyGy9j6Ig2j/VQX2OYs04RPipTWm3eHQTbZdhz0Yjvocq4XWOBrsQdhybtoMcW90ZsX7
	 Am/DN/dbzE6GLtDZCUXEE8/X8kjxO1fvnt2H9Hy34in557D8xtbEsTMEld2SuvUNdvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4urTcdtMIlMsCOEBZjPw6E7COHMS1IU0sTF+y4S9z0Q=;
	b=MuJZdqwg9dfdeaq4rQKTNnC97KNBvCzBrizio9IXc3uaoDOmm/xKBYiWcnXnB5zqpuDV
	 o0TBEtBMKJtmLPCY4YKwjFqD0bPHELkQmR/z8NodMsDs2aKApO8UaZGQUOM8ea4h7cg8x
	 syDlYGfJv/C9SbJ6eAPkyofagVDUQu+LlWnDmroZMK3PtEFUNOwZM9ZYVG4ATqyFnF6Mm
	 4cCbTfnlQkhKMfAKSNlyI03OV9PH/Ckhz76ru3G6pnxXYJHdG6f7fMB6BiSSfF4y4ovMQ
	 ggnaW+pVwaMk4Q7LFsPBj5XTFJYuot9ez8u44QDjHmP4tcHPcwmd19aZf2SH1GhyvmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqKHQCGZ;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE42C606A332
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE42C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqKHQCGZ
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-15ea896ddc8so16641119c88.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 00:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796025631; x=1796630431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4urTcdtMIlMsCOEBZjPw6E7COHMS1IU0sTF+y4S9z0Q=;
        b=JqKHQCGZzc/4dtX5Z362uDUWxyo5Q23siFKYLVsPWY9a09YLnyJg9z1go2jbIyyArH
         B8IhOk4dZo5V9Ad0HYCr5xprXkf/PKJFItAUYbXSAqhgNKzPO17f/7o4mymt524xtChy
         tE6EPMyg1m+Mw6/vr1rMwdYRz8rj9+7eW5dzGlftVz7WU+r53TCY1KnOjNhBwFwSq9YZ
         BeKT2+vrglEZGKBKLtwCoSTLJZtgFOrqwMpjDUIMyWQDRR9ZIQjN4Q9zGPvig3WOVNqf
         KY4PwgLdj0JwPbfDyY/jbh2OXntitY9IW073h0BMHGGtwBeVU6CyHSZifUDEkulpHCuc
         OYPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025631; x=1796630431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4urTcdtMIlMsCOEBZjPw6E7COHMS1IU0sTF+y4S9z0Q=;
        b=TUDp9JURgdCtr+NMjarrxjFKmfjwxnQIKseymo2jmSsKyoUlwm9ZYq79axomuTC6lf
         9SVTMW6FURrUcHJWqvJ38SVzAyADyCFuIaAMZf6AIZrrS2GGqRUz4VuofzJyRJX3qaEc
         MB0+m292j5g320oWamveX6IiFwCCdhk5jPmfMfb55Ic2/8Vo5C1Zo7YJX4Nbg1GKvkU3
         rFe66eUMZZ+QzMacvqWAE+ps0dg6pcoOdXJYminu6BsKsVsosH8K4j3tXNrkve9sez2F
         qX5IiJBpUi1IXwPF2zGSY6Hnvu9MkqKoioEny52dj7V2xmwPu/EXS0tT5H8THBdcQJxw
         RNYg==
X-Forwarded-Encrypted: i=1; AL+hErEwJqQrzEqNPXQdSOU5y/+fEnupe/d/sIt8Hq6Sw8Q/6Fq+XhLpkDNi39tDn6xhXMgL2X6WxI4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vrrO7m9Rc/GBUx0Ei+Twa9Wg1UXjtDuyR2dVRc755lzak8lFY
	4TFFzEJshgbUr7NkhHM8IRhRUBFfDJP6yGs2kydcAOruYlFjmTpbx3SC
X-Gm-Gg: AZFdTZdooRbneLgGXSQy+V9PtKclB20zB6iHQfQ5sGs9Ev1SvMslTSOIea+jF5ijWDI
	K09iI5WQ9vyxO5u+vk9uQC+PShoSg84TczZWfwXbZcJ7yFg5M6EJsNfemCVEztn+TLjFy+iXvRH
	l/U0BVOEaiET/tDdV9naPLokNWwpE5HCLW+D6yovBDRR4KODPA/zUytne6+ep+ADjojhw7gFWES
	pAgkEIKrvjChfq//SpL6OjxePnvKFr7BxMpFuG8fIKhykk/RCEksPfhbPdwOl14nlVHKkaNH+1a
	vCtcSkPl955vXxVuFK3k2S6hW1bfWsoOJWK+eZnYXylvt8pDv7L5+4jXYoFeCkRoLRdWUruIHhT
	emsQbM+oAmaT6j/ZIG/vdr/RqdhA7FAInrONbtRDoJdWwpPDeDL7M5ghmDK5TsB1CD9c6qtrLjf
	T6mlIQJXbop2MKLSEurUufDm3/7HHC0X1P1HTkP55W7QSOp88KJ0WTY5f9tiw/lEscIcf7mrkez
	xD1zhBc45sxZo07tpn2kAuprDuj7dsgkv8YRgN2H22D1O42B9g//gxCHr9LBnQo+tKaV/X/Fkzn
	UzJZu2hgPus7HmV8u+aYF9S0MJa+z3q5uYiHOlY=
X-Received: by 2002:a05:693c:41c3:10b0:386:acf5:b4b5 with SMTP id 5a478bee46e88-386acf5b7c7mr22813339eec.23.1796025630645;
        Mon, 30 Nov 2026 00:00:30 -0800 (PST)
Received: from amd.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm57568534eec.17.2026.11.30.00.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:00:30 -0800 (PST)
From: Priyanka Mani <priyankamani2100@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Florian Eckert <fe@dev.tdt.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Priyanka Mani <priyankamani2100@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] leds: ledtrig-tty: Fix memory leak in ttyname_store() on timeout
Date: Mon, 30 Nov 2026 07:59:50 +0000
Message-ID: <ee85f4614c5e030d7636ad60502249478d3c6469.1796024108.git.priyankamani2100@gmail.com>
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

ttyname_store() duplicates the user supplied name with kmemdup_nul()
before waiting for the trigger work to complete. If the wait times out,
the function returns -ETIMEDOUT without freeing the duplicated name, so
every timed out write to the ttyname attribute leaks that buffer.

Free the buffer before returning on the error path.

Fixes: 76675f69bed5 ("leds: ledtrig-tty: Replace mutex with completion")
Cc: stable@vger.kernel.org
Signed-off-by: Priyanka Mani <priyankamani2100@gmail.com>
---
 drivers/leds/trigger/ledtrig-tty.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/leds/trigger/ledtrig-tty.c b/drivers/leds/trigger/ledtrig-tty.c
index 3725571144d9..dde0d4172301 100644
--- a/drivers/leds/trigger/ledtrig-tty.c
+++ b/drivers/leds/trigger/ledtrig-tty.c
@@ -94,8 +94,10 @@ static ssize_t ttyname_store(struct device *dev,
 
 	reinit_completion(&trigger_data->sysfs);
 	completion = ledtrig_tty_wait_for_completion(dev);
-	if (completion < 0)
+	if (completion < 0) {
+		kfree(ttyname);
 		return completion;
+	}
 
 	kfree(trigger_data->ttyname);
 	tty_kref_put(trigger_data->tty);
-- 
2.43.0

