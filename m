Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796171;
	b=Ph6HjKVeCFJ/bRYiDOeKRspMO9B7naxS+SG2Z5ZctIOQ6zp+XdLQXo5DiDtYfiTm/MtS
	 cjMFc1pVx2r6en8+qVTrzJAqkdmNlTuCkJh1ROCPe2vIJ3l08sl2UtTu6eC2nC+nLCWqm
	 SBoAi8tojcAy3BZCIpVBPV6sPuCrT2MAgYZdHNGMaBpZbV8AxNIkQ9KDhkdp1wIQiidus
	 sn+NzdwM6tt6HbaTL7O0mQss+JJbah5LeAVWZTSP2UpEdhwCMbwrVyeQjq1xgU31+Cuk4
	 X+q3WU7lxULYj9WnuHkynS49NLaNooRSu9IkJ5LXAnORujOIGsK/PObkhW08PJRNRLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2f+Us3NLhteh/QSfYho6FPXa7r/N2tZ/lI8z2AYUn0U=;
	b=b6DJNUZi8EwBafDgeaR+IE2LViTLUpnIEVeHPrQ/l128Oby+NjF+LquvteLc7wRKuHFJ
	 VEy8fb7+179ddtrFiEj1kvqFre+rcmhPa1HmLLVH9a/iRArT6RNHrVjer4JUIh07NgvXS
	 EqquNluI8GtkDHO1XyOCNC3602Ixe0TBd2/1MdlkwAwhl8SwZrxNuujmcMAjTH1UINSox
	 75jY6TqM1JZbRirqRp7pSwacyCGYWehYhh/o2VR7cY9ucfNs612QBP+l+XyioSf91OLxo
	 bLNczAHf0KbnSnVStTUi/vn3LcZZkEDr8VL8dV06q+4DNigMSmslZssIvwz90cfcTzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0knunWrq;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3651B606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 09:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3651B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0knunWrq
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38ab8092b33so13039518eec.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 01:36:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796170; x=1799400970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2f+Us3NLhteh/QSfYho6FPXa7r/N2tZ/lI8z2AYUn0U=;
        b=0knunWrqQIBi9JTjfZSZBOBNPgu6EU6h4vw+EXOafWK/3meM74qdY5fN1f8gWq6tIt
         GM0B7pb7DDZROdUIDRhelYmf7UZdbB61MEuOPVY6XEr+JXUEiH8RuMERRuiu6tOf0lVo
         scbv8dnXZCwTVSkp4OvY+uDBY3nE0RgoQPeSQmsdmcwNbl9yKMNLY3rZvKKWVkvLL+mY
         Tnoz8bgoq2rVwMsAbyX6XV/MMj8/Yss5d7pDLHuDbhIIyrGmybWG9ZcVi3yUq23ONisk
         NniSPdT5LJgJXJCce/MMSG8T8Ipp35rlA0tdqY3V7dNN1MVNjogvpLOvTjdlfy38bD7N
         D3Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796170; x=1799400970;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2f+Us3NLhteh/QSfYho6FPXa7r/N2tZ/lI8z2AYUn0U=;
        b=1UlXpsxbZJtlh9jiXzOY7gKUYVVlBQtzEQAkSgopKsJ4bUJaO2P2Yw0XDi1HkI45eN
         udDzVg+OaM3AlfVD0Zi1NGozTDDCuOR5srfZ95nvaIOYzSQ/zrye4WC9Oj6ddmrIfdqh
         MUVK95izWxH4IiCaKlTIGtdhdwVONiAgRKi4dy6TsE1imbwcf/+zCBeXJfirfhx8l8V5
         VU5//hao0IqSkFswXwcNV8r8Ikmxh1RhIEqvKeRXBj02DM4DvXx4Yn9aj7j39MYkmCyc
         0fJA26Zhd6VcaWUeeF+bntdmetqLBh81IfQIDGa8/XTWRPNPQveYYzd8GqlagbNXylBG
         xosw==
X-Forwarded-Encrypted: i=1; AL+hErHaJpApI96ntQR9nb4EqOKjLoxe0R4ubVeTO5FkuB4uWsGuc5U4JCb3oVFYgmPUAnxT5SgTIXE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0RZtvv7rZl7gzQXM4NVFS56rOsjc8y7OeSSFHILkPm7AVLujP
	cECl51CWSdpQ7y+k2P5LY/N+yb0K05K1cCD550CuoPLfpus4pI29O5jXql1NFA==
X-Gm-Gg: AZFdTZekLs9zgDni8zZ5BE4HNFW9uSvKpdIeUuJuaNW55XcfJN21eSzSz5xgOl0ZGuA
	RzswCQewjvvw2zCOikHYMfFddslhyflc8ESHJYJCQGp3pwDznvmtGF7pQ953yyGuOOyNmEip7uc
	LzVgSePA864t9Ui556z4v02IuDbez2Vqv3XdTlc6TSocbJYBWyQdF/86CI5qrw/ZImoeYk9wNje
	zYWWgoviZ6os45TBPkSF213npMfPWO+7emP6rkS1+bURdlrXrSgd3ewtE1DBCi7z19asLBb3CB+
	UrTV2Yg2+yMRlux+hZPVQWAKWAYZFOy158dN7aMRDVOX58jkXb0Fe40ovSZqKCbDeigErV4cz4/
	jH3j6HDZ8+pDe2wrLsSesFx5f+Huq0sM2bJHZJ3pcanTq5wibNE/cNBEXegm/tZdjr2Cb0cpf2Y
	FvCXDGRUOSujRjTjU9WbLZqJrX7mQBNqG9SOjWzDpqfA0RFkt8kTEGKItpveLmu9rbuBxSxNzmm
	+9pysqFyFwysAiDXVeS6p8qbNKh2UWgndYSGBB9EHt5Ny/blufqlA+BpY06cODSXZwRYARjiX4g
	l6FkEwkhwrLdvpilrSkdmXxrw7ZQw6kTG1i3fIaKTpBzNw==
X-Received: by 2002:a05:7300:dc05:b0:38a:c38a:aa84 with SMTP id 5a478bee46e88-38b278e3df9mr38444691eec.24.1798796170160;
        Fri, 01 Jan 2027 01:36:10 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm44949639eec.5.2027.01.01.01.36.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:36:09 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Ye Xiang <xiang.ye@intel.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] HID: intel-ish-hid: disable work items on client removal
Date: Fri,  1 Jan 2027 16:36:03 +0700
Message-Id: <20270101093603.1855656-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

hid_ishtp_cl_probe() allocates client_data with devm_kzalloc_obj(),
allocates hid_ishtp_cl with ishtp_cl_allocate(), and initializes two work
items: client_data->work (queued from hid_ishtp_cl_reset()) and
client_data->resume_work (queued from hid_ishtp_cl_resume()).

hid_ishtp_cl_remove() destroys the HID devices and frees hid_ishtp_cl via
hid_ishtp_cl_deinit() -> ishtp_cl_free(), after which devres frees
client_data, without stopping either work item. If reset or resume work is
pending or executing during device removal or driver unbind,
hid_ishtp_cl_reset_handler() or hid_ishtp_cl_resume_handler() can run
after hid_ishtp_cl and client_data have been freed, leading to a
use-after-free.

Disable both work items synchronously in hid_ishtp_cl_remove() before
tearing down the HID devices and freeing the client so any running work
completes and neither callback can re-queue it during teardown.

Fixes: 0b28cb4bcb17 ("HID: intel-ish-hid: ISH HID client driver")
Fixes: e48bf29cf9d6 ("HID: intel-ish-hid: use async resume function")
Cc: stable@vger.kernel.org
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/hid/intel-ish-hid/ishtp-hid-client.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/hid/intel-ish-hid/ishtp-hid-client.c b/drivers/hid/intel-ish-hid/ishtp-hid-client.c
index 47cc2fb71810..2c8dc7a1ccb5 100644
--- a/drivers/hid/intel-ish-hid/ishtp-hid-client.c
+++ b/drivers/hid/intel-ish-hid/ishtp-hid-client.c
@@ -845,6 +845,8 @@ static void hid_ishtp_cl_remove(struct ishtp_cl_device *cl_device)
 			hid_ishtp_cl);
 
 	dev_dbg(ishtp_device(cl_device), "%s\n", __func__);
+	disable_work_sync(&client_data->work);
+	disable_work_sync(&client_data->resume_work);
 	ishtp_put_device(cl_device);
 	ishtp_hid_remove(client_data);
 	hid_ishtp_cl_deinit(hid_ishtp_cl);
-- 
2.25.1

