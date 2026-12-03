Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307749;
	b=Sf2kfRtas579KqadiECXRxOZlryVexAUb0ds7UiehV1nln6QHpq4HLANN9GeCJqfyzg2
	 qVrME5+AB2/i05VlEO89ZmQ9uhpo/EOlSFdegjr4AA+52NNiuG+Yf0onoKVLpbqeLiy3b
	 eUpCqUgzl/xoH7laloiuc8QY8hh2HSnBQAdyu3oYKJuRVJT2eCPpMeJf9UotuuWXFbAyX
	 3uMagYdLADjyd/PBL2MKj4rzbsO+3rH936Sws020/HrH2//5yVLYPkJ+yVaVrt3VAFzQi
	 NatuRevA8byKRqQ69nxZt2ZWwBX5s5LK/mTi/16r9FIqGywWr3dTTKlLgeUl5VSwQZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VqVDAmr54eQq1VGa+qP/4NWW3lrz0d1umXadG+5L378=;
	b=LrOnr7AEqG5ZOhYhOf1qVsw1X8yfAW4/K9c8km2t25K7DT/mV5df8X4+1qOFjI5ZjOaw
	 0l731V5W1jxWj9Hn1BgkbS0WwlsNSjZN3K/urO7qZ+QeAk6Wdm0iIGrLn3FzRR/cUeROm
	 9kTvDPMtFBAy3RrwyKmHzxe+ZZkAlZUzbprxnaq3UbsI6679b9pe4JjaeinlVj9g51WH6
	 hTpGTE393099ir3zxD1EvMdM3SeBDePZdIxp1ZEt0mHwIespnHM3AS3Ic9jrCaBUvJOVV
	 3Me/IjJamBcmdCKdHnUmJWLJU8Xaead26HaKi6B+Iw5LVvq2+TKSsEeRLP4POqLhZrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KdYi5WMr;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ABA1606A330
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ABA1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KdYi5WMr
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b14c80b210so3057233a91.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307749; x=1796912549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VqVDAmr54eQq1VGa+qP/4NWW3lrz0d1umXadG+5L378=;
        b=KdYi5WMrHdujWmfs+sl+IsdtqXOU08/x5LsWrbq+UWjnFRM1E6221Q515Bvy0NfjXX
         yD/rJrQ/5ipzkgNGSxk6ykdlNgHFnan5IYKeEPo1xInzWcQWCg9ra10C/zDmnTCbrI7s
         DMjo3T7Q+dLxLmhsI4MWNDlp5iJkpEFsJAwQSVFXc6dog4CD4DQxjCen/vLnPcrcTqbG
         sOcgon2wYI2tk6sJJq0MM2HRJIceoJHOxys2hvqswzx/9BRtnG3R8pN4eBD3fON/+yjY
         6LG6A38sprJJ4i8hfP62fC7TnQhGK2LoF+h7FPq8Y6E35PNZ/nRo3wMuJ+O8DVokzeuM
         PLDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307749; x=1796912549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VqVDAmr54eQq1VGa+qP/4NWW3lrz0d1umXadG+5L378=;
        b=czjKtzqrSi356Dt0rLuV3oa7gZLbuQFf0VgN8NRWTf30cYkQg8zZ+o3h+oB687oWJd
         ByReTUF3FUX5OfaPomPBlbs4M7y2gW7r4A4b0HXr2I22znnnJk7D9Y3RtVql5dTKRIyi
         ALl4Hlvuhq/G3/p87aUv63WYsEAYVlX1il+HBGJlxsAyr54GoBmcTdLyj8JJ+C8+elS8
         JHyL7E/GgAYncXqr5ml9AOOu2f6axPjD1bNsqHpIwzc9S3XWrWTAR0z4FXDF3r1VoIpa
         p1Yt6Ojxr0lxzSI2ES5x5IU9iHEUkg5d5GzBrS6MQilrri0Z5aNn5n/8JSDFXKUiPP1T
         VcWA==
X-Forwarded-Encrypted: i=1; AL+hErF2eGC5wEJEsVQzhTYN5TJ9EM+DXc3eqLgcHQLmLEyDqjkefumzTxc8eMSQiWcMhAwDYdICGG3bJLDDSR2P@vger.kernel.org
X-Gm-Message-State: APuU4Z+yUSLl3hnDMxI13LeJVhWdtxVAnmc5LXliyFptzSWMwfS9dPY1
	LSZm/jAbIXxnelT64uBv+NQaBrL2Elf0fUyDc9TCWMQE1gZyUIZ2pwI=
X-Gm-Gg: AZFdTZdV9cyCu6vNrWwOULsotjLfOXs/U1B+4CozjLJPofEba11OZn4WprC6T0NpkrZ
	VaviNYStFHkrIWnIcBVwjbzQiBAdvA/VbjGEZ6jKmofPYW5Z/HmVs7QULJzeC37PAwo95CmAGbm
	ChxEyoqOlGOl5F2I/1+f/+LXGC7HyE6xTkUNZ/1Op+rbo/9gCPWBdfJiZXEdgiwFHrok4yJk94Y
	Cr5IN/sU9lBAILcg6FS3EeYQzU+YaX77H6YBfoJSvqaq+ObdHsmB37QbY+B3dEh6HG3FK+9quSR
	pkUC18OAHP5fAeeImC6mejqMDFYqy66UhZWut+7HKeFN+xu1sOeuwCYkM1Urr941AkPnDv3ywd3
	91LGqtSLF67MB4ROVt1uZcLb7uG4IrLKlFCuvI0sORXh6jJl2Jc6PytPRVwacHxRuX0UVCo+c5g
	uCuK3wZ8zAzT+NmJjs7+k/XQiePq1l4EOd3pLUqJUgxEzhk/zeZzAujfBYF5JTkP9m7KTjD4bOH
	9omoiq3rQW+jbrbtUHmraSAHcs9L0vpuZv2VlaivNtFP2gOMQHtNhl0HnU1to8ncgnB2jRIaxQh
	83k3DQDMa3KXN5cOPC67Hg==
X-Received: by 2002:a17:90b:388d:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b41cb235d6mr42243987a91.56.1796307748691;
        Thu, 03 Dec 2026 06:22:28 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:40::243:a1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7649efbsm4598064a91.3.2026.12.03.06.22.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:22:28 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hangbin Liu <liuhangbin@kylinos.cn>
Subject: Re: [PATCH net-next v4] selftests: net: add tests for the QRTR socket family
Date: Thu,  3 Dec 2026 19:51:39 +0530
Message-ID: <20261203142142.15883-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203122145.144381-1-muralikrishna2444b@gmail.com>
References: <20261203122145.144381-1-muralikrishna2444b@gmail.com>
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

v4 still gives the qrtr-tun test endpoint node id 5, which the AI
review of v3 pointed out can be a real remote processor's node on
Qualcomm boards:

https://lore.kernel.org/r/179630210271.3146.11727363632224442979@kernel.org

I'll send v5 with that fixed once the 24 hours are up.

pw-bot: cr
