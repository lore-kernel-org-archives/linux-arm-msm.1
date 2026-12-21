Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860167;
	b=MA4fK0pdRfamKSe+gYKtH8tyNQaZrh9usKdFo3WkLzpDbXKmGFsdQjRiujB2c2NN+VAz
	 XUw5BdNqIgWAjXPNLj1BsAOi/b9lcea0gzubrlmv9pNBkoieyZeW9JE9NqwsBuh1TupUZ
	 NpJD7y0MstpesxQe8qaQcwDXJ1ONWUUj+hj0ZUlTmxkHAg7smeCWQ/TNXQqviZmdHEw6T
	 ImLKk/jddpaevXvmcaLK83HvP++ZMQyo8zlngaYDsoZ4I0r4m/6g4Je7XBCFQ+Mn4dH/v
	 6nXVgfNXXfMsr4Gqyk8gdCCgF5E/8mEpRaBDk7hTakSVxNkphMhkXDWJUOs0KRoxEyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860167;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x2x9zx4XieLgoB0+Gf0xxhUimvHAVkBewXTheEjQt5A=;
	b=AwrdpjOZlx1FsT01EwiZKED5GGPIWkQEYwvsYTf4DmC05JdFTme112lRjihl4XIgMxQg
	 NGD7uh9cBEtURkrIXZMJqsy4j/Ppppd/ku5w3RSaVkgdOgKl+gNZ1cXWMJ1dhFJf0i4Qg
	 p1AY4/WPWJswaGMDmvqreL4qAWl8RMNumgb6OKYDtjch6DcjShsfe/FB6WvQJ80RwZABK
	 piQ0hEf51xwNWy9EOJlhwSLLfZwn+9QdnvaQawgIqWmSrglySGnVsRcJMUxSYRcbROnhi
	 bxrGkiSVVRLlk+2jp65LIaKXL9ULWF3vBuWIEyXwZqYctPI/znVW7jAjnVUKqWI+7Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EnF5uIsE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Doh0Yl4Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F664606A69A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:36:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F664606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EnF5uIsE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Doh0Yl4Y
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV8rE1036776
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:36:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x2x9zx4XieLgoB0+Gf0xxhUimvHAVkBewXTheEjQt5A=; b=EnF5uIsEJT2ZxBlr
	1P8iQzoCh2NOkv83yT4klnzF3SfN/evXC+9EvDtkBB05aXGlE0N4MgthYn1S2+s+
	Ovu0c5iMnR/k24r3QYIviYgA8fREZ3fcVi+oCq4HO6KO1oBWZJJxlEzY9pp2oPuI
	BWBJS4jcG69PTvjslskCJRaiTuhpqj6Z8JrAtnwmLE73J6hg7pRKfolgTfTWFq/R
	LU744m+AglSHM7HAGQaQ6DslC345sq65YkxQyaEp6RD4iYdJoSXNO86y3bynlD/d
	6WWFb1CsM4EnAj7krvjIiEQuYmcsQKMuPL/9DiabuAyWeSZFYswznjt349JEOfw4
	N3S/sA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rhbjj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:36:03 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7dd82fa3a57so88487137.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:36:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860162; x=1798464962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x2x9zx4XieLgoB0+Gf0xxhUimvHAVkBewXTheEjQt5A=;
        b=Doh0Yl4YNcr+0Cv3kjh90F4FF3O73DLTStPt7P2D4vug/MTPOeuGxkPnsUw1Uh7AX6
         iiLXC0W4W6KTSuBJI5nwCGWLMtQgZCjZR4QdGevsLmvrTgB5R7O6NcVpruUA6g17iNqB
         lmL51Jc3LpJFx3Vz3h4XVMyb35jKtTm4170as/cTbAfpIfCCfXxjstzkM6Ij/89LygzD
         K4trb1Ll1HV2LQS/KexJnyvRiW/JQcQ6ruTZSAFsbBuwzcl1OAviCmsgl6v7cM9Lluhb
         651oSF3FkPBL+xQjBFBPLZsYd7dKxaYJqSyxle7xzT2hEMyVVr5goM2YWxY7cwrzTjym
         sqYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860162; x=1798464962;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x2x9zx4XieLgoB0+Gf0xxhUimvHAVkBewXTheEjQt5A=;
        b=Il0BGpqgTAHSQt2FEbgtLCD1wNgkfZWRVofXSeFmGKLgL9dw0LFtycVCwtG2L488nR
         Xk0CS15W76bPfvwFeoenb8NBX4227/dnMz+LgWfpc6ix3jeEkeZQdN6BGNpfe3h3GXPQ
         luLNXm0zjiZ3cZSBKQrqzqWT5leec5h6L6AzJLlHBZrQjATa2vSZIjoCO2BUjrau4obw
         RNhwEYrClbVBDXn5BJ3oAt0SA4rn42IyH4lgXRTQOa4IX6hA75Q0QPP9vJOseGyYCYPG
         F/8wiCqIV8QWrep2wV/27WBFJooQiM6ISOWicDIBIRVwpDpPuYlQIYXMO9df4HpM3pkg
         Tr1g==
X-Gm-Message-State: AB4q+uEKAw4Rlep0pDEH7pWgvuCPrbIxH/qGSRRM1J9BQ6ez5v/foDM7
	oAiIcR/aRxiIpbFlH/IUO+8YhteUXrIHJTjtmhDZ7HeAY5Zf2aOEVgqDaEYtV3oNMb2JblbnPyF
	UoEmKtzp5IuTCFqlisFCEFp7MB8Fxtgj/isbHlzVlMg3f/QTpmeR7F4X7XZXoLqcxiM+1
X-Gm-Gg: AZFdTZd/4m9SJyalFpgghyZo0NAZape7O2Pyu0n0b2stdgqSNuWrBUNiJu+vkJnCqHa
	Ee8oCAtfGCGejXU3gJUp8Omqu1rKa/aqv8m+0PV5FrbaWkO8aqRTGILQQFvJD1NimehW1qzq3zn
	zo57+2mk0haSTuzayMFTTAurTNRJ/WxyrZPuTax2d2Ce0JIr4Ht6ap7q9fL8hpFqbv6qhoGPmOy
	pbzqXidTSS7RcLV0cJLkdZb61zgLxRdczLuBei/dRYD8Q+UI3t3IEGoU2llN5qil9FojgJmzWa5
	lIoQdv/oB93A1Tgdly/pC9c88YuUUhgw9yU67yrYo+shUStU0Z0cWpXBc2niH5mdGzSzDoGuv6e
	eJoihJbmeejqLLFotu2oBOZtNX9bdcdlRYHebXIvbmY5YCIxXysa6rS+f8VK6ggscAAGKxc5hHz
	o+CS9zCw==
X-Received: by 2002:a05:6122:4a1b:10b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1d8796909mr1932195e0c.0.1797860162642;
        Mon, 21 Dec 2026 05:36:02 -0800 (PST)
X-Received: by 2002:a05:6122:4a1b:10b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1d8796909mr1932170e0c.0.1797860162233;
        Mon, 21 Dec 2026 05:36:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm174252866b.52.2026.12.21.05.35.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:36:01 -0800 (PST)
Message-ID: <35faf52a-1c51-464f-8f1e-dda3689db0ba@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:35:59 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: monaco-arduino-monza: Add camera
 reset pinctrl
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>
References: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
 <20261218-monza_sensor-v1-1-b2bc4891c1fc@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-monza_sensor-v1-1-b2bc4891c1fc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfXzMNL1YC0nwPE
 ydTCIjZYCh3sRFvdxdwssmf+22nK8DfYqpTC8X8aV8VVkXjR17i4Icxdb6X6swJX1DaXs6keSy2
 UeASBNbJbfl3iK2LX8B3ZGhm4wLETJ1vCeqT4JWwPBcmZhxbuKXPnxF7gUcE2HgPM/vqfQSwmlS
 hnTC3qid1LcJg87OlNh68GeMNLzX7DmylJPPgmiMoNKZNcqBmMzTvVDyfl1Ij5eKQIZeIcmOiub
 7TIcsIoa52P9bVVQ9j8o5sSK+LI4fjIydN76LVZKTrIyUUt+goUaybEzXod7fCYMQoDj3+1ocCr
 QtiMaiVb5VisfuSTqxPvzMkF/ssbfDf7r5SCpIKhoIJ+Dc5AJKBy0/MM1BBJBU60LPMBgjvSKUZ
 +hjbfU9FN6TfcnVXP3JDYe4JXUJCKZ3Yz7+DbHXubfxo5O5vYYC/UgB+uQquWHRb5HBWBWzQcgI
 ciaL/yyqZXfnaFLajMg==
X-Proofpoint-GUID: cMma5rz9_ugoSXhKV4SSxKiVqmFy_YJD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfXxT6CibwNYuZN
 BQyhkP8c+SCQq2hzPMa413kVnCAv5CkU+T0iK4wFU0dECU0xCB6VUMuEo7iwMF6VWcZm34zuFGg
 GmoedJT9ZCWjDE0LoYMYQVB/KbSUork=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b292b43 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=SlmTgtfvocr4oP7HvWAA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: cMma5rz9_ugoSXhKV4SSxKiVqmFy_YJD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210032

On 12/18/26 7:40 AM, Nihal Kumar Gupta wrote:
> Monaco Arduino Monza exposes three flat camera connectors, each with a
> dedicated camera reset line.
> 
> Add pinctrl states for the three camera reset GPIOs so camera sensor
> overlays can reference the board-level reset pins.
> 
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
