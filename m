Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890311;
	b=UkuMVUDkZM0k3VmcFeOOBzIvkmL2Dgd/O9J++59tc+2H3EYezCj7WGrlydHCOSbFCaTM
	 JpdGhpF/PMw9kgwBO3oT0y8gZagWJb3PEmsTHSinEg7haskCO99xmUdJn8iz24OG6OfB3
	 yB9JIp86rctE67YKIZjI8W28cqQQdSPzMaQuZY6+TTCd2lfZ/ujgv9shDrJHI7PQOU5+o
	 qLR1p2jilEZpQbZwi/cocZJzqaYTfS7HPF3veswFM5KbQJ+uKIdTh/HfZffyZdGwvpEtE
	 /4afzOz108bIyliIDpx+NNf3RdSXEiEtHFr8CQgNsBaNN9iV0sN3oIihh9/nZ4TLp0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HckJi/mEmCUDHc5KIgAx6YTXggroy92zPx8Aqa+Pii0=;
	b=mqRVwCtqVeH7SiNteEHehJdxSbwpCW2NyT6/7YHCPTcuQXdiOx3/oNJuK2+PHw4Qzyug
	 F99TzSS9cM4dolMmyjWkfspCqgSqLAWXlk0nRJSAStIPZPB5QRClgzfnraHC85ucb+aFt
	 Ku5IlSylYqtyj9JfUbcpAoTu1xilV+XxWICTL7FfoY5I4ruk9RyneMpNI8jYx4qlhN0dN
	 aa4XD4URZ+AzmqQS03V1ZcNppGEhQeozEBMk1ODuyVXk42ookUyvjgWTYAiKdzeuqPQmY
	 5Vv2soSL/AbsVci1qEuDxXZhqfkQfTArHJCOJVhqdccUoTKWQE+TXgkCLUC3mumuDoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqX36nsB;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEFF606A333
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 21:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FEFF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqX36nsB
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc56e6f2bso23855e9.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890309; x=1798495109; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HckJi/mEmCUDHc5KIgAx6YTXggroy92zPx8Aqa+Pii0=;
        b=nqX36nsBGNTRNqgcocpwbMsOGdEHI2pxyT2pc+B4p2uzT+kQvBoMVjzCuE2iZ8rnry
         CeYT/R92Lee5wMHv3NZOSsi6HqsQKXRv5HdwjNZ95T2x+7QH1xbIhQFZV0pNp9SX89XJ
         iaUu0wXpFu3JnFnlXQpZCABNOXQkQSV084N+lMeMHRX52tjF3wFM6bV9uYjwvqrc8ryZ
         VHSOVv7eVzRWF32NFF3Lx1cafGX7pM/loraSpLPXZUGAFp6w9TGHDl1nAxDWAyntx7OK
         lqfxLEPHiMbMtF93PjDyQE+rhEkoKNvTfYfuLiM6JXcOESVI/jc2c3ue+Y4HpGGmrOs/
         MVQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890309; x=1798495109;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HckJi/mEmCUDHc5KIgAx6YTXggroy92zPx8Aqa+Pii0=;
        b=rF6mMTV4zpIfLsi5dwL7V74JkjQqfAgT7FEWGp28VZBrhvRsrbb1pTtEbOShpVbPbR
         RZThZbZ289Owxmqf2vDmUcAgG2IYXps77bxlo5ogsZH8sQm149S6Q/R1FAo2fZtSCwsQ
         nLT+YufjDHwbvNgcFXXdsiUyhtiXnvh1bXKRF5pogSw+/HEd8Jz1AKG3JZ5KfT4tagqK
         0K1K9NL17dyGK0M+kkmSua/02cnt+yFk4ayLHVTpBOfaWesYcV5KR9/Uf3FwfJBjOJA/
         0StsrzAvG1rO9AWlgvmZJgOuFlHx8UFG2cIzJOpSSTT6I1ZuOOvI8qSE9htv+umqo10e
         w8JQ==
X-Forwarded-Encrypted: i=1; AL+hErFTblH44opJS39fAhB1XfOH0V2rmkgWerJaZPXi5Qxq9H29r1jI7H8+J0dD5/mRCzsUS72vAf0Vzs6jRRjq@vger.kernel.org
X-Gm-Message-State: AB4q+uGy7TRFnVe5zu42EL4o2hB0q3lPF2VSp+2qRMtIKkanFwFG/fQ+
	wusj9NPVaPjgV1JeUnJKrFumE3UE/Z1Gv4vJsRvNnQWbELrjrFIEr+lM
X-Gm-Gg: AZFdTZfo62H1AzWmT6NHd+oWzDsiUg3Op8udcVQ6+BPXrmyA029sq3+bsYhO0avuzB/
	62jxzerIWL8A15GuBuyVXhlrV+NYKsZhHMPcdccESK07a1LmGZBG5aPnIrlyTV11s8B3xigElct
	jWgSoE9AOeHTMn1yZBb6vbGTe9vzA9DP5oYrghNRHgmugnsWw/jmY6XQVo7MY6eMso5M8K5AaBo
	3Rk1h1GaF+aURDfQeyh8KrDLHXAfuuej+r/KzBjJnmGVTyyU5HM3mxkMULxM9InvYTuRo9Miwzh
	ftchIlEjeke4julx2Fg6rTSVUpbrvRzDwIWAB069/9wpvgMAOQr1lPlHMfl4S4LAdQO4rPN1ZGT
	aBvYAb8V2eFTp002F1K4RARb5M7K4yrm+JG8WOjyJMFcyFck3uXqDzMV9Gze7SzO0xsNTP7GIj6
	hiBXj2lOiagxFcQ3fEy7wIAX4NHzyeCRm2c6ZPsdkzRWAOEiDNGavhL1aN4pt6wJLAngnibZO3O
	6nY+ghd4z0w/Emqb4p7+CGrYXXE/GnWBsDK7V2Iogl1qFWd5XIJPIZtaGeZ1P1MEsKPFB7V4I9T
	4jzhukfJwb7XUOHjo+hkKggjL6PmF1sXjSJvo49g9AfEiIoy9WtEyZpKwFu2IY37wL0z5yDXm1Q
	oJzH33f2F8z04WDpbUPTEg4rkJAiZElgqY94=
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6fc with SMTP id 5b1f17b1804b1-4bdcf88d743mr2276835e9.1.1797890308682;
        Mon, 21 Dec 2026 13:58:28 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm250750465e9.5.2026.12.21.13.58.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 13:58:28 -0800 (PST)
Message-ID: <38cd6264-ead5-4fd9-bbe2-1bae1f1ca055@gmail.com>
Date: Mon, 21 Dec 2026 23:58:27 +0200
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
Subject: Re: [PATCH 1/3] power: supply: qcom_battmgr: set mAh unit for SM8350
 and SM8550
To: Sebastian Reichel <sebastian.reichel@collabora.com>,
 alex.andries.aa@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261119-upstream-qcom-battmgr-fixes-v1-v1-0-ca83700c08c1@gmail.com>
 <20261119-upstream-qcom-battmgr-fixes-v1-v1-1-ca83700c08c1@gmail.com>
 <aw-B3ZCYplTAPd1U@venus>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <aw-B3ZCYplTAPd1U@venus>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Wed, Dec 02, 2026, Sebastian Reichel wrote:
> You just change the default to uAh API. While this might work for
> your device, it could break other devices using SM8350/SM8550 with
> mWh instead (IDK if that exists).

A second data point: a Motorola Edge 50 Pro (SM7550, which uses the
SM8550 variant of the driver) behaves the same way. Without the unit
set, charge_full and charge_full_design fail with -ENODATA. With it set
to mAh at probe, both report 4365000 uAh.

So the firmware reports uAh on one SM8350 phone and on one phone using
the SM8550 variant. I cannot say whether any device of that generation
reports mWh.

I ran into this independently and posted an equivalent change on
Dec 20 without noticing this series; please ignore mine:
https://lore.kernel.org/r/20261220-fix-battmgr-units-v1-1-91214a32205f@gmail.com

Tested on v7.4-rc5 plus SM7550 support that is not upstream yet.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro

Andrei
