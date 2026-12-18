Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623208;
	b=E6ri5wetQAmDFks+5QaPq8limzJrWmYpn+CqblHH1mwy51IpYocqA05wYhob2I5QT3+K
	 kYwGSMCJsC8XSQ84+FGNr/wHGdlcjDkAatL1BjCSNi2I6Rt+LogjRY7aWCkIVd8Yyh8S6
	 oeX+kInb9dJesxkxki1TMF9hrF2y0tNCS8h1SSxoAKd++DOf0iVjA0gB8kbMpxX3tnWEi
	 YnCtzeTaVHAAfNZ+e8tc2gm6HPYZcU9tXCoGrdeLmeaYWctYIDv3+yzxGIyjLZl6aPYUR
	 jU9vSnYq2bWkKqtn8zZvBzLlJ+Y/zEi40BdoL0N0qnJSkJeqZlfk5JMExlyhRlFSB1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623208;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=99hCiFjr1N6ZXCLsax4erL2ZZ/mJ9TWbvo3kXCKH7y8=;
	b=p/SxEwiFzASEUV8qY8o+ElmPa/GZS6iW3wJQlgpR3/86mc7u/FXUw2iZSoZK93JsjSkN
	 48y1CwfHshXqmJ5Jghrf0gGtDuXGLItCllsGeqNCd2FjCq7qua3jUkEPV8f1xd3XWPuBy
	 2duN9MeGvPERxnHJ+1tBBNtkQ1ybuOKX6s6BCheb4AQfdTcBGpKA8BJdNVBmbmi/LN9ID
	 ZigTrO6Gdy7CH629W3qk+j9LD7Toj0U0mDP/DiNUhD74gTt9SmYtbI21/sw01a7ZnC95O
	 vz+0Ta/7WCtwlqDuRho0Pafv0GLWyJrNTrJdiAmHF6QqzIo5NwBKK7GE4d7n1do3Qgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="UMWh/lJf";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fGOVevhB;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDBC606A32E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 19:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FDBC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UMWh/lJf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fGOVevhB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797623207;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=99hCiFjr1N6ZXCLsax4erL2ZZ/mJ9TWbvo3kXCKH7y8=;
	b=UMWh/lJfLOW74DHoIwGqcPZTrY5ya1lOIL4/DmOlLx27zO7KGbxMwgEQGikoiOLHw8tEDy
	joXa9An9ZTkiW2T2S0OXR4F476mPWmfH3eVl+B5quEQd4RZPDu/2KZJavaX2uqLoCb9ldV
	QNj43Q2FZoDv4BbEBf70Obq2Oc8n23I=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-656-DIrd_qC0M8uY3DcXKZTyYg-1; Fri, 18 Dec 2026 19:46:45 +0000
X-MC-Unique: DIrd_qC0M8uY3DcXKZTyYg-1
X-Mimecast-MFC-AGG-ID: DIrd_qC0M8uY3DcXKZTyYg_1797623205
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e09c4d687so409253485a.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797623205; x=1798228005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99hCiFjr1N6ZXCLsax4erL2ZZ/mJ9TWbvo3kXCKH7y8=;
        b=fGOVevhBNF7RQsN2/VcxDgTiwtwV9HRxzAr1W8mNIZA/U7aW1vK3EWfvCsVfDUN8Je
         1VQP6fJsZcNLWBZF9Azek/RnXT2znnh+a9Q2/b6gsaEp0KFWlBFoMPCaYDpKROZ9N4Im
         gygsKTw/fpor/0c5qjsgwg/pREQhjip1UggG1Io9z/oEeRYcNG84oA00hnKhs4RXHQ1Q
         2UKa0lnihJDpiE8KIbjjnpLa0pTL9IqCXIDA3moIEHJ8XVa1d7CVdeZc1v8vJQDDKUkP
         nM07JUD5Pjb4OyZhrixCzR4eOd9mS9nlwMg9UNq11ADg3kq8Kkh7L+F6NXvOmoBFDuyf
         FmRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623205; x=1798228005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=99hCiFjr1N6ZXCLsax4erL2ZZ/mJ9TWbvo3kXCKH7y8=;
        b=pzHsKeQeQVK/elnTyzz1xSw/knzE9ufBWZpRfsGl41+5KIj91isFy+e4OfFdaH5nIj
         ZZkA/Ng6lRcknPIEEaqFNTZ7YcUd6LgA8Iggv2CystqzU8e/Iz2IskIozKL8Z/9u8tUa
         jheiRkpW1zhicf9J9uqy7NhykVdK1De7m5Zm1oWdlNUDxgF7Cf2NEAL4ylQl14ge9UAd
         ttGm9zuosQxS1hFpIyUPKFVP7930sWsrvk+Ip6Aks7NlKEdy1Dd/wGbksFqvsDm6nNOI
         FtE6PoIt4Z2HZGM36fggfzgri2FuPtqb62xhc0vlHlouruDoNd+iNq0wOxvBYuBxAx82
         4s0A==
X-Forwarded-Encrypted: i=1; AL+hErF8Jq2V04yRMHIsDig1T9Pt/BdcQxFlLNiTwSqcBxI23vHFXXOxnSPVjO/JP7kd7z4aav/Z9BA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvzgxUQrBrKxHQPTwK3/P7ND9QmXEryOEUcYUWXmzGc823b4GC
	QkQP/BxLJTELYlF8kFJso2BNInoKLUjcenPFMeOoAWX0DSPWt4noYw1r1v0vLFobV/AYVms/nJg
	Zbcp+HsdsB2+I1bmdjyrUWaSJ6yVPv+kCA9qPh1sl1rfXvNMTZYqqNXnZjw==
X-Gm-Gg: AZFdTZetmn0zJRDGTEFwGqU0ot62YcBFZ7G7ONco/qt7X+NtqJdL5tE5R1mKZujqMIa
	upD8HQXkAs0rhGcq2VnvptHLBPpTM4/m5Av2pJ72tF+swV6GiCF3Ibk7bG43ErPyyLjpE4F59+G
	BSRsOQWccKG6VQRtQUYJmdD4K8HfvejEzNULDjvNaHB/9fjOLCS4HMiVdW4OWtx/1aXMdmz+i7g
	PJ0j24vNjKxwQ7aYR9/ud0q/DkE5DN4+LSH3c+FD+khv8l4vRYl7c1W274Vqyi64SUYQiCP2iTv
	XOBERCPOiaDMBt+4Xh4LuykN8wU2q4VXeTKUFvMrpC34PdfEkHNM1oAzpdD1cXEXw5U+D957tLC
	VTj23sLMag6EXz1yoKyP5MEEkrjNH++IWMToyZHGkdFovTwKdPM+ob0Y306KFBe1RZC6vGgY/Br
	5L9hplwAk0p8M8B0D638uaYvzJoEwAI0iO3l+DFdlW2KtOqesMVQolvUbzEoRV3yBCtqBWYUSRD
	yH+vBbAOLrCAkGdV12sml8/hnvspLSVCnHV9y3kuo7DgFU50TaN1DslezI9bTA=
X-Received: by 2002:a05:620a:540f:10b0:94c:945c:9a10 with SMTP id af79cd13be357-94f11e05d57mr887591685a.50.1797623204699;
        Fri, 18 Dec 2026 11:46:44 -0800 (PST)
X-Received: by 2002:a05:620a:540f:10b0:94c:945c:9a10 with SMTP id af79cd13be357-94f11e05d57mr887587685a.50.1797623204065;
        Fri, 18 Dec 2026 11:46:44 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9244087e2afsm62282886d6.19.2026.12.18.11.46.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:46:43 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 0/4] ceph: don't block the monitor dispatch on s_mutex in check_new_map()
Date: Fri, 18 Dec 2026 19:46:41 +0000
Message-Id: <20261218194641.4056932-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216-ceph-mdsmap-dispatch-stall-v3-0-d0769f2d0cb1@clyso.com>
References: <20261216-ceph-mdsmap-dispatch-stall-v3-0-d0769f2d0cb1@clyso.com>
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

Hi Xiubo,

The -ENOSPC change also disables the next map-driven retry.
send_mds_reconnect() clears NEED_RECONNECT before encoding, and
fail_restore sets was_needed to false on -ENOSPC. That leaves the
session in RESTARTING, but check_new_map() now tests NEED_RECONNECT
instead. If the rank goes active at the same address, we won't retry
even if the payload now fits. Requests can stay on s_waiting.

Please keep NEED_RECONNECT set after that failure and suppress the
periodic retry separately, so a rank state change can still trigger
the reconnect.

Thanks,
Alex
