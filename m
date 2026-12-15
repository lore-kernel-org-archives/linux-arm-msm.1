Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342915;
	b=Aol7cVBWy2rU4rdnqtsZ92KelPdZePP83aj9/IZ/a9Y9POX6GjdBvI5ixTnA4X6UwhUp
	 BTO8lARAMf68nqnGsZMrwtHRCpPMEPeUvlhXafMzJMz9P9wSAM7SaaXaMQEoEa2lVx+SP
	 vLtuxGm5v0NIzE7qkJZQsRGh4QCLQFxJFCnJ9WugDjkX6V9BcZax5Bcbzr8aumIY13kOh
	 8VlVq4qwIxYzeurGbX4dMTx7N683p6IzX4g21zSAnG+inGIC87IC4F8XTLZ17XlhG2tlQ
	 ajxrn7YTAYnwdp4ZvdCHaorpXREfVJcIRLgKyDuMSut7LhLJpHPZR5AbaYIPjvRoeoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342915;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KtmRToqlzQ5uk+5mDamRyPE33FgDRAQqytFkICtu4dQ=;
	b=mpI2tSSbwUVntunX3tPTqz02yaHmAns5TQWm7CgSubm6Hk7SkJotiOTTl0mRN5q0EiG5
	 ZJA9dGI7x2vAFsx1HGZ4581i6xorVuiJbQA2U6Hrh5kjjTZZlSw3A6oV5+/U0WC2YweZH
	 bJB9i/MfenfBtp5PajK/u1im1/NobdxpN86zykrXkPLve5MEuDbcw0zGFWruTEBu/xOye
	 ZbPzy6rtAqNk6wD+JQjrVwrBxp+rc9y9Utxu/jPckT8oHneChWiuxpI0RUGpSTUarfvMY
	 aBMyVfOtIbbP65jD95EEwwFwtPDsmz/MDJGKqn/NcYGuoUAEt1+T/oe2VQdJlJi07Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dVIeLvG2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gDIrZcOd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B6E606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dVIeLvG2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gDIrZcOd
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1tXq3493819
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:55:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KtmRToqlzQ5uk+5mDamRyPE33FgDRAQqytFkICtu4dQ=; b=dVIeLvG2zE88z0MG
	F5yJIIJHp2+EOm1YN3lhtLZGoWvoDx/k5ZM1FXg2I0JBHEg1I3rkUrp6+MgpSK+o
	ab3iSc53Ls5xSzjuMh317ZhoG6rHnFc6MhvKuYqhaWYbusa4J4MqIEe+tsmznLi0
	gaU8n0NhOyHkmJWKLb1goGraLBFj4UwYGs5f28i+J8rqQh7k52K6SXsdPhx6VmKj
	7ml3Hee99/V0DiVKVifOO1H8PnZ8GXl342QijPQv91qKvafB/D+ULd9GHyB8Uebr
	l6qsn0OqnMJwcV+8OeVFUt3teUENDPdQsgoVkZlfceE6W6J6i7dZat9r+4aqkD7s
	F92j+Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjaaqk7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:55:14 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b3ed724ecso8595185a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797342913; x=1797947713; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KtmRToqlzQ5uk+5mDamRyPE33FgDRAQqytFkICtu4dQ=;
        b=gDIrZcOdNVwm2LldetJqarrM7SdSun3ZN1CvY/fbkIjXiM8ww3R98Yk3m4zaoBkBvd
         5E6K7ciZIBhbsgmuKM4P7nw2iRHWg4oxkVc0SQiBoHQ3qaaUH/Hibl+XkwxkNjD9ma6r
         MenCgSZ6z+lcCcNP91oJPNgFQhBAvs/xc40aaJmh6nBBifk9XCKlWKJhnnlZVD4hCwLY
         cofcm4sD6wgjbQn5ATi84LGe/oea5GNDRJt6/a+TQhVgNDp+VieRD0y+K3LrKAtAlNzb
         69CfsSvt3USZWENLB+9cFnb08sjCgMn0SPMkBX4b+4Jw2/kPDI44a82yvzqba6ZYJbrJ
         9qhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342913; x=1797947713;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KtmRToqlzQ5uk+5mDamRyPE33FgDRAQqytFkICtu4dQ=;
        b=pTa2rO0AgVUqFlUw6rNxXG2M8mIDEFtPe+0jeoG2yJsqFnzZsaqy3QA0BmFscYypsw
         pKYNy5DjrIaoupTMtnYw5XLPH6IOd0x5tR3bQ2N8dfKatihfGmcJpT9uWAV7JgVb2Ke2
         sNTuEKadbBVt3ZHsR3rN10JJ5OaOir66myLelxLh3TBsnF9eQYTUkb7mVFgmbZ/SGEpK
         X5J/SgpDggskHHsEj5yR5Pzfi9TwbA4jaH/LvLadgBLM6aNpFM9/VCt38q6jC8K3DV2Q
         uktpNNyxdt8M3xkbDELphtxEVeCtVfu27OtyBTmgFOqzsrMlNyTpMlyJ8+lQkdvgjhch
         EZMw==
X-Forwarded-Encrypted: i=1; AL+hErHOBObUWK7xElioqa5Z8yldtp95T1s5KFdZr74htb1zEeKiQ5tNZ3oOeQSabydttnbcp9xk08hOvmIdUB3P@vger.kernel.org
X-Gm-Message-State: AB4q+uEGi5WyspEgnumsEwtJj/nW9i15huqQPokphWsLj2KO6h9Btnoo
	SERBMYEjtM+BbZl7gPNZJRVm8DQ8xhAaMT2fIn7u0E78dzB4IhGE9z61fdWJzyzf/W7/tsROSzl
	Aa+Q0LgkgtcLoLNX0XQsBa7vKY50ISOfMPCkf7GrPpla0DkC1jX1PJ9o8eFOCCFxKvRXW
X-Gm-Gg: AZFdTZferRlDQeqOvb4KbpQYQH+lEdpsyT+ogQ+dmgY9QK8PdA36IRSmKQ2gMtl6oXF
	WIgosdbL5aEXNDFBhWxlom0PLJEoXc95RwC7sLmpSyizKRGu3rtmNQPL5UO2mrRaHRLkplXY6Tt
	6qurNj9dDDb6FE26ni4p26jfEGSClJde7Z1ul5TO9urNdhpl0gPG0HJqOr2B78RQ4WFUhQBa05q
	6H01ACDSNORLHM/k8hUZP8V/CU9sQlgJ5lEiK7emtcqMyLoWtlruBodkdGvrDXE2y4z0MLD2OPi
	HjpjVFpVrP6ef2FjpMw220VGvnR0MHdfdBjcjh6/FIHXZ5f61vyXgQKJmrMwhJC9ANFI0lxcNRB
	HzCywDtcB76wUhKkYOANBZqvHanvqRJTs/wDfDGeDkzLu0I9GXU3NqLGtNCfwnHyJokjOyTo=
X-Received: by 2002:a05:622a:5013:b0:55f:df53:2577 with SMTP id d75a77b69052e-5603054a328mr41816901cf.5.1797342913043;
        Tue, 15 Dec 2026 05:55:13 -0800 (PST)
X-Received: by 2002:a05:622a:5013:b0:55f:df53:2577 with SMTP id d75a77b69052e-5603054a328mr41816321cf.5.1797342912402;
        Tue, 15 Dec 2026 05:55:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8005cb5d7sm742863a12.0.2026.12.15.05.55.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:55:11 -0800 (PST)
Message-ID: <ecb7e579-9f0d-41c1-81c8-d05da9722222@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:55:09 +0100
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
Subject: Re: [PATCH RFT v2] clk: qcom: clk-alpha-pll: Fix the rate of Zonda
 PLLs with a negative alpha
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Jonathan Marek <jonathan@marek.ca>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Satya Priya Kakitapalli <quic_skakitap@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>
References: <20261207-clk-qcom-zonda-signed-alpha-v2-1-79b8bc894007@oss.qualcomm.com>
 <621aac6f-eb74-461b-afe3-092950b4617d@oss.qualcomm.com>
 <wznsbx5rpqyidsnfespfkhrbmwcgu2jdrfqskathrlx66dkunl@m5kducjqfpg6>
 <54166774-d513-4bc3-8984-725ef02986fe@oss.qualcomm.com>
 <reml5cnvvv7c7hqmrogsz3g7nwkskchy6lmawrsjgyfv3oor4f@oetxgyoj4a3o>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <reml5cnvvv7c7hqmrogsz3g7nwkskchy6lmawrsjgyfv3oor4f@oetxgyoj4a3o>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX6olboVJF+Xs2
 cmUfxBmvTW5E8S1t9r+sh/+/4dgh57Hlu1VfzfcWCCCd+ZvcYQq2tJP34RGRxSZHZVOc+XdEm9+
 Bs6MPvQGEz8KiGao9ZWoDPbKKlV5UE4=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b2146c2 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=8BLFrtxI4C2ipGD1exsA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: b1OpJNC70oDZMfHsWtHPzFnJDeug-yOi
X-Proofpoint-GUID: b1OpJNC70oDZMfHsWtHPzFnJDeug-yOi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX98BiImrH55pU
 Z459NBouYWPPgJqu+KTvKpVxIpn5t3ennT5kJp/LM87XdzRbMRbqWEQN8A7Znq9NYzzdr7bO1Gg
 XCsyRAoQZSG/0vK7MrpKy9bjbkEzrIay/I7Z9kzEhO3p89mNnbZ2wfoODmGkknZ2/1LqzuuTTtB
 ckJuaTCb7DJNwnKMhuAlhf95Ws8sPfZbDddY/zVKtKAb4rTXZNyacTRcU/mKMgFEzFL1D4YJgF7
 f5SL+FG8nig1us64gsJknlUpT8HSg/EttFvl/kJwVma6a3DUADmpEoZBLOAu+aDUMhVVTyIhKcs
 h9fnkxMvDZFOKJzKTO0Q7u67FRHVVHKaH1ytOv0jfelb0+3P91CknUn5kS3SMGgeRNzkl8IiFX4
 kDcbc8ZwhpTAEbqwKFnAGwhJvZ0GxkRPV4K09CJq41Xez0zZMTl8jntrC6goCEkZraPqZyWJaHX
 NJcchsYG3wMfqEn56vw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

On 12/15/26 2:37 PM, Abel Vesa wrote:
> On 26-12-15 13:27:26, Konrad Dybcio wrote:
>> On 12/14/26 10:47 PM, Abel Vesa wrote:
>>> On 26-12-14 15:33:11, Konrad Dybcio wrote:
>>>> On 12/7/26 1:12 PM, Abel Vesa wrote:
[...]

>   without this patch: 993600000
>   with this patch:    974400000
> 
> So without it, the rate is off by exactly the parent rate, as described
> in the commit message.
> 
> The mclk3 RCG still stays on TCXO though, since the sensor driver never
> calls set_rate (19.2 MHz is already the rate it reads back), so pll2
> itself never gets enabled. But the recalc is what this patch changes,
> and that is exercised either way, since the PLL is configured at probe.
> 
> So I'll respin and drop the RFT.

Nice, thanks!

Konrad
