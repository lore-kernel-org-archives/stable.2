Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384946;
	b=EAnRzykO0mcv5wjgXB+Ura96YdfYfp9vioUJABn9vzzMBBwVIYgd/D0laX8OMyRTkdLj
	 p2O1YYEWV2MNpUJaI0hx9D8QJ36omZ8bnI9xaACSujszgYdnB0kQ8nDv5VxU9QXe9CRos
	 7D8BoBR2ntSzJulidaUgTkY4n83wDpUXjj/VA13dxg+IaVYGQ1GI/vwRgwaFBzjv5UOJ/
	 oGrfdxjbjILRo/BCrYRZMrGNTVjZQwcgZgeASrwZ6yuAqY87yrXNqRU5pd4tBykRAc6Do
	 ysa/IWE3q1I4zShTs6vTYnPYYKh2JQEi4XIvDX5jqUIdr+Aqqio/spPC1CBrZLJSHoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384946;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=UjL0yHind7+ccg9tN7cWR9c9Oxu8k8ypPniQ1d2IELs=;
	b=XE4TCFNVADiwmBoTUlF7xRZ99izYqAYlNM3dah00p2WFVuYNVw2O/RCSnx8xZm2PQP+/
	 4130Mxfd6RYYreBJmuD56kEsCsjkNq7lEGqPEqoeycQPURhvnqYBny0gfnaw40AgRGZS5
	 vW/rYLaE4dRbIQT06lsqXkRRm9i5MP0o04S4LzQu6dAzrUouskl5KYjNLkCxlPpjiBIry
	 xa6HKLY2SksP9nWti2LBVkXWws5xhD8CE5TrjKfWDyaGMRGqauK9cmgemECsLIXEq8OY4
	 bDJbyCzO5cYaKKwKy6tb442oerfG8RdRva+p8ZqlQd0o+nqA3JaFFmaj1RcJ5SHT3xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=csXUqYnX;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24FC606A31D;
	Wed, 16 Dec 2026 01:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A24FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=csXUqYnX
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BG1ZMXe8359896, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797384922; bh=UjL0yHind7+ccg9tN7cWR9c9Oxu8k8ypPniQ1d2IELs=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=csXUqYnXGgxedcmi/o37u8XhevTlbqzmII3ZflHx+KXJyac06Ue6AJPVRkt5pQpdw
	 DV9lt8WN7ZgoUBwwUiy/I+Ucw2Htbtzzi87hDUQMoOHMpAmNT9Qhz8J7E1kqlct7sP
	 FjOJ6/iYDWcvU2DnyZvE+d7mRvTMaq141ie089Rgc2aiG9Swo85GsNSTMKDn+ZGpmQ
	 MJW3TRmr/755DSUHsMtZLW5Y0EB5RR4PrDeF6JNjcCGw01s+DYasHNSzL8VVavjb9V
	 1+nnyYvSuhWzXqozRkWH5ZR57kuLP2V2pXoxInA0AR1DC63gbGxxHANIPAxmy3lLsa
	 NhIY4QxdCASVg==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BG1ZMXe8359896
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 16 Dec 2026 09:35:22 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 09:35:23 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Wed, 16 Dec 2026 09:35:23 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Shuo Qin <23159100078@stu.xidian.edu.cn>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Bin Yu
	<byu@xidian.edu.cn>, XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: RE: [PATCH] wifi: rtlwifi: Check for a missing H2C callback in
 debugfs
Thread-Topic: [PATCH] wifi: rtlwifi: Check for a missing H2C callback in
 debugfs
Thread-Index: AQHdjJgP5j6mWLCy4UqaKy5lvokDYbde4gEg
Date: Wed, 16 Dec 2026 01:35:22 +0000
Message-ID: <b6f58250b542479ba93ee41c0d07dacc@realtek.com>
References: <20261215132502.241580-1-23159100078@stu.xidian.edu.cn>
In-Reply-To: <20261215132502.241580-1-23159100078@stu.xidian.edu.cn>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Shuo Qin <23159100078@stu.xidian.edu.cn> wrote:
> QEMU fuzzing reports for rtl8188ee and rtl8192de show a call to
> address zero from rtl_debugfs_set_write_h2c(). The common debugfs
> handler calls fill_h2c_cmd() even though neither driver provides it.
>=20
> Return -EOPNOTSUPP before parsing the command if the callback is
> missing. Devices that implement the callback keep their existing
> behaviour.
> AI assisted with review and drafting. Compile-tested on x86_64 only.
>=20
> Fixes: 610247f46feb ("rtlwifi: Improve debugging by using debugfs")
> Cc: stable@vger.kernel.org
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>
