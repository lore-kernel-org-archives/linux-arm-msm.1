Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140490;
	b=ltmSvAD/2j9L97eemI/YxG4tDeVi6HMeiXh8r6N75McCOiiJQz1FmmfjQQc2nOygeFte
	 IP0NXlkiXxHIvYN27FgA/UMgRwoNoXS/PuDMvGUeDzEG3CPcgBIPQoPwU332VN6RuOgie
	 iBsTrjjZFJcLUrTFEK9yGLo8ci1YBa1gaGv+lZDqfVnWGKKEtXTupD/io65JB1rHBKUNw
	 j3dazdSXPaiid1B/aR1HTF8mz4ok5y15tlnkA2iVYecRg+iOaECpDHSE4OwbZTUHiX4qa
	 AKHaTAfBCQTX6i/cirSqGR9OQyvRmkL8b8e6957f8dQ+shJPHEVqVITKWw5TltyBNlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3gQwsrGuPlTuh30RRSxUhHJLb/bQcTiP71xNENNtbPk=;
	b=gul3BMXSEUddtKzn8Iuc1espnMy9CKCm4cALSibcSJp8yU0ZEqF+SS4O/k7ln1Axl5Ln
	 4A2OZuguXtQKlZYoac9S44RV93hau1b9mFUL1i6waR4sT2ki6xQjuqEfL6x53BisSMRv5
	 JzxTaaZ+rPPLtY71gKZ+seeHXIcpDfMJvFMmHtkXrQN9pNuFSYleqzyTiTPM49d57hOg8
	 FP+lvIPM3mnW7vntSzv4I0Gh4Gc9Uk5gTwppkTq1vUcrxQkI+jYfX0x50hS7FbaSx9xTW
	 twHICfvuPpsvSQVO3HgA0A40bDM79hM0RAa/J7CQ8Rg5jhYskXc3ywmOLlaA1C2DHUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g5rXfgj8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="J+Ob/Eyj";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1307C606A325
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1307C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g5rXfgj8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J+Ob/Eyj
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6xv81079746
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:54:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3gQwsrGuPlTuh30RRSxUhHJLb/bQcTiP71xNENNtbPk=; b=g5rXfgj86B8uF8ZB
	8EVwBquvGdAuDsFLlL/dmdBHEJQG5zUQT1p/VgURNbKSO6sRiRrbKd/t8MqvkF70
	G8XAgD8tgc7cg+3fBOcbvZCkrMsrOsFXX3Jd26FiVmYeaaf5mBZ3Zsv4W3p95E2Q
	MpVu2W1V7c3ATZD2PT40a3AQV2iZn35afr8lwfEJRFUH0n6z2D2l+4+DnA0Xt3Lr
	J0GZHeKp5iSh6C7eyXJp6kCG3B2WXitmVvR0ei0TfsebhVoNPNNHcc9EzBaO8cYY
	c1LZ8RFOFvs2Hq75dqGGgCGF9pA+Qb0zZnHGoLEpEYNUYgwJmu2kb2+iy16MzEFX
	ACy3Tg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth2meg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:54:49 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc0e22fe64so536538137.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140488; x=1796745288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3gQwsrGuPlTuh30RRSxUhHJLb/bQcTiP71xNENNtbPk=;
        b=J+Ob/EyjnnA8aNuvVk/l/EhNNdP/TG4/5OXjWC9wWBf5W3I+Xhkf1cKRb/wlck3+MG
         JzJwT99o4pa3VcUJsl6toTWSae4hhb8Epd24gIUtni2biAMrgQwSsCT5SKwR1GgB5WGp
         rFDxmu156UN89ku41yM2geF43HwyW++gpKdWgJ8o6596RqmHZmDhsUCmpg1Phq9fUzND
         lHpEWIfrcjSgceOrRvO6LGM01NomdkFHUd6XzapnJl6pIIP/lQviVxgAH8YWZMnb6JGO
         OJC6b+FnxcLOK5/pAI9Gaz4WxMwaWFKpB3uiG+r08VpWLCBgL8P1214O2YK8P1zs4D1d
         FoMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140488; x=1796745288;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3gQwsrGuPlTuh30RRSxUhHJLb/bQcTiP71xNENNtbPk=;
        b=S5DLZpLYBJPl1bUJ+BbwvWUWAZwdlf/kgduKt8K8hPWYUkhgzxFbNBMe4FsCEzttAH
         7COCQxkLBA/uosf0cJLO8r+IZJphbTo8FkiCGJwTSsD6jURD0nx1md/LxwE3sLzZuFGL
         79KY/mH+JpmkjMBqPNDnpMSJtWYWy2LZmSoQjOmoIvoXgwQCJmiVU+w6sPt08cjAS+fh
         SdUyhc8GTROOopRFAv10sPsTr/uDS0j4QLXGHkeiJX3h95ixWX9P8Y55RJc5jL+09s0/
         vvMsYK2lw7LwpXSl+a0sXpJTz4xcjrJ9rVmHD69G1cobSUGZModnaZymk1bmWiHnLi/Q
         eTCQ==
X-Gm-Message-State: APuU4Z9wp+308CnogT8c++sPFfuo1N5W1zyCCJCAuPtdAECFHGPrUa5d
	7tZIMJppw2mdbEnms1uvBGdEbJgst7keR54bxcoMbMDDKbYU7/ydOegurJw4hpVt/y+U30G8ujK
	bDVPzG1AYxdoCrJnCBk7k2GwbLOFHQ1Skd/Ym84yyO9pN2Mgna9S1hclLsH2IXpl3Ek8l
X-Gm-Gg: AZFdTZdYutMxd/er8NkhE8JRDVxmpmhvT88Ola+MF7oAtWopcYhD9whnCECy9YaVLAR
	fWf9Vv7xcmYSC/relQ+DIXjmaBDf6xM7l04X6bIQjw6S1ZCyfq0hgyqdjKBuU/gwmD1ODRM0AGQ
	kv1ZunRiC/ycpx3MG5ocS2hQdw7wRAAKY82E4hknep99ip6ZzRm6QFerDx3zQ2WkChT3HsBGK2A
	tLTg5LKduu10L6L4jUaXNe14SHS13SSGZuIYXZs8q43fbpi4Nc0kF4s33GdxB9Ln9Hr7B61UfB7
	rxj9boNqQ028RYWkbg/73WPf0HWevRK2NL/23N+ig5H1CEoQPDEPuSKQvYjeXhsnpCbkPLsx6uf
	0pRKi0SdeeNZl642eby0+/cFwxH41SPr2iMIz7AxuDxOpi3s7e4sOqyxQ3PwkijCOP8ADMA==
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr29334861e0c.1.1796140488207;
        Tue, 01 Dec 2026 07:54:48 -0800 (PST)
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr29334809e0c.1.1796140487669;
        Tue, 01 Dec 2026 07:54:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e355easm14935664a12.3.2026.12.01.07.54.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:54:46 -0800 (PST)
Message-ID: <7a6d9659-1f1f-44ab-956e-f7c61d1a4f79@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:54:44 +0100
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
Subject: Re: [PATCH 7/7] dt-bindings: pinctrl: qcom,sa8775p-tlmm: fix an
 off-by-one bug in GPIO count
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
 <20261201-pinctrl-qcom-pins-pattern-fixes-v1-7-4cc1a5c7ef72@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-7-4cc1a5c7ef72@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: zgHqf5W6cAj70JM2zBXuk2xMioTRF4Nb
X-Proofpoint-GUID: zgHqf5W6cAj70JM2zBXuk2xMioTRF4Nb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX/cPd1+CHLxE9
 zKWwlLVv3sQpKdf8uLNL9VAyDQkGf8U7y0wkynh2f/h7wMJTHEzpnjhioLl0mtiFk3WEcwmNLYg
 wv3lmkmcAM90gjuOLeCrevu0ET9NRu0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX9ecNyS4BGrdz
 sGmcxdquxhH3KlTTRIb7mpyONgxkuXpfFi/l2LR9EcuVqyb25cpe5RhnVTeBKbaiybkxMP35OnV
 8OGGfkqbQHPxDyMpr/uj+zAwkHb8s5S0hKrA+hqvstQzsn/rpieusUFqOJQJzejisOHOXYOsrFr
 p/CweEptMJ+biQBobluDMB7NR9qYLJaTCx+aMZQTzAq+no6koh8+QLznWw7uPZKLKRbU1b2yLGd
 O9TMKjdGJjcHusu4zvWR98G/k+Rv2v1lNLdqkFUyRUyvIshDmkaW6g4k5v7tMqPJp5aWCnWRToE
 8M9g4mW3sH61oZML99tZxXFoY+DRaD2w3yMmHVnRV8vFRO7M1yGe+LaBUv5ulxKloY0FPG0a+P/
 /bziapHEH9VQbTlpBANlWfRJteW77MiJZi4bFBn28cCqswL8j4XN8/CUsmz+Zn5AKMc2C/j4hB4
 OpsmAnrYib9dY24Rziw==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0eedc9 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Jpdgf6RZNxHbweXrBr0A:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010063

On 12/1/26 4:47 PM, Bartosz Golaszewski wrote:
> The SA8775P TLMM has 149 GPIOs (0 to 148) but the binding limits
> gpio-line-names to 148 entries and gpio-reserved-ranges to 74, the pins
> pattern stops at gpio147 and the example uses a 148-pin gpio-ranges
> which doesn't cover the UFS_RESET line exposed by the driver.
> 
> Update the limits to 149 GPIOs, allow gpio148 in the pins pattern and
> extend the example gpio-ranges to 150 lines.
> 
> Fixes: 9a2aaee23c79 ("dt-bindings: pinctrl: describe sa8775p-tlmm")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
