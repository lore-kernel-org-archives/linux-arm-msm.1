Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631496;
	b=U7D/ltyMkbvq1AFdKH2F4HGjxLT1F/L9XWX3StkK5VgRwL1g7i2ro5M/s0enfyjYTVNC
	 TBMIRYa2rb/o0i+aIDkUXFcLn9p5N+JGivyEdCzj8Vp9IinxBNXTtFboMvzNblKraof+e
	 J69PIuoLnHVDz/7fB2xfbS+SBsn8auf9nOgw78G2oAiRlrYedbgkksLgGrXgRPeQDxbaJ
	 CEHAK1JfliqYTlvnU0iqP43DM2n41BM1gPIGbYYKfo15H99EmHLXvUzsbfk0svlErAEDZ
	 1CelKOlgXSUYg9FlmlX6dzKwS24iMcs0J49lCXFu+Uv2gtbSwgY6Dh94n9rsRhmOLCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=esIk0oL1JXvfRdE121f6hBVFOU+cf8vTI0y/bculnfI=;
	b=CquxSdvvjfUjgoZsiYL2g7tiSpBpGCpmTyKeD1M3M7Z4R4z09Z0T/tTgI/PtizVNSVww
	 PqQEFldGFTIhg79AQv+Xjq+nkdWcmWYenxe7uQmFL30aflJMC7mCODJfYP+kz9/Ilang5
	 1zTw7rtt/PEQiHI0OHLO1o87OCQhIUfR2KsIYrYtceYWvI2BRZmAu0tHgj/HgVZeoWLYO
	 X7Qgs3RjkS76WvMUZPW/phzNjq09/2PkLocrBAYBmuEzRyHuMp59twxomzBri38gY+FnT
	 NMcDcvTTRMaMqgdUd5nJwVE219TddQwdv5Q7Yg9d03bfs/KCPAlFymFjh9IVtfoTlWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAiS3ryK;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A05606A335
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 11:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A05606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAiS3ryK
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38abd15807eso1644271eec.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 03:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798631494; x=1799236294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esIk0oL1JXvfRdE121f6hBVFOU+cf8vTI0y/bculnfI=;
        b=OAiS3ryKWup/I2RschtaD/sSae838OoJ8hIB/08IE4j4cVuvn1sAGeSvsHnMrTNBdn
         nJn9HKwx8HyC9FC8G68WEKbmDdWhiUEhrlDIur539Z7m1P+9qxghbPD1XZKZ3algOwcq
         Sp4AZUj6NPMGdBHRzFqb7hMHfPlsh7rKnLH9VPfGA72aRXvQOr0GTLnBtn8a31nwxHKl
         lhqFV7mYjv8jt8BwFT2pS3jZc4xSRxGWZOY9vLEV5722xb9tT2ppCeg4bgKz9bSjTK7l
         fDdgxzv8AiOKhED477Qt7hLAeuKzw2NspmjsrG0/fz6FMq3kWXq/lMA4+f6L5+kw4U7T
         PBkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798631494; x=1799236294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=esIk0oL1JXvfRdE121f6hBVFOU+cf8vTI0y/bculnfI=;
        b=VSfcW5cQuAeikibc8FU82/Dej4nFWN6boYpxvobQo3x8L6x4rfY2sxVgFALIlgzamF
         llz41FGfXv0wds2iJzpt9fBgYkbg5uLTH8plNNzA3EA1DjWm2FmPbMZ/T31cUipki9EW
         XOzbU5R/vyCYDW/33ci5g4a7wOPbBMVgbd36okBaZZ8q+QiCgEfeBjkhkke/sh9V9AGb
         4aQoDQTEgaUny4vsf6qRjKSj297ncjzdwyxgr9sxoNso2R0TyJmsniO0vT8RQFOZwfzW
         9bLv2mOr3TMVZMJ+Z22lzT3nO/78C3pwruVJVof6oJGRO8Eh3sNrP8qS4CAiQ4raBqOr
         grIA==
X-Forwarded-Encrypted: i=1; AL+hErEK0CpflntVn3ET8h8rRsE8U3LFIZ21GVw9MNFDvkH6Q3VNiu9G9mxfX2HtomnGPMg5OTNSHGdjE9fIYfyf@vger.kernel.org
X-Gm-Message-State: AB4q+uHDkEynkJX+pjOZXkDOPXGMV8OneY9P+OAUUXqnotNMeioV2J4R
	v+5ybcYhiyPKbvEdz8mH8TOLLKtaiM0PZK/6RuqKWDEX23Ncbp5Xnbg=
X-Gm-Gg: AZFdTZfO6DTdkQVX35wgQogw1SZmTNLZL8HmeXBo7Pghv1iQ1QmFYtTZJMlPIFuCMtD
	3KGcFRUPU8azSZZ5+QFsOP+S86DEng+x3UbYV6VJKjHniycTnYJTXCsZGkBoSZHPxzZwOyhf4Ru
	jEVYyAI5+BZ6kjNXVuhPfWbFyN+0KXjdBtGpdCM9t+j6wcywvgwlDgVlFrJE29f9IrjgH1TkNhV
	vow0aPZ02oFF0YUXwuFXfgKZbPshg8bzfxHxWeiD30PNm+fDJmUGmBKr24kjupPcI0jgWuhT+5r
	eAlgESK+FrafSSwiX2Q2FvzIpeiOzH0iSXTjL0yLAhRUSRNU2DE7esmFc0yoG1Q82ULNVw9+i1v
	Yqw6Z8WxzeOoq0MUNhjXL4CmM80+g1ZZ/pDvSBGo52WvASz95lcQ1MMf76QbeLvBWRgyJtS67ft
	jrz/KZHzDHht7q72BtE4VVWPvSGRjoV7v2XejUc3bxWkrRSdz1NlG+KHiR8WHmPq8qSkemHqwPf
	4WjRsu97IWXMYJRTUM/0b9r3pV9uxGm2PVLciWgd/dH3kRvV9GmkGfuO++ChbdyJAsu+WTpiuph
	KxmWqZ5V3OcvU8Ltb2krnFqQSEjxTeXFbGHiX9AHPm33XuE=
X-Received: by 2002:a05:7300:dc05:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38b182d2085mr35000958eec.7.1798631494391;
        Wed, 30 Dec 2026 03:51:34 -0800 (PST)
Received: from localhost ([2a09:bac5:3faa:11c3::1c5:155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm84036987eec.3.2026.12.30.03.51.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:51:33 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Philipp Weber <kernel@phwe.de>
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Courtney Cavin <courtney.cavin@sonymobile.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net: qrtr: Don't let remote nodes change local services
Date: Wed, 30 Dec 2026 17:20:37 +0530
Message-ID: <20261230115104.41816-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229135304.454244-1-kernel@phwe.de>
References: <20261229135304.454244-1-kernel@phwe.de>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 29, 2026 at 02:53:01PM +0100, Philipp Weber wrote:
> Murali, if you have already started on this, please let me know.

Hi Philipp,

I haven't started on this, so please go ahead. Thanks for picking it up.

One thing: qrtr_endpoint_post() still passes the node from a NEW_SERVER
payload to qrtr_node_assign(), so a remote can still claim the local
node, and a BYE is sent for it when the endpoint goes away. With
955ca0b401da ("net: qrtr: ns: reject BYE from local sockets") that BYE
is ignored, but without it the local services are still removed. I
tested both with /dev/qrtr-tun. Ignoring the local node in
qrtr_node_assign() as well fixes it, which would help if this gets to a
stable tree without that commit.

With 955ca0b401da applied, the patch works as described here:

Tested-by: Murali Krishna <muralikrishna2444b@gmail.com>
