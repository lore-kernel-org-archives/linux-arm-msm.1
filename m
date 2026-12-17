Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500538;
	b=HIM7LH5dMBKFdfbzr6GqtK1mD8VJrsMoXQk14W169HieyLAx4akw1RJaLavOX385vsrs
	 I0slKeKDrI6LZ9L6Bx2mtKtnuRP7QvQ0cmzebJjKn30A3nBBnbfOvV6lM7+lclsc7fBWS
	 t5sOY7L+8ivFKHVwZY0lskb6uXWgXj/n139q/SAOgrc5okppmwksYEB2VLtiHobkju2YJ
	 7U3ADO0USnvd6tJ72ijzQeCVyKgtJjPkQtvqq2ytZE5PfDuGJ3GukjVWLxJ5jAgCEJs6a
	 YvwVcpCsfG1kR3nZAJ94kI3IDpl6d/duJIAqpBbWq5OCZV7w0Me+rmpm8814yHRCz3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500538;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TrZZ6JozxKGkRQScxKvMQFrHEIuJebOGQ7CNWdG3RH4=;
	b=SCXQ5xzE9r/wanQjgmcHgIA73PIpH/cN4oPvCPOEDYy5kgHKY4hrtAQzDQdXZW4q1xg+
	 ACJDLBDpr/OstDqXHr72JqHtIVzl0IqBvhZZgKuWlFMev2D0vgyZd3I9S5t6mYQo8xvsu
	 /UCEtUvKxadgqX7rp3s94xxE5HUlJvqXycYGl1mVOhkd8Dxd1RXXueNq3nSqeWMFQONwJ
	 nALd6ys2Y5sa2ghWJiFLcEdLB+UJ3mYnmpGinFhaXXm7Tau3dyJdSAaRuOAr+Zu+PNn5I
	 3ViQT3GAdLWNx7pvTBAGxmRskCJLXp3lZzYH1z2Ypn9LsPSfghGA8nWf0CKQiO/OZWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pzm5ELll;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F7h4Xz8D;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9343606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9343606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pzm5ELll;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F7h4Xz8D
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c4As2395560
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:42:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TrZZ6JozxKGkRQScxKvMQFrHEIuJebOGQ7CNWdG3RH4=; b=pzm5ELllkWTjWVF2
	C4SAkh2uDIZSNTSnHxKJ1bXRxLmAgAb1BQmMidckIdjPqfEcK/fZ5YC/njI94xMd
	y8A2Q9E+gWkJ7tQZ+wNQud/W3suroPOI4H/a2TvuqrsNj6qgsC49E8sdrKFsAQDU
	FYLQ7/K00odp69OWyU6Vm9d3INkTaP8aEt99IOEepxIM8airHwBlxhAZozmM9HMF
	PTzsb4oA4MUJpEtwi1gzCVYbLRB2god5o7KGIyVWWxhlIDO1ao7uXJO5bc4Z7rOg
	wHBWV2OVGCakpfsEl1c/c1lpqyxfA3kYFGyAUW/zZ2gnLMyjP38dbnUvu9U/20gf
	E12cIw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxkmmc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:42:16 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eafd730b4so1678831cf.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500536; x=1798105336; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TrZZ6JozxKGkRQScxKvMQFrHEIuJebOGQ7CNWdG3RH4=;
        b=F7h4Xz8D6cVEyhiiXR7b33+iAN8GBMeqiG4d3bm8vQc7bqncBu7cajXqjQlAAlyzec
         0RAdk1tZskYWQYQTY8YUYh5EmhjspU3VY60ZQOCI4SYN7Wt7T7fvwm1KppDuv81wUsgR
         dSidDMAHG3TYq0gkh0FRRBkUIg86ZRHd0rTH7Ii++lV37DUAuWA/585I0FQrqM0ezYpz
         /hwVwUCP76OW96asuOO9OY1LsKLCsY4AcdMcacyPXMbhmKL4Hehk/yxAkQtY/TNF0yR9
         LSzcGIZkeTCNomst6d56sh+BuWLLwiMES/c8PpWxb4bh8WzNDP4a981gYf5ZQDxg5Ngb
         dgZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500536; x=1798105336;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TrZZ6JozxKGkRQScxKvMQFrHEIuJebOGQ7CNWdG3RH4=;
        b=m4SO5v9CfzMYXhUgU78IBWziqJiWVvRU4Vh3PYkMOlwAwI+i/tzsjvFc89gXvCtfJq
         ifkmxbJvjlyi3IBq1fUQGKyUridLzP3Sup+pWhDDk39gWzfUdR6b8rEjetP3Q+WIQHzL
         JR/VeU5yDfMGykSwPVJlUOaZONVRK7NrIUV9tVYDAkx8BmD+lFpEwbwiK4aZEADYgs+a
         h74Qg+O7U5WxsCMvTf/aYqI9G1cMWT59fCcYMVqBZVCUvbHsviZ6HfQCX75shLaj0weG
         aPdq6ZSjQe8to074kT37oC1xK335861Y0H6C6fElYg4oIonIh5SCKbZOcl4qcdYShynO
         xQCA==
X-Gm-Message-State: AB4q+uH1rqyplENWBFaCmqTnlxQsKqjjVVKos1AWUR3ONX2OfsweBirR
	Kri9aIZ8NGQGfOub5lRh0dqJ9+0OpaiTa59gvk/W6NXETHEF6Lqvlzh0N7LGztOFq4JpFMn7rmW
	5uyBazRqZ9GomQKQ3rNYVElJHxWUz/dornk/LR+WNEnOeLLck+RrePPAAhe1JNpfanEnN
X-Gm-Gg: AZFdTZeyLXvYMGXj//W8Np28h4Ii0J3QXY9UB3fBdPMzfS/poOIvwqluYdBop059lyf
	A2G/0Vss0HJNitHumEuhjPncMRB3uuho6r+Iovyz5mLxA7MA1s2JY7Qy5guhK1aLG8zz5cCbYp1
	JnHLI22QT/vBQQSqVJZfbJTZ6wGVxaM29UeEsSZxTHEs6w+9erNOq5/WSj5aBycQ5QJOCdmFb+p
	YBFFvSHkwPDF3IHv7pgjBwF+p6BD2kU+fzHOGczK5dKQsx0+Hqn5DXYHLesg4+VWFJhAAJKwXpU
	f7Zk/EXVLZu/SWD9RoK+U90TRI7VPECQrcUO3QQE9WNlR6Z21Li/dtZa7bZizScMkE4VdZDqLOF
	ouhDxf5ZvtFHiEkltIHfAy7MysvOrpvIsM0oJE0+8qIH/3aTVDAFqcSwQr4tFOu9L4mxkLjIr3M
	Q+MkuG4w==
X-Received: by 2002:a05:622a:4606:b0:55e:af8b:e726 with SMTP id d75a77b69052e-56050a55edfmr15929641cf.5.1797500535888;
        Thu, 17 Dec 2026 01:42:15 -0800 (PST)
X-Received: by 2002:a05:622a:4606:b0:55e:af8b:e726 with SMTP id d75a77b69052e-56050a55edfmr15929431cf.5.1797500535483;
        Thu, 17 Dec 2026 01:42:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada42sm159365466b.10.2026.12.17.01.42.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:42:14 -0800 (PST)
Message-ID: <3fa3b80d-8f72-43b9-a6ed-9a338a5b3b15@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:42:12 +0100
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
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: sm8650-valve-deckard: Add the
 MAX34417 nodes
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261217-topic-sm8650-deckard-iio-max34417-v2-0-ed354fefd742@linaro.org>
 <20261217-topic-sm8650-deckard-iio-max34417-v2-1-ed354fefd742@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-topic-sm8650-deckard-iio-max34417-v2-1-ed354fefd742@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: J8MkwZgsNqAjUzbBHv9rh9oBJbtjg3CB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX0IgDFHf/45FL
 9ug2AcGblW0DK/g2Nc2D5g/GB9Fo7ihqZRchMTwDCbrRL/vHBCBycjGr49ZUgbDzsXagLcEHvOt
 eZraOSjgsvGtRhYlotjND4yGqJXfb9E=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23ae79 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=VmbudxjlqgfMiwqeeWUA:9 a=QEXdDO2ut3YA:10
 a=3Q3lADbaBCgA:10 a=kacYvNCVWA4VmyqE58fU:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX58D0CZuR//ua
 lftfYbQozn7fzxpDVq+6w9JWL4LijaH7fNvv2tG4CNV7LA5hk7YY+lRWfEXL7laa2oabeAW4uU6
 qTrQaRiYggR01VdQ9HYuRhPat98SX8gf3SrsZPnOyT7gwvJXqAZns8JUqKmBlDnfV89ylUM+47B
 7DWnj80L/k1Mn0VJI9J+TFEoonry0mRR6LPiErICJ6JDiWH6vsIMATT8xaAl039c14WLhWG4rbD
 uQbIqvX9hY32yhof0hIBogRRTEJqSbWWSfVE8StU+VFKp7fzIjxmDbVHX6nIWXEr7qFc8ubU53P
 txRz7ZTyBc8sZEpl/dnzQZdLCfLelgyAZ4lULgnIN8ugVZNHo3MoCDYy6j4MtJ8IC+Mi3Q1Tz1g
 zO8O87hakJOFiOIaa1D86OhN7HTJcvFseOmsKSzY5g41spDV+Sl2k5CusjWDa85XOnoLuciPLPW
 lyKgOgT5BOFdQcpMz8w==
X-Proofpoint-ORIG-GUID: J8MkwZgsNqAjUzbBHv9rh9oBJbtjg3CB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170038

On 12/17/26 10:37 AM, Neil Armstrong wrote:
> Add the 3 MAX34417 Power Accumulator used to monitor the major
> power lanes of the Deckard headset.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
