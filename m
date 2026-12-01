Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152658;
	b=2sCYNMWUd+jSs6xP1j175TSys4C5CEjAlw6lp4Ug2pMdZBfuNtP7gU/An/qZghqAVLXp
	 bcISk6RnxP7kfg2veUvSRX2+wrqlo3aplOlNkne/E3nNlNzt+YPrx33uM/jclnvvvKb7v
	 FxcZM1Alx4oXDY8I6pZaQGwueNeDnt/llPEfwrDkDsM+F5N3bNg53muPk+L9aRqRbmDx1
	 GZlYoSYJ6MsWIPn4nO29CcggCg2lMIJ0ITSRhu1jYSg7dED1YkI3DtZOnkFhNh06V4HXM
	 wBXk/OLljhEvlhDXbrpBVRBNkTnAjRwMvz5ijMkC7vlOqGrpGM1AM62xVRW2YgszWDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152658;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Reply-To:From:To:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Feedback-ID:X-SES-Outgoing;
	bh=Py1L7hdrzxQR3cq4eqqDNMxJa8/En1jzWgZUz591GDI=;
	b=jZOgnJClX3lMFVQ/D5/zn4g7G49rqNt5slz45fn9dNONNctpVkRPr7OVfprmo7FwETEe
	 jGUhKepW4F9oLoezTnyQlApK/h70jzfOcmXmdlJUAUNc25RCfTd50RCAJ63/w18QoEDot
	 epyJzB3O8oEy57aSa6UAyfb+F6MA2wKWVyrY3+e1U9Ez5k9KWBjj/V1lrcPcdTB0FbtFw
	 holpXY/NN2h80hkjWGt0QSUASiJfRHHZ9MkWOJeudc7OLW60i/Wb7q/heXx2rAfylyyRf
	 muI12KfHKRXU1NgHC9QltfZ679lQ4trSjnY4hyYJb50xJroXSZMv0ldfnHzyubAwFCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ellebelle.com.au;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=ellebelle.com.au header.i=@ellebelle.com.au header.a=rsa-sha256 header.s=kt3co6kucy4gs3ltu5eavzfgscaknibp header.b=hnlOXo3c;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=jgE9EUzX;
	arc=none smtp.remote-ip=54.240.8.35
Received: from a8-35.smtp-out.amazonses.com (a8-35.smtp-out.amazonses.com [54.240.8.35])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574E3606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 19:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 574E3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ellebelle.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ellebelle.com.au header.i=@ellebelle.com.au header.a=rsa-sha256 header.s=kt3co6kucy4gs3ltu5eavzfgscaknibp header.b=hnlOXo3c;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=jgE9EUzX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=kt3co6kucy4gs3ltu5eavzfgscaknibp; d=ellebelle.com.au;
	t=1796152657;
	h=Reply-To:From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Py1L7hdrzxQR3cq4eqqDNMxJa8/En1jzWgZUz591GDI=;
	b=hnlOXo3cMLtVywQhX2sa4QfISIQe8YUa0fqVgJjjVaVqmByGOlAsp9FaVe2sheeV
	tbcHmveVdcQAGsY8BACTfBoaSrBGHQpGS8RW8aOt1N9b7TQhbBDaxGY9tBJzXA6t+m3
	jBSsdk93h35eCI6RmgilX/2o6zVhkbt3ulTPmuMg6WOeBaGH1EQxtb+VAxbMFQ8eN26
	hzjdxr1z+DpxAsiT+TrH17XHlI94zDgyRvqBLPESb0inFEngwzM2aMeSEQmPJY9K6fm
	mBrVGoC6ANUn8SdPPkpl2KIXdepdVMq2/Y2Sho2KogKgEwVLXmX3Z/U4vlTA4rrv/cS
	RmUZpDYecA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796152657;
	h=Reply-To:From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID;
	bh=Py1L7hdrzxQR3cq4eqqDNMxJa8/En1jzWgZUz591GDI=;
	b=jgE9EUzXQl2Lr+T/K0HO41dDVvoxgv5r/lKONhMDHjd1YySqCbJVoehTNOrwl1jf
	DXJqTCIvtwCHgrB4xIM+eIL89JbxZB8Al6JruxvL4t//SfFdyq61eKH7tubBET49Qov
	zoob5z1ioVI+AXYCgP7ECe5PoP1dMuYngv7j4l54=
Reply-To: account@financelimited.co.uk
From: TW - Finance <linda@ellebelle.com.au>
To: stable@vger.kernel.org
Subject: Refund Update...
Date: Tue, 1 Dec 2026 19:17:37 +0000
Message-ID: <010001a2330a85c9-24fe20bb-f83a-4ed3-bcb4-b6956e384f20-000000@email.amazonses.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Feedback-ID: ::1.us-east-1.irwIOCDiAcdB/X3yFhqxUMr+pKAOBuT5ojFT/KRr2Rk=:AmazonSES
X-SES-Outgoing: 2026.12.01-54.240.8.35

You are qualified for a refund of accumulated Trust Wallet gas fees. Contac=
t us for claims process. No claim or processing fees are required.
