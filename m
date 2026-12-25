Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224453;
	b=XAhW9LCjqUn39jXt07BNhnpJ3pyYngILq7Vee3nfauSbv0X24tgWAdDQvgQVnLn+A6Ei
	 SYeMoNhvWt56tyhu5osM02md7uK64kYUkCK8lslvXhy3hpeDkXfn7WlKmb/bcqLJP/jjT
	 pT41bNUCMdAEcehJ9TJz2PprUA9YigmXGq3+7j+Ou2Iz5J1jf4Hykb+DdBY7eafCoC5BB
	 6LtrNJV7DnzhgyMky0JbhqqRFDtINcTlGVJMhwsocqacQykNGyE5KqDi/WblAb3X8H2a+
	 7zQy7eBuo+PgDZLRViMEjeduuLrDLVgYDK6n110p+s3xtrmqELItKgdiQhi5dBHoS5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224453;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=V2lllWP4hzJhchtmdjpLBS6Y4nBmj4mtv3GNZfsA/qw=;
	b=JTvQqF4y0RR+L0ezfhZxL75xWFMCxzNX5OEY6UpSoCQIM6q/cb54BGg0zFzivPUrr1f2
	 gB1tslU2CVIwLnsqgRq7lefaZLzNuNjkJp7GJlhk7qXhNYtsgFlLiqPrWmjV+0vJJAl3Y
	 ldw/Ub6TsqK5mWgx9ZAMIVhe7R91tT0j/aPi2hf+9jcqfQM4pPQghN20vTVZONfQC8mfJ
	 iz5lnWEV2xgb6Op4Db9nEhuxO5lWFz76HuD1FRziBxvbnwT71dH5cKz3Keh1ZBgPYvNOc
	 a/1wVo3fY77a0A6qqmmvjmFfnREkPFyutHNMKTqbg4PxqSEouGEyCStyWk3sUwhWoCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b="veJYqD8/";
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1962B606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 18:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1962B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=veJYqD8/
DKIM2-Signature:  i=1; m=1; t=1798224450;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:Dzr+pQwc2fowzkCK4yvJpvqy1xyH
   cSIWAxc97GlOoZAb1v4k1/BW/7I4Otcy0crxacOc1tBXsBFkK5LcqzYoouKmo/3E3IXHdtpExAx
   rNLhMbNrFFppPkGBgCsNYLc7ysCeilGBDhBgr35eo4faNct7qVaEvTrjMdkc45NEPegR9Bwklhf
   t6V3Llz7aezIZFhbnLRR1wahujb9JG+Zx+Uee+Gj9J7Jsxjr+xEDb4T/+onGpsO6gRGMtGpuLoo
   ssAowtvhVQRe1HxUexrhRI0EO7zwWIqjJSC7I+hbN/6GMN1mL3N8a9Mogq0Oso1D3iGhlW5GB+S
   v/6xJz3atAsXHw==;
Message-Instance:  m=1;
 h=sha256:
   yhLaPcJlNYA92bj9aZLZjZUf15BD02bUihji3TJrHpo=:
   ICSqk3isw2+A5U64gcpPiWoiv3dXyJG2eDUGZwfmm+M=,
  sha512:
   lD4DPaE5kircQz6RryNLTofd5deKtFWX6hxHB1z76IEIz+Djst9pxGkgVzeoR2meHeLPx5NcNbajgyNN9r9d7A==:
   K/iS/TAcenLq6Iq/SY0pqwsx8H8cdaXaIh/PX3pR9SmUu0TMQZttBjzzfOoIcS6pSXHpCNSyYnCvQwz5nnyn4w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798224443; x=1798829243; i=markus.elfring@web.de;
	bh=V2lllWP4hzJhchtmdjpLBS6Y4nBmj4mtv3GNZfsA/qw=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=veJYqD8/jiL9d287H+rm9odgFqRq56N2CC15k69Ao4RIwAlKlH5sgYvBw6tMSfEH
	 p/1KVg7uNKUxJ5WkgZVabbnCmdndR4EkQn+qqdZ+tLp+xE4aN+Zm4XkfkRl18SyGj
	 ZFy7x501a6eD2lO3LsZEySNcSJJc8T7CT/qDw2SAjaSldl/kcoHhktDKKYEVykMWh
	 sSZrL30vSR0cijKayo8Kau6TWPX9Bi0GuBTwWXPX6LIbMpx0xoOGrWLOHt8rr9zr0
	 G+H3XRjELWlh0h4kGIBYaTPMSF9t+ohGk7mtc6XZxuL9Q1pIuap0GJMrg7dEWcH0w
	 ktd6Ji1SofGFtKlOog==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MIc7b-1xbtWB3rYz-00CUo1; Fri, 25
 Dec 2026 19:47:22 +0100
Message-ID: <fd86f2ad-9a50-42c0-ae88-b9e292111a43@web.de>
Date: Fri, 25 Dec 2026 19:47:21 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Bin Luo <luob87709@gmail.com>, linux-media@vger.kernel.org,
 "Daniel W. S. Almeida" <dwlsalmeida@gmail.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: stable@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
References: <20261225041113.392-1-luob87709@gmail.com>
Subject: Re: [PATCH] media: vidtv: fix teardown order and feed_lock lifecycle
 in vidtv_bridge_remove()
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261225041113.392-1-luob87709@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:l9hyMqrdJoFY8Wyo0b5oQ9QsVWiqiSV2H4sF5SWLyQaOqccY1Nn
 nXEJIhQ3qIXgly0V5DdcE/xd3qF3iju8Bq/qHBo/YWs9G+j4ixmGOOUqIleTyyEfYstTR0L
 Tppx8Z5Ldd+gz6XE73l+MFW2F6KGSZcSU1GwhKMp4c8ClUXLHIhZH0G0O0Q8chSaKvnY5uS
 5g6tyTHkUQ401BXzSOgyA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:30Pq8o7K15g=;EQv9RLl/y/C+GDBKi8Nr69kq4VL
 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
 NsRAe2XBSk6WN9p

=E2=80=A6
> +++ b/drivers/media/test-drivers/vidtv/vidtv_bridge.c
=E2=80=A6
> @@ -613,14 +614,14 @@ static void vidtv_bridge_remove(struct platform_de=
vice *pdev)
=E2=80=A6
> -	mutex_destroy(&dvb->feed_lock);
> +	mutex_lock(&dvb->feed_lock);
> +	if (dvb->streaming)
> +		vidtv_stop_streaming(dvb);
> +	mutex_unlock(&dvb->feed_lock);
> =20
> -	vidtv_stop_streaming(dvb);
> +	dvb_dmx_release(&dvb->demux);
=E2=80=A6

Would you become interested to apply a macro call like =E2=80=9Cscoped_gua=
rd(mutex, &dvb->feed_lock)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253

https://elixir.bootlin.com/linux/v7.4/source/drivers/media/test-drivers/vi=
dtv/vidtv_bridge.c#L609-L636

Regards,
Markus
