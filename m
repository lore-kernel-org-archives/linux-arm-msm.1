Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783777;
	b=VwDXsM8VVzbyl4x8A6pLbXv7OPQ44j3Ommc1AEN417710qFrH2NmAfKr+43V49MLPmHt
	 6B7fDd21jUVZbIr/ZAn/Ap1wmFFKzgAFPQGWjj32Xe5nZCTwkWOhZvT6WxkPJb9YV8bHt
	 YLYtoBOYDFkYc1wNKL4pBiZltRZKUZjAcKfQa/D+Qq3B1AcJR05yl1cJE4jNx0IJVEcba
	 A4Huf35R/JDljK+D24vUpa9Sq3PR7R49tBPiva+88EFNYBz4LpFHUgjdds5W/8c3E8SRF
	 JVDgWMlvLfuwyWLtZKD2wWZpp3uLJEA/GYfdxCoZLd3wmqX8iCENXs0yYHrWQO5jOWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pJXWEA4OOvk7U2+qV4iSdNKXU94N48xUKau88Z8DDZA=;
	b=xm+VCN+0eJj+7dSvPrZogpSBaxJ1GyzG06xcib6kwhheAxUm19mGKkYbYlAwc5nIN8rc
	 q2HsW1iLyfj0+PwpRgZ8zxvdhYYQYES3hYQDZuRFdtYICimqQZTLDlUQtr59jWGf13JT/
	 4kSGuY821Rs+kwgRkL3lwkS36Fbdx5rxZEtf6DIrZGWjpHbLKEtP+CeYqUfKXaYg9xkiZ
	 c7OAGHoxeJATE2qiqp4EnjHcuvLoAkb12ZqAbO4MQCdo4Afm2SnLUOGqHOpbfi8+tTEGd
	 fdyD1aiK3VSx6v6l200XrhuZdNsXqvQRolN0XtvHTnX3GBJZjfFkkc0/wDMeRE5tLKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nTZY/U2i";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F92606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 16:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6F92606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTZY/U2i
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bbe5374f4fso3084435e9.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 08:22:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783775; x=1798388575; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pJXWEA4OOvk7U2+qV4iSdNKXU94N48xUKau88Z8DDZA=;
        b=nTZY/U2isoSXY2pPBe79APcmT8GFDeIbHgDaaFLRRr0DASH0CfIZ5chK6swU12FP6J
         LxVmnBg9GvaJtCzZprl1AavyCGOaFhC1S7I3u9EaUVUjME1F5wqgsUFWHayMa+twFMxS
         DPShpONLVD+tQUpTMBiSmpYOkT4zqKow4tkwEyH9+/5K6hcAtnFO7VLNs5NiJf+31rci
         MBRmWKEHfJi2JfkVNnDKTmhkAE32Ltc/JWK1LJvQYGbI51mLWJ9MjeWADVE0AlZgMqOO
         RxNUBnB9bB/x1mAz2PMXRYFxv8pjflcW++tnyrJNwFYBaq28akYMuizwqg+lopj08KX4
         Qa/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783775; x=1798388575;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pJXWEA4OOvk7U2+qV4iSdNKXU94N48xUKau88Z8DDZA=;
        b=PnMhzI6ido4Q2VjgSFf9F42qEDBGkReUa1M1/H7YObJzpZjBF6eFDNoE8ihwEvPYzi
         1q5weoKHQQlRgDTxV4TBHYydgO8KaNQOnZGNoPhspvweolGM39uRVu/chYkI474i6WV9
         aHGo9OhU4AJNZhESxwAhUBXZMYHBOaF3xSZG4aRrvXGmj6nVgn13Dd5nBqIpckSez2Gm
         d/qZ8DGnMiseIPgMUtglwCcpRQvc1ghJMYVm8o71Xhlela/rtnMry68FY/u8ykJGJLUf
         GV3LcWpB7jnrLMAwvQj+HPfwcl707OVzwZwQbjMHgmE+1blsnobDp+mbfCpdEeaIhevF
         xDiw==
X-Gm-Message-State: AB4q+uEQV4azqZFfnKqhb1JCGkbwbMISATCzyjgiTGV7CEWxeee+Wskl
	VNs9cvAyoYGFKw0TDTXIKvdemQSHXuwHTgLDcs8CK0h+LJ14U1LxDv5d
X-Gm-Gg: AZFdTZeKZbpbP02mb6D7fSX8bsoxzQ7KrcLds3iGhqbWfr0X66Xrmtvtgd5o1JHe81v
	36aJcThjdMn3aFvjVBFXeheilOiKMqoNZdSZ+Vvf1SRYgjoQnm5jzLgITnTQuhDh/AbDc57dCWm
	+EIrJnunFLKDBwjNmo8pFPQNX4EGev7T5RMo9AWhcFccB2oRUyDOVObI2j9XPruBn6oLZN1LKBf
	z9wmyqo4SNhnoVFTWFJXPYgQUtxKPjZkX6JnpNH//oWH+lcI3iuN677T91D5IWlbWIn8qS9Z72V
	aFvdruW4vCQW1iXCHXIZjL4Su7NlDRWLc/mq6icbMo3CIaeXw9DWrFwJDF44nLUMCAOdFxy3Ls2
	r4BVgT1ljGVTEmMtrqfBiz9Yn89/CcgJACYuad6jKVnaAqV8Q5leue2U3mtoOFvUoa+QlCtoUWX
	DVQO2hs9A870o03XBjVj3wW8BNtO4Gu6HhO2ZH2PpCEAEaZ33kUUIZsAjAnzV+VzLvdYIaGNiyw
	imECu2RePiYliAhP7arw0tJu58d/gZfVRXX/AGEWvchmWYQr4dQrb0l/rbYKdcg/2XldYp1R1zr
	r2HoADe+DpI8oRkR9PNJi+kJxtz4lXM5N06GQ8w/IEV+TL6bQjehgrmhONQ/WrvhKmf0gWu7rQX
	a8rRzqtBLkHrhpkL9/V8sLFIrD0ZP53+OM8s=
X-Received: by 2002:a05:600c:83ce:b0:4bd:9169:cfd4 with SMTP id 5b1f17b1804b1-4bdb2482114mr70752355e9.0.1797783775055;
        Sun, 20 Dec 2026 08:22:55 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm65961625e9.1.2026.12.20.08.22.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:22:53 -0800 (PST)
Message-ID: <6d756165-4d7a-4878-8be8-29d1b02fee0a@gmail.com>
Date: Sun, 20 Dec 2026 18:22:51 +0200
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] pmdomain: qcom: rpmhpd: Add Camano power domains
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
To: Aditya Choudhury <mail@inferno0230.in>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
 <d84755a6-9d1f-423b-8bd1-cefaeeef82f2@gmail.com>
Content-Language: en-US
In-Reply-To: <d84755a6-9d1f-423b-8bd1-cefaeeef82f2@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Sorry, this one was meant for the interconnect series and went to the
wrong thread. Please ignore it; my reply above is the one for rpmhpd.
