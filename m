Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419566;
	b=oru10nkEQpBw/7+ncQhPmBPq6LhCGNj03AyreuCFGgVHIgEt3ivQNE+2xuVhUGBzFdGh
	 sKA89Mou7V2w4zli4puxKRW0cyRQ16vhJQgzE7J1HjlKAMLzoYhAewTIFYjQHjacQv+l4
	 /Fkx1wemVp2qyIByHb6VtYeLSy3T+Xv2pt/5CLURK3u5QPeWgyjugikMAmkJdMT7wh34b
	 r9KWHmsajL7fwd2cXXVHu9gDd98OJ0MfpRQVX0ZSRbk/N/sOdrRwDpkeV85dAu1HfXD6+
	 ZRN1GOus4nKBeKtPRxOkSjeSuLItXSLzMQwMT/2+kd7kJujMltPDaZH5P6hMgWV+M7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419566;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7gLN7Hs+vXUeFkgjmzHMUUSHg0dYsnZ/CfQK0NYDajg=;
	b=ZoUCTwWOXQbEUJ4AsayaOHRzSGb/Ry0UG48gU/kQbL7SbhfTfn3zJI300uG5HlpLhdgH
	 wv8TkFlIQa7AR28GnHnorhhKPAZPVx5ZYgG4xBsgw/4vUOtjRqke+FhWaRwBWJBSYDcMT
	 KSqWxCVQACwK0qtULmQZGe7wXMSP2QJW4R5rscldc6sag9w9KtShbk2jeQBCXtseuPort
	 TrM2lLI4CqlfhJ21nT/Zv0ywsIpsFw4ebVxvFVAQXiQaEaUEbvQOrxofSCMQSa7W7BMGl
	 j+lTnKBk9kZryBk7D2MhdpgtqzLoAGjGRbWXfIMgmZIdMtq9tmdZqC3VaBCfLYyAwSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrYmZC91;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="H/l3rhT/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF88606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AF88606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrYmZC91;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H/l3rhT/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BEKE423846
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:12:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7gLN7Hs+vXUeFkgjmzHMUUSHg0dYsnZ/CfQK0NYDajg=; b=VrYmZC91pamSz7r+
	dOMIcxaz5zRjPUznx0z2SXuu37/kAU1/8P4/DMZDFOyzBMpadtGPkLrpNM3BTkv3
	RlvVL+WDpnA3w8r4gvZkqoDxqI8rBTiGDfneLwrZ2QzY4gb2ElpboGdTNGGH6Inv
	netFkUk1nYThK3JbyJpabFmJ5sveD/yU/U31o4j7tgHwYYONnoQkKEQ4ypOGt9W8
	MKw414ggoIi7UVimk9VyNUkjtaQlZqCSiMoK7fewZUbgpHW7emfGX4bSwrw677bF
	0JQRFxUlqhJJaBPMQ5kI4SRiYVimx6f42acfghkLE2Obl53w7p7FcgC1wdfthcui
	d7PsGQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1sgrx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:12:45 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ea8072fc6so1334401cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419563; x=1798024363; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7gLN7Hs+vXUeFkgjmzHMUUSHg0dYsnZ/CfQK0NYDajg=;
        b=H/l3rhT/plQfmUQlpsFbdE+GcZjY2aqJcqdsvgoSSC0jqrhmVDH2fj026F/G/oqDRk
         Kk9Q19fsuIK0jZkKOBfLSu65SOP+gvqFXJIQB7zVVQ2Uk1yAjPHwUU0rfxzT2AMe0VUY
         tLPm3tBoyKOuTTHluL/3KzAxUpBk/7EVodnD+YXAw6bSVtB3/FIEx33u9MiuEIYd9d/Q
         KV4QKzOkPx91rMqMn7Nd7IEVycEOZVyu6jHJ4fD/MFg2wJIuaJecXbqz6AvoX0hXrji0
         SwbmGKBO0PhgdkpcAHAFki58lV1J56CtJwWF6VjJrvF/SNYAwqq6Pjr7nZHaZR2HYNrr
         HRSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419563; x=1798024363;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7gLN7Hs+vXUeFkgjmzHMUUSHg0dYsnZ/CfQK0NYDajg=;
        b=Bjq3zCiYMjpKPV2HvI/kvvzayzHa8LS4GiPqwwAf8nzRXl1xPvzi7BTaLku4dZP9Jb
         n9R1kxFhW44ExDugOIhKY5zcmpD+WazEqqKVAWumovICu9zsw+Dd0M/SXftxsJi4oXy5
         SVEdeO6OpaxuUe8/IgsY9hV2E2VBV9Xxz2VhVqTHHVg5loxAumkhIHDIebpS7pH8HapN
         CxSbhQCjf/PQ8df/f9TrBzPVF1KhuD2J/80iAD43egLIlKMumk1Myb7t+ZEvKe1rYJFG
         6/pq/XCjO7OSJHyWNC/Iz2N8wWQu/8q22AbeyhJidAaHQqdGbIOCOpdAYjbw3/hgz1K8
         ySzg==
X-Gm-Message-State: AB4q+uGmxq2zVUbueH22ciFiiGW4HKx74uCDy6dwm6swgrn8vmg1ksOz
	F3NpeakrnhHFCDiCMGQNphuz7EDHmvfXzsvg39gXnXMoMp3xZ1A4syGNdaOUWk51uT1eyEv8Roe
	AaYJKQmxYWFHeJkrqijcSQoghpYUj2td0PNQu9vCnLr9phvXBgzCGMDbpIq/KpYD4HIGE
X-Gm-Gg: AZFdTZcHsA9ji50DqXlgM1SA9Ir4YOVPqWm2VxpGhUY7sOUznO7Fz18COMca+v0Pnso
	96s7hKfjYSTR/hvf1r+/rDH9MaNTe3PzUJIVyxnlaz/ty55w9gFlqj9Qks66wkTCqba03XKQ6lB
	sg1q8oAW3pwYT2nU6eXag2iD5Q21GPceJJp24xBLYyRn6I9O9ec/CINsdRgWufslXi7FGYuaVky
	Zd3FCyqVsdSfhD1w2PWYRp9UpMFUlQNgAgRd8bUNOopHvlsLlmRtgT4w+OjDC9Fk5mnPgTn3duA
	uDO3dMIiHFQ5cjhfK3jY9rlGoUQiwc9tyzUBt5ev8fxxZS+h9Lli2Cvxqqb1rhdKbUngWMeLRFQ
	Wb8A2dIag0QnAcC/RE0D/TnV1stY9xjhfGUiIuIcefmTApLOfXvA0lm/e4z8Nfz+R1fxtRYQcah
	3BU37IsQ==
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr44099181cf.0.1797419563423;
        Wed, 16 Dec 2026 03:12:43 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr44098931cf.0.1797419563042;
        Wed, 16 Dec 2026 03:12:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ece8acsm68790666b.49.2026.12.16.03.12.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:12:42 -0800 (PST)
Message-ID: <b7c0dd7e-c5b6-4f66-927d-fd7bdeff23fa@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:12:40 +0100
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
Subject: Re: [PATCH v2 5/6] arm64: dts: qcom: sm8550-xiaomi-ishtar: Rename the
 VPH_PWR regulator node
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261215-upstream-ishtar-dts-fixes-v2-0-a5883c2ebbc4@gmail.com>
 <20261215-upstream-ishtar-dts-fixes-v2-5-a5883c2ebbc4@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-upstream-ishtar-dts-fixes-v2-5-a5883c2ebbc4@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfXw22koaraMb3G
 DvmWrMuCbX0kHDR0EQyJ4pLmgPhS9LnFWGEWFnKvYRGW8VDby5+7Mq9GgDVGVjHsUuFzUyc66hz
 Txr8s7FjrQrk+06k9g1nzvn7tRnJyHCo+0uv3rEd59WpqiZg3ZOVx7TtrF80gTmrdYCyU7CL7HZ
 +AYzGDyX0FAZCwStouq9vGHMqP3SBXouyULcP7hozgUgoDpcw83WDefwfUZPE+aupCRFCUgfxT0
 v34NcdC2hdPlMHDfm/OfZ8X/YAizw/YkXDoeDnHwCfXMyG/69tzqDF1jHZJHHxslx4LNLQVx0u2
 F/dP+8m2CwAbKRlZsHA8xAKBQcWwByHawW6JclQdOQYGgQEnL0osqXrYDlUL+Sp5lEVYL5+Hqao
 2L1FUPfdg/57YVG/o1naIknLvZzxTSyZQz5zYrL95Cv+iHfAo/yHa7h0B9jTqv5NIr2gMK9gzRD
 2kuw9huJ3uFj/c8F4FA==
X-Proofpoint-ORIG-GUID: XxVv28EHoU-7D0t9KA90sL41JmaZJmSh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfXy6JB1OXQqFhz
 Z7jAaifg4iYh1HVWim0kFFbk8GjkRl1NId/wdTIznD+suIwojMQeAC9ndz+ktMLeSYVporsN8kd
 UQlgBPk6tiP5i++vf4x+ELoCxyNO0EM=
X-Proofpoint-GUID: XxVv28EHoU-7D0t9KA90sL41JmaZJmSh
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22722d cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=035T6ktG-qQT827C-iwA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160044

On 12/15/26 6:16 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> Fixed regulator nodes are named regulator-*: rename vph-pwr-regulator
> and move it into place.
> 
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
