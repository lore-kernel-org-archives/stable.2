Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606147;
	b=rrUQ6ZUHEnt3iIHaf631blI1+8RCP/Md91/OPaVtauYC8qvA/nMD4z3BsMAKYFlezbrT
	 4Qgk6O+pbcCzs4AvDew2LApwqV9WX+pmj3NP7nYWTX0X+YKK6EzDsNU13p+E7hi/UUOe2
	 YCboNaPhh5Dav15u0PMuPLgesNFynbwjROb8Yvakwt8a41CH9OJRvVdP3b4pCuzaxWeiQ
	 wi66esxTbQbW9RMEv0DTSORcvSauPs9jzYCZz9lTAQC+/NdtPS6Z7NlsV2KSj3ukS14YA
	 C+izs0EG5970RDIxYdtTXJjEWAHGRMlX6/5s6W4dAKbTLBUrb4vARN2F8ycqa1E+TCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=IfuBPB9e47hC3WCTLNSdCkbsmX9a7/ZkNV9B53TunYQ=;
	b=x5JqFjCU3DDm+xHltqKsHGj7X/Si6d+Hcas7niBTo0EW2mVik0of9ljN0vKilxy+1RTx
	 QtNlrci72rYSK555+P79MydTcdBK1PzCExH97NsTLBJ4YMOA3LbFG//GeVxYtjEZf07Kf
	 QBx+p43kZHCXPf9JIfc0aQWKEa5onZwOusHu3DaIIR5M8wjOwYfkHPXC3Wwj9PLHA8rZz
	 4vUjmHO9YyOVUoXCJmtlLIqaUotjmelpCa7FhXR+CaJYj9OJwKDpltBsprsIRMwk4Ynh0
	 to82TuFvtdgWPwbSZo3PLNTfeennHV/sahqSEVsSJh/nJEIMkV/r2YrAktFgwRplmnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zdsV56ZJ;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A685606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 01:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A685606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zdsV56ZJ
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e07f81c279so567397b3a.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 17:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796606146; x=1797210946; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:subject:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IfuBPB9e47hC3WCTLNSdCkbsmX9a7/ZkNV9B53TunYQ=;
        b=zdsV56ZJArYOZjC1LFT0fdSOFGSDRWoHLNBdJEuo/4e8pfXdP1lPgwqKgbbYiMq1J0
         T0jUA4feBwfeCrWVlFi7aMK9SoIaefhfbtWSMhDSk8RJC6sRDJggsZ6MoVTPTtswsGa+
         QLA/DFG/5h0mZQA8pyYGd4nkBnlbNybr0RsWBmvUXsviQuo3MX+UwK/guo+1URLDGKyq
         xHQS/cVioTzvr1EVNo3R71cJvXYDT455w3XB5ilwNRygexTFft8VW1wLaRH1704H41U7
         T3/YGXeHb9YxAa9nCfK6Fdp4Ebznc/SKJYWyzCvHxpiVz7m3Rqd8vM/agMGhqSK+kKWg
         So1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796606146; x=1797210946;
        h=content-type:mime-version:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IfuBPB9e47hC3WCTLNSdCkbsmX9a7/ZkNV9B53TunYQ=;
        b=wVhyqGVmW33y0PXkdCWnheSxPxSXZhaClnuF0GFVrv2N0TEY/ERiGnlI/AlYF8ataf
         OeBIcAF0orOyvXSPuFmLypIt5EeyDXcN3d7TkleIA2coXkura4/povGGh7AlaiWCs+N/
         eudbvB4qisrHSRbNXoPT5zNsFvlPGu9bYbws5xUUpj9+veS2F82//RVxghgNz0kXeRJF
         VDqHzp2AUcVApFhkdAqcEXV+71lKRnoKlg0NXakY9+PHysbwISh5lFFxTh5C+CrLfjfX
         6DXk71h/b3LjXS+RjNorrXSwB4Msj1WbiuMv2QeeXHwPdOaIEGZ626RbjMllwO2hEhqb
         m66Q==
X-Gm-Message-State: APuU4Z/gPBIOrjCPozVxO5E7kXuQHwKShfcsxa7MXwhmimmHbzJAmG/f
	LidCT7yirlkVv4sNMPAsHgEY4+eSn8XeUqjLpsLk7piCr5TXtc0c16hpHhj1dAd3eDqC1yY=
X-Gm-Gg: AZFdTZfrBUhm50Z50R6XtizIqtPKfxcN6ZD9uw8VT0T+MaDRB9s/mj+XWEFziiNkpp3
	ufASw/aAo3M7DWohl4KpQkJdnCOh1pWRr1c2zknnWSuWBo0nJ0+j+UsGy3r5HdcLL3dU27DOZ4F
	5sxRySZLpwQ+y2QC9ZBOIaH906kQAXIMQNMp9a4/JVDITUKO1EaMy4zNdhExl5kH0u/zaYNZje5
	knNnBOKolA07KhlOweoC2fwCsn1bt1eWt/S6H4+8evwJdCabZVuD96CNWod9taCTX6V1ozf5I2k
	3OGR1FZX8MBEKmZujEYbM9SIUDeMk3YfiEo6Uo+p0XQaBCpApL5L9LFZ7DEOzG32+6mAHULmZ/x
	UMOd0cCIreGHuCcvm7ylOLb6vjFKRY3npSXajUY3nxbnUvKhcVhVLPpM1T8DljsEjZ0v/Z6je2y
	3JfHBdlbkfJKXDlIzcPiELBMdhwvLiYLgnN6JyPabbmwIyF5EGJmpwBcu4kbO/VDv1O70UbM7Cx
	UcVzD93qdkHI+c1yHs1YGDIrx0CtHZV0IIvzHVC/9czSK5GHc07bn4tb5CNA91F4V/VU8QCzL9K
	t58C5LlB0vhxiqLv3dtAnMMfSXxYJyktzcJSEIHw7JQCDIdZSfGUp5Aot83wrY5s4riahbFgKJG
	3MQ==
X-Received: by 2002:a05:6a00:4185:b0:8e1:151a:6dd4 with SMTP id d2e1a72fcca58-8e1151a6e85mr2422812b3a.14.1796606146285;
        Sun, 06 Dec 2026 17:15:46 -0800 (PST)
Received: from [127.0.0.1] (ec2-44-234-57-8.us-west-2.compute.amazonaws.com. [44.234.57.8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee41sm4939818b3a.12.2026.12.06.17.15.45
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:15:45 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: stable@vger.kernel.org
Subject: Please add e606d8329be1 to 6.6.y, 6.12.y, 6.18.y and 7.0.y
Date: Mon, 07 Dec 2026 03:15:45 +0200
Message-ID: <179660614513.968.13845991070455366173@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="===============5328266872298034118=="

--===============5328266872298034118==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Could the stable team pick up

e606d8329be1e19b7eb3e0c6c72a73cbbb25ae3d
HID: logitech-hidpp: Check bounds when deleting force-feedback effects

for 6.6.y, 6.12.y, 6.18.y and 7.0.y? It has been in mainline since 2026-04-09=
 and is in android18-7.3, and it is absent from all four series at their curr=
ent tips (checked today: 5988c32aec6c, 9d1a0a88d90a, 18432203ad73, 458c6079fc=
1d).

The DESTROY_EFFECT branch writes data->effect_ids[wd->params[0]-1] =3D -1 wit=
h no bounds test. When the effect is not recorded the index is -1 and the wri=
te lands four bytes before a kcalloc'd array. It reproduced three times under=
 KASAN on 6.12.120 with an emulated HID++ device: slab-out-of-bounds write of=
 size 4 at index -1 of the 28-byte array. The DOWNLOAD_EFFECT branch in the s=
ame function already carries the slot check.

The commit has no Fixes tag and no Cc: stable, which is why it was never pick=
ed up. It is one hunk, +9 -6, with no API change. Patches rebased onto the cu=
rrent tips of 6.6.y, 6.12.y and 6.18.y are attached if you want them, and for=
 7.0.y on request.

This is the request you pointed me at on the earlier thread; no security@ cop=
y this time.

Thanks,
Ibrahim Zain

--===============5328266872298034118==
Content-Type: text/x-patch
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="hidpp-ff-destroy-bounds-linux-6.6.y.patch"
MIME-Version: 1.0

RnJvbSBkZjUxMzgwYTYxMzRlYWI5YzY1NjViNjM2ZmE2NjgwZmI5Mzk4ZWQzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiA9P1VURi04P3E/Rz1DMz1CQ250aGVyPTIwTm9hY2s/PSA8Z25v
YWNrQGdvb2dsZS5jb20+CkRhdGU6IFR1ZSwgMzEgTWFyIDIwMjYgMDc6NDA6NTEgKzAwMDAKU3Vi
amVjdDogW1BBVENIIDYuNi55XSBISUQ6IGxvZ2l0ZWNoLWhpZHBwOiBDaGVjayBib3VuZHMgd2hl
biBkZWxldGluZwogZm9yY2UtZmVlZGJhY2sgZWZmZWN0cwpNSU1FLVZlcnNpb246IDEuMApDb250
ZW50LVR5cGU6IHRleHQvcGxhaW47IGNoYXJzZXQ9VVRGLTgKQ29udGVudC1UcmFuc2Zlci1FbmNv
ZGluZzogOGJpdAoKY29tbWl0IGU2MDZkODMyOWJlMWUxOWI3ZWIzZTBjNmM3MmE3M2NiYmIyNWFl
M2QgdXBzdHJlYW0uCgpXaXRob3V0IHRoaXMgYm91bmRzIGNoZWNrLCB0aGlzIG1pZ2h0IG90aGVy
d2lzZSBvdmVyd3JpdGUgaW5kZXggLTEuCgpUcmlnZ2VyaW5nIHRoaXMgY29uZGl0aW9uIHJlcXVp
cmVzIGFjdGlvbiBib3RoIGZyb20gdGhlIFVTQiBkZXZpY2UgYW5kIGZyb20KdXNlcnNwYWNlLCB3
aGljaCByZWR1Y2VzIHRoZSBzY2VuYXJpb3MgaW4gd2hpY2ggaXQgY2FuIGJlIGV4cGxvaXRlZC4K
CkNjOiBMZWUgSm9uZXMgPGxlZUBrZXJuZWwub3JnPgpTaWduZWQtb2ZmLWJ5OiBHw7xudGhlciBO
b2FjayA8Z25vYWNrQGdvb2dsZS5jb20+ClJldmlld2VkLWJ5OiBMZWUgSm9uZXMgPGxlZUBrZXJu
ZWwub3JnPgpTaWduZWQtb2ZmLWJ5OiBKaXJpIEtvc2luYSA8amtvc2luYUBzdXNlLmNvbT4KU2ln
bmVkLW9mZi1ieTogSWJyYWhpbSBaYWluIDx6ZXJveGphY2tzQGdtYWlsLmNvbT4KLS0tCiBkcml2
ZXJzL2hpZC9oaWQtbG9naXRlY2gtaGlkcHAuYyB8IDE1ICsrKysrKysrKy0tLS0tLQogMSBmaWxl
IGNoYW5nZWQsIDkgaW5zZXJ0aW9ucygrKSwgNiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9k
cml2ZXJzL2hpZC9oaWQtbG9naXRlY2gtaGlkcHAuYyBiL2RyaXZlcnMvaGlkL2hpZC1sb2dpdGVj
aC1oaWRwcC5jCmluZGV4IGViMzA2NmMuLjQzNDRiNjggMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvaGlk
L2hpZC1sb2dpdGVjaC1oaWRwcC5jCisrKyBiL2RyaXZlcnMvaGlkL2hpZC1sb2dpdGVjaC1oaWRw
cC5jCkBAIC0yNTMwLDEyICsyNTMwLDE1IEBAIHN0YXRpYyB2b2lkIGhpZHBwX2ZmX3dvcmtfaGFu
ZGxlcihzdHJ1Y3Qgd29ya19zdHJ1Y3QgKncpCiAJCX0KIAkJYnJlYWs7CiAJY2FzZSBISURQUF9G
Rl9ERVNUUk9ZX0VGRkVDVDoKLQkJaWYgKHdkLT5lZmZlY3RfaWQgPj0gMCkKLQkJCS8qIHJlZ3Vs
YXIgZWZmZWN0IGRlc3Ryb3llZCAqLwotCQkJZGF0YS0+ZWZmZWN0X2lkc1t3ZC0+cGFyYW1zWzBd
LTFdID0gLTE7Ci0JCWVsc2UgaWYgKHdkLT5lZmZlY3RfaWQgPj0gSElEUFBfRkZfRUZGRUNUSURf
QVVUT0NFTlRFUikKLQkJCS8qIGF1dG9jZW50ZXIgc3ByaW5nIGRlc3RveWVkICovCi0JCQlkYXRh
LT5zbG90X2F1dG9jZW50ZXIgPSAwOworCQlzbG90ID0gd2QtPnBhcmFtc1swXTsKKwkJaWYgKHNs
b3QgPiAwICYmIHNsb3QgPD0gZGF0YS0+bnVtX2VmZmVjdHMpIHsKKwkJCWlmICh3ZC0+ZWZmZWN0
X2lkID49IDApCisJCQkJLyogcmVndWxhciBlZmZlY3QgZGVzdHJveWVkICovCisJCQkJZGF0YS0+
ZWZmZWN0X2lkc1tzbG90LTFdID0gLTE7CisJCQllbHNlIGlmICh3ZC0+ZWZmZWN0X2lkID49IEhJ
RFBQX0ZGX0VGRkVDVElEX0FVVE9DRU5URVIpCisJCQkJLyogYXV0b2NlbnRlciBzcHJpbmcgZGVz
dG95ZWQgKi8KKwkJCQlkYXRhLT5zbG90X2F1dG9jZW50ZXIgPSAwOworCQl9CiAJCWJyZWFrOwog
CWNhc2UgSElEUFBfRkZfU0VUX0dMT0JBTF9HQUlOUzoKIAkJZGF0YS0+Z2FpbiA9ICh3ZC0+cGFy
YW1zWzBdIDw8IDgpICsgd2QtPnBhcmFtc1sxXTsKLS0gCjIuMzQuMQoK

--===============5328266872298034118==
Content-Type: text/x-patch
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="hidpp-ff-destroy-bounds-linux-6.12.y.patch"
MIME-Version: 1.0

RnJvbSBhYjE5NGNjZWQyYTEzNDliNjdlMWM1MTMwMDUyOTMwMmQzMzEwYmRmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiA9P1VURi04P3E/Rz1DMz1CQ250aGVyPTIwTm9hY2s/PSA8Z25v
YWNrQGdvb2dsZS5jb20+CkRhdGU6IFR1ZSwgMzEgTWFyIDIwMjYgMDc6NDA6NTEgKzAwMDAKU3Vi
amVjdDogW1BBVENIIDYuMTIueV0gSElEOiBsb2dpdGVjaC1oaWRwcDogQ2hlY2sgYm91bmRzIHdo
ZW4gZGVsZXRpbmcKIGZvcmNlLWZlZWRiYWNrIGVmZmVjdHMKTUlNRS1WZXJzaW9uOiAxLjAKQ29u
dGVudC1UeXBlOiB0ZXh0L3BsYWluOyBjaGFyc2V0PVVURi04CkNvbnRlbnQtVHJhbnNmZXItRW5j
b2Rpbmc6IDhiaXQKCmNvbW1pdCBlNjA2ZDgzMjliZTFlMTliN2ViM2UwYzZjNzJhNzNjYmJiMjVh
ZTNkIHVwc3RyZWFtLgoKV2l0aG91dCB0aGlzIGJvdW5kcyBjaGVjaywgdGhpcyBtaWdodCBvdGhl
cndpc2Ugb3ZlcndyaXRlIGluZGV4IC0xLgoKVHJpZ2dlcmluZyB0aGlzIGNvbmRpdGlvbiByZXF1
aXJlcyBhY3Rpb24gYm90aCBmcm9tIHRoZSBVU0IgZGV2aWNlIGFuZCBmcm9tCnVzZXJzcGFjZSwg
d2hpY2ggcmVkdWNlcyB0aGUgc2NlbmFyaW9zIGluIHdoaWNoIGl0IGNhbiBiZSBleHBsb2l0ZWQu
CgpDYzogTGVlIEpvbmVzIDxsZWVAa2VybmVsLm9yZz4KU2lnbmVkLW9mZi1ieTogR8O8bnRoZXIg
Tm9hY2sgPGdub2Fja0Bnb29nbGUuY29tPgpSZXZpZXdlZC1ieTogTGVlIEpvbmVzIDxsZWVAa2Vy
bmVsLm9yZz4KU2lnbmVkLW9mZi1ieTogSmlyaSBLb3NpbmEgPGprb3NpbmFAc3VzZS5jb20+ClNp
Z25lZC1vZmYtYnk6IElicmFoaW0gWmFpbiA8emVyb3hqYWNrc0BnbWFpbC5jb20+Ci0tLQogZHJp
dmVycy9oaWQvaGlkLWxvZ2l0ZWNoLWhpZHBwLmMgfCAxNSArKysrKysrKystLS0tLS0KIDEgZmls
ZSBjaGFuZ2VkLCA5IGluc2VydGlvbnMoKyksIDYgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEv
ZHJpdmVycy9oaWQvaGlkLWxvZ2l0ZWNoLWhpZHBwLmMgYi9kcml2ZXJzL2hpZC9oaWQtbG9naXRl
Y2gtaGlkcHAuYwppbmRleCA0MWRhYTQyLi45YWY3MmFkIDEwMDY0NAotLS0gYS9kcml2ZXJzL2hp
ZC9oaWQtbG9naXRlY2gtaGlkcHAuYworKysgYi9kcml2ZXJzL2hpZC9oaWQtbG9naXRlY2gtaGlk
cHAuYwpAQCAtMjUyOSwxMiArMjUyOSwxNSBAQCBzdGF0aWMgdm9pZCBoaWRwcF9mZl93b3JrX2hh
bmRsZXIoc3RydWN0IHdvcmtfc3RydWN0ICp3KQogCQl9CiAJCWJyZWFrOwogCWNhc2UgSElEUFBf
RkZfREVTVFJPWV9FRkZFQ1Q6Ci0JCWlmICh3ZC0+ZWZmZWN0X2lkID49IDApCi0JCQkvKiByZWd1
bGFyIGVmZmVjdCBkZXN0cm95ZWQgKi8KLQkJCWRhdGEtPmVmZmVjdF9pZHNbd2QtPnBhcmFtc1sw
XS0xXSA9IC0xOwotCQllbHNlIGlmICh3ZC0+ZWZmZWN0X2lkID49IEhJRFBQX0ZGX0VGRkVDVElE
X0FVVE9DRU5URVIpCi0JCQkvKiBhdXRvY2VudGVyIHNwcmluZyBkZXN0b3llZCAqLwotCQkJZGF0
YS0+c2xvdF9hdXRvY2VudGVyID0gMDsKKwkJc2xvdCA9IHdkLT5wYXJhbXNbMF07CisJCWlmIChz
bG90ID4gMCAmJiBzbG90IDw9IGRhdGEtPm51bV9lZmZlY3RzKSB7CisJCQlpZiAod2QtPmVmZmVj
dF9pZCA+PSAwKQorCQkJCS8qIHJlZ3VsYXIgZWZmZWN0IGRlc3Ryb3llZCAqLworCQkJCWRhdGEt
PmVmZmVjdF9pZHNbc2xvdC0xXSA9IC0xOworCQkJZWxzZSBpZiAod2QtPmVmZmVjdF9pZCA+PSBI
SURQUF9GRl9FRkZFQ1RJRF9BVVRPQ0VOVEVSKQorCQkJCS8qIGF1dG9jZW50ZXIgc3ByaW5nIGRl
c3RveWVkICovCisJCQkJZGF0YS0+c2xvdF9hdXRvY2VudGVyID0gMDsKKwkJfQogCQlicmVhazsK
IAljYXNlIEhJRFBQX0ZGX1NFVF9HTE9CQUxfR0FJTlM6CiAJCWRhdGEtPmdhaW4gPSAod2QtPnBh
cmFtc1swXSA8PCA4KSArIHdkLT5wYXJhbXNbMV07Ci0tIAoyLjM0LjEKCg==

--===============5328266872298034118==
Content-Type: text/x-patch
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="hidpp-ff-destroy-bounds-linux-6.18.y.patch"
MIME-Version: 1.0

RnJvbSA5NmU5MjUyY2UwZjRkMjE0ZmRlZDJhMzk4MTNjZjM5NWY3NmEyZGFhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiA9P1VURi04P3E/Rz1DMz1CQ250aGVyPTIwTm9hY2s/PSA8Z25v
YWNrQGdvb2dsZS5jb20+CkRhdGU6IFR1ZSwgMzEgTWFyIDIwMjYgMDc6NDA6NTEgKzAwMDAKU3Vi
amVjdDogW1BBVENIIDYuMTgueV0gSElEOiBsb2dpdGVjaC1oaWRwcDogQ2hlY2sgYm91bmRzIHdo
ZW4gZGVsZXRpbmcKIGZvcmNlLWZlZWRiYWNrIGVmZmVjdHMKTUlNRS1WZXJzaW9uOiAxLjAKQ29u
dGVudC1UeXBlOiB0ZXh0L3BsYWluOyBjaGFyc2V0PVVURi04CkNvbnRlbnQtVHJhbnNmZXItRW5j
b2Rpbmc6IDhiaXQKCmNvbW1pdCBlNjA2ZDgzMjliZTFlMTliN2ViM2UwYzZjNzJhNzNjYmJiMjVh
ZTNkIHVwc3RyZWFtLgoKV2l0aG91dCB0aGlzIGJvdW5kcyBjaGVjaywgdGhpcyBtaWdodCBvdGhl
cndpc2Ugb3ZlcndyaXRlIGluZGV4IC0xLgoKVHJpZ2dlcmluZyB0aGlzIGNvbmRpdGlvbiByZXF1
aXJlcyBhY3Rpb24gYm90aCBmcm9tIHRoZSBVU0IgZGV2aWNlIGFuZCBmcm9tCnVzZXJzcGFjZSwg
d2hpY2ggcmVkdWNlcyB0aGUgc2NlbmFyaW9zIGluIHdoaWNoIGl0IGNhbiBiZSBleHBsb2l0ZWQu
CgpDYzogTGVlIEpvbmVzIDxsZWVAa2VybmVsLm9yZz4KU2lnbmVkLW9mZi1ieTogR8O8bnRoZXIg
Tm9hY2sgPGdub2Fja0Bnb29nbGUuY29tPgpSZXZpZXdlZC1ieTogTGVlIEpvbmVzIDxsZWVAa2Vy
bmVsLm9yZz4KU2lnbmVkLW9mZi1ieTogSmlyaSBLb3NpbmEgPGprb3NpbmFAc3VzZS5jb20+ClNp
Z25lZC1vZmYtYnk6IElicmFoaW0gWmFpbiA8emVyb3hqYWNrc0BnbWFpbC5jb20+Ci0tLQogZHJp
dmVycy9oaWQvaGlkLWxvZ2l0ZWNoLWhpZHBwLmMgfCAxNSArKysrKysrKystLS0tLS0KIDEgZmls
ZSBjaGFuZ2VkLCA5IGluc2VydGlvbnMoKyksIDYgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEv
ZHJpdmVycy9oaWQvaGlkLWxvZ2l0ZWNoLWhpZHBwLmMgYi9kcml2ZXJzL2hpZC9oaWQtbG9naXRl
Y2gtaGlkcHAuYwppbmRleCAxMTQwYWQ5Li5kYTZlZGE2IDEwMDY0NAotLS0gYS9kcml2ZXJzL2hp
ZC9oaWQtbG9naXRlY2gtaGlkcHAuYworKysgYi9kcml2ZXJzL2hpZC9oaWQtbG9naXRlY2gtaGlk
cHAuYwpAQCAtMjUwNSwxMiArMjUwNSwxNSBAQCBzdGF0aWMgdm9pZCBoaWRwcF9mZl93b3JrX2hh
bmRsZXIoc3RydWN0IHdvcmtfc3RydWN0ICp3KQogCQl9CiAJCWJyZWFrOwogCWNhc2UgSElEUFBf
RkZfREVTVFJPWV9FRkZFQ1Q6Ci0JCWlmICh3ZC0+ZWZmZWN0X2lkID49IDApCi0JCQkvKiByZWd1
bGFyIGVmZmVjdCBkZXN0cm95ZWQgKi8KLQkJCWRhdGEtPmVmZmVjdF9pZHNbd2QtPnBhcmFtc1sw
XS0xXSA9IC0xOwotCQllbHNlIGlmICh3ZC0+ZWZmZWN0X2lkID49IEhJRFBQX0ZGX0VGRkVDVElE
X0FVVE9DRU5URVIpCi0JCQkvKiBhdXRvY2VudGVyIHNwcmluZyBkZXN0cm95ZWQgKi8KLQkJCWRh
dGEtPnNsb3RfYXV0b2NlbnRlciA9IDA7CisJCXNsb3QgPSB3ZC0+cGFyYW1zWzBdOworCQlpZiAo
c2xvdCA+IDAgJiYgc2xvdCA8PSBkYXRhLT5udW1fZWZmZWN0cykgeworCQkJaWYgKHdkLT5lZmZl
Y3RfaWQgPj0gMCkKKwkJCQkvKiByZWd1bGFyIGVmZmVjdCBkZXN0cm95ZWQgKi8KKwkJCQlkYXRh
LT5lZmZlY3RfaWRzW3Nsb3QtMV0gPSAtMTsKKwkJCWVsc2UgaWYgKHdkLT5lZmZlY3RfaWQgPj0g
SElEUFBfRkZfRUZGRUNUSURfQVVUT0NFTlRFUikKKwkJCQkvKiBhdXRvY2VudGVyIHNwcmluZyBk
ZXN0cm95ZWQgKi8KKwkJCQlkYXRhLT5zbG90X2F1dG9jZW50ZXIgPSAwOworCQl9CiAJCWJyZWFr
OwogCWNhc2UgSElEUFBfRkZfU0VUX0dMT0JBTF9HQUlOUzoKIAkJZGF0YS0+Z2FpbiA9ICh3ZC0+
cGFyYW1zWzBdIDw8IDgpICsgd2QtPnBhcmFtc1sxXTsKLS0gCjIuMzQuMQoK

--===============5328266872298034118==--
