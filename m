Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500955;
	b=a3uZ7Df7iBBTgy29JZ7C38WZF0EWPQgv2JKBwxWUiJmL7HvrRN1wjCnctE9BE7UkJm1Q
	 sOgaSDcIqRaCKQyYXqtSLAl/6PLJengW7HLY/s9mB1bQW1HrnZDFpdDh9qwXHNqcnjpDs
	 cduIhNqqNpQX4ZLbIIz5QkwErPfz68lr/qcyat7Gh2DRNdd4lQO6dET4y28MKjn/CagIf
	 zpuKriowU21NWXQx62n3oxb7lYzTLpQVrFeZSeBt1i1U69OQH2GLV3zAeQNN070JTCDsM
	 xKAe/O+XWT30mk8LerM6oWW08IzfmiDA1rp7oMz7ZuXRJQQSKvS/1QXzGPkCmcvAPSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500955;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7vlYEDsatsxwWs2Obtl5deCFN1IxxG0myDRPzebqjes=;
	b=edSIgQaDiMSmx5rlYNKQkZysf42loS59h1rxNjJ39iHoniw5eXzFKeerHwclHdP712l+
	 5c1AcmoUSdilKqix9MbUM+Rsgtp6+4460Ze/gHlEiN6aDCJ/yPzNN3uSL76uI8zgI/3it
	 3J2J4J+W2Jzpafc0DFevwXyZow7QNKJ0OUn0H9DzxX5Jn9eKOFIX/v7lk24+rpMMpxPIg
	 TNRPi+VSieoXkyx9VZeJLTYkqLwvd2BKN8Xu8koJ1A985tgScwl8Ks3GODIAz/Pv2dV46
	 Olx88NE4keFudBO4j6v0bWvDDKcSUiL6Hfr7mvEPd38rHLCegr8AreeE+UGfv7JqI1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dHtqLAcu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VZjD0TsU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B11606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B11606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dHtqLAcu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VZjD0TsU
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c2Gm1418348
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:49:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7vlYEDsatsxwWs2Obtl5deCFN1IxxG0myDRPzebqjes=; b=dHtqLAcuCA/JUqiH
	xQQr1pEGJ8O0t0XbfpUcdhU3ZaWdR54zHbh9mOuMhRTEQlqsGwGUxzKyNVbk0QGI
	6ybNgCTfmmlviIdef8AuVCqiDDFbPxnYXatmcw1jnN5IA7P7vp89cKNZ83Lhgyyt
	tbAWLqNCpxwOO7gr1kIxM5kJLcTyQjXRYODwa3k/YCqRET78oQqCS9sm2R1WY4oZ
	uCEcqqsC/L+O5ry+UArrWMQvqIqG9XxLcqKU4lF7lsMod+qZOGO/ASobULVj9PLV
	bEQgZ9DR9BLMOPABOmOMv5CCHYnpepQiFzWMejPeBPqC+Bp/kfdpZNyc5ovaAKoj
	JSZc5Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxryu6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:49:13 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e38b1d393so16023685a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500953; x=1798105753; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7vlYEDsatsxwWs2Obtl5deCFN1IxxG0myDRPzebqjes=;
        b=VZjD0TsUMf6SouzeyVe6o87Xnvw1pV4uoUFNWHDOOcdTp1HTYc47DU7FXUQ7yE/SSp
         rKFg+/C32dDumRLHYRi7yeqTq+9YhRric8V901H6cDojNTquTo3ShViUWmRarRk8hFZQ
         A+SQMcisaw11eAXnHY9INeAeljWlQRzQllNAuxL5c2G7vVhEHXhZJFTTW1ITDuxkXtaV
         Y00bE60yNBcpA2MQGadnop+nY8dShNujVECZAQoDQHCvcz3K/QjE1WMDEVeNrolDxD/v
         R4cRvil4eUFCDOld1/GotHKzJ9GC7Fy6RxjJO8dGrwyZtKde2cq1NQNsa6rKHdZ5sIig
         Jixg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500953; x=1798105753;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vlYEDsatsxwWs2Obtl5deCFN1IxxG0myDRPzebqjes=;
        b=U0nASS/TSQPPsdm/xkbnY707gAlYfsLAACu+IrYODAIK2C6nOzUGVgEstKEJNidMP6
         Wpuc7/FEdmA7u7JUfr/2JdWqnyS9gZsT2N2/C18ScEbwjon//c33nW173Rb9XCx6Pn5h
         hUju92vbn8XtCtDTt3hh5m+FuGzLUgGTcuKR7UcpNB5xkYKVA8jAb6R1b6I4tSb1475W
         hOrWwdwl5ED/bq594ipyCiI/kX95y3ik/oMd+tSQjVr3lyuEFaW0oiIOmRu4+RgIlbnX
         SAcFUB6kusyasgwUmbMUL0OyWVsYSbTL8DVBcoU0yjs5BqRFDMk1B6YJxvFobRuhFOfJ
         F9Xg==
X-Gm-Message-State: AB4q+uE26ksIwvPvhQddNiAZ5YJOCO/T/TpuQS9lSvN6pmlXEBjH/KUf
	xpxKfAzVMvTwhF5TfGvOUctwYpbwSlUXq7kZIUh0Yfl3K3MhuYydMqRLlv9luHWM2HBLgTFfIPQ
	j4vtQMGwzkJJHlYLcL+bADnmRkVDvFDZmnj46MEkh/YVAEYtxIZNRG/m5tT9SHI/HLbq6
X-Gm-Gg: AZFdTZc1fzvskC9fw4gFOqyQnNN4gsHM1LbGe7jOQQ+dDQVkCmxyHW5A92zKKhjz5ER
	v3cCQ6PKOsgMQ9t6BKNH8Ni/xFV3qJPzJh6qd8VUhklwmGb5SY+LsQIJCUdasOIrR+IrKrwQVv4
	k9IDklGSJuUp9JbVH5RRW5KPaq+rkZcwzv61/Pbe/NX8rv8/i6VL0JMJ+e0oOY1Ygftt+pDgj08
	hT9ve/2yTQ+V9Pw6GijST+eKP6DhfI32a8Ck3jRVVrAevPt/MKsGw8e4ni8fcinoEY+Y+yZrrg1
	XEDS/WE2IlRFY/6dJ5GEw1NuHQq5fQc0R0g69KOhRIv9D9EfAabbAYg2neDFsi4I/NEmL+pTjDN
	Z7WBzOHUurN6cJDNch7rKZ/ITsWFRPFv4dHPujJHNLREKHx2QhAfIBoyOVuNo7NNEG5/Key+27G
	QxwQQZHg==
X-Received: by 2002:a05:620a:6305:20b0:94c:9c7c:ab5c with SMTP id af79cd13be357-94f13943aa5mr179456085a.6.1797500953181;
        Thu, 17 Dec 2026 01:49:13 -0800 (PST)
X-Received: by 2002:a05:620a:6305:20b0:94c:9c7c:ab5c with SMTP id af79cd13be357-94f13943aa5mr179453885a.6.1797500952748;
        Thu, 17 Dec 2026 01:49:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d77c4sm2632952a12.30.2026.12.17.01.49.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:49:11 -0800 (PST)
Message-ID: <5b6c83fe-0f45-4cf0-90fd-b21e91116fd2@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:49:09 +0100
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
Subject: Re: [PATCH v3 4/6] arm64: dts: qcom: glymur-crd: Add PM8010 camera
 PMIC
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Christian Cortner <ccortner@gmail.com>
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
 <20261208-glymur_camss_dts-v3-4-29cfeb218683@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-glymur_camss_dts-v3-4-29cfeb218683@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23b019 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=42T56PQHsZoP4MzVX0cA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: BubSITI8PgSTEktNCR7HPVmHH_i-Bsk5
X-Proofpoint-GUID: BubSITI8PgSTEktNCR7HPVmHH_i-Bsk5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX4LMbZkym/gRB
 uzBow66N4aZOAhgRCLUC3DDJG/DOcFkT3WAIztbahTAqxfpcKcpiHFqKWWsyI/qkDHSmmeKlUzF
 sqC2AEFsko7vwRcXjrNx9PayqpzhKcSmE1PtPgPV5WW9PjbJnUbANWCWP9w2qRbjXugMftCTIB9
 /6AoKR5WxWtG1epB92VIpNgTl6gsUJFaWcSiNRtIhOv67l6FyHfnt+3F+82cQ8RFIMXn3CRaBUw
 sI/Fkf866QmXHMn4SE1cE+f2PBGkeQo2B1aK0Ms7/S/E6YgrLu1vP09y3kkjwD8HZUXM8Go3yqp
 RW3FfTCuwjHN/kq6YBhNUiHH2wsGJsNiO83ywZr+Guy2HlQjO95DOH4tcOAiLUfCeUwqptGHgt6
 i5sP2fXYSxGGoc/qND+v92ZHlCBWkRRMTsTg4apJViWKgj7ls2sPlWspH3z2Y8bU5RcVgYEu/dW
 IVy3H8KblGawdJAPO2g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX6GzfOVgoLNgJ
 fAYkZ/FiV2C8ZrEUVyU/IHUVZAA9jDkgMIvzytqpKfxtKTGYsF32iaaOfdFFTmI5tjDvQ0LJ6YN
 CHX7kvzV+V6OA808xvYGzK2LIINDiL4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170038

On 12/8/26 10:03 AM, Nihal Kumar Gupta wrote:
> From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> 
> Add the PM8010 PMIC node with seven LDO regulators and pinctrl
> configuration for reset pin. The LDOs are needed to power the
> camera sensors and associated hardware.
> 
> Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---

[...]


> +	pm8010_default: pm8010-default-state {
> +		reset-n-pins {

Drop this inner level, put the properties directly below
pm8010-default-state

Konrad
