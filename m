Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000279;
	b=FSWntUBhCa7ZTJFqfOlQUn6n9L+H+x2SibWDsSEdsatFqUlJK3lB3SQcwswoFEQimxFx
	 Abs0OB9kjm+fe3xkewhvvTl1zuew2lMnACs3TatDpO2nPKXUEvh6bsFJtvJr+5CoXPJcV
	 g11DEljytsQS4ZtYmq+o1cJfIgKjau13GFa9h1SqvQnGXyTMWtP1Pq+WsQCVObZiHlA65
	 tScF4zQ11ys5SB0Vs26kvb7xoW0E5uA15LomygyocbWa0mszOzTdUG6DjX+Leefhcm/qZ
	 pSE7IEUuZ9ZmBA3BAF19Q3SWItH5Kzl0riYaGqkeGM8zCWqXA8xx7vFY8TjDYrRPh0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ge0pmxBYTSgNAiOk4K3nbWlHkkiK+d5QKkedBiPaBt8=;
	b=YpOI6zqYEWpwh4nWiKswXRmr4uQY5YBHWL9uaxcZ0t2U0qQl6rh8YMBFmqYKqt/i1fJt
	 vtVmedyy24Za/LPAfV2yds8JHawCftrZKNV6wnIe5wbIpQqfkuRSd6NVevEfzNKBPqLKz
	 1CE0Z9yLLWmwYKhD1hvp5a3757S9RScx1EL2VYXAbIfcf5vF+iIQA/bXn+EC3DERBCNkS
	 DjerUW7Zp5qINFmj7F6mly4QoQHqxVVZE8SgSB8gY3jCFxCLBrpmcyKjThnq0LDy1fguD
	 SIKf47JFHcoVLMC6hXjtX4RKgLosD0JlLgkOpnXjrlo0g5Axreu2G0hmtXnZaAbgG6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LPfSBEzw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UGjwVSzp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBA4606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BBA4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LPfSBEzw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UGjwVSzp
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVaJ3513057
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:44:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ge0pmxBYTSgNAiOk4K3nbWlHkkiK+d5QKkedBiPaBt8=; b=LPfSBEzwypEAVY9a
	N8M7J1g0FDaxEmn0YpUoItSxkjaVCSKcWyg6JZLDumqCr4+ShmUZ8+YKTgmMThzq
	Ea2Vk2Egg+ShH470Ex37LeKtrjXvrr0l7OIZdYYnGDOLT0huVu3jhYD35+7bb6G9
	H+eJ9cBqvK08UkRerwYMgJk8O4NCjqj3l9cadesmGdV+4/48WNubKOcEK7Awa97P
	uTtzu6XJw0+Kks5NpPq2DtLJAnYGUFq8LWiTnhbtpskL343VCP9Coksyf7Bh02jb
	itiZbSJrUFl4IC9dwOEUXb+kSYOey5hLSP3fzWLYU39iG1zgQooQz4rst7AQ+NwM
	PZ4NMA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbpk7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:44:38 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495f7e03b9so2123085a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:44:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797000277; x=1797605077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ge0pmxBYTSgNAiOk4K3nbWlHkkiK+d5QKkedBiPaBt8=;
        b=UGjwVSzpH7x3nXbQvknuqm70F2vU8F7VlHNI2aAJqmriiRfjM1RR5neuVMucM9tVZe
         0OxfW5SGSb2Eh1y4jtPqOnaW2rAI0v1SncoSi0EETMGLctRnsf4mTIMdDIBi26Y0hfCv
         6GOH0L6Z8in76Vjirgidyr0E+NOE1WtABzyAq2roBX2tq+vg0DQWUjn2RnMgPR69JroG
         XN6XN1jNZNl0n8E5Uc0rc1qKmRnh0bL4uEM0kQ8611s7WDtejgHSPXSGx5/p7TscAccv
         /tF1SFanxtjO61ngB5V8XMfsiURDnqb+sfD00w/c/uksAKXcQhJs/jXPrvVwTrAQT1LL
         PeRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000277; x=1797605077;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ge0pmxBYTSgNAiOk4K3nbWlHkkiK+d5QKkedBiPaBt8=;
        b=ks+cgh0BY7ZLuGH7rlBuJkUsuJJkfmdsLLwguGaYFakZrBACB3TrBpUcB7utj3dsk4
         Oil8E+4kz3pEOZjNAPqCovaQk5WkuWwBlEJ4lK9ZpUewz+2HNXHZH5sGv4aPP2tFTDDC
         EAQAhCG7XUmSiCA7zCYDvGl5oCsD489zvRA7AsLT8Zc4tibPho6bi4lg/DmI/vxpJ4NK
         HFhznHZSBht7SsYovusqbc/KR/U7U0DgbX1l3h32/6rZSYMLPHOq6Ss5Fe4TU6ESHG3L
         cmUPdNoXRNE9YbM8lH6WessGy7nvbwCwun3hGl42y8tudTMeeXZY0jIgK2JDpwV0wDOR
         lfEg==
X-Forwarded-Encrypted: i=1; AL+hErFKB+Mh6KRsGph5juaqRIJc72YuhtSn0fxo5lja94N02mfJPgufEnQPs4Y+QvG0VESXbWQbfSRVvreRVi3j@vger.kernel.org
X-Gm-Message-State: APuU4Z+88PlgNcRrDLky2bLoLmm6vA2enJ1ArY95ScNdvXTRfzqXuSzu
	sj5Lv0oWDCPMivJV8aTn5juw6FgvqpzitNJKvfkTJysLjPpkF7dyJAtGDw3f2IBWDIKDRwtqC5R
	aX8zZA7dtgzEpVX/JKw8/FR67Rru4HgK/dmeby+5XVNK3qxOvRir5KyH+pR6SZ6r4fqsN
X-Gm-Gg: AZFdTZc/qmWiV73+C7+5CD+rKXQz2yjIx+jZpQ3lhjJ37iBhp4teuQmPx53RuKgIEyB
	xT08N+mRXrEWCARbrtkD80ZLTbFuzPRVcy41KV2rh917Vg8bo//rsw+8r0WO1NYDXcZLGmWdgHQ
	ZN1xHvhV/qBOFn+iujLYORIDN5oEZR84jCZk10a+oRMExMrep1OdYBpygesfKTsrg6AeOKeq5m2
	Zpby/yOL661ZpRNRrsRAVxlEBaoFoC+s+Bo57QFWrfRtqvD6Rtptcqk3Cn9KjsIrcZQfIqryffI
	7EIGjb++IDsX8vLxoW1eQx+rxIP8VNyEba+C9s/kboyQWhOvRhDDCAHPdbey2VIKFDeHv6BGkyL
	I5Ph0IJbSV1j6tmdOGXEuehP1UbagtacDoYhrL81LLWSQei8VUWRU4Djf11LpCEdzeuQvXwY=
X-Received: by 2002:a05:620a:a7d0:10b0:94a:cde9:b9a9 with SMTP id af79cd13be357-94aef35cb05mr185510485a.4.1797000277579;
        Fri, 11 Dec 2026 06:44:37 -0800 (PST)
X-Received: by 2002:a05:620a:a7d0:10b0:94a:cde9:b9a9 with SMTP id af79cd13be357-94aef35cb05mr185504985a.4.1797000277035;
        Fri, 11 Dec 2026 06:44:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a14987sm586265e87.13.2026.12.11.06.44.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:44:36 -0800 (PST)
Message-ID: <8146e28a-ca5d-4709-a938-c27cdefd7ae2@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:44:32 +0100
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
Subject: Re: [PATCH v3 03/12] regulator: qcom_usb_vbus: Add support for
 pmi8998
To: david@ixit.cz, Abel Vesa <abelvesa@kernel.org>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Bjorn Andersson <andersson@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Markus Rathgeb <maggu2810@mailbox.org>, Rob Herring <robh@kernel.org>,
        Robin Snyders <robin@snyders.xyz>, Sebastian Reichel <sre@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261121-pmi8998-vbus-v3-0-91ba2e61a877@ixit.cz>
 <20261121-pmi8998-vbus-v3-3-91ba2e61a877@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261121-pmi8998-vbus-v3-3-91ba2e61a877@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: VBbelyJq3UVBiZQIYuPbLWzDxibt611Z
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c0c56 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=rMP0T62nS4Xgn1Rp0PcA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: VBbelyJq3UVBiZQIYuPbLWzDxibt611Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX0YE+EFiCH51n
 SY1NUZrwZ6nTvYUIAtLoM0WlZxyfw9DduWiqSg9tOHCslthxd0b+HSq6k76jNWDnuGKutsuV001
 wTKXgrGF1JQyeix7jYBb1bBqvkUJGAYdW3BaLqTimTWhaJV4K7XZKntyB8MbANqASTNUn7EcOt/
 Eok2kfVxh07FmoMFeetx8+rXMDodEgMeUiM+h0IAwTdOeNDHhIjmpRScUx9rnyzs9IkAP7S6lGz
 rKqA3kn5FCSQAK4ITdByLtro3lLpv+S4ce3t83quw2LfLGUFR7vEdAW/IRWpe5N9X4b2S6ICX5T
 FQNcCB9LjYRUMqiQHdBl5Jnndq3/NYxaqakIqD5o59xUdzSJu10cNP2+5cOWDNTq37y6B4matjC
 1cBGszYfUd1Tol2k60T+3HAauwB6Rx1TRzT5yNilvWJ53mk8GhQX6w2iRcrkwdjqupsWp/M2uyi
 +7w7BGJfc1rIIGPZH+w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX8esjCiYWi0Yb
 rJKU2WCW6Ur29dGdZ6WOQnN+1gk5FS3/X+kdBcEIVjZQy3ihM7pTCnn92smlfj+Q8glpm2HFDRF
 5uGdA5pFNvQ+ygPuV0TChJ3GGpZ+zJ8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110058

On 11/21/26 11:37 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The PMI8998 uses different register layout, but due to the limited
> functionality of the qcom_usb_vbus driver, the basic registers are the
> same as the PM8150B, thus reuse these. Table of currents differentiate
> in steps and maximum 2A current. For more advanced features it'll differ.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
