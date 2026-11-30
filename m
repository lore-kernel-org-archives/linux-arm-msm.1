Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047456;
	b=Fz8FG1tA9Mv76kLob55i58gR1s3wIx2LiDFORrJAoJ+aHPbnDadRDgzbRSmFGVCNA+Ms
	 xiVZb3ILnmczdD4zO1zHcqAyssxl+JaxNEmueW6o850A5sgwyw4cJYTSvbGFigHAvFb47
	 FQ4Gyxk4dcCyLIfwhmU2S+8L7N8iJ82ljVfzqkrQOPrLk9TowRWwR1BbOh7HzlnJZizKS
	 C8UJ85mtxCzI6bcz07tKgOWh4JSB6ki3IhQWsnl5+qDxQoOIwKAr85MBh6EfdmCrFAnxf
	 Jr5eCia9icken2Cp2FXscPW49vQQ8szJ1i26OfiBezADdpOBYywWieDNFvD5RL5GGPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047456;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7vnW7VLTi/3GSVBdO/z5PYbwzQCBk2xWh3j+mVJBmGk=;
	b=kMvWkBaQ2hvr5+f4cBy8LQsgQeavVft4bLu15z3QzksZwx+SKPIDGujIhBaDLpTzJ0ge
	 MCpDecCHn2p/i05IGnpv0LN0SmZwwmMeWMSxvoAKFW/1QX3nim5wgkJlZsnyci+4DpwJ+
	 19i10VHSaaPEq0QLo5LjfhGsfh5myONPZ1voj+tkvc1SqebJbByha1pHCdH818TKiKrcg
	 8RF5XYRxO1rICWR4bsN8DJ22ZQQRhoENdQb6KySkQcZOd7vdJ9HGGMEYI9DDDHH2xeCmE
	 bV+Kgbp8YxOs9vH0DCpBzq2taUHBrBQUNXRd5iPzpQyHVVw+oMgoNDqlIaqZppBfd1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A08QRu5V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jTxlXsCX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87316606A32D
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 14:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87316606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A08QRu5V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jTxlXsCX
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8GMJ2857984
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 14:04:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7vnW7VLTi/3GSVBdO/z5PYbwzQCBk2xWh3j+mVJBmGk=; b=A08QRu5Voz121kSk
	a0YtBIHeBBC5mTGaFGjjuLcEG3ezkquhBxgal5DcbF3Zh0adZNLmQTqSih43452T
	W5eia8+gUT2iPmqOc/N3F1esfyvdRCgNgRsQwTox66aduxGp/yVzOyqdLVnTM5HL
	+Bs4NP0jnkps3a1B6GhXSuTO4BfcY1seflRtJHLs2lmTj89avszx6V49Oi4szbyG
	yRznW0MjiCHy7fftOmwBSPikeWetm0RzAd5oatO1A3/0UWZx42tUbX76XB+iMe50
	QKU+AqFRG/98/vdwbEeMPkBNO1DLNy9kA1vZXu68A9/WJyHS3RT8UreQFMTkkx5u
	II9W6Q==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0s46y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 14:04:14 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-45f00527132so3756497fac.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796047454; x=1796652254; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7vnW7VLTi/3GSVBdO/z5PYbwzQCBk2xWh3j+mVJBmGk=;
        b=jTxlXsCXHyv0cyIIfx/4+f4VwvDKsc6XnTCGbYkhMrMTt662nlGyXGC0lt6svR4/Ht
         qL2B7wn/IElG0ljYIIhTEDYYOQHpM8AbfuqqLXn2U4r0RfSjA8L0kYPwxJ7gZ5xcHu/p
         AuUQ4SSZEHy8ALgqadMLciTrLTZd7+e8EuLrLxkqOFHON0S3hMrz8KFXqYbob25bKx+f
         Cme6kUpOyVDgFVfyRbpK1U0eLcazX75dVdOq7RE2OkjpdhdpUuH/WAv8dgzmJSLYuH97
         9He/Wv07vUPFyWmP7VDsBGqoIJ7GQrYTdlwkO4DTF7Agk3359DjEsx1fueBUzvhdUJxI
         XI5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047454; x=1796652254;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vnW7VLTi/3GSVBdO/z5PYbwzQCBk2xWh3j+mVJBmGk=;
        b=hNqlI/DuRhE6RoD/V3Tv89/+IXhRaZYH64Dkkdp2SebBZE6y7FWHH7/ZtKO9aTb2mN
         D/JhoZrWeAKbIRWKv4+EnY64RItIopTomi9u6Kxva0LxkXqFfBg57q04lzEKuQvtJwSg
         +S/KgQFdX6jl3e8jfChmN0uGU+4+ZU8H391YbJXaovQBttpa6+oR/RlMFCqU3D33R2Hh
         36tlcmIW/Kc2+lnNBeb+67kTwHQUsrUwB8oGsmeXxUns7laIvLCJrZ07KoHHj7mW7YlE
         Soxhb5i0/wpinCKA+T4q+4wNPvNn59XhYxbLfKLwa6l08ZueBPC61sf1q0ila3Ixa1rF
         17HQ==
X-Gm-Message-State: APuU4Z+IRu5Ph35sGnzaRBqUQRk+Yr8s0syc3dz3Ce29Wotp7iuYzYd7
	uWlp6n/T+xIQ8HK5ZlGdjcc/JElPZD03XnQ9KnzneZtENlrpaGtk/qK+2ixW7ff8fBNlYSMtguo
	FF0ZhC8m1Si58p9w3amKnOKoOaijaNobTRYDXbNIOXU4BvgTylNyvSA3DFXkittYdHA9F
X-Gm-Gg: AZFdTZcMftv9U+WHrBwTNvNgnxfXBD9ic7KyL7AAgmzC0ZFMXYkBAjO1MSQyY4hZDB0
	6yTMQ54SkHBgTqZD7oHcOQQmC7dgsr9qlw/b1zLfgI+SkXkVCQNQ9CoH3CKP38fZiAf9duPdeW0
	6I4X9TqZ9Tfzr+6nCL74mqOksadV92Qsyp4lEvJYxBGQk6Z9yxzJtbXyKuwgVrThyTMOWynyM82
	zIG03DP7tlnYQKMnp3hV0YzvW72fvaPd7AQLHwt9Iq4HyjlLp6aVKQ8GFRYgEBIksTfV7sZk9/Z
	0K+jxo7xYlKnpbglEBMvmIlvJDvOnTQlXEMwX6EZ8nrWjZynG0U12L/UkyioxsHkFkEgsDdawxs
	AP6gDHJah4nxCgX2LI5RxCsF4c32waLOkCmPbW1iNK8X8uAPJRtMYctuS
X-Received: by 2002:a05:6830:a251:10b0:862:7464:69db with SMTP id 46e09a7af769-863154ee8bcmr38287538a34.2.1796047453366;
        Mon, 30 Nov 2026 06:04:13 -0800 (PST)
X-Received: by 2002:a05:6830:a251:10b0:862:7464:69db with SMTP id 46e09a7af769-863154ee8bcmr38287477a34.2.1796047452925;
        Mon, 30 Nov 2026 06:04:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aebe94fsm1140719366b.49.2026.11.30.06.04.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 06:04:11 -0800 (PST)
Message-ID: <c4d7c6d2-6973-4a65-aedf-68ea3ce3c4ad@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:04:09 +0100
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
Subject: Re: [PATCH v2 4/4] usb: typec: qcom-pmic-typec: detach the port on
 probe
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Guenter Roeck <linux@roeck-us.net>,
        Casey Connolly <casey.connolly@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org
References: <20261125-topic-tcpm-qcom-fixes-v2-0-6fede9a69f6f@linaro.org>
 <20261125-topic-tcpm-qcom-fixes-v2-4-6fede9a69f6f@linaro.org>
 <036dc7f1-51e6-44b9-996a-f458a1279723@linaro.org>
 <c142cf78-9fd0-4d77-a598-18bdc106e8eb@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <c142cf78-9fd0-4d77-a598-18bdc106e8eb@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: xdtjJzYYXgg6yGpw28qLHur9FqBWCaUF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1NSBTYWx0ZWRfXxG+Oii7J5FS9
 3Yaotr5L1fmshkAA/2UZyqyynQM0IDvy4BLFktmqdwL7hsazQSr8h64/ihYWBTv/cwejHN43jeC
 YGpnuNyl1RuSw5LJBGUUSd1dPan8gH4=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d825e cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=xjENvJ1UXdLGjmjEpysA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vh23qwtRXIYOdz9xvnmn:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1NSBTYWx0ZWRfXwXZdMK7Kqml5
 HmdPV3m0BiTQ+zVdJH8HT3tZV6lgpxmtUh5duaxsn2FRaf9fafPPoENTVdtLTcnKLevVzK2aHRp
 T5u+7eYNEajs3AmatCNxmYe6qV4yYemowqhOHVR0VhcuauADyITxs8CB3lGzjZMJOVy21gHkkPA
 5mBgYDgXm0o7dnaHsWh1aQdYulWu/AraFcJK4O9rK338/BRSn0AezHv7CO3JMA+gQROyKYYQW6l
 rkgCFbcxohz1JN9HJqDXxC0IrshTSia7vxDV7SQtiW/aGfPn5THb0rDWumQnTDTBIlm+hUxDgkq
 0ftPvj+FeVzgvmQTw1M6Mw6LBEw3GDMEd1cm2yIi5y7S4Zu7T1EgR2Gu4/adhf8eJzNGJhBAyzL
 QTHa6c7PeADQe4eln/2gtOpM8keGWs/LYCeySfglyyYdmDSavdY+wdPeZIsDwRjWyNHB2tKR+s/
 UcBxUEWciznxo5ey3ew==
X-Proofpoint-ORIG-GUID: xdtjJzYYXgg6yGpw28qLHur9FqBWCaUF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300055

On 11/30/26 3:02 PM, Neil Armstrong wrote:
> On 11/30/26 13:57, Bryan O'Donoghue wrote:
>> On 25/11/2026 11:04, Neil Armstrong wrote:
>>> The Type-C block may have been left attached by the bootloader, force a
>>> detach longer than tPDDebounce so the partner and TCPM start from a known
>>> state.
>>>
>>> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
>>> ---
>>>   drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 11 +++++++++++
>>>   1 file changed, 11 insertions(+)
>>>
>>> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
>>> index f125ac722e8b..a33903fedfb7 100644
>>> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
>>> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
>>> @@ -803,6 +803,17 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
>>>       tcpm->port_stop = qcom_pmic_typec_port_stop;
>>>       tcpm->port_disable = qcom_pmic_typec_port_disable;
>>> +    /*
>>> +     * The Type-C block may have been left attached by the bootloader,
>>> +     * force a detach longer than tPDDebounce so the partner and TCPM
>>> +     * start from a known state.
>>> +     */
>>> +    regmap_write(pmic_typec_port->regmap,
>>> +             pmic_typec_port->base + TYPEC_MODE_CFG_REG,
>>> +             TYPEC_DISABLE_CMD);
>>> +
>>> +    msleep(200);
>>> +
>>>       return 0;
>>>   }
>>>
>>
>> +Fixes:
>>
>> Then
>>
>> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> Ack,

IIRC you can reply with Fixes: to a thread and b4 shazam will pick
it up without resending

Konrad
