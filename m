Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108409;
	b=DtFy7k1qMz46K/W8QlvEVdyzPEsSkkm4BeTzXwbCjg+a+/vImxuiqaZMMtT+uIq7WFqa
	 oRVfdm/BUlJLVQFeRZ/G2iFYDvIqjEh+OpsUmugfIPfSp/8PQfSc6eIw2dlUsdA3ZrScz
	 AkpBtpY9oDkG+/SR0Ma0HavnFCacndUVEQDr2hdSzLB6SMMs8/dKthuTXuj1g59UmH8Hi
	 pk+0Lp88YrkhmgzZgLTbxp4F+WUnEu0wA6gMqI4UFekYRUvRRPv0goL6eyFxTAIEj3rUr
	 ROs5a28/Ju+Dw7Eohm/ZxAccNI1aE7gKK4oXdv31ts8jrQ+gNGvhP3CKdCoZ3hfBSaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2tJvRt8krBbCCEAJJ0+0GN5E+cdAwHPk31OUIwN9aWE=;
	b=38wenOt/d7Eft6EyJeEnLu0PFjAX0f5MF/IobpNJYfHKR74Hy097ROl6zhxC8ez+GSoJ
	 pWJPw/+Xk8hZh1YcfXOkOyLkN6W8A6oHBgiqC6QOl2p8wojImbG25w+QLUxTOlf1K9Cs/
	 pfrxCyOCKyDjZF7Oy7rRVB9bf6gpxjcR9bjEWMN4zoiU/CZhfFpBl3L34sxR5VtARW8L8
	 6oSMpQcd+XBu34NxQ2jSsq5R1HBKKYY1i7uqo3xEAkoIFj3yWkLdKwePBfAO811SWOgxq
	 I1cDO5V+Y2dYb+L3vdYiFvE2hhuilmSxE12QloL+KK7U0/qIXHIG3MpRjgw1SofTwcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iq2HaFj5;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A3A606A334
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 10:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3A3A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iq2HaFj5
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso1122487f8f.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 02:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798108407; x=1798713207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2tJvRt8krBbCCEAJJ0+0GN5E+cdAwHPk31OUIwN9aWE=;
        b=iq2HaFj5MfoPbcVllI8bqV6jgdQM9af0NuYk8t1pLDMynY+g19JMnr8DOfc17gOk5r
         d3JS7LHnuprvJBPfms/012M2Zlr8uqDWaF97nyvettZH2TH22McUY60CqGONl0eu1XDH
         7+9K0ntT1+Z9ClBKll8bGRajK6aKDHXNu85nST5/UHWO69Lg3PhjehYBR14kOlEc7NQq
         qRNfy89Nj54+LmfDyiiJo7O4gtM1Cc4aj3uWx1naxWMhYk/k9SBIQ8PrWWqLVEoLmxQV
         WS58iXbqk4HZGrLk4ebicKBilcXZl8l835AJ5E7tOak2ioXwZG3RNjnzLyGgP3xbwx05
         pctQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108407; x=1798713207;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2tJvRt8krBbCCEAJJ0+0GN5E+cdAwHPk31OUIwN9aWE=;
        b=co0Zy5DCzGH/9jQ3nD+keokNdh/UQk0hXIA1QSbu+s1KvlsmkhyKBNa44vGSCcyukF
         RqGPWaBV2uxRQnL+RXVKdVwk106EqpPQ8tLsJPK/0gUJ6En6LqiyubHGJigeEt1lbCHh
         X3kOaZJqT4WbmrOrto+RwWaTeKIcgTqHCUU4TySfRMwqbHHZhsE7daRiZD/JlGfmuB7b
         HlT9NOOBu557VPXzFFm7rE7FafWv8MpDuZ5ZmUni58/9ARY9+nqR+7yD8ujeSXYItjEs
         oPuOOlhH8+k0RPBdciYFhAEaxxUatSda+8HGRIA9bI3iwcItknF1ZW9XgGMx/FqMsfxn
         RVyg==
X-Forwarded-Encrypted: i=1; AL+hErGdbEduWfEL3Qo6BCYtybOANJ5z8MWBTSH27FiCr+SYYw2ZWxTxxOedejQ3+i0Fp1YHLPTeJZTpafV9K7EF@vger.kernel.org
X-Gm-Message-State: AB4q+uGNou5hwhTZtMyFWaEPs4FDsEfOvSFFnPRonHWxALbMeZLcc+2l
	Xf84OOmhrksGCJsKcuq+B24GhpAPLAz5H4ay8T5cYYgrSf2sDcLusvi77P7lJrSqKoE=
X-Gm-Gg: AZFdTZeYpqwPrc+0XES714xQbbqFXaxO3EcYF8un78yfYyoTbuvf9utBNr+AE3N4xwY
	uYnRpOW362o6UibQq5j6AWyXYvdFdvaafWEINPsVsJBYpZYCS6A8ugoBfucG9nyrkL04ngutLN1
	Gwx8iSHbUSivPk0g0u9ClcuOEOfruS++QvDx4JNV4q+TcaSMAJRsatQiQbUgixMPDHyDXMFUnwo
	D3ROlskqaZ2m4JKmkvfRH5xg2a5vrhwjbYINfxQTPxWuANsNeZVdZeu5tkMPNFfdzntVtFOBB/F
	OHZHY79e1pZHaWwOo++Uj2ddXShCCeTIu/VQ5fktJ5ASQueBtXZTbDCdpkx778yZJhY61i7F34D
	Uz+XRHzg/BxRIbMF90WBqlVCK9vCZX4OWKAyGO/AqJa75Y4tgmQlNA/qFJxlm7ho9GPV3TzZN6T
	V8GGP7FbLn33cA6i+pQeU6LKucHz289Whydx84LlyuSRECxe1EfzSJIRqVYhDeRkQEqryo0Nwou
	dwZ4/hfeCtlV6tdAjX7GyE3BSEvLlFEOavGykEgxK61ijpyU05aY/Z21g+qQGuX+2AZd98KMyuQ
	l1pckGERtQL0U1TIN/asNK72qmbtByQsJjnrx9ezpfQm2hbIG9XFyvoBWCrH5DKe
X-Received: by 2002:a05:6000:4510:b0:4f1:53c1:2c8f with SMTP id ffacd0b85a97d-4f153c13119mr384081f8f.8.1798108406867;
        Thu, 24 Dec 2026 02:33:26 -0800 (PST)
Received: from [192.168.0.163] ([78.152.199.105])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ddb8cb2sm11714960f8f.28.2026.12.24.02.33.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 02:33:26 -0800 (PST)
Message-ID: <e2ed5e88-6d2b-47d5-8b79-eedf370d2db4@linaro.org>
Date: Thu, 24 Dec 2026 10:33:25 +0000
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
Subject: Re: [PATCH v2 2/3] media: qcom: camss: Vote interconnect bandwidth on
 SDM845
To: emcp@enser.io, Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Robert Foss
 <rfoss@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224-b4-camss-sdm845-icc-v2-0-eecdfc9d4822@enser.io>
 <20261224-b4-camss-sdm845-icc-v2-2-eecdfc9d4822@enser.io>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261224-b4-camss-sdm845-icc-v2-2-eecdfc9d4822@enser.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 24/12/2026 03:22, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson<emcp@enser.io>
> 
> sdm845_resources has no icc_res, so CAMSS on SDM845 never votes for
> memory bandwidth. Its camnoc masters get whatever other clients of the
> mmss_noc to mem_noc path hold, in practice the display, and with the
> display off capture stalls. On a OnePlus 6T (IMX519, 1920x1080 RAW10),
> ten 100-frame captures each:
> 
>    display on:   10 of 10 complete
>    display off:   2 of 10 complete, 8 stall after 0-1 frames
> 
> Vote on the AHB path and the first HF port, with the values sm6150 and
> sc7280 use.

Trim the commit log to here, the rest of the commit is just fluff.

Then.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
