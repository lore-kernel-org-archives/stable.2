Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796308281;
	b=kNSDA11v71yTZ/1ViknWervIOp4Qhy14bQPZXKpyNXfGtRDtQ9Dqzn6gQy9n5/h61i8l
	 Kk9lR7WDDJK9GU4zGNohgoCYHi9VpBKwKBHTvopfZvcMrQlV5BZo2/HyTbAyXVPVy3Loj
	 EDVTvjCNrjGpL8vN3SMe6qT6Nh7QQyTEG2UAThkLdhVFJw+RNp628ESpgcqg5lUlVdjMM
	 TzxPk5MnfIx7sJ/Y6Qyqob57/6U6mePEIrWxmMUS5nhUm47Tkhj3H5rAFhk1cgi8gT7n/
	 oAqTKQgKjyIpxqFCsjaBBTVo0oPsaCnlovHknXQ5Mr+jyXGl8NrYX2EoHYbu66yD3vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:From:In-Reply-To:References:Date:X-Gm-Features:Message-ID:
	 Subject:To:Content-Type;
	bh=W/ftH8Q1sU+8LpigFKu/z1r35cMGsurYMHesPtuZsS8=;
	b=K7C4HUWtCm+2je6UDDmepsbrXbbtNKw21PO53j9o92jeWwa+BZAWLjKe71x7VOcJAC8b
	 01dp7YEnhO4KjfSuTBXIL3Y2Do2gE9kw6+DFUFGNSUyXKw8fT/UEbyMH/Mhs0mDhze8nZ
	 iKMnys2EWiv+X1wq4DFKD0LZQAIHyDzV+Ts1bqvVpVUEss9MCsD6G82FYIvr4p2wclMS4
	 6SC7RF0Q1qtFQ9uO4DPsMdl+h7bKuXfWC4E49zt7sN8xi6UThq+dIkP4VyEey1V/pnZJ4
	 NigXlc9uTJ1lI6Rivgz+1FeNwpju8fKCNev1j1nTHXHPLgt01uCI7YQtgmkwDR0zmCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcAyv3C5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD33606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 14:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CD33606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcAyv3C5
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5ee2ad94713so8818416e0c.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 06:31:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796308280; cv=none;
        d=google.com; s=arc-20260327;
        b=JIIkLSx/g7c4gvtBhYWZBKZxlhzSa7lMBQ3TeFNwqtEKUdN83F3D0+NjSP9p8GAybI
         2J7++LVGXj8owQTXWyCcb27cfcI9of1g72X46C7lDH34sWYry5iEIvKgWWH+Axuxscpf
         +tF/ZbUIKIfoxBb7MHgPMVAalkZkH0hk9p9cOmPT91oJTvQM2Kz9lrBdDx+DUE7TLkMw
         GZM1MuiG75G+k5ix6sQDCsjPJDeM4TcC57VUp6wJ/EzD+zJzjBPKSb8rQD0Mt59ytiTk
         Qw2ueMLN7Yyus+xH276xQw58tHLo3gh0jtaHiL3VX2G181BdTEdJTO19zukKjaLjIiVY
         bGKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:references:in-reply-to:from:mime-version
         :dkim-signature;
        bh=W/ftH8Q1sU+8LpigFKu/z1r35cMGsurYMHesPtuZsS8=;
        fh=RvEWwL4CdzthXqFPrJY1v5EhszSUJtREhzms1oh7XMQ=;
        b=HNGD/ayJ6F5yScx+nxSfPwm+GGeHHW6YWRpKJjao8KqJRmTewA8p3rQ8AO4e8U3vHA
         lE3l4vj5I5CXH4cJwrvMC05fEJVkc1i9xZAtyHwklNssOW6WYtfymT0Jb4BCrgmU6dZu
         q/MdXJXIjv1qmXgqLIKHgUaVNKg0gl3y/mmVKvha11nwIqDDc2TTK1weq8NN3fqSlU4J
         CzDG3gwSoPRoFg0PPfPTNhG7Ri2ZLr5N8Z9Q/kSAFTYoJDEwpB5DLTpKlm7R9TCqblfN
         jY0OQvwbNeGwKokJmIVNjjtewC5Rhj7MG5VfUvXs0OI/jaDrxAjfyHJqaGxLB/4ZdDPd
         fycg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796308280; x=1796913080; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W/ftH8Q1sU+8LpigFKu/z1r35cMGsurYMHesPtuZsS8=;
        b=qcAyv3C5X53gPg+/EbzzZyYN6XWclKVD9ziNADwL+Wlf4e/Q/jQ7xXCpa0ObibE345
         0xV2IODgEpFXGuwkM5/vGpuuDTSZKxPU/fDFi5ygDK8R8hmAP/KLQxA+SIYRS5lnmPSk
         TYgw51ZhTUg6IeTuEYLOSlUdnjgzkppkmHmqgbHLe5DkSo1GN8qf5Fuyfi6/isNeQuXc
         BgosmWD02v5xTA93U2Rqpd1UPDoImXc0ZQ6jONzIVfolQoG/AoWAf3ghjMAsavev1JX3
         6cBfv8VU9WftxaLQqiz1Zw0+mnmZopYq34UPDhqLImz8B6F56pSHDyLlMhYP5at3TfuV
         cABA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308280; x=1796913080;
        h=content-type:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W/ftH8Q1sU+8LpigFKu/z1r35cMGsurYMHesPtuZsS8=;
        b=hdSu5yo2FFmF1euzZto2aSq/pUFv6eO4jbUxNIcluFigNREtFQCTKjjHwxgWi/tAPV
         lS7hsqECWWrxkvHs71HDPnb4OoSeMYeUL1A74zmb0Byv4gqaJNJPMjr7phy0iLrt0YHo
         wwLCRxZfVjIK4S7suQqBOTOX80Wz/UA4NoRUqEJpabzufpiLStOAcQCFHe7t1Hkw8+8w
         rtIEVXQffiF8yCL1ZloW0c78054G2jywpUrgh7UtUkbd9rfpHEcwiANw7mFKGR3KWYn4
         qDq5S3xsasWaAOzh+tBedxEFWDvwLYD9afVGdMUUNrX03t+Nw0M/n7Y+0XLOJEN5pC2j
         UrpA==
X-Gm-Message-State: APuU4Z9m0rKiTO50nYAJWkNz3WDvoD3bJcnbr9+e4b8Ncry4r0SdbZHC
	3t73Teq5lRRENp2oXk/YVcOEkdVKBewFlyc+3RbDPRSUGwdKblQ9rGOysmmWUlf+bF70F6Do+l4
	7+REgrUnQNgIZpaOAcXvKVIDOC0JVsbdqEQ==
X-Gm-Gg: AZFdTZft8kGLMn5y41bKvu4Y5T+zcPN4073VJh12lUSsnkh9od3Im/In8ZuHPNKWibi
	/AClzl28Gw1cnibW9T1jguIf0Yz/rORzLeq5oM/6lAfqa7rHgySdZXj8cNLAJUOeMDTXHYuNiT2
	H8XML0RhbvSvcfqSFbjMWYkSFnRGQQKwge6JNUtvtLlja34clcthtLzmFTiX7AipW2xCwAK0CWb
	li068bn/WY89DuvfFxhr241srGgyr15rpQnqKx0KzEUf9O1wewmlfLe9LKo50be6KxxVXeImo0+
	jjQERh+z7VxZorAC7Xg4CpjUCcpUDrPBi5W+eyE4z6z1ggJtXosR0pe5WIRNCqtdAhh2AUfuMzF
	lQojSG1Hx+pmImhI6CKY8p8zoXu+ZiU22OtLOWYAJALsCkWwwrDe4alDYxin0
X-Received: by 2002:a05:6122:3c54:b0:5f0:12aa:7416 with SMTP id
 71dfb90a1353d-5f012aa7b4cmr1043028e0c.20.1796308280109; Thu, 03 Dec 2026
 06:31:20 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 09:31:19 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 09:30:41 -0500
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Thu, 3 Dec 2026 09:30:08 -0500
From: Zhiyuan Zhang <zhiyuanzhang912@gmail.com>
In-Reply-To: <2026120247-upload-whole-d8f1@gregkh>
References: <2026120247-upload-whole-d8f1@gregkh>
Date: Thu, 3 Dec 2026 09:31:19 -0500
X-Gm-Features: Aa3M54os8Tx6rqpuCrkV0ixEHqD9vc7BTYhZnJ3_zyfqXbJmJ1SLnNJHdPJEa6A
Message-ID: <CAPzyDVC4QmezmsOr_VCam06SpxnxFpPRRZd6kQyJ_qUWF_75VA@mail.gmail.com>
Subject: [PATCH 6.6.y] ocfs2: fix kernel BUG in ocfs2_page_mkwrite() when
 write_end fails
To: stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

commit 5158f371faceb185235ba42882e67a840cfd7f48 upstream.

When journal access fails, ocfs2_write_end_nolock() can return a
negative errno. Its cleanup leaves the mmap target page locked for
the VM. On an error return, do_page_mkwrite() does not unlock it.

Use unlock_page(locked_page) for the page returned by write_begin on
this branch. Log the error and return vmf_error(err). Keep the page
locked and return VM_FAULT_LOCKED when the full length was written.

Fixes: 7f27ec978b0e ("ocfs2: call ocfs2_journal_access_di() before
ocfs2_journal_dirty() in ocfs2_write_end_nolock()")
Signed-off-by: Zhiyuan Zhang <zhiyuanzhang912@gmail.com>
---
Based on v6.6.163. Built and booted on x86-64. A MAP_SHARED write
test on local OCFS2 passed sync, unmount, remount and readback.
Error returns were checked with a userspace stub of write_end and the
page lock. A live journal-abort test was not run.

 fs/ocfs2/mmap.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/mmap.c b/fs/ocfs2/mmap.c
index b9c4d3813563..5978c34ea43c 100644
--- a/fs/ocfs2/mmap.c
+++ b/fs/ocfs2/mmap.c
@@ -103,7 +103,17 @@ static vm_fault_t __ocfs2_page_mkwrite(struct file *file,
 		goto out;
 	}
 	err = ocfs2_write_end_nolock(mapping, pos, len, len, fsdata);
-	BUG_ON(err != len);
+	if (err != len) {
+		/*
+		 * ocfs2_write_end_nolock() keeps the mmap page locked so
+		 * that it can be returned to the VM with VM_FAULT_LOCKED.
+		 * On failure nobody else will unlock it, so do it here.
+		 */
+		unlock_page(locked_page);
+		mlog_errno(err);
+		ret = vmf_error(err);
+		goto out;
+	}
 	ret = VM_FAULT_LOCKED;
 out:
 	return ret;
