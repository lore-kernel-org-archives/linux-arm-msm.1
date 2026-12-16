Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429814;
	b=aiiBeJGa7vPnc7EaxbrPWN03iRs/+dAk8dowPHx4911NbLIUXNtAl4H79+Jv9ClKt8Dc
	 DZIaOPwNHJSO33EM23E9FkLdr6AD3KHkET7D5J+D/8JYrz5TLEIw+ikJWtFcITsnsDGeJ
	 zaIuqkrWbza/xkf/Nz0F1HSIIn3g/etv4YzlVCHCSuMn2O8QO56YSOtalSSamQSvsiaUt
	 45uYVKV4oPn3d3H+DXAev0Yvx15uJaStUj0NW/Y55BGU/zdDIS7HZdnEHGNiaZXE1t+uP
	 TrFPd+n11qIPaGjh2wLe4Jznnwn0nnbe/mjZefqKr7pSAav0BJJ2GVU8rz8Ipr52rCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429814;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x3fhKej0o3UIaihdyzVnnEpQ0XFnfjq+0K2xCU+Gomg=;
	b=BqtgH+v/EvcWQgstlppiLX9gYcDSSSZ1udYXVOnsESH06Mk4xsNb30RfMhRlsUjtfzzj
	 5Shzji4aM6G63bYq9dPvhhLCSI2NOy/ub21KPl08o2X05hUo7C6kofHiKy9rmk0C5Bd0D
	 RQp4tO0PkKlhDXZNULPFXpOVDM7E/cd9x6GhvG+29jybbG5tbEOjkwJ10bumcEBiOZoXy
	 WiVRF64pF9lxVEYhjFJTPD3DWLRSJmv21B6hI2PLP2nOnYXdrdz9+y9+cOjkwIeXMJeeu
	 O6cnsxs4DKgGIaMMp4FJWjBbot8dFND3D+Nr/+oi5Vol3q5dYPt9wUGBCM5tu+mCtkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5qupazR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrNO17IT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C5A606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1C5A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5qupazR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrNO17IT
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbEKl3506334
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:03:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x3fhKej0o3UIaihdyzVnnEpQ0XFnfjq+0K2xCU+Gomg=; b=m5qupazRtWAC7WbB
	AMCfdpmgTHR5cYL0Hb3Wn2fBWd9zLjegdJ4vaCAnqn4UukDDLOzaZ6/NiW+bOWNd
	ePi1xg8uHj8BrSWLj2GTGlJnGfeKAMnbJV1BEenFRWPrpw5oAjKE2OsS01L139/b
	TBziKi35b2X9DHzvrt/P9m4n1dXxLXfZDWkv+z+DSmqM/j15kjs/kHNrLAFk5iMt
	/nLrRF9mMP1bbuSysEIQSAlsgQNzkyfICZ7aS46CETos+D0cki3sJUWMlJx3y/O4
	i1K4OZPYsPdQoVVPE/ofHbd0DZXKp7bNcOkmr8ZFa7IRC5toPqwWDRXcgDIyPwMn
	j16AAA==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7u9my-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:03:32 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-864da3bbac9so282129a34.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 06:03:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429812; x=1798034612; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x3fhKej0o3UIaihdyzVnnEpQ0XFnfjq+0K2xCU+Gomg=;
        b=IrNO17ITuLsk1P+mgwFxkHiGxes4xO516cWhawR5DhF89GKYybIp7GkFxE5yiuKTg0
         aIAOS495dFWbgc6OwKj4gUHYLoAMOHiab500rgzZjQKphdCWyk6OUluAmCl8lWQW6UVO
         EjZ83R7PMKG3YHxaFXh+lRtPEBr2xbVd/UmVpcn2BOjpW5IhFBLFgSt32ryrtz64bqa2
         fEg8QtWlGZkvtP69uoYN3apVuUHfxhaBXWoynTZ5knBf3eaIdO4LQyBULzcw8eUKV9nb
         JY02ZZ6ao7KNsBe7dVOvCWonUJNlDM5P1NCYX60En3RNLV7bk1CmcXUZMY2FbOp4CsCn
         VtpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429812; x=1798034612;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x3fhKej0o3UIaihdyzVnnEpQ0XFnfjq+0K2xCU+Gomg=;
        b=poo5UvC+8Mwby0rYtUMUNFdsb4z76Mrf9pIBt22fhPAe07NhlReupEcWVcIEHe5sdw
         A+W3hwI6uQJQGB/uJZuYHJjENQ7VMX7ixna7mfpZdTqEYp9Cav34pDj3/AXUpuVvxVPI
         HKTa3eekoOlRYJjkyIQpPiGu+VmcnbGD3bc72ZtTv7XoXV5c62jAdJQJGk2ivYoX1++e
         hjIC6W1RB/BdRzbxm0cfWZb9QRGmNMGS+8yOdr4I63Ur1F2VanWstJSN39qFN8/b9zrW
         QvfTGa2VGDQzN1RruXWWoBNXpkti9brqBBIVc8DF147HzEK1NMBNd0NbKTiNmvnwHNeJ
         2HaQ==
X-Forwarded-Encrypted: i=1; AL+hErEVgJh4s5sUzbxegTNlqrh3LWcTqLpgC5gTuCBZlBrWqZnkqwaoR9PoN785/YAt4gDTMQCKX7QuzpGUbDUt@vger.kernel.org
X-Gm-Message-State: AB4q+uGbxLgHGIcuft5bb4/Ot2S8LbLzVJRylo4fWpQm7LXiGf/56xE0
	8lD8rb65ih8NgkdgwE3g0X3ox4maSOrmKohTnDTZBxo3fB+vPhk9GM6uySJ4jum4yWGfv4VrZFQ
	8ZD9/H7ixc9xYm6X962qbBVu2P+v3yn8+dfpuZd36TM1NlgPYu5bNSL/ueDkm07BoGW20
X-Gm-Gg: AZFdTZeVHOuC9HdqxINeCgjEWf/7eqDbzl38zKqcgSRk9410MLJIMhyphE7aaZEflsI
	0c//mOp7KHa1ug7OtSoCGDcDq9D2hC1fRGj7fx6nUuMksYYT4/oS+Zrl3OW7xOMXvDHyonKj20W
	6VTygcsrj2XAn9GLyFSafSX/NUED+jM83nVy8Go523yiiC7iUR7EsrYl1ykoWdQW4CldJ+s5Niq
	S9tlA1eAorAC0EFeKKomWX5P1Vcpbji9Bkrf6aI5ZLhu3uTWGgskn4/HD4PxOTVkJUCUrvfjbW0
	pQsaFc5rM/wG+HqErhr3ExuEguhxk5cMV6qYatjJXQ7sRIkM8mukNMReoJJL/ofh2NwFgwJOCRG
	0GyvobdwO7IpewKBpKRAZv6QmcCy6MfBfGVgRApuNklIP8pCLxyvkjrD34/s2smkxBQW6EoFoqz
	R1kjoN8A==
X-Received: by 2002:a05:6830:a8f:b0:863:940c:bf16 with SMTP id 46e09a7af769-8661968b72dmr4117266a34.3.1797429811961;
        Wed, 16 Dec 2026 06:03:31 -0800 (PST)
X-Received: by 2002:a05:6830:a8f:b0:863:940c:bf16 with SMTP id 46e09a7af769-8661968b72dmr4117204a34.3.1797429811492;
        Wed, 16 Dec 2026 06:03:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4f3sm1228363e87.72.2026.12.16.06.03.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:03:29 -0800 (PST)
Message-ID: <52913a5b-7cdd-4b1c-9483-eeb5bacf8ad1@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:03:24 +0100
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
Subject: Re: [PATCH v3 1/2] arm64: dts: qcom: nord-ride-embedded: Add PMIC ADC
 thermistor channels
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Dhruvin Rajpura <dhruvin.rajpura@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261111040021.3636059-1-shengchao.guo@oss.qualcomm.com>
 <20261111040021.3636059-2-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261111040021.3636059-2-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX8+S9/ylXy2Vt
 WncreL7ZJ5tiz4A53aRnnSNeYRmOxGVmOz2mWmbERdwSoW5wjjlhlIxBAICVd3Atk7rxLoDjsc6
 QmOcImBRatjFLRaFbj4tLqgvhB9YG0uXwTn0oinFPrK/qrj10z1qXUJQMabHMzI0nXVQ9i1/voA
 t2z4k0W/vRdJFGrY5ivvQrHtva6hH5tQE35Fqqmeqd9ZSc7lH9fteZ0BjVEnmz1gZ8UgXQoBSAG
 YlydmSkyZQRrqcI0PF7i0H9s78fIElYqs+qvZN42vnw+qPEOCrFqXc5qk2hbO4qxusDenYkzo38
 rEjymfuzFYPwu+BF1QoPWYYaY+0wHOdWV8spNki2muCPVUrNQIPebfNH8w6sIRyTmmclWlgjmYU
 eMzos5Mzt8dkHkjkVMRXFFeaWp7SXn16KG5GY2hnjTb5PjE7TaFZXZUb8itsBl7aXXcBRDD0w8U
 NLQPKy7U1MP5ivjs7PQ==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b229a34 cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=fKwmaL3FaiHol4-xMRIA:9 a=QEXdDO2ut3YA:10
 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX2sCdUMVWIBov
 9y1XaDln1sW1O8TJdGigK/F2buMTsPTEb5cG16ZEPyczlkvTRNr8Qzp1zP87Djy5B3ZmYCcjve3
 +31czKAWXSCHwDV4hFw36lfJKadUzuE=
X-Proofpoint-ORIG-GUID: U0p078DVxANFizwZZlL4YQfy4fL4GDmP
X-Proofpoint-GUID: U0p078DVxANFizwZZlL4YQfy4fL4GDmP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

On 11/11/26 5:00 AM, Shawn Guo wrote:
> From: Dhruvin Rajpura <dhruvin.rajpura@oss.qualcomm.com>
> 
> The PMAU0102 (Kai_MV) ADC5 Gen3 controllers only expose the
> REF_GND/1P25VREF/DIE_TEMP calibration channels, so no board thermistor
> feeds the thermal framework.
> 
> On Nord Ride, three Kai AMUX pins are wired to thermistors: Kai
> instance E's AMUX1 (SDRAM3 THERM) and Kai instance I's AMUX1/AMUX2
> (SDRAM1 THERM, UFS THERM). The remaining Kai AMUX pins monitor voltage
> rails.
> 
> Mark all Kai ADCs as thermal sensor providers in the PMIC dtsi, as it
> is a PMIC capability, and describe the thermistor channels with
> qcom,adc-tm and their thermal zones in the board DT, since the wiring
> is board specific.
> 
> Signed-off-by: Dhruvin Rajpura <dhruvin.rajpura@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
