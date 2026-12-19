Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688026;
	b=IjeoC9hX/JuTWmnh7OEfC6GhONE7+kOwBMedn6twKZPcBn0pJ5Xm9sDSNMZILEAvRgin
	 aU0e3QgLEWUJQp3hcUGZq1y0wXhx7bMiqmUU362QhZV9S7AN055JohUFPmaKuxWTZp2MS
	 fzuloEiqyIT0D0kWWzHiLxfVaR9BNxwyVbctN3WNCdyrJ/8dssjrPqAqVXzrmng/cg1jI
	 g8ovr3xMRiTiFpREbmNgfXd5weDMzrNDRbDIVVFPCB/QyoOERf50mJdUsxD/9dxWJlKQu
	 wSjH6AehuIwFw25AcXWvldpbizBHbfOjS5JFXbUcuIO5xwOTrfJnMvaSWVl6O9GpCLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fnRc1ZYqF0yP+CxV5iso/GBcAAKKxYKiBm8owxqNRAs=;
	b=GurqheN1Ne8YY9qc9gojFRtmYNpKE8uaFiqxP8H2KbdFvzdIXwsgacGORPnmc12OHs+5
	 dABotPNvvWk83ZJQQQs4jkS0HzKpkOf6B0kx5UrXWWmViVv/+0KgEGWKyShj2QGBocCLS
	 3/QNFO8G5ftSKdPTz4ZXr3WjY5rrri1iahKba9KQ42RNzs7UGuMHl5rIqOOcrsz2SHQHa
	 ROi4diRP4ghWBga3PhoxnwN87Fe4oiqiO8LMMUMMuMoOQyHWyzwmm7+Xo1Vdhm2vN7Amc
	 lJLalrx4Sg2cEvvH2tzdm0LNENH1KS8YIHNogkTAk7J4XxVqxJJo2FMnakBkwie1c8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKaZoTZx;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC2B9606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC2B9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKaZoTZx
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b775568b02so60823c88.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 05:47:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797688025; x=1798292825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fnRc1ZYqF0yP+CxV5iso/GBcAAKKxYKiBm8owxqNRAs=;
        b=JKaZoTZxmZnttGMw4JoHC+ArH/PRgv4qX2BA3cIpZTrTNXXFQMI4+dce3k5CHNtlnP
         iQRAcQxAXXjb3jqJhLn8dIIAHB6Lluz0ISgfcNIeniSpwavskE2OTPPT7Ach4A8cb7bU
         /Glbq26lsZ6PFH6ADT2nDWvfgu+UJ2WHtMblAI/0G2XsuH4V2ZgJLCdttHs0GQ6QT65c
         KH+RYKEWsUTOOLS3J0/oGR7hx+GqQsU+po5H7edaM728lgABq6KIpoTa6DUqJCnI8T8B
         riE2jFFTrmoeiJk+/kTnhwrTrhCh6V1jNJa31hhPEJvgz4i/4qwASHaFhhBcfVeI6TxJ
         ribg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797688025; x=1798292825;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fnRc1ZYqF0yP+CxV5iso/GBcAAKKxYKiBm8owxqNRAs=;
        b=rGA0FkJ1YwidhF/lhvtPcaAGPSaq1vGhOaVq2t3VKAPRRGnStqEqsKXap7rxW4fPoK
         Pg2LEZCDnljLWz3oT+RQKTEros3FdjvmVVrEZanoEGC4nVpxjw31BcZBb/4bzCxKGCHr
         6paKSBBU47MJZGr+/JHDYtbROAXewWL4z/nho/c/vxnijMqGtiVNnhrN5PIfV9EhxNJv
         8f9RH3EjXW9HYPgfuA7K+vrBwAULp8GkUWvjhK2nVjb/OUJsIHfiH2QsT6Jh9152R46p
         jA2zGiRrFNNyiSlBHdBX8SsurNvU8C0mFx5uUWlTdRnCKq/BtGlyedZvitbAS6QSa2Gb
         NAjA==
X-Gm-Message-State: AB4q+uFXUJdPs4HsKrmhwb4tsDn5170qtvb4S5O4iXABRBmZDXlM5UqZ
	3BHEEBlEpRIU7reQQ3rzLjtlhB/VKBEd2fUiiJ5bfDl8axoWMnKv3vP6PEtWRtn0
X-Gm-Gg: AZFdTZd+9Cb9bKwhoItzE+0jWnkCHwlu7V7XhQ1EzeWuk8l8cAVvVt+Qa3dqokX2PHj
	AMRubCGAk53LFP2lCfYgYuzOZw/PKUyzE2zpTpUlvLK4XZJHxfhr7mzchrxOzO42wLtS1A2IMzi
	xUMJdSh6Hrxl0Sb8zRTaRrmuGL+EPd5E9xBWZpB17RcxKhnzcwPuxFGvCsvx5esZlF/V/LYvc7I
	JcBaPTCwxkmE42rZeLLRvjJIDH6V+IPFJLfyyK1mClXrfgp99mSY/rrXGlwbYuucpp/EOjyAl7r
	ZNusWpmk2vMkgvvTOkl5O9xbggglPbd1fdM6h+qzVuzwEJXgz/z/HKSCfcLwoPhYNCvqbpi8mOu
	qt7aJa2wFnqJrHsHwkuhp2+nXY1uSNfCTBXjk0os9XeIiTcjHDEja7SGq4cieputWso/VNEvmY2
	fqT6PXbP+U7i4r8HP0R53oFPg4B9fldc5QsNmbxrycG+WMK/RDZYkBDghKo52ZeiQ1JbN3R+o/1
	0mab/pIPVcrEexI5TMW9oG8TJ53KzpFlxnSQjAJG41CJGPf89QH7VCvqLw/jsLTnU1rg3rhOVn4
	1/1W1Uy+dZCefjvHe5xU1thYe1tGbWdKbCYA+l7EST/8SXFCZlkvuMCKnl+mE08jsY7kU3/dbG+
	8Tw4jH+HH/VUbs7V4vy77Os+AQuiR5d92YY6ptML6cnriFftZqcajpYlGzMdPE3j7Mb86MUKb+Y
	U7ms7dCM50h86fBnP9HlZzb7Xd47AkRJ0=
X-Received: by 2002:a05:7022:b182:20b0:1bb:a6af:5c69 with SMTP id a92af1059eb24-1c14d59b620mr2673838c88.1.1797688024492;
        Sat, 19 Dec 2026 05:47:04 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:18:e4e8:2009:ffd1:b823:f86f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade2d5sm5959874c88.2.2026.12.19.05.47.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 05:47:04 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: stable@vger.kernel.org
Cc: Ayush Kumar <ayushkumar2.0ds@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12.y] hwmon: (adm1029) fix out-of-bounds read of fan_div in fan_show()
Date: Sat, 19 Dec 2026 19:16:29 +0530
Message-ID: <20261219134629.71147-1-ayushkumar2.0ds@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <2026121953-decathlon-sycamore-17ed@gregkh>
References: <2026121953-decathlon-sycamore-17ed@gregkh>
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

fan1_min and fan2_min are fan_show() attributes with index 2 and 3,
which fan_show() uses for data->fan[], a 4-entry array, and also for
data->fan_div[], which has 2 entries and is the last member of
struct adm1029_data. Every read of fan1_min or fan2_min with a fan
reading other than 0 or 255 reads past the end of the driver's data:

  UBSAN: array-index-out-of-bounds in drivers/hwmon/adm1029.c:175:20
  index 2 is out of range for type 'u8 [2]'

and computes the minimum with whatever follows the struct as its
divisor.

The minimums use the divisor of their fan: take fan_div[] modulo its
size.

Found by running the driver against random register contents with
UBSAN enabled.

Tested with the same change on Linux 6.8 against a simulated chip, with
and without it: UBSAN stays quiet and both minimums are read back. Not
tested on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

Fixes: cae2caae7825 ("hwmon: New driver for the Analog Devices ADM1029")
Cc: stable@vger.kernel.org
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Link: https://patch.msgid.link/20261211202751.72157-1-ayushkumar2.0ds@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
(cherry picked from commit da769950efffad05ea688190a8c9ac920067bb53)
[ Ayush: fan_show() does not take update_lock in this tree, context adjusted ]
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---

Notes:
    The conflict is only context: these trees don't have 9eb4fb93069a
    ("hwmon: (adm1029) Add locking to avoid TOCTOU"). The fix is the same.
    
    fan_show() in 6.6.y, 6.12.y and 6.18.y is the same as in v6.8, where I
    tested this exact change. I have not built it on the stable trees.

 drivers/hwmon/adm1029.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/adm1029.c b/drivers/hwmon/adm1029.c
index 761c13092488..b85177d0b5e8 100644
--- a/drivers/hwmon/adm1029.c
+++ b/drivers/hwmon/adm1029.c
@@ -169,15 +169,17 @@ fan_show(struct device *dev, struct device_attribute *devattr, char *buf)
 {
 	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
 	struct adm1029_data *data = adm1029_update_device(dev);
+	/* fan1_min and fan2_min (index 2, 3) use the divisor of fan1 and fan2 */
+	int div = attr->index % ARRAY_SIZE(data->fan_div);
 	u16 val;
 
 	if (data->fan[attr->index] == 0 ||
-	    (data->fan_div[attr->index] & 0xC0) == 0 ||
+	    (data->fan_div[div] & 0xC0) == 0 ||
 	    data->fan[attr->index] == 255) {
 		return sprintf(buf, "0\n");
 	}
 
-	val = 1880 * 120 / DIV_FROM_REG(data->fan_div[attr->index])
+	val = 1880 * 120 / DIV_FROM_REG(data->fan_div[div])
 	    / data->fan[attr->index];
 	return sprintf(buf, "%d\n", val);
 }
-- 
2.55.0

