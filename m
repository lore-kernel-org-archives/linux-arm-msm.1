Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250336;
	b=s3OHs+9VrW4HkiRr9qcnlnXCFObN3EtkGE5BWIwdTuEglHnn3lxVylo+X5aTBQiimOdR
	 iGUhplHYf9AUg7L9dR42h8oXk3NjJFO5XRCE6PbWv3vYE43xVaHO230aCsGC/CTPLznLa
	 Z25xy3jPNgybHdGXyVkSyglNIKM5hkOS3NgWFP5Y9WDiFaAKDzpJStk5FtSZ0Ljsxbm2r
	 o1QyPe3iBMZ4In0Ghi91Q/H7uQzbb5it3NMLerxldvoggZ1pSsbmyxNmmqqkpPzWYkZwp
	 3zt9C9h+shFFtUDa8HZc3WoUD9dpXad6mJ2lvfcsCYbWmLorVTWrJqr8xx3CiSMVh/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4rmLZUOhUeTCfZEMLcZT1Fl2Yx1/BftCB+kzlN19vA0=;
	b=EDX/Vn0vj1kqeEMBzmHSK8dUt4QUjfBx+NKLl9/UuLwQGKPctvE4ghkp1UvJQiKklvrM
	 LaSLSInQRUBaFFTXnxySMsB1OA2j+w6sIracZI7TgOXe984kKrOySCC8ZAPuYnI0eIjLb
	 8q8fI3oil7hi+LZMwGAR1OpL6w/5wzWDJHCmK2AoZwqDcda6Pt7RJNmV+cYAnsACD/3bC
	 CnO7iRbIxnKyX9/N0o9j2SqBbS2nDxOq5Qo/q3V8Dtk9gcuJcomBSd8cdIwnwQxlaLMD8
	 v9EXGkDVJYTbkwoLwL3YbSQQGUKtx22xVuJeJw5e3TdvrsnSfxMU1Yl/KmMsDPwtgAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VE4Ahl6J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FgKyal+H;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C69606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6C69606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VE4Ahl6J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FgKyal+H
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHXWq3927434
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:12:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4rmLZUOhUeTCfZEMLcZT1Fl2Yx1/BftCB+kzlN19vA0=; b=VE4Ahl6JnJv04nxa
	NVac3mNlU1kxtwpSVmKzGuBCpsJRsOGKnEpF54pmssLjY41R5bdCqMKxIA9fPxMj
	6eSqn+h0c0qR0QhvnjXq2iexpzqoDg3K8FL1CYwe7qHo3AA5gzhOwBDQMR3pyg3c
	rGmJVD8BA18tTmxbt8F8GjkKDqpa41UgPGjGTTtCvFEjNwug8bfLh4Uz7hLoyjyj
	wkB2zMxlnN9evCDcZjVJjc6HTSvV6vaXnyWVAQs/gxHZUZiTiOlCS3v0lue6eAYI
	TX+nAXp+YBB8L7eXOGhJ1dsGwKkKD7JzFsvdKdA3yqdsj/arX1a0qOygggLo+AJv
	m+AP5w==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcgdea-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:12:15 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e2ae86687so39489241.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:12:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797250334; x=1797855134; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4rmLZUOhUeTCfZEMLcZT1Fl2Yx1/BftCB+kzlN19vA0=;
        b=FgKyal+HJAmeSnQfACil8+mDrkcPUpcfZ8NzIGRS8wMm9ZUd9ZPJX19kSdBgrrIiD0
         jbq+YQ9NCMvxSfdcMOHLnrp/R+kq/V0wC0JwgxeCCCBFyMc7JSSW2vtjRLpvTNUpzUsE
         u1U87wbOgttkStsHV10fbiNigjJ8ZdQDV27uOHPTMft+iKnE6aU14KnKdyPm7Ay4o0Xy
         icfqiZJhAgZCJ025f/W+E8mRhhAZ7wO7cmyCx8BxoTx+Zu5D8qMU1ZiHWZnmSeo3YSlD
         L9O7jvA0ftiYpAqKruIq/L6Bs/Ar7S+jI1UVe8mcTcYt61aBbsNUP4BfpYsrVXc+cv8j
         UMng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250334; x=1797855134;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4rmLZUOhUeTCfZEMLcZT1Fl2Yx1/BftCB+kzlN19vA0=;
        b=0z8yBWsuo8FXekg11ZAVA2D+5TI4CD+Xzf9pxzuh5Gsk8phM35/0OO+DjBSJAOb1sx
         bAeIrb4CQ1kju1CpYg3sHPEO91HN9jm+zrhoNLcE8+hRttq8YHuxsM0CKr//m7oPcBY+
         MGAKjovbVzrmjH22d+O2z+M+c6t16KxGM3Kx807FEesumS3jatrQ1GrLyeGUwo7FrMxo
         bIIIzXKygR2lMT3dy9Z8OsRMzowYkZQeG5MiJjIt9CcTP62I8mCCSmKzgBd9uo0rZTBg
         ryej/eyPA3CrUhl3dflY/vSDDpCsUYTmipZjRvkD04txKA0fg4TSbSO5Ajc/hQw5PlIV
         9yCA==
X-Forwarded-Encrypted: i=1; AL+hErGRP3Kt0nxAxxCueD7zJ+jMBqQGGot8CyZDIO8DEQ+8PIL3N8vdsE/yTp/oyrQG5j19a8ZU330gor2HcNML@vger.kernel.org
X-Gm-Message-State: AB4q+uFVf6lrcPw2fhc+jUOLeS8ksQf2rHubWIHvjcqXZZzP+DYk2GMy
	22RigB2Rr7A85M7zNRIcVA4ZTPlVBXNyRzhcrOFEXbyC6RqNBmE9t13b5rHmggTkslOajtB6e1g
	0A7nCQqn4NkGaflj7VuZqLC7rPqg7PIKGEXyuTQXisvhbfTwiGEDalXgOT/7ccWDJFbsU
X-Gm-Gg: AZFdTZfWiN3RmQ/FmWuajqJPDwj1WWMyJJOiMlcNglmRvUGsRjrgybSAIbwmGIBDcCK
	HXk8mh5621uXpaNDrGx9vuC1cy3k1OzKdy0kUbClfq4cpetdiO9aQPt16WV9DLx5MrZ7gVJtJqn
	zav6KaoDVxa1QUu0IbPK3XbY4LioEQRhyXL6LDIjJonaoMv9pR/e1T92rJH09ntNqeZLP25srwb
	Ai4zdeDw/UpkPq45SVbHAVn4A6wiAMErlxsKMcZvvHezRPnS1egbnubQQYTjR6X/B5QvKZF86FU
	pRV7dINCkDb1k+gkQz5bEeksbl/5sp62Av50apnxy8ef9+pmuViVsZXs7PQA9EFhXx6yvumfBsU
	S24ITPR/t8zxSqvMneuv7L4HnyVG1SHNrKigvxa7qKq01q/QXeE/mScIcBu49yD6h4Y0GefE=
X-Received: by 2002:a05:6122:1061:b0:5f0:4e68:ece2 with SMTP id 71dfb90a1353d-5f06c798433mr4740751e0c.3.1797250334060;
        Mon, 14 Dec 2026 04:12:14 -0800 (PST)
X-Received: by 2002:a05:6122:1061:b0:5f0:4e68:ece2 with SMTP id 71dfb90a1353d-5f06c798433mr4740731e0c.3.1797250333601;
        Mon, 14 Dec 2026 04:12:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788ed2sm169053866b.29.2026.12.14.04.12.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:12:12 -0800 (PST)
Message-ID: <7b87eb2c-8ccd-4d92-b3fe-7c3cb4f6387e@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:12:10 +0100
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
Subject: Re: [PATCH v9 06/11] arm64: dts: qcom: ipq5210: Add ICE support to
 SDHCI
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-6-c34de4f78fbb@oss.qualcomm.com>
 <cd7ac742-3493-401d-848a-774a6dabd916@oss.qualcomm.com>
 <axZgB0dpQwCL7/vr@hu-varada-blr.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <axZgB0dpQwCL7/vr@hu-varada-blr.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: xJrICXIfYSdL8aleJVwahEh2wS9WH4oe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0OCBTYWx0ZWRfX1cGVS8yZS/nk
 mTPzbVTThHs+hi1CBYIa7syCs/0D4I76X7fTYIbpx/lvJOMcFOP9TAUCH5ui+8pduADyBx1fJBj
 bzgi2NcR40c3KGIN2G7aTNynpPC5U4wDu/5N1KtG+R4i5dnv3zUC3olvjNdqlzd1+IwahMuYJel
 1VWTo97YrQFPq7Siq/djdaZhJsYeydtaIR25mJfXiDs2+Oj4Ko8jfXwgqwhqShheERb9b1+KEDk
 s5iP8fPvzvkEOUVGeAbopxsed0PN8mJ5tSD9vO0xGlc7W/2RDL/yrza/a981AoN4Y5ZMigrte/+
 DJSNFRrqCNvV2Wt/DqK+MQpWo2vzn8mN6P6vgD7DSzzyKxG/c626SDfdaUvbL7TxKxrjCoooJq+
 5UWDxvu2cvFAbDj/WQIuwqh0Eac5vUipm8kUfUmJWJQYnKpn9U7IlRRhQyc2qUhfsSdIx2iuJgV
 WPsJxIe+J0L2s684HTw==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1fdd1f cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=amYJzGc4ktcQE1FsjAgA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: xJrICXIfYSdL8aleJVwahEh2wS9WH4oe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0OCBTYWx0ZWRfX8L4xq17Df8Y8
 yOwpik2NLWJ7xx6HsiCKmVYuP8t7Nc2owjw3x44rT6EX7Wud/BwIAUI89chg/4Chj2sp7f/ltws
 qeMc1Qk6chayYl+BEiG2xBofXrzOiPA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140048

On 12/7/26 8:28 AM, Varadarajan Narayanan wrote:
> On Thu, Dec 03, 2026 at 03:01:57PM +0100, Konrad Dybcio wrote:
>> On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
>>> Describe the SDHCI ICE register region and clock, and enable CQE support
>>> for the IPQ5210 SDHCI controller.
>>>
>>> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
>>> ---
>>>  arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts |  4 ++++
>>>  arch/arm64/boot/dts/qcom/ipq5210.dtsi       | 26 ++++++++++++++++++++++++++
>>>  2 files changed, 30 insertions(+)
>>>
>>> diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
>>> index 43cdb981a4ba..aa8b37d837ec 100644
>>> --- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
>>> +++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
>>> @@ -22,3 +22,7 @@ &sdhc {
>>>
>>>  	status = "okay";
>>>  };
>>> +
>>> +&sdhc_ice {
>>> +	status = "okay";
>>> +};
>>> diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
>>> index f3d688fded80..267255d2980a 100644
>>> --- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
>>> +++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
>>> @@ -164,6 +164,14 @@ opp-1416000000 {
>>>  		};
>>>  	};
>>>
>>> +	sdhc_opp_table_300mhz: opp-table-300mhz {
>>
>> Please put the opp table node inside the ice node, as a child, so
> 
> dtbs_check fails if we do that with the following error:-
> 
> arch/arm64/boot/dts/qcom/ipq5210-rdp504.dtb: crypto@7808000 (qcom,ipq5210-inline-crypto-engine): 'opp-table-300mhz' does not match any of the regexes: '^pinctrl-[0-9]+$'

Name it exactly 'opp-table' - see

1eb6c478f1ed ("dt-bindings: crypto: ice: add operating-points-v2 property for QCOM ICE")

Konrad
