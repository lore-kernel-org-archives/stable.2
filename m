Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=116.50.60.190
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796317846;
	b=cIOA/Re7ztmq8oQO6jEWTqiiLyV7/NkqlZWAPjfOwChAdp53Tw3enLWbaWcrdzxkbUMX
	 5jsSlN2PNqju/0RhsePkn2JH9/6of5wH/hv5d+HFJLgrXEgnr1KLMgjSoEoiBEGHLCN2B
	 1yjp9cgJafcx9rYkNHeggdw22I9XbQfRcaIoZBBYHWPcoCqa7MwDL+DuqFgoPpk7i6tDs
	 c4Uk51dzO+fYfianytE4XZn3NwhkLpbmucRhx8pOislr0vNkXLJXpz0BYEM36ri7OE2J0
	 8exR/G967Avcn0ctJGBw9qEz+jnF11WQcf51JZEqD6ZAKOkqPPHzUVqEhZpuw+cWu8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317846;
	h=DMARC-Filter:Received:Received:Received:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:X-MailControlDKIMCheck:X-Forcepoint-DLP-Email:
	 X-MailControl-OutInfo:X-Scanned-By:X-Mailcontrol-Refers-To:
	 DKIM-Signature;
	bh=h/KnnhhOCgeT6RC7FeBnAu9tf+y3ymXg9/JTR4+o4cc=;
	b=w2nYJJpVrC0ocKotvJxUNVgS63gi+LSV3osT2c6V2JtIuK1V5VgQFgdtfCOhw9JwBx8E
	 lobze083t7pyySYAF4BixaXXVjBHQd8qtX33qIZgYV08mEWR5Kngs9ednjxuC40K1XDrY
	 aFfYmRghGxHa30XiQLKNVrdv+rBoOd/GRX+8wUOhCJs165AamNsv2s74f/k/DvVmlYCSA
	 8EUXYwefWxmU/wUwkIl23byqBzVfV0nfssuhNebolD5HmoyTz/GRfLIbRghd2DNYPvBAq
	 htIljYMaOGbGzMEC5NSCx9M2y9wgPDDBOtwLCKjkyLplUdq+F9rDrEHRqeiMrYq52jA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lycorp.co.jp;
	spf=pass smtp.mailfrom=lycorp.co.jp;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=google header.b=Tt6yPppH;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=kBl8FmyI;
	arc=fail smtp.remote-ip=116.50.60.190
Received: from cluster-r.mailcontrol.com (cluster-r.mailcontrol.com [116.50.60.190])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555C6606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 17:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 555C6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=google header.b=Tt6yPppH;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=kBl8FmyI
Received: (from mailcontrol@localhost)
	by rly04r.srv.mailcontrol.com (MailControl) with ESMTP id 6B3HAeQD3547245
	for stable@vger.kernel.org; Thu, 3 Dec 2026 17:10:40 GMT
Received: from rly04r.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B3HAXib3545577
	(TLS bits=256 verify=OK)
	for stable@vger.kernel.org; Thu, 03 Dec 2026 17:10:40 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly04r.srv.mailcontrol.com (MailControl) id 6B3HAXkS3545558
	for stable@vger.kernel.org; Thu, 3 Dec 2026 17:10:33 GMT
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by [10.82.0.114] (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B3HAVBC3544823
	(TLS bits=256 verify=OK)
	for stable@vger.kernel.org; Thu, 03 Dec 2026 17:10:33 +0000 (UTC)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd48746a49so46320a12.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 09:10:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796317831; cv=none;
        d=google.com; s=arc-20260327;
        b=Xfjmctfp3cx3T4+K+EJwdRzDyth/K8YYkX/HXwYBvUnv9j4J6AZlZjpNZhu/10/JR8
         YoidrVPeFV7jTuLRp6sHcBgAYmZnDD2KjOaBzsDqgyEZYShvl+XduDmzFn6YkTjJ0lZz
         x4dq2waq8TiQ/zKmy5srlglKVDSA6aj4aZ+TJ3B9mJ9gIZpaIQi0VqFyj70jfSXpevlk
         QPsnXuH1zfob6xiXNQERMru9fgOztQixuurG7mSZi47BNTuV4Vtw1Ii+dm8wSmoHSig5
         euf3BuiCZWLkTxmVWT5Dh+5Dj/v9kqEahu97KWA8g0rrIGJ8PZAGds0XIC2cOLfQG2N0
         qhrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=h/KnnhhOCgeT6RC7FeBnAu9tf+y3ymXg9/JTR4+o4cc=;
        fh=8Z9+CKJxlGhTx3YNa01ogxsA9EJt0ro9MpPAN+mDIzk=;
        b=nes1UPTQX0477PmQfAJLlH2oqml85dLaw2qMGUjoc2nxagD1r8erWt1tk+oVoCsRXL
         /vR7horxAtcM1K9su99TtXSwCQAkQvTED3MEWmHOocITe3weIdDF3lSYN/2T22tl44cu
         OSlLG3LMSiUDAbkuhFTcBnl/e+kWjgrMhLOitQ/+9Fn0JBXvYIPF9XHGBHOi3AZf2ESf
         jEVehSLTaYCQLkiJTiyVlq/XxpyA6gN0S9yvY6DLkMEMEsyacaFOWofUFOy6WCavMayc
         NTDiXAMVjqNCxNWnS88e5Px+WWUTH2EyJ4knEDBf+Au7yvNzj752Fxe8tMZ5IPlg+Fif
         RoMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lycorp.co.jp; s=google; t=1796317831; x=1796922631; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h/KnnhhOCgeT6RC7FeBnAu9tf+y3ymXg9/JTR4+o4cc=;
        b=Tt6yPppHMshVNUPS6nWT8wZDs8PrjCJE7AGwWlelLX7yjv5hy4s3xGDSoJoih9LqbQ
         vkjHVljRXAr3/DU3eLk7OQPrV1jJ1n9rBjlwl3QZXEVoANcO00ChRPLeiCYXm839xOOE
         ESEljTXkpsQNF+VLWHKM30OtH9MVdioW1PeNhTVeh2xXZMfUDl380i1OkqD07JZgz7g0
         iyN6V57VxNrLumr9I2KivcdWOrirHhekjM5uct/85k0CGIeLqt9HoXoqp1ZYIK7G6T+d
         7St2XzhnrltY4dL1nlPsqnYDgACcUrglhknz/DqJxoZ+Vv33aqcc/DxJhRi3vDqzfuZu
         HnbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317831; x=1796922631;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h/KnnhhOCgeT6RC7FeBnAu9tf+y3ymXg9/JTR4+o4cc=;
        b=M1gVr9RrE6vCroX/g3oAwtSwPuRH58tvm8MILEfF30TBAZA4Ix0/V8iEjxDWilRqga
         7lpmqxPqDV96K7No0lV5hnJlUHDCiLskbrtJziKy5xoodCnk/f8uPnTe2lzSXFQMTiL+
         xa2qhggeKj2xHt4PWHv0bIWipM22hGFDB0yabfBfp0xY8yMfVyfMuuYlqDaEhu11b4mC
         sXV6/AtJraTLgu1toIaNpjVfzkZ6ms0R/hp3LY3g16E3P+/3NbF/UJSrvpnFeVnN1QYb
         1M9O1OeRV1h9kwXJnA89bUkaq8wg5AVvj3L9/GJOu9vmNcG/kQgiNMc59pxZwka5rUEY
         5Afg==
X-Forwarded-Encrypted: i=1; AL+hErFnkH144izdXuUuqzhfI+UoIMUaWEzwUUVDHZSH3rkhlc+sglyDvZ5VOrBCGoERSXGoHLumclM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mmU3DZpBRdG863Ek6SqLL2nnrR2EoRyIWD/fMpwWEheTSal6A
	IU6G4DMA+viAtEXVxlI3g8+VRo0mE422mbBT9b6ZQ48GuXI0J/+fy53c5MB9ekO+1ytByMgKUBU
	s4Hqw4dwqyIxtmmnORe+yANR5iUj6yxlLkxj977cwnS7Vkxhf0f8Gq/ovvczbowZJNPeQS9loTX
	ElcfaTqadV4dRy4oLxjPeUDdr+yinGhNLPogO0IY1zMTFc+zr2AGi7slNAQq8=
X-Gm-Gg: AZFdTZcQ+IHoXEri7DQm+z/UjhqFZxf19EuGA9V5/71szc3H11xg2FUUPIZ37BTIYk7
	fO+8kha1K64jpD9/aowU+JAoNKGzLkBZbD+fxOk4yEgs5imAsL/SOuge0v1EGU5WE3qKN7L9i3f
	kY12N+YRcpqr83ewqptH7TZ2hYaEE6GOkr5WG6OUJVod2vk/oUPno/GATceVk=
X-Received: by 2002:a17:902:cf08:b0:2f0:59dd:4d07 with SMTP id d9443c01a7336-2f059dd50f7mr440920415ad.38.1796317830867;
        Thu, 03 Dec 2026 09:10:30 -0800 (PST)
X-Received: by 2002:a17:902:cf08:b0:2f0:59dd:4d07 with SMTP id
 d9443c01a7336-2f059dd50f7mr440920185ad.38.1796317830519; Thu, 03 Dec 2026
 09:10:30 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com>
 <CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1LN=6fijovzT6E0H55w@mail.gmail.com>
In-Reply-To: <CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1LN=6fijovzT6E0H55w@mail.gmail.com>
From: Kenta Akagi <kenta.akagi@lycorp.co.jp>
Date: Fri, 4 Dec 2026 02:10:19 +0900
X-Gm-Features: Aa3M54oYHviw13guLzhjMpWWJyNWTV5kS0oT3jh0HmkWTOZHRS0l10W8XLGcWBs
Message-ID: <CAHAfc0eq5=YXpUKr5aQ-5aAUR1g+UGqfwTFn730ai33w=qKi8A@mail.gmail.com>
Subject: Re: [PATCH 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
        gerencia@idkmanager.com, mlombard@arkamax.eu, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-MailControlDKIMCheck: cGFzcyBseWNvcnAuY28uanAgW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5NjMxNzg0MDpGUEtleTEucHJpdjqWJ79BmHtEAM2mrycw22Ocx650BXV/jn7E4hMPhIkfaQoIQvDgN4BytxvBWKUaXMwZkbBxOGjd/PhqCK8oNJ+SOCBWH5/2PeGMV3iU79xgTvw6WagpF3FOt5qmmrOzq8JtR/rTENRlDCW70qX5s3U2MHUgqhSYfnSQR9ZpI/UYJG0k/Aas70nJffzclQU2py5VzpOVuW6f4TiMW0kfbpet8MB46/EXYjz886GRtfsvgK88SZhM9ElrwVl71wrkfdsrpb1cqlfHWi0ywWaE9FsPf8TkDRZofYx9NtXxawlEaiuSx72RC98FFsUrqZUabAUKlbxi5702g0xC6LbAXvc2
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 209.85.215.198
X-Mailcontrol-Refers-To: 6B3HAXib3545577
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=mime-version:references:in-reply-to:from:date:message-id:subject:to:cc:content-type; s=fpkey82084-1; bh=h/KnnhhOCgeT6RC7FeBnAu9tf+y3ymXg9/JTR4+o4cc=; b=kBl8FmyIsHezqQZBCiKC1eDHOCtyc6HG24c92FVpe1hBUctz0hNBTRfkiAKuioLmQmJHRJ+W+YApbe9vCgPUwOJohDW+tDbys9UxxqzxnshnCq84qoAY6NYDlu+AdPZVcOzcAXunaeDSCmSuCpF/cQK6CtvHnAGU9wsfyEi8dWJcxElPLCukHqVGVnc9xGYzRPO38W5A8e+ecNExyZJVPVAwkHfMG3CuhRXzLOM5bWysPGwuOSZXxq40kleUnJamksv2adMksVcJXxs6aRABeGsmgcWeysbtZVjUsS2/U7se937UHLk63iQ98OScrz8RHulPejyl9dCNeZP8SBCtRA==

I'll resend this series as v2 to correct a malformed Fixes tag.
I'll also add a Cc: stable tag to patch 1 to avoid context mismatches
when backporting patch 2.

Thanks,
akagi
