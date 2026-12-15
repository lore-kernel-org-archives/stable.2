Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331172;
	b=thsymt+HcxQiAkGoso171DLeyfxuqakeJZCFkMSLmb/QIVS91ZdXYU1kjCdK3xxuQ6t7
	 2fcMJVL4WyHY/naUZXI9ruqvLAhN0ZT0mtX8HczDzIiuZqewkXIcrT2C80BzFovNUpLzS
	 8lssYJi1JKrMAab0ztod4HU/UPL4w9P3GszLeOOKaCQuKlNi5+MxkqhRr4iYNJTmCL+b0
	 611XWU9LuZUhubra1ptJqhVqB8F7J8b6o5OuiOnbxOZno9b/WIOAo2UzooRXVb+Ff13Ce
	 grNeP8BX9fCmFmMDpPGimiwOSR+QbCYM7ny6Ny9PvHxOESFX4ihkOHUgbWHcncTNI9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331172;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WXgBzWKgn2rFrbe/0sEDThBJZVIXkZl+eN/FnRAoXZc=;
	b=zuY6eDOx5HBxpPlteDXiT+ku9V/omGKUwEOGiQaQo+NdUlwVb+qoVPwS5hoAMpjmmif6
	 Mw9QyvaQI1+t7908Com1fiYJA01RXkQrFZ0yA63vjjh2zWDntmm6qyudj7Q2o/8nvB8JH
	 gcPJkcZNTgkBXFProppU+a5zrh8niFaO5uOMYdcJ2MnfZRL+jiAvaPOs/F0uzjMCeR+y1
	 Drv/Mg9d1h82mskfaWyPJwWYajfX0RxLZcLkvUBCVWJicYiOd34xQYXMiyn+ORcS2lLig
	 eu/lnhKABlOZlBBfIkBR/Mg0wKQS2pY/LbewNCvwj3QjRRPSoBvUmjkxPSPrdLOZzKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=pxCamvNv;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46943606A31D;
	Tue, 15 Dec 2026 10:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46943606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=pxCamvNv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=pxCamvNvSdeIfS9BMraRuSv9tGDZp13HuAczXybl1v9Tr0YDX/KIWE4YFSVJzqYzqUzTHHuj+ViCV
	 vZuWBqytfJ2Jx7xsQsqB8FkZ4WaaKXMgS1bCnxdmTvgJkjLqJZYN0Wu8rjn3/VGSG5JAA4xafkntjC
	 gxCXNkVeFcg9zsw4=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b2118de3fc-d3493;
	Tue, 15 Dec 2026 18:39:28 +0800 (CST)
X-RM-TRANSID:2ee36b2118de3fc-d3493
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from desktop-c950f82eaac8410e-20260515094303939 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b2118de715-57e33;
	Tue, 15 Dec 2026 18:39:28 +0800 (CST)
X-RM-TRANSID:2ee16b2118de715-57e33
From: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
To: Neill Kapron <nkapron@google.com>
Cc: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	firefly0158@163.com,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+7b70c4a6021fd49c4151@syzkaller.appspotmail.com
Subject: [PATCH] usb: gadget: f_hid: reject a report_length of zero
Date: Tue, 15 Dec 2026 18:39:25 +0800
Message-ID: <20261215103925.1323-1-zhaimingbing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

F_HID_OPT(report_length, 16, 65535) only range-checks the upper bound,
so a report_length of 0 can be written through configfs.  hidg_bind()
then programs that zero into wMaxPacketSize of every endpoint
descriptor, and usb_ep_enable() warns about the bad maxpacket when the
function is bound to a UDC:

  usb_ep_enable: ep1in: bad maxpacket!

Reject it at the configfs store, like the interval attribute already
does for its own range.

Fixes: 21a9476a7ba8 ("usb: gadget: hid: add configfs support")
Reported-by: syzbot+7b70c4a6021fd49c4151@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/linux-usb/6a6cd7bd.1aa927e4.17d4bf.0004.GAE@google.com/
Cc: stable@vger.kernel.org
Signed-off-by: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
---
 drivers/usb/gadget/function/f_hid.c | 45 ++++++++++++++++++++++++++++-
 1 file changed, 44 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/f_hid.c b/drivers/usb/gadget/function/f_hid.c
index 428635e580bb..2fdee3cfeb08 100644
--- a/drivers/usb/gadget/function/f_hid.c
+++ b/drivers/usb/gadget/function/f_hid.c
@@ -1407,7 +1407,50 @@ CONFIGFS_ATTR(f_hid_opts_, name)
 F_HID_OPT(subclass, 8, 255);
 F_HID_OPT(protocol, 8, 255);
 F_HID_OPT(no_out_endpoint, 8, 1);
-F_HID_OPT(report_length, 16, 65535);
+static ssize_t f_hid_opts_report_length_show(struct config_item *item,
+		char *page)
+{
+	struct f_hid_opts *opts = to_f_hid_opts(item);
+	int result;
+
+	mutex_lock(&opts->lock);
+	result = sprintf(page, "%d\n", opts->report_length);
+	mutex_unlock(&opts->lock);
+
+	return result;
+}
+
+static ssize_t f_hid_opts_report_length_store(struct config_item *item,
+		const char *page, size_t len)
+{
+	struct f_hid_opts *opts = to_f_hid_opts(item);
+	u16 num;
+	int ret;
+
+	mutex_lock(&opts->lock);
+	if (opts->refcnt) {
+		ret = -EBUSY;
+		goto end;
+	}
+
+	ret = kstrtou16(page, 0, &num);
+	if (ret)
+		goto end;
+
+	if (num < 1) {
+		ret = -EINVAL;
+		goto end;
+	}
+
+	opts->report_length = num;
+	ret = len;
+
+end:
+	mutex_unlock(&opts->lock);
+	return ret;
+}
+
+CONFIGFS_ATTR(f_hid_opts_, report_length);
 
 static ssize_t f_hid_opts_report_desc_show(struct config_item *item, char *page)
 {
-- 
2.53.0.windows.1



