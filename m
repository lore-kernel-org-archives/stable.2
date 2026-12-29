Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507833;
	b=GiP1NKMDxAJuWXuDG/VWNJXib2vLj8FQsL1R95Kn9Xbp7cY96e+H2hcNhfqRqiLampdj
	 NOb+rleh3uOlni5XdZxoMvDfurYEk6WveBgPAJA+p3d2AQHG7wkjgXWDYPne5iP5/zXBn
	 g+/waNH//IGbMQDaWksu3Sl4uvfioIk4HwbxFGqw5QZExE0XEEQQwWQvjwe9DZ6SUdwdF
	 adQWpyroMh1opBiINxem0vRuXX4V1IPXPepFkppNpp06uvjiu2CDD5qiQXYBdSNddD9Ft
	 jb432byERWW69kJKhRzPPc+eEUFuSNKK9diQekWTovfXowYDw2LH5xHv6FOyqlpRB2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507833;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=+I20Mr7DAzzwtnVua+b15QZ5Bvjatyt1z1tvBYYjvGY=;
	b=JNjiyCHTX1VCjQWSavNTqxzkby4Ovj9YVqC6VbtuahsveB70jnOdCY4goh8NeSvti0Mf
	 4gQp5tKRnoIY4IapX0EQuK8F/8ThxghQbjveWOq1cAwf/kYy7iZU9a8OTZQIJF7GlDVys
	 cxmoiT19sM4HA0pvvxd2vhwiXw/2X09enwcT74yU/TWG0DKxj9Vk33YjW4hL2LAo6YodW
	 d6IqsYA5VLdMIkSrTHZad7WrX+/N4hi73qX0T+c0JgLwPYaZGHgAyzWEWTHX3WEkWPy8U
	 V9yAoox2u56V/K5tRqHuqiMdmHjEZX0sn8zO9cIV6dglffxd0mCHyiUScWmrZcrM3qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Y0GmA1oL;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8F3606A69E;
	Tue, 29 Dec 2026 01:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF8F3606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Y0GmA1oL
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BT1ULYz82868890, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798507821; bh=+I20Mr7DAzzwtnVua+b15QZ5Bvjatyt1z1tvBYYjvGY=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=Y0GmA1oLkd2KRngzhHII8NC1YqZy+9uDcENWArZCosBea/JzYVsTNwWRO6DSH/+oW
	 kg1DVau94iJYWLZTBJiK0VDQ5F7oPAq8EDmYODk1bIs40zrtjTz61EyUrY8LPoqWmp
	 dsJLa8e1rZbj+PQF+9g3nmKEJwjCrAjROLzk3stEsRQNFxyZD1QIyaW8AlW3KLoq16
	 fqYw6E9WGxiIAATz73sfRsimyXsoTwp36hbzsNLUsmMdQR1Zqq0XMHshJgJmXBAFxk
	 2MsrxJGqLbqGMPVu8ZOE/GH4WCqhMTqOjvpxklQesbHGs/dK3bA0Y4iZzuMESM7Yvm
	 k8xZTMIXo0WIw==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BT1ULYz82868890
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 09:30:21 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 09:30:22 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 29 Dec 2026 09:30:22 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Jeremy Fareau <jeremy.fareau@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>, Luka Gejak
	<luka.gejak@linux.dev>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH rtw-next v4] wifi: rtw88: restore the control frame filter
 after restart in monitor mode
Thread-Topic: [PATCH rtw-next v4] wifi: rtw88: restore the control frame
 filter after restart in monitor mode
Thread-Index: AQHdlsXZ1vHdWJBPFkieKAJYxhY+xbdzOhQg
Date: Tue, 29 Dec 2026 01:30:21 +0000
Message-ID: <560b532c4d8b4dd2b92ae91ef693431f@realtek.com>
References: <20261228122027.110673-1-jeremy.fareau@gmail.com>
In-Reply-To: <20261228122027.110673-1-jeremy.fareau@gmail.com>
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

Jeremy Fareau <jeremy.fareau@gmail.com> wrote:
> In monitor mode, after an interface down/up cycle, the card does not
> receive any control frame anymore: no RTS, no CTS and no ACK.
>=20
> This happens because REG_RXFLTMAP1, the register that filters these
> frames, is reset to the chip default when the chip is powered back on.
> mac80211 does not call configure_filter() again, because from its point
> of view nothing has changed.
>=20
> Remember in configure_filter() whether control frames were requested.
> Write REG_RXFLTMAP1 when monitor mode is enabled and control frames
> were requested, to let all control frames through, and set it back to
> the normal value otherwise.
>=20
> Tested on an RTL8814AU and an RTL8812AU: after a down/up cycle, both
> cards receive control frames again.
>=20
> Fixes: ed51a86b787f ("wifi: rtw88: Enable receiving control frames in mon=
itor mode")
> Cc: stable@vger.kernel.org # 7.3.x: a8429ce158ef: wifi: rtw88: restore ch=
annel when leaving idle in
> monitor mode
> Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
> Signed-off-by: Jeremy Fareau <jeremy.fareau@gmail.com>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>

> - Keep the Reviewed-by from Luka: the rest of the code is unchanged.

Luka, could you take a look at v4? Then I can take your Reviewed-by.


