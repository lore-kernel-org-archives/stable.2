Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798858452;
	b=nVgRLPuLoX8KwDWIjyyah/G0CkYvX/m6k7gtnWnUxBWfq6eiFwoP/S1E8D6Rmw0Gcnzm
	 gwpV1iNdXTebGtvc43HUsEduj7r3lVMN1iD2UtkPJ4xiNgFgKB/oqS+U26Hp1M6TNDRNw
	 IsRpj8fae9g+UQ8EJDP24Kb3c6aDRt4NvYCZ3k6Ci2U9jOknmA1Xi5Cbdx8sNRepf5ls1
	 sG4qfCtAxwZEanmIXHtzVx2ti1j+iqvwmCRqhbEqGpbb/2p66WYBKsV0KqOMpJ2q/P+1s
	 RhXJPrZ6E5Gq/iEnOCUuAHcxAeIO4vJETWNP3kkUMUn3mH3DW4RDh4HPlWCFiUiccXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798858452;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mYhA8g1ss43+WIEMr6KeQPuHe/uY6wkDIYNVsVrRwW8=;
	b=XuW9HQQpc+oryKGdX6aZGzlRU7bXvmoTru42IIY3u1hYqpoximV/oMIxHSUcRbCrcGQi
	 Vi3yus2eTFiwcbdEOuhhJjmVEdTSgGEJe5AhSFyx86/R5iOnMvNyliaY5OUuJvbpEX+cS
	 ZGvwoZjjJbaYtMK0oB3av0AGm9r3p0HktY4NHlyhvwCR/VT8W/HclquYaP0mPEZum0BGc
	 snHsib0TS/lfYandQxuS6ZDb5dh///QNpfhOm+6ynpXqgsU2PVBCHwkTTLdGxvwOJ8dmB
	 wGmq1lLgZ8RtmWgbOQi1dz8R9MVWsvDgf5Ewxk9XToyD6Texe2jiGB2F32qqFprbHQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="D9gQ/it+";
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47FF3606A31F;
	Sat,  2 Jan 2027 02:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FF3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=D9gQ/it+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=D9gQ/it+igruVRFpHAdcyF3Q6FB61YDUPLiSE6P3xL24IDBmsD/9Iz4IQ2aYwlWxqaGCU7DmUIVPa
	 zifAYY2KgDtYVshi0RJPnUCK5Ps1fBvQrPhZds/93u5mAHN+Tnvm9ZKezRhqd9FNOK802no+7UmQxW
	 w4G9N2NG4uJBgSt8=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b3866cd73d-7ac08;
	Sat, 02 Jan 2027 10:54:07 +0800 (CST)
X-RM-TRANSID:2ee16b3866cd73d-7ac08
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b3866c57d7-a675f;
	Sat, 02 Jan 2027 10:54:07 +0800 (CST)
X-RM-TRANSID:2ee46b3866c57d7-a675f
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: Nicholas Dudar <main.kalliope@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] vxlan: do not write the remote checksum into a shared skb
Date: Fri,  1 Jan 2027 18:53:58 -0800
Message-ID: <20270102025401.108536-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230-vxlan_remcsum_nopartial_unclone_20261230-v1-1-f032189e224d@gmail.com>
References: <20261230-vxlan_remcsum_nopartial_unclone_20261230-v1-1-f032189e224d@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> +	if ((vxflags & VXLAN_F_REMCSUM_NOPARTIAL) &&
> +	    skb_ensure_writable(skb, offset + sizeof(u16)))
> +		return SKB_DROP_REASON_NOMEM;
> +
>  	skb_remcsum_process(skb, (void *)(vxlan_hdr(skb) + 1), start, offset,
>  			    !!(vxflags & VXLAN_F_REMCSUM_NOPARTIAL));

This looks correct to me. vxlan_hdr() is read again after the copy. The
only other caller of skb_remcsum_process() is gue_remcsum(), and that one
already runs after skb_unclone().

Tested-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>


