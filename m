Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430149;
	b=FjIzXcZELiwFscxpBe9LX843YdZxKvs87vK3ynisiM2Qr9HjMOWpH0DBaaTZMG47560c
	 1mI7rXMqnv3ZJ6V1kW17fM9vFAH8GbfXYcU5+GgldTg/7aYm3/2x7mWB4IL9/ZNCr2+JQ
	 a09IL9kTrQlYiP28GGf4neCNfulG3LJNCgchoR+NDpdfKLLg94LdGJ0CJpYQAhly1mz4n
	 AVqk5YC1cXB7+jeLsH26TcMUL/ELiasH7qYxBtjsmU0AHiZgflImi6C4iBgqx/ZAWr+rQ
	 qRaml9RpedTbcUNu2t0ZJHfj9+W/QkTH/TJIE33tYdSvngRzYlcb2yWdUx9YU5ubomw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430149;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hxtb8wpqjIx3hnd8+0N2uhSDetY+2kGs3CSj4/q+zgI=;
	b=BPEjXRcQpa/5uo539BH6h76FeWWRlKnbe4ofzCAhDAS+iWRztA+JjG2Wzb2wz8Yd0FV0
	 u2FYbRhMjT9ayLz770iNm0LBv7OeLwunyIrAsQldWkvScxgM5HLnw5QPJK4VBl2Y+oEcB
	 iJVY1afpTp4iT4GUTQPv9iQElHUOQoO9mcTf/QuHopipDKF8mUZk2grQSPq8twkDZKTMq
	 kLoSVqRUsYH15LkPri/W78B+Z59S3AuiftQbldh9l96ioZjhuxVWWX3hYqTAuXsaz0SHe
	 Hw+Bn+qv3IKJ4l8yU78lfN/jhHVWqT7uw1D89/ovwPFm8snnp+l6BUlzXFJ9xox1hpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dhPmp9uy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFavf9s5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC095606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC095606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dhPmp9uy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFavf9s5
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb3he3380360
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:09:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hxtb8wpqjIx3hnd8+0N2uhSDetY+2kGs3CSj4/q+zgI=; b=dhPmp9uy3ktIxvyi
	n4h+P04HqQnCqp5tqttSDtJeYeUa/SA5y38rI0hSE/EbLEFEOhRXPJkQLND8bap3
	4EXphuZoRGP8gDJtvRJFaxlu8fhcYBGRA4FKJn7tip/9FARC3jmOqVqMzqFBQfCD
	6ytLI3St+DLLEb1xeA7RVQyKV1aH6SJjyZVDFjIBKPyGh+qDgcH+4hRUM+E9eCTY
	F35qdnYbxP6pYXVBaKuNSu5JDSjpqjqXK8c+fGtVn/dn6HiowM6FLPs5IWK0ZBw9
	W+gnAC++Vpa+ABjsd0bqiKKOlj/isoMK0pfWs0KAdHzU1Sl95twZv0PqTG8g8DXP
	KZ+N4A==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a9evk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:09:07 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db0636d859so108754137.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 06:09:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797430147; x=1798034947; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hxtb8wpqjIx3hnd8+0N2uhSDetY+2kGs3CSj4/q+zgI=;
        b=YFavf9s54paSsQQu8TTHiK+LzQQxnjBHQId4aZrawZsioxijOKKPVwOFxUXBPKIo5X
         StHjZ3kFfW4X039cqil/uf2zLrZvrEVThefCDOGhVHRAUYm+cXmSGAGHqPfsEN+sCnVM
         iDZqECh8VCdhwNC+bu+w4VNvfJQVkEwOQIylWAQeah/OUHqww3usjNeJY/lSk3hfv+Eh
         CbWoABFeQ4Uf3B5ONHuUr79DJdssfzdoLwPbIfi0R3XK/mWuSTt/qhX98jxutn3eZhii
         jWg5zojI7d3C8I1T4gloJdCThJLiZgPoOWdxvUN/txC9vbBBih9I0+XIQAISWE0va+Sp
         6zyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430147; x=1798034947;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hxtb8wpqjIx3hnd8+0N2uhSDetY+2kGs3CSj4/q+zgI=;
        b=O6mrZM21QWbJMrjkeGxLz9yd5E1M6/Rhhifj5jv5WM0sP/2ZmZImbooq8qHPwkouOM
         WK40EhEgea9Nl2tE1GZ4g2Jnl58azxofrTHGEJUIOpgJJ80aKVuZ+1qNT0v0QOv2yeNy
         ZIbBCJFmMRLfwyQg3kWDbAqDX6dtSajKycQXoD+mu3fv1OoaQxXgPqwSTwEKrShL2oT6
         19nc6xyqPyBDkRRtWt6knazP0NJgnBe8rJfukqXwK1Ncbs2An1HYylga2SmNQ0zlFIPS
         zE5+Shmz9KDAXQEH6k5Znxi1As9N0SNuO0lwyQUZzHRjRASW0Koes+lRbsq4X2YWM14O
         cXBg==
X-Forwarded-Encrypted: i=1; AL+hErEFVWPCVzdLojNySfqmrcMINHFdzHIDrUUf7aUbiY04PWhxgRCdmckWVv4as3I9DbZhryT9p1TOVsb+P6Sc@vger.kernel.org
X-Gm-Message-State: AB4q+uGH1yrlxrCs9IzRXiP8Rmljv5uaQ2pJjLY9YOCK3QWPN6bwu6Ox
	VW9dU9nPHhecQKSRVCQL7lT6FJPGFB7aaAh2CNAvj+9rnwIk4jxJU/n8g8Q8yihf2BUMLwJIp4x
	NaBDNvRUz0ib/47641rs/9wg/1pCmvk0aYueZL80t457BykJxy6aH3gArnxR7Hx0PMIJJ
X-Gm-Gg: AZFdTZfLHyVl7W867MBhMVPSIIwgwRZYeJU/Jucr/FmOl9AGB2ERr6CQfBMg7jtWJrD
	DsNZtlmlJ9OHm1IuTHAYdwZy3NzfDTobYZxbuNuvPOLnGw7Nwz1wMXfV8feanFfuhbdBPkhX1Vz
	QK+PfABWPUUNSh2RhivQNqRry5GCnASyQ4FZ2kjTgt1g9IrnlSq50WS4v/iiE/O8v+xAnyxuYUo
	eAsiGJgt1FAXIU8GVoFbRtoN7QFrvSKXJXWD4EzXtxAWjPnMbxaR+laYCVWOOgKsiY0+ks3fNRm
	6cNRg+pU9gekyiIL79ll/bP9iczKaG5oCSkIx1Dr0Ki0mZb1dfxvLIeqkguSkRmFErjgWWBmb3g
	kjTlJrf+KU+s4D24RnuUZ5ClEv2p32MqekKVyIbPSy6yDGS1cd8KxnAF3Rd/xXlZ8HWLARb62Yu
	QIN3n+gA==
X-Received: by 2002:a05:6102:6101:20b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7dbd026f7a4mr1263740137.3.1797430146742;
        Wed, 16 Dec 2026 06:09:06 -0800 (PST)
X-Received: by 2002:a05:6102:6101:20b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7dbd026f7a4mr1263689137.3.1797430146332;
        Wed, 16 Dec 2026 06:09:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f25c9sm1226854e87.15.2026.12.16.06.09.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:09:02 -0800 (PST)
Message-ID: <8534b8e7-b367-44dd-b995-79a5950a9bd1@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:08:59 +0100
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
Subject: Re: [PATCH v4 1/3] dt-bindings: arm: qcom: Add Talos Lyra EVK board
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Ruchira Revdekar <ruchira.revdekar@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261125-talos-lyra-evk-v2-v4-0-73d768714a5a@oss.qualcomm.com>
 <20261125-talos-lyra-evk-v2-v4-1-73d768714a5a@oss.qualcomm.com>
 <179560833166.84329.10422429006005959147.b4-reply@b4>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <179560833166.84329.10422429006005959147.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b229b83 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=u3LO9fmnpe0YNiSmUE8A:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: 0XLmquQ9iGewP-CDvkp8AsSgvPipL-I-
X-Proofpoint-GUID: 0XLmquQ9iGewP-CDvkp8AsSgvPipL-I-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NiBTYWx0ZWRfXz9h5vfK5Uh/l
 +zinIdoE2cNyuWZaet96PLmx1sfekEmEHiRcGkgL+q7jzZ5cpjRr8pWkGFb9/fXa3OP+oNEAyEk
 euvGzolgk6lTprLLRfEY0jS6HVAIGyU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NiBTYWx0ZWRfX8gziVnECDjq2
 /g5qIjlxqnMmeig981A9Bo26uCV38gOOCWSzmCsqeDbUM5mSqtbEddgRzQUfDqJPYyd5+efoG5N
 mmGyKPsMwBq+IQee49H1Z/0HU6TAikwiRYm49kk1butT9Kp3BhDzuRaokOudgBn/6eWP76bqdIl
 bUEHybKiarn/Q36NEk5uEPXOQ37rwf+BakBfCakVqMXPWNOWV7VYApxE0yiTLh5EJaQIP4txKaJ
 woKw1VIoF2JcYXbayHck6qFsJW7uyJfULr89t03R3dDtXFEiCI7++lushCLG6eEldCiKpwN2aWh
 EhExayM6lt1WNOjLQ8rmPByY5W6RmFgdGSycOpfffeV38ze9KhUWsyxIqeyltLfSOTyfUrKw1b+
 Izd7CEm27DmzSl3g5faBgR+KEtY8TRTsEpfTQ9Z+/PE+1+pdPTIR7NIOpPutLrQriwC0wOIyeZW
 hYnVnY3ETxzE1GCc8bg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160056

On 11/25/26 1:05 PM, Krzysztof Kozlowski wrote:
> On 2026-11-25 12:42 +0530, Ruchira Revdekar wrote:
>> From: Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>
>>
>> Add the qcom,talos-lyra-evk compatible string for the Talos Lyra EVK
>> board. The Talos Lyra EVK pairs the Talos Lyra SoM with a carrier board.
>> The SoM uses the same QCS615/SM6150 SoC as the existing Talos EVK, so
>> qcom,talos-lyra-evk is grouped under the existing talos-evk block rather
>> than introducing a SoM-specific compatible.
> 
> Your commit msg seems to be the same (so nothing got updated) thus you
> have the same comments from Sashiko...

In case this wasn't clear, your patchset is not going to
move forward if you don't address Krzysztof's concern

Konrad
