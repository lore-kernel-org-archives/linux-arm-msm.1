Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504326;
	b=ZumTa9zG0oR3kSjac301UcOVCNF+z0HZBrCrhoLM3BHvs5DLI3+U4OhWoFiLojvVqms5
	 KHDexeruCwY8hsUKsi0wVZ6tTJjbwm4c07QPVcb9Jhvt4sPMjZlt1J4jMw6L5cPlSUjRr
	 zz6VvhwGP/BV2vamzjxCVnZaOfAg7PKGJzWLNiCnzrRWpTIn68DtDG9/IGfj19JEqkQU1
	 t3Ab+ydNRBXV3g0E31EoQBfL6X4QmS6e0CUutsb2HRgOEUsKkEienTiI0nKI3jrOKBMKg
	 fDGEYxrLdWW9TMCzWlcjHjKKAtZBRLI3r9SYldQISiIqjZP1619j2JWQsPD6VAchNLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504326;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sFxuhHSQvUiJjthhq606AUyWkw7W/TU2XeWYpgt7iBM=;
	b=p1QuxKJVQ0XePISDTzynaiaSLjnHMOnYsUJjq44vluURnzQ+vuIPOfoH3tRHWFItBKDd
	 +J8TisdjvsvamCPOeP57WV2CFdR+lXGDV884l7RUF/NzENf03c99Om+YW0vt7rbZPHHPz
	 FNIeKVbpTq4OGM/cjDqhhk49KksnuELbF2KFQPL7nMWiI+OxejytgsH7x9lZHiGZ3aQ2P
	 HVNX33cCqwN7HJmLiRdtq4ODbvCYL5sajUw9MhmePUgVRvno420GvDAJ2VQWDnPiVBnFV
	 9zwfDu2FueUeKTNPTNG95kUSITVNLHeTu4cIABHp5APTNaF2LDy8se72dLA9i/T9ixA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ciwz+25P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MqdNO64u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 531F8606A334
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 531F8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ciwz+25P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MqdNO64u
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c3oe2772772
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:45:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sFxuhHSQvUiJjthhq606AUyWkw7W/TU2XeWYpgt7iBM=; b=ciwz+25P+89suH6n
	D5e8JUygSfRGDSvY2Sb1+58El+q4luOykdBAnbdXsGRj3WCqXCXyvD3U86hc9xnm
	cGdCgOLAeJg9VM/sMDeLlXtIby4PLmBw1slx0NTahPMnl4Q3yMZuVbFZfoltxkAC
	f93ytAX1hJ2CKufEv2dY+kqP4ds/9OqRnvx6XCmxmuHwsbIqrsorxr+vMo/iXc1T
	rNL1boEilCbUsLAiFpI1taWjbDeYB7IGCOREw1DfbyLghdU5sRGiYKcTx0f0eW8l
	vN3JxMG2tXuzimUpWrNVQBdx1MznrGqfgfxv1MEnolgR153DT5tn5deiBnkMwivd
	ANM2Sg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e3hnc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:45:24 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e7c8ba388so1242981cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504323; x=1798109123; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sFxuhHSQvUiJjthhq606AUyWkw7W/TU2XeWYpgt7iBM=;
        b=MqdNO64uE86vDcLXK9cMJ7IdZeWGtWl7qgDODcglwikQ4GqaaepnQEWI55l9570yuA
         cHRd70rvBH6xqDvcAi0imHGmqvq3KCdDdOgzdTUiprAzsH+oWMqOrlO8HGOCaEpkupAg
         1VE4DGGH2XsIWp8uLH29s/kmf0uJ4EuDvep7de99WxfZpD+fASDCZpvhv5gErp9k2882
         2W+hRT9NqUSG6kKpxjelO7sE5HCA9QeJb03mJ7OspJt7yaDQx05F/AMDmZgJBtqUvwB2
         NtTLRb5r/0Ca0GtczTHtFq9HV8qCqlZg5akLInSfKj1IsK+Ad79GvKuEdX/EITb8NxjA
         NhAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504323; x=1798109123;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sFxuhHSQvUiJjthhq606AUyWkw7W/TU2XeWYpgt7iBM=;
        b=ZmHyvRpsdWrwGaGO1xtztdQyWpE3opcNliGdSbrTZYLnH175ARa0OIaG/P4O87Ke2W
         KqgHuL6ezr5YjNvKbvgqQMZV7es0Ro+sdDwhEv1+MJ4E3CWlMUF42Bl8JC2mIOX30vV6
         8zbED1T13KwtsU1Zn5clASnD3dAvJdP/AgKAUHaSQMUqoEtv9U55teLp6M2lxnNU7ijT
         XsK2PTcj3wRXKaZxm5NcWX41glRkd4H4lPLSBSx/HIMYNYu0DuAr4+KvzxrfWTAdc8a5
         TTlfX2Lt9j39tsP8S4vhSWGxkG0M5N70GKlQEVEPOOmUYlu9MeTLCffkfAWDafPqM0L/
         mOYA==
X-Gm-Message-State: AB4q+uHQV1jZvAaGziEJDPdJtYsinen8dYGAk4wZdfagiXjjPTGVpNhW
	QeiLaR3IcKgtKcalphQBEdHLb499LC4td8aobiUgPQyNHjTcuX8OSPmYjjLaS7aPIt1Vcygtt5g
	LdN0VQszrCJpbXLYZQnsVG1HdArHEEmXk4DXSUdLyohTeqtwO9xYsl+tSj69d+8K4y7HQ
X-Gm-Gg: AZFdTZe1EV3Mna4IgTaJxBtpKlC1KJG/I9LlSgjPqOEJmTH1fpFmlYrgMnguxG3vXbw
	blXlElOD4VydWGrwSVOqn/mYVgvqfrBBcF9eQ6pYrUs1jeTiJt0XH67TsxbcV4kxnAa/mX+ufV8
	HBKkw9hveJ5dlJWF8/peyCIXR3Jfoi3s+cHZlkTBF/PWHfpkkTxLExm7Ksd2WfCDRYjGj5e6MY7
	i9j1/mYz4Mw5COz4zhNFTEuP0M1nhpyfLMTtKC/ypSbQQSExM3/9GLC80MgjeI3vj6zdninm8PY
	DBiVjJZIVqxd+mfBq2ou8fLoItEUTobm24n6Z0bF+9QOXXCaYfSLgweXbCP61DizTpF8C4AFiqp
	Y5tvQHrIDYo3pfXpLf4Jp6bmC53pFQKqLqXW18E9w4L+RB/T91bvwLCGtwhgmv1ZJkTD1lvrV/r
	V/GtM+Xg==
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr21837531cf.2.1797504323398;
        Thu, 17 Dec 2026 02:45:23 -0800 (PST)
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr21837101cf.2.1797504322796;
        Thu, 17 Dec 2026 02:45:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5677578c04sm138487666b.79.2026.12.17.02.45.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:45:22 -0800 (PST)
Message-ID: <5a72b47d-8bbb-4845-88ec-7095efb9b8a6@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:45:19 +0100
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
Subject: Re: [PATCH v4 05/10] arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V
 regulator and CAM1 pinctrl
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23bd44 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=OO9A-ilKZZ42odHBnCwA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: gRwOWHAlNe5vuL3HYE0jsafo6T5Gccxk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX8NlIrknYVQOU
 NjkNMaxaOocUgH/m9lRPSDs8gL00taY9pqZZMRBBJTHBZbyMLcTjHkNli8+VoRuelXRMqXdFDkX
 T72PenyOuqZLFwj8co5853l8i2KE1gM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX8WkW080sDD0c
 n1v4Yum2HpoBUfkYx3KeyDk54EMwKY1F3zbW7p7NmCn91jVkT3uXtA0kVR++KDNYcSzHGvIo8Y+
 hk8z5bsAl3ZQ6Kvt23Ohx9H0W+1NP23xuNn7khrK4hv2zIYkuxElK/GY5NaQ01MTV4v/vg/VyqC
 biug9t4eAXEfQ0ZPj+4IQwZiG2K0803D3mx5SJ6PziOXTCd6DZWvhzSRehTjh93b2tKi17+hlEn
 gRlpuvTpDqmHfnijPVHXEsxhVUzJAGdBHUoNXUv8guoWorLDLo41jR+yUfEvDx9KpkBP1dMO0n2
 Y4ZX8VSvJWUwvrzrKIPD1zi0lTSnyJErfj8AhOShgB+8NabNQOVMcZphCA06UwHkAuNXYBLGy07
 knFn0oDOkSFreYVeA16XCPBiOYnCymUWKyRLmblcyLal+Mn6sLeLcoTxZb9ODNpS5dSoOrVKL3x
 vWIcsHUB4UpVaqFyObg==
X-Proofpoint-ORIG-GUID: gRwOWHAlNe5vuL3HYE0jsafo6T5Gccxk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On 12/8/26 11:23 AM, Wenmeng Liu wrote:
> The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
> by TLMM GPIO19. Describe it as a fixed regulator together with its enable
> pin state, and add the CAM1 reset pin state, so that camera module
> overlays can reference them.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

[...]

>  &tlmm {
> +	cam_reset1_default: cam-reset1-default-state {
> +		pins = "gpio110";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};

Please keep these entries sorted

Konrad
