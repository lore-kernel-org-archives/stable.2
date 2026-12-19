Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688037;
	b=y3v44KYLC1HxeenMfXZwggbh5Qz5GeEq4mZHS5YmVT5gX4d2znl6UnnS3WEqVufjJZOj
	 8hp3NbZlN1EKELhmh8BgGUo6WAneEIPFLrBxfW4Mhqg3DWbFy/FntbMdhiQQFwcUi2/a1
	 N8bcrTRtY4wox/xqgn9ZE7drtNYECCiIpIvY6bqMhPfoa4IGmQaECQwC0mOmHlYaJW3aX
	 +sUtGU4rb3b6fcLj/pM1U7IHzSkOanmfltwMw7Yi3gSOqPFTVoJ0VKW0lu5vpL69lRLP5
	 AEM0dvqczy/bshk/IxHwXOtia6xZwUm3Jl3HsRX1otGmIHKVpq6zfcyaD9GEPdNIPpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X0IzaC6EA1YcTS1mkmiFLHzyIdmDUgPYNNIRpWr15Ug=;
	b=BQy2lFzZNtjjFiyc2ist5qCix4NFkk5FYerm8JcazdBDA0N2VTyAcovJmKuiNyRt0cci
	 nKF1d9se8CywZywK7bXELTrLNAuTmrtyaa3oBnsz+UoPLYJWF9RwCD+rAyQie3Txgwrnr
	 g6jT7cHAavgVIxZQD4/tBkg6ff1WkIdfSa2egKLl9Lc/ebpYfDxwtA7ykZkHd1Ab09FdN
	 ZlvoPrqm1WSPMyQL7DHNPnEXR0cg6eFyWUnJcKCF9cZkXB1YCZHj622xyFXMKU+Lg7s0E
	 Mav5/OA49XG4docXnnuOsDvlc2qIOkPRNZIhnSCbFwkRuHT7W+yMltV0yi21ozEUp0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WwCINUWt;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98CFB606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98CFB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WwCINUWt
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387504e3f72so239401eec.2
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 05:47:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797688036; x=1798292836; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X0IzaC6EA1YcTS1mkmiFLHzyIdmDUgPYNNIRpWr15Ug=;
        b=WwCINUWthDhLwWXj2TLoJmv81bjfD6CI8h5VYtU+vfZmbjPl0Ikib6BRvM8hZos8Ce
         LVhxLuqCRaXB8yTvVQV6hHSE2+YS/nBVYLRxeQsy+JzOA2SS5I3be6/02ZqAgXy7I1Gm
         TZtJqQyvdBUMNU2ygAhEMLJDII1GVW1uFQGZyf83bUhWriIwWw9iucK/1OzbFgFKfI2j
         Nsx0lFdxbGLMB203a7Jv67eKh0pKKpz9yxhTqsEKe3E/37t2hUm3HX2ew1Kreatuq2Ui
         Th5dJGb9eTHKc1e1QqFlSl+jIwbztMLs/QARYysU+dTvQCF3IHdeP8/Boc5uOI3YT6PS
         Mx4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797688036; x=1798292836;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X0IzaC6EA1YcTS1mkmiFLHzyIdmDUgPYNNIRpWr15Ug=;
        b=RnmDYlARaUNqkEYeXF+U6lJDNjZvDDvvMPxDd1BZhWpSNELpLLnfAtrZxj+z6KZbkN
         YY6rV0Py+ajZzOrm6+miH2ZYWt5Eo7DWl5GrUXmAPoOemuC1c5xlna+ggTn+zF90NzNC
         SgxCWmjVTbT29Y+GiX4JMB9xn1bcbjKLN45OHR2QAwhcbTJtcxIHa88dI+R1twTP95g+
         LVKUb/DUM3AWMBYGoHnZGmkPzbSriaCR7AngByYidzTYpnf3uNUm73mF2wYo6NEnYi4b
         cOcvWD3Aau4VxYn+J4sTfyKN5d6NxaiJPZnthAGHJrw2vwQBrD18KkXFifTQUDuy7k/z
         Nkdw==
X-Gm-Message-State: AB4q+uHQJaMmT7M70h0rxL6iz3/WMtWVg4DYXh7vGBG2bCnRgqJThfp0
	4hPRL1nxLymlf6hFOssP2iMKGBDAGnQTZuuMImQ6FyDLxpQiFmsmzhdMGjloWEmp
X-Gm-Gg: AZFdTZeozeFEJoR+T2LX97dXxv2ebNKHiQJCP5t9TmZty/N0sp48jaNfzAYHulpvv+I
	Rt0sS4wGMo0RbDlLTYu259gH4wh2+U1YoEyW3IeVAL02QRpEb6xHiS+6H/+nweque80AvmI4ZX+
	i0+fyt+MgAxVpoHvXyAW4GIkrcKbqupW3vat8pSFwWmWQ+U/0AYsU1H7LdWuOjlk8gVS3++yq3X
	0Od9zmggVW5muiqsd0JIKyZEqKivN8so6eJhbnIIhOFhv2Ku96eNjmUa3prHaQPw2jv42DYluMF
	x0L4TwWmHpboYPtv/3ujA/5FJAcWW5rApp+MzQOk0sb3mVPZFAJ5uU/i0Tg+4X2vXzryOGQI3xB
	cjNGxkeqIcCIOXxlVWlTLdyzTetz26Io0NsmIV1WsyJ4REUDbV4QNehkqQtv36+PkBdZb54q9bc
	lv3jF/fV0GQ1ZRZkWlI5Le19wh2VsFngnOwxyi3V2jPucWuy2RFJlcThaGveL749cMMSu/9NLwK
	yoF5e/VknumG+4VpEHsk1kAlzQEEuO3Qx1EcE6LO8kcyTWSGZVn/DmI0ld7MWZQfYNNxQOHEBn6
	H3OkCydEhgij/0BrSUG+zhFJqo4DmMRFNQPSJZqyQT5LtSZoeY52gCzG9GPkKaR/H09V6IJ/FOh
	AtiJDvCA4cuHtY8VYvm9Zm7B1MgodKc4GQYuv7yTi1O42R3y5gr+v0f6/gcV6RssC1aZX24LGik
	Rjq9lyciyLwO/OSlY7xDgItbzUkVzkCgbzTzxEO/Fd2iVN4DkMXkDCng==
X-Received: by 2002:a05:693c:220a:10b0:38a:43c0:9a5a with SMTP id 5a478bee46e88-38a99fc1ac2mr2550138eec.2.1797688035482;
        Sat, 19 Dec 2026 05:47:15 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:18:e4e8:2009:ffd1:b823:f86f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm6165065c88.9.2026.12.19.05.47.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 05:47:15 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: stable@vger.kernel.org
Cc: Ayush Kumar <ayushkumar2.0ds@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6.y] hwmon: (adm1029) fix out-of-bounds read of fan_div in fan_show()
Date: Sat, 19 Dec 2026 19:17:05 +0530
Message-ID: <20261219134705.71185-1-ayushkumar2.0ds@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <2026121917-overdue-broadcast-62c0@gregkh>
References: <2026121917-overdue-broadcast-62c0@gregkh>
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
index 9a465f3f71c8..2f4031e3a6e1 100644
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

