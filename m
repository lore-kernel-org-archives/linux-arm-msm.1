Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782858;
	b=c6a8yQyd5UZlqGQeUjX0B319wqrJ+Ar0bKEnalBPQnrpaYvnTE2qHS2b46gUas4VjZXz
	 JclEWU/4HWAtoEKMwKuMxpaWWfPhnbPaOmrCPcf8+ysQk7tYQdEqeVAwkxoOzFenw+Xb/
	 kTEz47pAT4KfBalqhDn9MyLe8t0nHlhPw4W/+rbeZvgl3RNQEnFxdl52tl9kPThS/9wha
	 +85AxgS5yERKcJyihPtsNT02dLn2+xDrn2jpiCwBVLHaY6WmDL3puA+tJPj/8qp/dULu5
	 mRNHgyAgcFxOFcZVkzDIvEs5KRXZR+p6BEJS0xy3JnPqGkrBrnaqPtsV61zfmhB8FrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=YvfXX5XG6VG3rYy20QH2TumAZvqKQFyrjU4wut7mvvY=;
	b=3x9CtKymaMGTIjrEr5B5/bnu8TBNS4g+tSZjMsl992fw0AqzO3bu/Pmha/pB1ekzem6d
	 sLGuS+rL18YMX8fyf3V1HASeVa7KvGF/9IXagLk0oBbZhiMiE0AOGQzM5PSJrSAKzV5uC
	 5PsA69t4CWuTtSVfjFgvnYRJudD9kPM7kFIVNZosdXpxJDntI2Lh2niQuTZ4c8sBT7TGP
	 9vdFjxkPUVhyKeZXiP4jcKqquo62IzU6vIvoNVZd+8RK8jp+ShucdMs2QMvKkEBa7P7ip
	 TUdIhhOfG5i0S2rT++r0olHLL+3uGk+kntoYDQ9R0XDu2fY9AK8enGyZcwN+JOwboCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQHExIke;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDFC606A332
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 16:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DDFC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQHExIke
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a5348aaba5so4891495e9.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 08:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797782857; x=1798387657; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YvfXX5XG6VG3rYy20QH2TumAZvqKQFyrjU4wut7mvvY=;
        b=sQHExIkefIr/8AONFcSNLjAIyBsREO1ax+V2VAbBFA0L5HAtHJqTHppEsJyTw3XQYk
         0l33EhI2CeH83lOnljOrqhMkOvgm2dZAnAJcVL+5HCA+9NJ9kfgxqvjx1dHvGDd4vsWd
         ANMjQekHY0pKLPI/1MgA7dMygKy3xdKP3xaDJbD5pBbv5GDSXBmJL6l0NyupklnHphLl
         twxPL1mXCWMimokUb1+XVHN/wAFbsC4Vr8ixAt5T3QQQiRFOUGMrsO94dK9J8B5OM0b9
         XSc6N/1eIZx5dRM/ui96L73NqxMx+wOybs3lKe/K8XwDD8Vc0bgAtPZe4VpTb8PG7S/A
         U+uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782857; x=1798387657;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YvfXX5XG6VG3rYy20QH2TumAZvqKQFyrjU4wut7mvvY=;
        b=DW+bCnge0fte6NPnmyKTrMBWvhS3Gj/yu/t5KfXflZ8JHhL6Fvwx+qeiIslwdsyC2Y
         AvCI2SWHpJxu9m50aC1Yp//1BdhZzBMDkGl/mime8/DBieT6wU6rInmhP8khu6Fn5qAY
         r2uYQSP69K100K1uRdb4obFQLFCY+TBPhbTPT3kzFHIvP+Gqt2oUsvefL8qRJ5qgSxhP
         PmF2TGhrWe4/l3If3u6R/hC3HxODa3Y2Zp0FpwaZmeTn2qJwIQnQJrNEH/BAUILMx0Dt
         pJCl2xvb3FnmA1VvzfpWhOPWwbgOh2kJgiQeOPutshWQLrNbbzdTZGBQM+PJh10lfrn+
         M/5A==
X-Gm-Message-State: AB4q+uHG2ZMOyTKT03HpubrmaPbzTVsiFeF5GVN1ZvKTODpM0zkoPR4w
	jVyG0zpk5rTocpmcVBzQKDB1TAbkgzVJ6iWDK+67R61C5Bv11y4US+Vc
X-Gm-Gg: AZFdTZf/Q2QmgcMxouaKG2OK3A02fhE32iNKVb6edwSPNVxdFEGDUEhx6FwCkcjyUH6
	jHMoTFoWvkutd5/631K0ddPmXzkYdgKnN7pTxzsCWs+GBGZBJzMTRG4G4Q7hYOgtptlxnaxoKtz
	fv5DfDmMWj1DikrZ4VkVgJgNuwzwWWz2t5em3wSF1LH6IaxZafK+a8CJgU88sVbKKUAMLylXH4n
	bJghTh9quklH8SO/tfusRzP1s7IxYgZLG+YTFXWoUyXsoo8JNlxwHdMwAeAtye1jDF1/+u5Btw9
	/kJjs0vi16aWZEvPcPkuMCNl6XCr+b8bQec2AQMyAGb1ULlExipdt9IKUh99VgzEhVJwHqEHWOI
	yuRapnJ+WjukS4QE3rX78DjwAYXE0+qG58g+rclr+s6OXYvvirky91LJXCq56pi++ojK1j2zG3f
	p/c7LlXVWVzS5nLoJAhXgiWIJlMd3dh0HV7Q8nSppSKtoYpDnK2Mg360WHKJgsW39aUOM5uK/Sh
	vIR2kdLNf/zu18W8R3HUYCUENYiasWB7KRACYfyibGZG5faJ9KMAt3EgdZhvVwcPgbTGqeBLoBy
	CMnA0f8ZTAWyJynjC1gZedT4DuSC086UdczmQx/tiCfKsC5/jrC39uhsi5yPpkjT0/HAKkxxep8
	lIPMHSugmeg5syNU66VCItZkV4M4LvqI6bMo=
X-Received: by 2002:a05:600c:4e92:b0:4bd:9efd:c3a4 with SMTP id 5b1f17b1804b1-4bdb247b66dmr78282285e9.0.1797782856506;
        Sun, 20 Dec 2026 08:07:36 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f45f82sm12590361f8f.15.2026.12.20.08.07.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:07:35 -0800 (PST)
Message-ID: <4b0ebbbd-7417-41f7-bc83-cdfd227b5da2@gmail.com>
Date: Sun, 20 Dec 2026 18:07:33 +0200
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
Subject: Re: [PATCH v4 0/2] pinctrl: qcom: Add Camano TLMM support
To: Aditya Choudhury <mail@inferno0230.in>,
 Konrad Dybcio <konradybcio@kernel.org>, Bartosz Golaszewski
 <brgl@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218-camano-pinctrl-v4-0-11a73b40a6b7@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261218-camano-pinctrl-v4-0-11a73b40a6b7@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550): camano-tlmm probes and the
phone boots to userspace from UFS with it. I did not exercise individual
pin functions.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
