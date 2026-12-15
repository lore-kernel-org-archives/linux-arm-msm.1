Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292831;
	b=3bR2/2E5y9O2TS6I0ljzTu6ZNdijAM0jqk5q+h9T2hqBVgCkDWh0tUy6RqWhO/ReocD3
	 CfMj/4/pNm8+GPb9OMLiUbzodfO9jramgAUpdtUG5vBFKtTxgZtRTbGirxkSTfhLev8XJ
	 rG3e2DZURO4ISkngr3WDwQ4nubHLQtJEt/49HR5+yyZjCiHwyOWJS6L9zsZ45/AuoaqH4
	 6FmI4iwEc6CqLRJoBDP4WzNH39+Jgs3bRfXpvDrBlZl54JeDSZYynsTHDYYwE/8b/V3um
	 jpu+aDR6DatUdgMGTvdJpYqbjkwS406nbuZg4ZKkndx19BWNfs0TyuTmSsUItUWsjSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=FmMaC9/9KilfIHZmvce1YAgnUpxyGMNSDv53tL9TNbE=;
	b=MEjqvN3Rt6oTvC7aT0js4FVQsjMRo5PlNbO9btqUEo1qxiMlnBQN34cXsdlq0zagmsXB
	 gWypreo5pgvXhilanrv6iLzQ25h3W6vgnUrawKRwHS2Wq9qXlMCZpF6twsD5AalRVzwGF
	 qIuWzwc8hUta5fciW0dtAVHiPpFIEoLm9j4bQOTYL3dD1MZjw3JoJC/5d5PJ5RHUD9Kio
	 Z8ionLWzVfgWG83uCvRIht92g29XLK3CGAIMV5aXGZs3fIqCCUCyjbxy/gmywKl2NMjPL
	 0Ia0f8Jmo9V0y4PcuTGsQe8BOSX127vbubLDvitktPbecW/uyoCSiGrP7mHrtetFeOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Yk3xRoo2;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC86606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC86606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Yk3xRoo2
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d60183f9so176976c88.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 16:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797292830; x=1797897630; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FmMaC9/9KilfIHZmvce1YAgnUpxyGMNSDv53tL9TNbE=;
        b=Yk3xRoo2/K0quPuPsUP8lQObahBIXxa1uIoYyEB9C2y5Lu9SOjIAW5R8W5DEq9k5Is
         kfaXVB4xZ/n1o2HVhqSq7SZysJQebJltgYkMrk2jDRnELA/GJOtHR9Sh8HjfSlbVkecO
         z0CjBFqobXMZEPlrwf2aZEk4VK3d1USxHPgXjTeS/OgVLQYOM9sEjGmVFcM9cc2UtT3O
         OKLsfYMcif5dvGHgcV3Ow/iDztgtzbV/3hoE7kokdA4fPBJFk/NPphbvx/zrbMB4I0r2
         x5fKs0OIYM1xSM8D9N6Fze7LydCXt1qu8Vx8MqVFHMJK+wsnAJAtLAVdbZb2D1IcbsCa
         BXHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292830; x=1797897630;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FmMaC9/9KilfIHZmvce1YAgnUpxyGMNSDv53tL9TNbE=;
        b=yU+bKpe8nXINcrnHoCjSoo0PxEnFfShF5KBmRL2DxRE50vrw5XAKCTrR5VhZztqete
         yInpPoaHw/dXN/mGIlSEZKJp/37JkApNFa9laD3IBHVQjV5Fh4/rEeeHq4HW6bh1nbRm
         MEewI+mbp8bwShIbgzsDuJAKY37QkUy8tcjYsqM/y0eqbyaq9gS0jKaczN/IqP3IXWcn
         kt/M5FhcXGW4L1IqzKzhqF082HGG09KduhOiog/qs/iJGaK6GperZuBMgOEAyUDhHO2+
         3zLa3MIozVzMrlke8WC7JbzFgR6HtaK83A0G16TVL9o1cW3L7Wbm5ZKqkuMpnzLC3/xq
         1CTg==
X-Forwarded-Encrypted: i=1; AL+hErHi9HAIcAXoUX3mJEvNOMjp8WcaGyMBZr8ZGnkUG1IXIqdYWght3vvMWjDpPIHQbNUkG9s8wBD21VICixrb@vger.kernel.org
X-Gm-Message-State: AB4q+uH5K9ux3AZ/H7nqPzm1tvFnhHvY2ievTVePRZgpw+CrlBIti9ke
	suiEcc3jVfUK/XTVRdIpfHGyFyWrOnEIpDZSu/MJCinfsMquXmetYyPL27Vu5q08+88=
X-Gm-Gg: AZFdTZfkX2Drr/O8YBmJ91TQEjkTk8Fn68dHYqtIWoH2iyWPrdRdZacjMKlBUycUDsS
	084ISKXGxZACTBRWrSfQZwJ5rccY5B3ZRyA/U5QPFeT5E6qzdcUIYxdrGJFNXIoIm6Q5LmjlHRg
	x5mteJfeStuP0D0v8SG5xeB/06bXZp+H1lmdTFTAXyDVLEpjaB7SRqExh2Z9Irwa8dsd5/EBT+D
	MrBGxzRCK78wjIzhYwHtGsMEZc2AW9gEi41hsUcvrrfY4L4yVJEKGqcXC9doGrQOYjJdA2dnijA
	kAtmuxy+uKJb4FtuYXUBl70HPN9MWCHh8L9r9mim3HTzjHYVmLuZrXRW7UYbsufqQJpu5ok6t9l
	sqzo86eh0CFlGpelvmDQ+hOivxrlWyCYauPzG7m8PWoEtAQZf00OQ/4KgtTE45orHl+ZCUXZAGI
	aFmoAxsfvnywFqVqvOS6cnG2Fve7+sQqbxs+qTLsDIOtm8azVSO2wVYyS1SbMfKRzUMEZ6ihksE
	HhR/BEdo5tS9eO1KG9EJagz29UWLOuGHDumZLnDGvCzBMm5nfSs/fp/HkMsbRZq6UxF/SRyqzGG
	FtPzLwpVKo22+cVJYnZqUylwpoFC9upTGa+ZQTZscpAETa9qflix/u7oz07J8wybB2rYyoakeUA
	ZC/xjsHpe2LfJe1bOPKOk97bzhKqIQzQhwj+/irgCqeXWNyGI
X-Received: by 2002:a05:7300:640f:b0:386:c666:ec45 with SMTP id 5a478bee46e88-38a40aa10b8mr361726eec.12.1797292829619;
        Mon, 14 Dec 2026 16:00:29 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm273075c88.4.2026.12.14.16.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:00:28 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH net-next v2 0/2] net: qrtr: tun: honor IOCB_NOWAIT
Date: Mon, 14 Dec 2026 17:00:27 -0700
Message-Id: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NwQ6CMBBEf4Xs2TVtIRY8+R+GA5RFKqbgtiKG8
 O8WvHqczLx5C3hiSx7OyQJMk/V2cDGoQwKmq9yN0DYxgxLqJJXQ6IZ3ZQM+OTDqvM6F0SIriCA
 SI1Nr5/3tCo4COpoDlL/Gv+o7mbCdbdvO+jDwZxdPcif+OiaJEjPdFlFj0rRSl57Y0ePY9FCu6
 /oFYo3QLsIAAAA=
X-Change-ID: 20261207-nowait-qrtr-78b80c7049ee
To: Manivannan Sadhasivam <mani@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-arm-msm@vger.kernel.org, 
 netdev@vger.kernel.org
X-Mailer: b4 0.15.2

Hi,

This makes the qrtr tun file usable for nonblocking IO that is asked
for per call, which is what io_uring and RWF_NOWAIT do, rather than
only with O_NONBLOCK set on the file.

Patch 1 is a fix for an existing problem, poll never reports the file
as writable even though a write never waits. Patch 2 honors IOCB_NOWAIT
for a read, and sets FMODE_NOWAIT.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
Changes in v2:
- Add patch 1, report the file as writable in poll
- Note in the commit message that FMODE_NOWAIT covers writes as well,
  and why nothing is needed there (Sashiko)
- Link to v1: https://patch.msgid.link/20261207-nowait-qrtr-v1-1-47f9704c33a2@kernel.dk

---
Jens Axboe (2):
      net: qrtr: tun: report the file as writable in poll
      net: qrtr: tun: honor IOCB_NOWAIT

 net/qrtr/tun.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-qrtr-78b80c7049ee

Best regards,
--  
Jens Axboe

