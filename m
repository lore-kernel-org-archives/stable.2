Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936970;
	b=CEueHJ35Vk5OcDbv39zd4XgNyvhnfqrzZ0t4m2RSQczvCkJTP9UlIn0NxSSW1qOK6ztV
	 FPNndHuIO1b2oBWcWOczVcJrcT+CAKxJaxdNMtL81qPHUxbHCkWBPBnQAjEGDLpietm2a
	 N1STGfsX0qmug1STeUE0FkRSR+KKlc0zWL+b/uP/twkWFhXF7HJ0zl6hX/Kp4wvk3pinR
	 w0KyXbRhfkNA7wnWMV64XAOR+bC0WzQHQ4nFZkuUDM7zwbbnJbQMtpImxSOnXRu8g7PbN
	 39WGcVx7Iby1TslMycMsgWSqg6LlLrVHLrOKKDCVjB1FQ+Ojbmq8xeusYdp4LLNsOAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936970;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=JFj7LZ/x9GngL2/zo6HtgOFcyZrr6YD2hemCV9F9wT8=;
	b=kOLUyo6SiDpy6yTJEwtNsJzOipMQEK7OhAxkcXCBwwDKoqlXFCod8m4K0ivsyh5tB/E0
	 d4IHgzi2TcP7TtUxWn1of0swk1+7FCjeiAHegDKt2+5wCkoWvahcNqhM+pb2qcbX3RPV4
	 art3z6bRPBtN+3Ma2L2OzghN7TD1MNIOqCiyQaiCTwl2ubLWj86h4hOyySDSf75ySDaQC
	 Vu8mzsFhhsV4FuB2MsraqcSIGLVhLju8hKaaGuKuzKd4IsDwRvR0lRK5JkkaO5E6emROb
	 C9WNYFetPOzN34C+5z700TgsyKD5+Fzf+qC4WnJV+DaQMSxSqWmFJUJjgvk7ee+9PgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=BHHXt5ho;
	arc=none smtp.remote-ip=115.124.28.73
Received: from out28-73.mail.aliyun.com (out28-73.mail.aliyun.com [115.124.28.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53ABC606A31A;
	Tue, 22 Dec 2026 10:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53ABC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=BHHXt5ho
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797936960; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=JFj7LZ/x9GngL2/zo6HtgOFcyZrr6YD2hemCV9F9wT8=;
	b=BHHXt5hophKx1jl6LbP41YVopvbbO1nY2sUiPrZxcljkg64dSlWfJVisBgv1PLCLDIiCitt6f9UrOrwJDzHVmAQCt+DsFGRP45Y5Ql7T46tgEqvlZdDlmXzf3rh7gtRyyYe+ajdRlibcWX64jhnm24bI7rdiLVhXNe3DDL6Xd0M=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2262743|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.023214-0.000819205-0.975967;FP=18111026962194031737|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045023102;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=11;RT=11;SR=0;TI=SMTPD_---.kTjjLji_1797936959;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kTjjLji_1797936959 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 18:55:59 +0800
From: Liu Weibin <liuwb@xiaopeng.com>
To: netdev-bot+sinfo@kernel.org
Cc: Vikas Gupta <vikas.gupta@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Bhargava Chenna Marreddy <bhargava.marreddy@broadcom.com>,
	Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] net: bnge: reject an out-of-range HWRM response length
Date: Tue, 22 Dec 2026 18:55:51 +0800
Message-ID: <20261222105551.2247353-1-liuwb@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <179792903875.3287.6541744169972301980@kernel.org>
References: <20261222084020.896514-1-liuwb@xiaopeng.com> <179792903875.3287.6541744169972301980@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

This was found during code inspection/static analysis of __hwrm_send_ctx(), not from a production or syzbot report.

A userspace replica of the HWRM response path under QEMU triggers the issue with resp_len=0 (valid pointer at resp - 1) and resp_len=4097 (pointer one byte past the one-page response buffer); the patched check returns -EIO before forming the pointer. No bnge hardware was available for testing.
