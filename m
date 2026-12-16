Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425789;
	b=3TRbbAoiXHL/Y+f59PjEH0mWMuMuvGCRMQmkF1iV+uII7e139L+1Otll4lxzWwb0//Th
	 dQQzMzOHnyIUANrRFj66Rb4vWz2/hRYK3E046tFJoMtVGaYmg/9C0R7QhvjvQGxx+627x
	 ePMSs7Bck2CxWhR3DfuPU9+rdnAO/UbSwNxlDHfcMSUsPY0j/zrqXZWbGR4vAAq114Ti9
	 A+vlbd2ANa1IvyP+O5X+eXl1QKHTVOthOKCYa5QcAW2l6XWx86Qpc74E3cthhE56pY7G4
	 abFpHStt/r3qBl6OyGP/qZwnF21R6By9VHnNUy8FIdP9LVelIAcBzmPBTuWVMBWyuIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hAIZsjaB35lvCfkdBXJpBnTzCC9t+B7nR9FJAGlZvWk=;
	b=hD7KJ5vHVKVAJ8Lazb4iTuEOVt0GWJDfgYabH3+kBp16h7/qUNIH08G9ZgU0UA+sYi5T
	 pNQc8D1J88a8Q/cx10AMTjj423K1TPs7thOuZ48qHJgJZCe5o9gzuPyfkfljf3VriQLqX
	 JjJZjojEdrUkUP1EqQtk4xCrc4WlGlJLajC9SaEQ/k7KAYC35ASPH1zsFW06mUczSo2xq
	 Y9r6vc/vI2sRsp73mW9WJyzHRdbVrEcXJW1sXF0R8CrviQQSsvfqAJ7ZLu/5nEGGikt19
	 DbLYAW3Y4hqeafTjvrLBa+l0/CRGSpCLr9eBK84dtpjMu5nuGUdtgZIQwevaGD68RqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EN2GkyST;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2AvFuwM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03B8606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B03B8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EN2GkyST;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2AvFuwM
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBavm2102055
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:56:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hAIZsjaB35lvCfkdBXJpBnTzCC9t+B7nR9FJAGlZvWk=; b=EN2GkyST/309xaEO
	xPKX+IAe190hqTLs9qogBUZ9q40V9zW7dO63bHpbmOHbUCk1xpQvb9Xomob2dofD
	hlpod0mf1KTOKNyPC7Q4/Lt3UKlIHC7+AvuZoYaNSrCT4XDLEXGi/pPAxWh7xI7C
	o2XB9hl2EvtSpgPD/DmRMDxD1Sb90AXYeWF1md1tgcLmExQ9FH726U9E6pSU//aA
	28vlIl5QknVKqhRC1is1m4A7IzTRXa3KPuq2Pzste0dBdO64QU3Fq0xsXVBVwUth
	qsVj0lN9va+ULw/Mr0+LqJSQ7NUveeBb72bB030T4mee/x4RegQaHMFSUZtM2BBC
	pTEBrQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsrec9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:56:27 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f439ebdb49so4142035ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425787; x=1798030587; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hAIZsjaB35lvCfkdBXJpBnTzCC9t+B7nR9FJAGlZvWk=;
        b=g2AvFuwMhqo3TgBvy/QxYznvt6WUTJaZXjc03w7Ixyqjgzxou+Wnd0gmEg01NfbC4f
         9Gkn2YpM02xz1wLSeP6kVibjcxWooc5wIXox6TNYz+OXVikoKt5b4Cqk8tYd5MMfopZg
         aFMvfJCKqSd2/BynmwtARWUbJnuROVAEfNB9E27OtnRJapG1A87Hs3v/0lpmYpxMzrWY
         2ZO7YAhAuRoukEVP/igilCwf9XNGhQQ3+Uj6VcSklSbVIK5ImilsTGaaYx2TFnpmd/nj
         60vUG9DpqrQoFLTN6eWcQnvBdvwG/Ult899v47PmLBZe/+XBHw3iz2rm+XCj38zaCJh6
         ga9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425787; x=1798030587;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hAIZsjaB35lvCfkdBXJpBnTzCC9t+B7nR9FJAGlZvWk=;
        b=Vj7L/fIpMT5uY8FhOUXFlPArTAV2h+qSKXvt+RNkvDlFw/GkU3NZdxtY/oV0H7b+1Y
         iQhhpY64LQIAL9Keq5NKtJDj6r2Dx8IhyhNX88Y10Q131Z1j3462ytmubiSLCHVSiGdH
         lrOmrwByE3BDO0AU7/B6HZ9yWue4+HEIyXWff1gcWgSW78YluHvuRomo0k3+3w0LF8Ef
         jFQQLecj7RXVzAvZSgRbhE8nwSTDtblMTY7qfoEcjbl02Cv55gfFAol5yanO6ADtEpXt
         BPPVwucKSiFk7iHs4VQXSjqxlNl7opzjAdF/NMcPc6a+aVvRK/n3aq1BpnOlU/v/jw/R
         Qz6w==
X-Gm-Message-State: AB4q+uGZoj5tBWcYDNaIfWI26tqqJuQeKiPtQ8xiTxodNPqQinB26a4S
	35+ZIH03RRkqTZsOGukxkwIQj3QhjGsuzgv9szZBZG8qAH5WpQ5U9s7ktxczJ+0cZd9BAqKMKhD
	CGPLpbo3GKBasDnfRvcnPo2K6KQwP2PAg2F9318XK1GDXs03le1lozDYHBfZ4kbH8cwO1
X-Gm-Gg: AZFdTZfQagRlhm2Yj+vrdM6R1iGqoax9oNZoMe5Ws2jemJS9IO0LyMp4PQF/OOJEsSP
	Ri0b1KXmfDw7/fXEJXuYIz/vvNjytMEl53uFinx3tZ5slTwMmtU/b/vuvbigMBcYCvIlQ4BTHbL
	XgdAyWQXTq9Shzqh90K9MfREhqkKHwRLoZWRbCZprYVluCigftTml8uJi5WT7vpv/8YvOfGAqDp
	wgPsU4tyn98WZyD2ZGyMeIWq2nrG/azF/O5z5w7koAAF2J/iwdJJxQ5N0hFn+zy71SSRgxLJc4+
	1oCSKFxWCTKYtKiQl3Rf0L1HyZgzyPoCmMEkliUFomRTDGIaFvACnSleavxsQv16oSgp3z5i6wV
	CORVfhxu+nsy7Z8zuO/BExh5+3TdYGdU9sY9GcVEfra2QEYvQva95JKmr0v92zWeWgmrxKjOlSs
	r0aZycFIjRyaVFmuNqvYfW32KI8acepMLMVxWmlsWSKB2mH9WS+S5avfTZShjUb0sb0sXRWK8KW
	bs=
X-Received: by 2002:a17:902:cf04:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f51f204a56mr41748555ad.0.1797425787154;
        Wed, 16 Dec 2026 04:56:27 -0800 (PST)
X-Received: by 2002:a17:902:cf04:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f51f204a56mr41748305ad.0.1797425786711;
        Wed, 16 Dec 2026 04:56:26 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f51ba87aa0sm24973085ad.76.2026.12.16.04.56.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:56:26 -0800 (PST)
Message-ID: <47d61ecb-42e4-4420-b1cd-520a95e2c484@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:26:21 +0530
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
Subject: Re: [PATCH] dt-bindings: serial: Add compatible for Qualcomm SA7255P
 SoC
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
        Yadu M G <yadu.mg@oss.qualcomm.com>
References: <bc885a8fb12af6c337159f68e8e1e4d22e8774b9.1797397676.git.ninad.naik@oss.qualcomm.com>
 <5f2b147d-fbde-44a1-a91d-4cf66d15adba@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <5f2b147d-fbde-44a1-a91d-4cf66d15adba@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b228a7b cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=EB_trRDZbl3c1btRtYgA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: _yLhHlAazCQWMMLgy7LDv2ldoAPf7beh
X-Proofpoint-ORIG-GUID: _yLhHlAazCQWMMLgy7LDv2ldoAPf7beh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfXzgWfwhyK9jgz
 YN+i9ktoEhaI4HXLY5myzHf/MrMJW83Fi4Mh7vCbnTI7AKMFsOqtccVA88ASZY6a+DvmkRQG8ku
 drJ47DwONTBGJ4XvRIntwKtgey5qZek8DUYG47HnSdl0sLbcQ0ukt/ZOPVCBrWTJFaLcF92LKq2
 bCL1BW9zSmQ6lAV6bmHP6AXp/Ps5/fldIoe+bW9rH1jnXZVv0mBN/6HKHLKViHVGsCRuivo4FiR
 6jGdfdSoeoMuqFaydNA4NWVA8NiwLhiVGCBs1jIbOpLpU84370kgtGtC9WHornHdF/SZMqmN/aq
 478zVBTau3DTqBQu04fxRJxuKzTYmY7QKdgXGAyIIjlaQ+evBZlOZDvZ/TaC3NwofHCgYGcDMhf
 z5q0bbytfTvTsFy7/OZMfArwVkXHo4ke1IREvS+PWAWAX/fOJYXz8j9dFnw6o7ImtPBsxs0ddPl
 FtmkRx5pY2XO6d9Jx8w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfXwhTfSisstK6L
 pxcvW9ldQzNMA/cqydStZuIaiiGiD64cct6b0CvQY3N1ir7SJ6Lu5k2h2/TXjCmR5rCoPmgyrI/
 RlNOULytdDb4IMDBdZA+i8axPnZcH3E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051



On 12/16/2026 1:23 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:48, Ninad Naik wrote:
>> From: Yadu M G <yadu.mg@oss.qualcomm.com>
>>
>> Document QUP GENI UART controller on Qualcomm SA7255P SoC which is
> 
> Here you explain briefly what is SA7255P, especially that "git grep -i
> monaco," gives zero.
> 
SA7255P is an automotive variant of the same die as QCS8300, where the
platform resources (clocks, regulators, interconnects) are managed by
firmware over SCMI instead of by Linux, like on SA8255P.

I will explain that in the commit message in v2, in terms of QCS8300
and without the Monaco name.

Thanks,
Ninad
>> compatible with SA8255P controller.
>>
>> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
>> ---
>> SA7255P is the GearVM variant of the Qualcomm Monaco automotive SoC,
>> where firmware manages the platform resources over SCMI.
> 
> 
> Best regards,
> Krzysztof

