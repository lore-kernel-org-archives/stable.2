Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607727;
	b=EWjAi76bQUOLNAWob5+DRxpLHFhXHn3KsdaYz5oG/VVOAeD+fYEazgMvo1XXinqjP4Pr
	 iDqVMV5FjM2O56wxiY8JySFOMU0oPoJt8ZQ4IAJgwesxB7yHIfisz4l31ax2gXZq2GQ+3
	 JwTSphvQeGJDJJnNUfK8vTIA1DF7nY3IIRENR56RhQrNQ0GopKTHHGub2OHsa1ZUQLKzA
	 XALnuG9oNku3DMHB7ASG91jVEbeM0SLMkvO55GoArFmRyKVVNRouIOpqKcMWFmWNfoXLN
	 utlhCO3DMnVmrLfqUV/y7xncHwlF0Elpqqb1yBIYm6/d8WZk4Sp5BSrJAb4sdHIu+xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607727;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=IeMR1z6Zr1bqmnVHf4wcCSrmBr/3+V9wGkc15QuVdxs=;
	b=BCF65VwBYbcCYA2sAxqUFQ8yTFocCygJNuWdxelHTXdRHo/eELv07/6x/GW6FgbVHZPb
	 vJsKzVnLRgHNpnTDOoP0rm6DaqGbZUpAzRq5Pe1XBKGWNtbyLaXTwo47+2jnmuwO2qe6K
	 IbgkAjaa0TZY85cbpjBAU8S3WAwSgW0E0eOBb2R62hENSej7SSSTkay7bMID/PSzrAR63
	 fqZiWQK6AYlLZBQTWzeiP8oWGTsUSNvCYEbreDRzw8FM1i8VHNUPL3p520rwbK9te2b02
	 X9+Nd/LLPM8ZiGkzlEZG50W7pOcEYmQsOBDmN+UrcRx6ZNbZeqPD5PlEymFmRY8K2jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=aW4abY1Q;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66397606A324;
	Mon,  7 Dec 2026 01:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66397606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=aW4abY1Q
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B71foFY3540342, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796607710; bh=IeMR1z6Zr1bqmnVHf4wcCSrmBr/3+V9wGkc15QuVdxs=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=aW4abY1QXQvKFDZmG/udVyx0LRNG2D40zy2upgzWRlRzXQ4QEuqLNogB2nUEl1xjN
	 Uncz9PoI8ePo0C5CrW3//+8nO0QLgHNNPn3NJTPjcCF59vjlI/fbD3WZNwDFp/NZIk
	 IDY0o4LV2wUe7QAwEnH/bzJTLRcSrD76cICbMaMQBTd4CFebiUCLs9F2kRcV/oMmeo
	 s92pr9qARS1nP3xDq4t4KwM920N4odRBMmUicoj91hXtBTUGbRIuOTNlGpSfENmXAA
	 GFQ1m/s2SQtaJs273xwZc0t6J6cTODDD6fBjcu59CdLcroOAMKJJzprrmDHKUwfPlK
	 1ZfIR0PZQbGiQ==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B71foFY3540342
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 7 Dec 2026 09:41:50 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 09:41:50 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 7 Dec 2026 09:41:50 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Luka Gejak <luka.gejak@linux.dev>
CC: Kalle Valo <kvalo@kernel.org>, Yan-Hsuan Chuang <yhchuang@realtek.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	=?iso-8859-1?Q?Pablo_Mart=EDnez_R=EDos?= <pabloriosmartinez@gmail.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtw88: fix coexistence setup for 5 GHz
 authentication
Thread-Topic: [PATCH rtw-next] wifi: rtw88: fix coexistence setup for 5 GHz
 authentication
Thread-Index: AQHdhRRn/B/UUC+Obkq4RXKSkrkJp7dPUEyQ///tSoCAAY+nsA==
Date: Mon, 7 Dec 2026 01:41:50 +0000
Message-ID: <c55a5937d06e4d5390e65a6f5bbb722b@realtek.com>
References: <a373bc703fcf4ffab74861176117cd4e@realtek.com>
 <20261206094821.143089-1-luka.gejak@linux.dev>
In-Reply-To: <20261206094821.143089-1-luka.gejak@linux.dev>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="iso-8859-1"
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

Luka Gejak <luka.gejak@linux.dev> wrote:
> Hi Ping-Ke,
>=20
> On December 6, 2026 2:57:42 AM GMT+00:00, Ping-Ke Shih
> <pkshih@realtek.com> wrote:
>=20
> > For the FINISH case, should it add COEX_ASSOCIATE_5G_FINISH?
>=20
> I don't think so. COEX_ASSOCIATE_FINISH passes COEX_RSN_2GCONFINISH
> to rtw_coex_run_coex(), which checks the current band for that reason.
> So on 5 GHz the existing finish case already selects the 5 GHz antenna
> path. Since it also clears the connection flags, I'd keep the patch
> as posted.

Okay. Can you add the description to commit message? I think it'd help
people who see the enum in the future (weirdly).=20

Ping-Ke

